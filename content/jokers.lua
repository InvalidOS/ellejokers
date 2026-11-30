SMODS.Joker{ -- Code is handled in Mallatro.max_charges
	key = "charging_cable",
	cost = 9,
	atlas = "jokers",
	rarity = 3,
	blueprint_compat = false,
	config = {extra={overcharges=1}},
	loc_vars = function(self,info_queue,card)
		return{vars={card.ability.extra.overcharges}}
	end,
	in_pool = function(self)
		for _, v in ipairs(G.mall_resident_area.cards) do
			if v.ability.res_active then return true end
		end
		return false
	end
}