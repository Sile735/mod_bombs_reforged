// Throw Gravedust Pot (Reforged): the dust covers 7 tiles (Reforged: the target, 33% for each neighbour).
::mod_bombs.hookAreaFlask("scripts/skills/actives/rf_throw_grave_chill_bomb_skill", "onApply", function( _skill, _tile )
{
	_skill.spawnParticles(_tile);
	// isActorValid: not undead and not immune to poison
	if (_tile.IsOccupiedByActor && _skill.isActorValid(_tile.getEntity()))
		_tile.getEntity().getSkills().add(::new("scripts/skills/effects/rf_grave_chill_effect"));
});

::mod_bombs.HooksMod.hook("scripts/skills/actives/rf_throw_grave_chill_bomb_skill", function(q) {
	q.create = @(__original) { function create()
	{
		__original();
		this.m.IconDisabled = "skills/mb_throw_gravedust_pot_sw.png";	// Reforged's own greyed-out icon does not exist
	}}.create;

	q.getTooltip = @(__original) { function getTooltip()
	{
		local ret = __original();
		foreach (line in ret)
		{
			if ("text" in line && line.text.tostring().find("Inflicts the target with") != null)
				line.text = ::MSU.String.replace(line.text, "Inflicts the target with", "Inflicts everyone hit with");
		}
		return ret;
	}}.getTooltip;
});
