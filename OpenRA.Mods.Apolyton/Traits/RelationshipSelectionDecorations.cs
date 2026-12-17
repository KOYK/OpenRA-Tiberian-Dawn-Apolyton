using System.Collections.Generic;
using OpenRA.Graphics;
using OpenRA.Mods.Common.Traits.Render;
using OpenRA.Primitives;
using OpenRA.Traits;

namespace OpenRA.Mods.Apolyton.Traits
{
	[Desc("Same as SelectionDecorations, but the selection box color depends on who owns the selected actor.",
		"Own, allied, enemy and neutral actors each get their own color.")]
	public class RelationshipSelectionDecorationsInfo : SelectionDecorationsInfo
	{
		[Desc("Selection box color for actors of the player themselves.")]
		public readonly Color OwnSelectionBoxColor = Color.FromArgb(0, 255, 0);

		[Desc("Selection box color for actors of an ally.")]
		public readonly Color AllySelectionBoxColor = Color.FromArgb(0, 0, 255);

		[Desc("Selection box color for actors of an enemy.")]
		public readonly Color EnemySelectionBoxColor = Color.FromArgb(255, 60, 60);

		[Desc("Selection box color for actors of neutral players.")]
		public readonly Color NeutralSelectionBoxColor = Color.FromArgb(255, 255, 0);

		public override object Create(ActorInitializer init) { return new RelationshipSelectionDecorations(init.Self, this); }
	}

	public class RelationshipSelectionDecorations : SelectionDecorations
	{
		readonly RelationshipSelectionDecorationsInfo info;

		public RelationshipSelectionDecorations(Actor self, RelationshipSelectionDecorationsInfo info)
			: base(self, info)
		{
			this.info = info;
		}

		protected override IEnumerable<IRenderable> RenderSelectionBox(Actor self, WorldRenderer wr, Color color)
		{
			var viewer = self.World.RenderPlayer ?? self.World.LocalPlayer;
			if (viewer != null && self.Owner == viewer)
				color = info.OwnSelectionBoxColor;
			else if (viewer != null)
			{
				switch (self.Owner.RelationshipWith(viewer))
				{
					case PlayerRelationship.Ally: color = info.AllySelectionBoxColor; break;
					case PlayerRelationship.Enemy: color = info.EnemySelectionBoxColor; break;
					case PlayerRelationship.Neutral: color = info.NeutralSelectionBoxColor; break;
				}
			}

			return base.RenderSelectionBox(self, wr, color);
		}
	}
}
