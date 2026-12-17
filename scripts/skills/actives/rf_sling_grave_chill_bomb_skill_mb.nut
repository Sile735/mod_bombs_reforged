// Sling Gravedust Pot: slings Reforged's Gravedust Pot from the bag (requires a sling in the main hand).
// Built with Reforged's sling helper exactly like Reforged's own sling bomb skills.
local obj = ::Reforged.InheritHelper.slingItemSkill("rf_throw_grave_chill_bomb_skill");

// Use MSU.Table.merge to overwrite functions so that function names are preserved in stackinfos
local create = obj.create;
local getTooltip = obj.getTooltip;
::MSU.Table.merge(obj, {
	function create()
	{
		create();
		this.m.Icon = "skills/mb_sling_gravedust_pot.png";
		this.m.IconDisabled = "skills/mb_sling_gravedust_pot_sw.png";
		this.m.Overlay = "mb_sling_gravedust_pot";
	}

	function getTooltip()
	{
		local ret = getTooltip();
		// The throw skill has a range line of its own (id 7); only the sling's (id 8) is right here
		return ret.filter(@(_, _line) _line.id != 7);
	}
});

this.rf_sling_grave_chill_bomb_skill_mb <- ::inherit("scripts/skills/actives/rf_throw_grave_chill_bomb_skill", obj);
