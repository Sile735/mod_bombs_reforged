// Holy Water: Grenadier free use (see bombs/grenadier_helper.nut).
// Covers the item itself and Reforged's skill to sling it from the bag; the throw skill is in skills/actives/throw_holy_water.nut.
// Reforged's own onPutIntoBag (which adds the sling skill) is kept as-is.
::mod_bombs.Grenadier.hookBombItem("scripts/items/tools/holy_water_item");
::mod_bombs.Grenadier.hookBombSkill("scripts/skills/actives/rf_sling_holy_water_skill");
