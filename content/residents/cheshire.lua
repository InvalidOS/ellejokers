Mallatro.Resident{
	key="cheshire",
	--res_colour = HEX("fcab66"),
	res_set = "canon",
	pos = {x=3,y=1},
	config = {res_active = {max=3,charges=0,cost=0}, extra={discards=-1}},
	loc_vars = function(self,info_queue,card)
		return {vars={SMODS.signed(card.ability.extra.discards)}}
	end,
	res_can_active = function(self,card)
		return #G.hand.highlighted > 0 and #G.hand.highlighted <= card.ability.res_active.charges
	end,
	res_active = function(self, card)
		local targets = G.hand.highlighted
		SMODS.destroy_cards(targets)
		Mallatro.ease_charges(card,-#targets,nil,true)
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
	end
}