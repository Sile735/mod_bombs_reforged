// Grave Chill (Reforged): fades over 2 turns, as its tooltip says.
// Reforged removes it while turns are still left, so it was gone at the start of the victim's first turn.
::mod_bombs.HooksMod.hook("scripts/skills/effects/rf_grave_chill_effect", function(q) {
	q.onTurnStart = @() { function onTurnStart()
	{
		if (--this.m.TurnsLeft <= 0)
			this.removeSelf();
	}}.onTurnStart;
});
