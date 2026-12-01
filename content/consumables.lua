SMODS.Consumable{
	key = "charged",
	set = "Tarot",
	atlas = "consumables",
	pos = {x=0,y=0},
	use = function(self, card, area, copier)
		local editionless_jokers = SMODS.Edition:get_edition_cards(G.jokers, true)
		G.E_MANAGER:add_event(Event({
			trigger = 'after',
			delay = 0.4,
			func = function()
				for _, v in ipairs(G.mall_resident_area.cards) do
					Mallatro.ease_charges(v,v.ability.res_active.max,nil,true)
				end
				
				play_sound('mall_charge_max',1.4,.8)
				card:juice_up(0.3, 0.5)
				return true
			end
		}))
	end,
	can_use = function(self, card)
		for _, v in ipairs(G.mall_resident_area.cards) do
			if v.ability.res_active then return true end
		end
		return false
	end,
	in_pool = function(self)
		for _, v in ipairs(G.mall_resident_area.cards) do
			if v.ability.res_active and v.ability.res_active.charges < Mallatro.max_charges(v) then return true end
		end
		return false
	end
}

SMODS.Consumable{
	key = "overcharged",
	set = "Spectral",
	atlas = "consumables",
	pos = {x=1,y=0},
	config = {extra = {charges = 1}},
	loc_vars = function(self, info_queue, card)
		return { vars = { SMODS.signed(card.ability.extra.charges), SMODS.signed(-(G.GAME.mall_overcharged_minus or 1)) } }
	end,
	use = function(self, card, area, copier)
		local editionless_jokers = SMODS.Edition:get_edition_cards(G.jokers, true)
		G.E_MANAGER:add_event(Event({
			trigger = 'after',
			delay = 0.4,
			func = function()
				for _, v in ipairs(G.mall_resident_area.cards) do
					G.E_MANAGER:add_event(Event({
						trigger = 'ease',
						blockable = false,
						ref_table = v.ability.res_active,
						ref_value = 'max',
						ease_to = v.ability.res_active.max + card.ability.extra.charges,
						delay = 0.4,
						timer = "REAL",
						ease = "quad"
					}))
				end

				G.GAME.mall_overcharged_minus = G.GAME.mall_overcharged_minus or 1
				G.hand:change_size(-G.GAME.mall_overcharged_minus)
				G.GAME.mall_overcharged_minus = G.GAME.mall_overcharged_minus + 1

				card:juice_up(0.3, 0.5)
				play_sound('mall_charge_up')
				return true
			end
		}))
	end,
	can_use = function(self, card)
		for _, v in ipairs(G.mall_resident_area.cards) do
			if v.ability.res_active then return true end
		end
		return false
	end,
	in_pool = function(self)
		for _, v in ipairs(G.mall_resident_area.cards) do
			if v.ability.res_active then return true end
		end
		return false
	end
}