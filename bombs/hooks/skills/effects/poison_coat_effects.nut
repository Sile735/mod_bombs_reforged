// Weapon coated with poison (Goblin Poison and Poisoned Oil): enough for a whole battle instead of 4 attacks.
// As in vanilla, every attack uses one up, hit or miss, and the coating is gone after the battle.
::mod_bombs.PoisonCoatAttacks <- 100;

foreach (script in ["poison_coat_effect", "spider_poison_coat_effect"])
{
	::mod_bombs.HooksMod.hook("scripts/skills/effects/" + script, function(q) {
		q.create = @(__original) { function create()
		{
			__original();
			this.m.AttacksLeft = ::mod_bombs.PoisonCoatAttacks;
		}}.create;

		q.resetTime = @(__original) { function resetTime()
		{
			__original();
			this.m.AttacksLeft = ::mod_bombs.PoisonCoatAttacks;
		}}.resetTime;

		q.getDescription = @(__original) { function getDescription()
		{
			return ::MSU.String.replace(__original(), "The next few hits", "Hits");
		}}.getDescription;

		q.getTooltip = @(__original) { function getTooltip()
		{
			local ret = __original();
			ret.push({
				id = 7,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::MSU.Text.colorPositive(this.m.AttacksLeft) + " poisoned attacks left"
			});
			ret.push({
				id = 8,
				type = "hint",
				icon = "ui/icons/action_points.png",
				text = "Will be gone after 1 more battle"
			});
			return ret;
		}}.getTooltip;
	});
}
