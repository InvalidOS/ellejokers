Mallatro.Resident{
	key="sophie",
	--res_colour = HEX("fcab66"),
	res_set = "canon",
	pos = {x=0,y=2},
	config = {res_active = {max=2,charges=0,cost=1}, extra={timer_def = 60, timer = 60}},
	loc_vars = function(self,info_queue,card)
		return {vars={card.ability.extra.timer_def}}
	end,
	res_can_active = function(self,card)
		return #G.hand.highlighted > 0 and #G.hand.highlighted <= card.ability.res_active.charges
	end,
	res_active = function(self, card)
		print("add burn to card please")
	end,
}

function Mallatro.do_sophie_timer()
	return G.STATE == G.STATES.SELECTING_HAND
end

-- reminder for future self:
--		- sophie is basically the addict
--		- burns give X2 mult for this hand only but X0.5 if held in hand and -5s when discarded
--		- 60s timer that doubles in speed when using her ability