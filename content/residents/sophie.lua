Mallatro.Resident{
	key="sophie",
	--res_colour = HEX("fcab66"),
	res_set = "canon",
	pos = {x=0,y=2},
	config = {res_active = {max=3,charges=3,cost=1,gain=0}, extra={timer_def = 60, timer = 60, timer_rate = 1}},
	loc_vars = function(self,info_queue,card)
		return {vars={card.ability.extra.timer_def}}
	end,
	res_can_active = function(self,card)
		return G.STATE == G.STATES.SELECTING_HAND
	end,
	res_active = function(self, card)
		card.ability.extra.timer_rate = card.ability.extra.timer_rate*2
		local c = card.children.mall_sophie_timer.definition.nodes[1].config.colour
		c[1] = G.C.RED[1]
		c[2] = G.C.RED[2]
		c[3] = G.C.RED[3]
		print("add burn to card please")
	end,
	update = function(self,card,dt)
		local rdt = G.real_dt
		card.ability.extra.timer_formatted = Mallatro.format_sophie_text(card.ability.extra.timer)
		if Mallatro.do_sophie_timer() and not Mallatro.sophie_block then
			card.ability.extra.timer = math.max(card.ability.extra.timer - rdt*card.ability.extra.timer_rate,0)
			if card.ability.extra.timer == 0 then
				Mallatro.sophie_block = true
				print("test")
				if #G.hand.highlighted == 0 then
					G.hand:add_to_highlighted(pseudorandom_element(G.hand.cards))
				end
				G.FUNCS.exit_overlay_menu()
				G.FUNCS.play_cards_from_highlighted()
			end
		end
	end,
	calculate = function(self,card,context)
		if context.setting_blind or context.after then
			Mallatro.ease_charges(card,card.ability.res_active.max)
			G.E_MANAGER:add_event(Event{blocking=false,func=function()
				if not G.GAME.blind.in_blind then return true end
				if G.STATE == G.STATES.SELECTING_HAND then
					local c = card.children.mall_sophie_timer.definition.nodes[1].config.colour
					c[1] = 1
					c[2] = 1
					c[3] = 1
					Mallatro.sophie_block = false
					card.ability.extra.timer = card.ability.extra.timer_def
					card.ability.extra.timer_rate = 1
					G.E_MANAGER:add_event(Event({
						trigger = 'ease',
						blockable = false,
						ref_table = c,
						ref_value = 4,
						ease_to = 1,
						delay = 0.2,
						timer = "REAL",
						ease = "outquad"
					}))
				return true end
			end})
		end
		if context.press_play then
			G.E_MANAGER:add_event(Event({
				trigger = 'ease',
				blockable = false,
				ref_table = card.children.mall_sophie_timer.definition.nodes[1].config.colour,
				ref_value = 4,
				ease_to = 0,
				delay = 0.2,
				timer = "REAL",
				ease = "outquad"
			}))
		end
	end
}

function Mallatro.do_sophie_timer()
	return G.STATE == G.STATES.SELECTING_HAND
end

function Mallatro.format_sophie_text(amt)
	return string.format("%02d:%02d:%02d",math.floor(amt/60),math.floor(amt%60),math.floor((amt%1)*100))
end

function Mallatro.create_sophie_timer_ui(card)
	return UIBox{
		definition = {
			n = G.UIT.ROOT,
			config = {align = "cm",colour=G.C.CLEAR},
			nodes = {{
				n = G.UIT.T,
				config = {
					ref_table = card.ability.extra,
					ref_value = "timer_formatted",
					scale = .5,
					colour = {1,1,1,Mallatro.do_sophie_timer() and 1 or 0}
				}
			}}
		},
		config = {
			align = 'tm',
			major = G.ROOM_ATTACH,
			parent = G.ROOM_ATTACH,
			offset = { x = 0, y = 3.2 }
		}
	}
end

SMODS.DrawStep {
	key = 'mall_sophie_timer',
	order = 10,
	func = function(card, layer)
		if card.children.mall_sophie_timer then
			card.children.mall_sophie_timer:draw()
			--print(card.children.mall_sophie_timer)
		elseif card.config.center_key == "res_mall_sophie" and (card.area and card.area == G.mall_resident_area) then
			card.children.mall_sophie_timer = Mallatro.create_sophie_timer_ui(card)
		end
	end
}

-- reminder for future self:
--		- sophie is basically the addict
--		- burns give X2 mult for this hand only but X0.5 if held in hand and -5s when discarded
--		- 60s timer that doubles in speed when using her ability
--		- plays a random high card if you run out of time
--		- ability fully recharges at start of hand
--		- X2 base blind size >:3