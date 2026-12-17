// Throw Acid Flask: splashes 7 tiles (vanilla: the target, 33% for each neighbour).
::mod_bombs.hookAreaFlask("scripts/skills/actives/throw_acid_flask", "onApplyAcid", function( _skill, _tile )
{
	if (_tile.IsOccupiedByActor)
	{
		_skill.applyAcid(_tile.getEntity());
		return;
	}

	// Vanilla's acid splash on empty ground
	foreach (p in ::Const.Tactical.AcidParticles)
		::Tactical.spawnParticleEffect(true, p.Brushes, _tile, p.Delay, p.Quantity, p.LifeTimeQuantity, p.SpawnRate, p.Stages);
});
