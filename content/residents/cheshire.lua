Mallatro.Resident{
	key="cheshire",
	--colour = HEX("fcab66"),
	res_set = "canon",
	pos = {x=3,y=1},
	config = {res_active = {max=3,charges=0,cost=0,gain=.5}, extra={discards=-1}},
	loc_vars = function(self,info_queue,card)
		return {vars={SMODS.signed(card.ability.extra.discards)}}
	end,
	res_can_active = function(self,card)
		return #G.hand.highlighted > 0
	end,
	res_active = function(self, card)
		local targets = G.hand.highlighted
		SMODS.destroy_cards(targets)
		card:juice_up()
		play_sound('slice1')
		SMODS.draw_cards(#targets)
	end,
	add_to_deck = function(self, card, from_debuff)
		G.GAME.round_resets.discards = G.GAME.round_resets.discards + card.ability.extra.discards
		ease_discard(card.ability.extra.discards)
	end,
	remove_from_deck = function(self, card, from_debuff)
		G.GAME.round_resets.discards = G.GAME.round_resets.discards - card.ability.extra.discards
		ease_discard(-card.ability.extra.discards)
	end,
	update = function(self,card,dt)
		if G.hand then card.ability.res_active.cost = #G.hand.highlighted end
	end
}