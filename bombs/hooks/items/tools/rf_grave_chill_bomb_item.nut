// Gravedust Pot (Reforged): Grenadier free use (see bombs/grenadier_helper.nut), and it can be slung from the bag
// like every other bomb (Reforged has no sling skill for it).
::mod_bombs.Grenadier.hookBombItem("scripts/items/tools/rf_grave_chill_bomb_item");
::mod_bombs.Grenadier.hookBombSkill("scripts/skills/actives/rf_sling_grave_chill_bomb_skill_mb");

::mod_bombs.HooksMod.hook("scripts/items/tools/rf_grave_chill_bomb_item", function(q) {
	q.onPutIntoBag = @(__original) { function onPutIntoBag()
	{
		__original();
		this.addSkill(::new("scripts/skills/actives/rf_sling_grave_chill_bomb_skill_mb"));
	}}.onPutIntoBag;
});
