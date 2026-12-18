// Goblin Poison and Poisoned Oil: applied from the inventory before a battle, like the Cat Potion and the other
// potions, instead of being carried in the bag and spending a turn on it. The coating lasts for the next battle
// (see bombs/hooks/skills/effects/poison_coat_effects.nut). They are not drunk, so no checkDrugEffect: no addiction
// and no sickness.
// Bottles in a bag in an older savegame are moved to the stash by the game when it is loaded.
local function hookPoison( _script, _effectID, _effectScript, _effectText )
{
	::mod_bombs.HooksMod.hook(_script, function(q) {
		q.m.MB_IsCarriedByEnemy <- false;	// see bombs/hooks/items/item_container.nut

		q.create = @(__original) { function create()
		{
			__original();
			this.m.Description += " Lasts for the next battle.";
			this.m.SlotType = ::Const.ItemSlot.None;
			this.m.ItemType = ::Const.Items.ItemType.Usable;
			this.m.IsAllowedInBag = false;
			this.m.IsUsable = true;
			this.m.StaminaModifier = 0;
		}}.create;

		q.isAllowedInBag = @() { function isAllowedInBag()
		{
			return this.m.MB_IsCarriedByEnemy;
		}}.isAllowedInBag;

		q.getTooltip = @(__original) { function getTooltip()
		{
			// Without the lines about the bag and the use in combat
			local ret = __original().filter(@(_, _entry) !("id" in _entry) || [4, 64, 65].find(_entry.id) == null);
			ret.push({
				id = 10,
				type = "text",
				icon = "ui/icons/special.png",
				text = "Your next " + ::MSU.Text.colorPositive(::mod_bombs.PoisonCoatAttacks) + " attacks " + _effectText + " if they deal at least " + ::MSU.Text.colorPositive(::Const.Combat.PoisonEffectMinDamage) + " damage to Hitpoints"
			});
			ret.push({
				id = 65,
				type = "text",
				text = "Right-click or drag onto the currently selected character in order to coat their weapons. This item will be consumed in the process."
			});
			return ret;
		}}.getTooltip;

		// No skill to use it in battle
		q.onEquip = @() { function onEquip()
		{
			this.accessory.onEquip();
		}}.onEquip;

		q.onUse <- { function onUse( _actor, _item = null )
		{
			// Already coated for the next battle: keep the bottle
			if (_actor.getSkills().hasSkill(_effectID))
				return false;

			::Sound.play("sounds/combat/poison_applied_0" + ::Math.rand(1, 2) + ".wav", ::Const.Sound.Volume.Inventory);
			_actor.getSkills().add(::new(_effectScript));
			return true;
		}}.onUse;
	});
}

hookPoison("scripts/items/accessory/poison_item", "effects.poison_coat", "scripts/skills/effects/poison_coat_effect",
	"reduce the target's Action Points, Vision and Initiative for 3 turns");
hookPoison("scripts/items/accessory/spider_poison_item", "effects.spider_poison_coat", "scripts/skills/effects/spider_poison_coat_effect",
	"poison the target for " + ::MSU.Text.colorPositive(10) + " damage per turn");
