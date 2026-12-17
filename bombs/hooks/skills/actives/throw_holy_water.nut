// Throw Blessed Water: splashes 7 tiles (vanilla: the target, 33% for each neighbour). Only undead are affected.
::mod_bombs.hookAreaFlask("scripts/skills/actives/throw_holy_water", "onApplyEffect", function( _skill, _tile )
{
	if (_tile.IsOccupiedByActor)
		_skill.applyEffect(_tile.getEntity());
});
