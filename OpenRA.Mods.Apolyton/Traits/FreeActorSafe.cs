using OpenRA.Mods.Common.Traits;

namespace OpenRA.Mods.Apolyton.Traits
{
	[Desc("Same as FreeActor, but it never spawns while its building is being removed from the game.",
		"The engine trait spawns a new actor when the condition becomes true again while the world is closing,",
		"which crashes when you quit a game with this building on the map.")]
	public class FreeActorSafeInfo : FreeActorInfo
	{
		public override object Create(ActorInitializer init) { return new FreeActorSafe(init, this); }
	}

	public class FreeActorSafe : FreeActor
	{
		public FreeActorSafe(ActorInitializer init, FreeActorInfo info)
			: base(init, info) { }

		protected override void TraitEnabled(Actor self)
		{
			if (self.WillDispose || self.Disposed)
				return;

			base.TraitEnabled(self);
		}
	}
}
