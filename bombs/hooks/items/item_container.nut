// Vanilla consumes a thrown bomb by unequipping it from the offhand.
// Skip that single unequip while a Grenadier free use is in progress (see bombs/grenadier_helper.nut).
::mod_bombs.HooksMod.hook("scripts/items/item_container", function(q) {
	q.unequip = @(__original) { function unequip( _item )
	{
		if (::mod_bombs.Grenadier.consumeSkipFlag(_item))
			return false;
		return __original(_item);
	}}.unequip;

	// Goblins carry Goblin Poison in their bag as loot; brothers no longer can (see bombs/hooks/items/accessory/poison_items.nut)
	q.addToBag = @(__original) { function addToBag( _item, _slot = -1 )
	{
		if (!("MB_IsCarriedByEnemy" in _item.m) || ::MSU.isNull(this.m.Actor) || ::MSU.isKindOf(this.m.Actor, "player"))
			return __original(_item, _slot);

		_item.m.MB_IsCarriedByEnemy = true;
		local ret = __original(_item, _slot);
		_item.m.MB_IsCarriedByEnemy = false;
		return ret;
	}}.addToBag;
});
