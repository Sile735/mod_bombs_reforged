// Acid Flask: Grenadier free use (see bombs/grenadier_helper.nut).
// Covers the item itself and Reforged's skill to sling it from the bag; the throw skill is in skills/actives/throw_acid_flask.nut.
// Reforged's own onPutIntoBag (which adds the sling skill) is kept as-is.
::mod_bombs.Grenadier.hookBombItem("scripts/items/tools/acid_flask_item");
::mod_bombs.Grenadier.hookBombSkill("scripts/skills/actives/rf_sling_acid_flask_skill");
