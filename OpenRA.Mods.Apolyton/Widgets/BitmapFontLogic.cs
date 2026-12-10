using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Reflection;
using OpenRA.FileFormats;
using OpenRA.Graphics;
using OpenRA.Primitives;
using OpenRA.Widgets;

namespace OpenRA.Mods.Apolyton.Widgets
{
	[Desc("Swaps the mod fonts for the pixel font sheets in uibits. Runs once, put it on the main menu root.",
		"Fonts2x (default Title, BigBold, CashSmall) use Sheet2x (uibits/bitmapfont-2x.png) for every character. All other fonts use Sheet (uibits/bitmapfont.png)",
		"for lowercase letters and Sheet2x for capitals, numbers and symbols. Fonts1x (default Normal) use Sheet for every character, for timestamps and system messages.",
		"In mixed fonts digits and symbols are small like lowercase letters. The characters U+E120 to U+E17E are the big versions of the ASCII symbols and digits (U+E100 plus the ASCII code), used inside capital words.")]
	public class BitmapFontLogic : ChromeLogic
	{
		static IReadOnlyDictionary<string, SpriteFont> applied;

		[ObjectCreator.UseCtor]
		public BitmapFontLogic(Widget widget, Dictionary<string, MiniYaml> logicArgs)
		{
			var renderer = Game.Renderer;
			if (renderer.Fonts == null || ReferenceEquals(renderer.Fonts, applied))
				return;

			var sheet1 = logicArgs.TryGetValue("Sheet", out var s1) ? s1.Value : "uibits/bitmapfont.png";
			var sheet2 = logicArgs.TryGetValue("Sheet2x", out var s2) ? s2.Value : "uibits/bitmapfont-2x.png";
			var names2 = (logicArgs.TryGetValue("Fonts2x", out var f2) ? f2.Value : "Title,BigBold,CashSmall").Split(
				',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);

			var namesSmall = (logicArgs.TryGetValue("Fonts1x", out var fs) ? fs.Value : "Normal").Split(
				',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries);

			// Fonts2x are all 2x, Fonts1x are all 1x. Every other font (or the ones listed in Fonts) is mixed: lowercase letters 1x, everything else 2x.
			var names1 = logicArgs.TryGetValue("Fonts", out var f1)
				? f1.Value.Split(',', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries)
				: renderer.Fonts.Keys.Where(k => !names2.Contains(k) && !namesSmall.Contains(k)).ToArray();

			BitmapFont small, big;
			using (var stream = Game.ModData.DefaultFileSystem.Open(sheet1))
				small = BitmapFont.Load(stream);
			using (var stream = Game.ModData.DefaultFileSystem.Open(sheet2))
				big = BitmapFont.Load(stream);

			// One sheet builder for all of them, the engine's own one is private.
			var builder = new SheetBuilder(SheetType.BGRA, Game.ModData.Manifest.FontSheetSize);
			var fonts = new Dictionary<string, SpriteFont>(renderer.Fonts);
			var bigSymbols = new string(Enumerable.Range(0xe120, 0x5f).Select(i => (char)i).ToArray());
			var bigShim = new BitmapPlatform(big);
			var mixedShim = new BitmapPlatform(new MixedFont(small, big, false));
			var smallShim = new BitmapPlatform(new MixedFont(small, big, true));
			foreach (var (shim, names) in new[] { (mixedShim, names1), (bigShim, names2), (smallShim, namesSmall) })
			{
				foreach (var name in names)
				{
					if (!fonts.TryGetValue(name, out var old))
						continue;

					fonts[name] = new SpriteFont(shim, name, Array.Empty<byte>(), big.CellHeight, big.CellHeight - 2, renderer.WindowScale, builder);
					// The big digits and symbols are made now so that the shadow patch reaches them too.
					fonts[name].Measure(bigSymbols);
					Shadow.Apply(fonts[name]);
					old.Dispose();
				}
			}

			renderer.Fonts = fonts;
			applied = fonts;
		}
	}

	static class Shadow
	{
		// SpriteFont turns the glyph data into white pixels (blue, green, red and alpha all equal) and tints them,
		// so the shadow colour of the sheet is written into the glyphs after they exist.
		public static void Apply(SpriteFont font)
		{
			if (typeof(SpriteFont).GetField("glyphs", BindingFlags.Instance | BindingFlags.NonPublic)?.GetValue(font) is not IEnumerable cache)
				return;

			var sheets = new HashSet<Sheet>();
			foreach (var pair in cache)
			{
				var glyph = pair.GetType().GetProperty("Value").GetValue(pair);
				if (glyph.GetType().GetField("Sprite").GetValue(glyph) is not Sprite sprite)
					continue;

				var data = sprite.Sheet.GetData();
				var stride = sprite.Sheet.Size.Width * 4;
				for (var y = sprite.Bounds.Top; y < sprite.Bounds.Bottom; y++)
				{
					for (var x = sprite.Bounds.Left; x < sprite.Bounds.Right; x++)
					{
						var q = y * stride + x * 4;
						if (data[q + 3] == BitmapFont.ShadowMark && data[q] == BitmapFont.ShadowMark)
						{
							data[q] = BitmapFont.ShadowB;
							data[q + 1] = BitmapFont.ShadowG;
							data[q + 2] = BitmapFont.ShadowR;
						}
					}
				}

				sheets.Add(sprite.Sheet);
			}

			foreach (var sheet in sheets)
				sheet.CommitBufferedData();
		}
	}

	// Lowercase letters from the small sheet, sitting on the same baseline as the big characters; everything else from the big sheet.
	// Digits and symbols are small, U+E120 to U+E17E are big ones. With allSmall every character is small.
	sealed class MixedFont : IFont
	{
		readonly BitmapFont small, big;
		readonly bool allSmall;

		public MixedFont(BitmapFont small, BitmapFont big, bool allSmall)
		{
			this.small = small;
			this.big = big;
			this.allSmall = allSmall;
		}

		public void Dispose() { }

		public FontGlyph CreateGlyph(char c, int size, float deviceScale)
		{
			var isBig = !allSmall && char.IsUpper(c);
			if (c >= '\ue120' && c <= '\ue17e')
			{
				c = (char)(c - 0xe100);
				isBig = !allSmall;
			}

			if (isBig)
				return big.CreateGlyph(c, size, deviceScale);

			var g = small.CreateGlyph(c, size, deviceScale);
			g.Offset = new int2(0, g.Offset.Y + big.CellHeight - small.CellHeight);
			return g;
		}
	}

	// Only the font part of the platform is used by SpriteFont.
	sealed class BitmapPlatform : IPlatform
	{
		readonly IFont font;
		public BitmapPlatform(IFont font) { this.font = font; }
		public IFont CreateFont(byte[] data) { return font; }
		public IPlatformWindow CreateWindow(
			Size size, WindowMode windowMode, float scaleModifier, int vertexBatchSize, int indexBatchSize, int videoDisplay, GLProfile profile)
		{
			throw new NotSupportedException();
		}

		public ISoundEngine CreateSound(string device) { throw new NotSupportedException(); }
	}

	// The sheet: 16 columns, cell width = file width / 16, cell height = file height / 5, characters from space to ~ without lowercase.
	// Pixel value is the brightness of the letter, 0 is empty. Lowercase letters use the capitals.
	sealed class BitmapFont : IFont
	{
		// Bottom (darkest) colour of uibits/bitmappalette.png, used for the shadow in the sheets.
		public const byte ShadowR = 0x10, ShadowG = 0x0c, ShadowB = 0x04, ShadowMark = 255;
		const int Cols = 16;
		const string Order = " !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`{|}~";

		readonly byte[] gray;
		readonly int sheetWidth;
		readonly int cellW;
		readonly int cellH;

		public int CellHeight => cellH;

		BitmapFont(byte[] gray, int width, int height)
		{
			this.gray = gray;
			sheetWidth = width;
			var rows = (Order.Length + Cols - 1) / Cols;
			if (width % Cols != 0 || height % rows != 0)
				throw new InvalidDataException("Bitmap font sheet has the wrong size.");

			cellW = width / Cols;
			cellH = height / rows;
		}

		public static BitmapFont Load(Stream s)
		{
			var png = new Png(s);
			if (png.Type != SpriteFrameType.Indexed8)
				throw new InvalidDataException("Bitmap font sheet must be an indexed PNG.");

			// Transparent is empty, the shadow colour is marked, everything else uses its gray value as brightness.
			var data = new byte[png.Data.Length];
			for (var i = 0; i < data.Length; i++)
			{
				var c = png.Palette[png.Data[i]];
				data[i] = c.A == 0 ? (byte)0 : c.R == ShadowR && c.G == ShadowG && c.B == ShadowB ? ShadowMark : c.R;
			}

			return new BitmapFont(data, png.Width, png.Height);
		}

		public void Dispose() { }

		public FontGlyph CreateGlyph(char c, int size, float deviceScale)
		{
			if (c >= '\ue120' && c <= '\ue17e')
				c = (char)(c - 0xe100);

			var i = Order.IndexOf(char.ToUpperInvariant(c));
			if (i < 0)
				i = 0;

			// Never resized: one sheet pixel is one screen pixel, whatever the window scale. The shadow is part of the sheet.
			var data = new byte[cellW * cellH];
			var cx = i % Cols * cellW;
			var cy = i / Cols * cellH;
			for (var y = 0; y < cellH; y++)
				for (var x = 0; x < cellW; x++)
					data[y * cellW + x] = gray[(cy + y) * sheetWidth + cx + x];

			// The cell top sits on the top of the line, the advance is the cell width.
			return new FontGlyph
			{
				Offset = new int2(0, -size),
				Size = new Size(cellW, cellH),
				Advance = cellW,
				Data = data
			};
		}
	}
}
