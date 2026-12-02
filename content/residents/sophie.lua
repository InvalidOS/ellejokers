Mallatro.Resident{
	key="sophie",
	--colour = HEX("fcab66"),
	res_set = "canon",
	pos = {x=0,y=2},
	config = {res_active = {max=2,charges=2,cost=1,gain=2}, extra={timer_def = 90, timer = 90, timer_rate = 1, ante_scaling=2}},
	loc_vars = function(self,info_queue,card)
		info_queue[#info_queue+1] = G.P_CENTERS.e_mall_burnt
		return {vars={card.ability.extra.timer_def,card.ability.extra.ante_scaling}}
	end,
	res_can_active = function(self,card)
		return G.STATE == G.STATES.SELECTING_HAND and #SMODS.Edition:get_edition_cards(G.hand, true)>0
	end,
	res_active = function(self, card)
		card.ability.extra.timer_rate = card.ability.extra.timer_rate*2
		local c = card.children.mall_sophie_timer.definition.nodes[1].config.colour
		c[1] = G.C.RED[1]
		c[2] = G.C.RED[2]
		c[3] = G.C.RED[3]

		pseudorandom_element(SMODS.Edition:get_edition_cards(G.hand, true),'mall_sophie_target'):set_edition("e_mall_burnt",false)
		--[[local targets = {}
		for i,v in ipairs(G.hand.cards) do
			if not(v.ability.mall_statuses and v.ability.mall_statuses.st_mall_burnt) then
				targets[#targets+1] = v
			end
		end
		Mallatro.add_status({key='st_mall_burnt',card=pseudorandom_element(targets,'mall_sophie_target')})]]
	end,
	update = function(self,card,dt)
		local rdt = G.real_dt
		card.ability.extra.timer_formatted = Mallatro.format_sophie_text(card.ability.extra.timer)
		if Mallatro.do_sophie_timer() and not Mallatro.sophie_block then
			card.ability.extra.timer = math.max(card.ability.extra.timer - rdt*card.ability.extra.timer_rate,0)
			if card.ability.extra.timer == 0 then
				Mallatro.sophie_block = true
				if #G.hand.highlighted == 0 then
					G.hand:add_to_highlighted(pseudorandom_element(G.hand.cards,'mall_sophie_timeout'))
				end
				G.FUNCS.exit_overlay_menu()
				G.FUNCS.play_cards_from_highlighted()
			end
		end
		if card.ability.res_active.gain ~= card.ability.res_active.max then card.ability.res_active.gain = card.ability.res_active.max end
	end,
	calculate = function(self,card,context)
		if context.setting_blind or context.after or context.starting_shop then
			Mallatro.ease_charges(card,card.ability.res_active.max)
			G.E_MANAGER:add_event(Event{blocking=false,trigger="after",delay=.2,func=function()
				if not G.GAME.blind.in_blind then return true end
				if Mallatro.do_sophie_timer() then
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
	end,
	add_to_deck = function(self, card, from_debuff)
		G.GAME.starting_params.ante_scaling = G.GAME.starting_params.ante_scaling*card.ability.extra.ante_scaling
	end,
	remove_from_deck = function(self, card, from_debuff)
		G.GAME.starting_params.ante_scaling = G.GAME.starting_params.ante_scaling/card.ability.extra.ante_scaling
	end,
}

function Mallatro.do_sophie_timer()
	return G.STATE == G.STATES.SELECTING_HAND or G.STATE == G.STATES.DRAW_TO_HAND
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

SMODS.Edition {
	key = 'burnt',
	shader = 'mall_burnt',
	sound = { sound = 'mall_fizz', per = 1.4, vol = 0.6 },
	config = { xmult = 2, held_xmult = .75, penalty = 20 },
	loc_vars = function(self,info_queue,card)
		return {vars={card.edition.xmult,card.edition.held_xmult,SMODS.signed(-card.edition.penalty)}}
	end,
	in_shop = false,
	in_pool = function() return false end,
	calculate = function(self,card,context)
		if context.main_scoring then
			if context.cardarea == G.play then
				return {
					xmult = card.edition.xmult,
					sound='mall_fizz',
					message = localize{type = 'variable', key = 'a_xmult', vars = {card.edition.xmult}},
					colour = G.C.RED,
					remove_default_message = true
				}
			end
			return {
				xmult = card.edition.held_xmult,
				sound='mall_burn_hurt',
				message = localize{type = 'variable', key = 'a_xmult', vars = {card.edition.held_xmult}},
				colour = G.C.RED,
				remove_default_message = true
			}
		end
		if context.after then
			G.E_MANAGER:add_event(Event{func=function()
					card:set_edition(nil,false,true)
					card:juice_up()
			return true end})
		end
		if context.discard and card == context.other_card then
			G.E_MANAGER:add_event(Event{func=function()
				local sophie = SMODS.find_card('res_mall_sophie')[1]
				sophie.ability.extra.timer = sophie.ability.extra.timer - card.edition.penalty
				card:set_edition(nil,false,true)
				play_sound('mall_burn_hurt')
			return true end})
		end
	end
}

SMODS.Shader {
	key = 'mall_burnt',
	path = 'burnt_placebo.fs'
}

-- for another day

--[[Mallatro.Status{
	key = "burnt",
	sound = 'mall_fizz',
	config = {xmult=2,held_xmult=.75,penalty=20},
	loc_vars = function(self,info_queue,card)
		return {vars={self.config.xmult,self.config.held_xmult,SMODS.signed(-self.config.penalty)}}
	end,
	calculate = function(self,card,context,status)
		if context.main_scoring then
			if context.cardarea == G.play then
				return {
					xmult = status.config.xmult,
					sound='mall_fizz',
					message = localize{type = 'variable', key = 'a_xmult', vars = {status.config.xmult}},
					colour = G.C.RED,
					remove_default_message = true
				}
			end
			return {
				xmult = status.config.held_xmult,
				sound='mall_burn_hurt',
				message = localize{type = 'variable', key = 'a_xmult', vars = {status.config.held_xmult}},
				colour = G.C.RED,
				remove_default_message = true
			}
		end
		if context.after then
			G.E_MANAGER:add_event(Event{func=function()
					Mallatro.remove_status{card=card,key='st_mall_burnt'}
			return true end})
		end
		if context.discard and card == context.other_card then
			G.E_MANAGER:add_event(Event{func=function()
				local sophie = SMODS.find_card('res_mall_sophie')[1]
				sophie.ability.extra.timer = sophie.ability.extra.timer - status.config.penalty
				Mallatro.remove_status{card=card,key='st_mall_burnt'}
				play_sound('mall_burn_hurt')
			return true end})
		end
	end
}]]

local burn_shader = love.graphics.newShader(SMODS.NFS.newFileData(SMODS.current_mod.path ..
	"assets/shaders/burnt.fs"):getString())
SMODS.SpriteStep {
	key = "burnt",
	func = function(self, image, quad, sprite)
		local s = burn_shader--love.keyboard.isDown("lshift") and burn_shader_old or burn_shader
		love.graphics.setShader(s)
		
		local card = sprite.parent or sprite.role.major

		local w,h = quad:getTextureDimensions()
		local sw,sh = quad:getViewport()

		s:send("offset", {w,h,sw,sh})
		s:send("seed", (card.unique_val*100000)%1)
		s:send("amp", 1.5+math.sin(G.TIMERS.REAL)*.1)
		s:send("size", {sprite.scale.x,sprite.scale.y})

		--print(sprite.scale)

		love.graphics.draw(image,quad,0,0)
	end,
	should_apply = function(self, sprite)
		local card = sprite.parent or sprite.role.major
		--return card and card.ability and card.ability.mall_statuses and card.ability.mall_statuses.st_mall_burnt
		return card and card.edition and card.edition.key=='e_mall_burnt'
	end
}

-- reminder for future self:
--		- sophie is basically the addict
--		- burns give X2 mult for this hand only but X0.5 if held in hand and -5s when discarded
--		- 60s timer that doubles in speed when using her ability
--		- plays a random high card if you run out of time
--		- ability fully recharges at start of hand
--		- X2 base blind size >:3