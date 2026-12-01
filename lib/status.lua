--[[
	burns will become a status eventually, once more statuses are added (likely in a dedicated "status update")
	but until then this file will be shelved and burns will be an edition
	-elle
]]

-- this needs far more polish to be a full mechanic
-- ...also i don't see a reason in having it if there's only 1 status

Mallatro.Status = SMODS.Center:extend{
	unlocked = true,
	discovered = true,
	atlas = "centers",
	pos = { x = 1, y = 0 },
	config = {},
	blueprint_compat = true,
	set = "mall_Status",
	attributes = {},
	class_prefix = "st",
	required_params = { "key" },
	pre_inject_class = function(self)
		G.P_CENTER_POOLS[self.set] = {}
	end,
	set_card_type_badge = function(self, card, badges)
		--[[badges[#badges + 1] = create_badge(localize('mall_res_set_'..self.res_set),
			Mallatro.resident_sets[self.res_set].colour, G.C.WHITE,.8)]]
	end,
	inject = function(self)
		-- call the parent function to ensure all pools are set
		SMODS.Center.inject(self)
		G.ARGS.LOC_COLOURS[self.key] = self.colour
	end,
	colour = HEX("fcab66"),
	create_fake_card = function(self)
		return { fake_card = true, ability = {mall_statuses = {[self.key] = {key = self.key, config = self.config}}}}
	end
}

function Mallatro.custom_collection_tabs.status()
	local tally = 0
	for _, v in pairs(G.P_CENTER_POOLS.mall_Status) do
		tally = tally + (v.discovered and 1 or 0)
	end
	return UIBox_button{
		button = "mall_your_collection_statuses",
		label = {localize("b_mall_statuses")},
		count = {tally = tally, of = #G.P_CENTER_POOLS.mall_Status},
		minw = 5,
		id = "mall_your_collection_statuses"
	}
end

function Mallatro.create_UIBox_your_collection_statuses()
	return SMODS.card_collection_UIBox(G.P_CENTER_POOLS.mall_Status, {4,4}, {
		snap_back = true,
		h_mod = 1.03,
		hide_single_page = true,
		collapse_single_page = true,
		modify_card = function(card, center)
			Mallatro.add_status{card = card, key = center.key, silent = true, no_juice = true}
		end,
	})
end

function Mallatro.add_status(args)
	local card = args.card
	card.ability.mall_statuses = card.ability.mall_statuses or {}
	local center = G.P_CENTERS[args.key]
	discover_card(center)
	local status_table = card.ability.mall_statuses[args.key] or {key = args.key,amt = 0}
	status_table.amt = status_table.amt + 1
	if center.sound and not args.silent then play_sound(center.sound) end
	if not args.no_juice then card:juice_up() end
	card.ability.mall_statuses[args.key] = status_table
end

function Mallatro.remove_status(args)
	local card = args.card
	card.ability.mall_statuses = card.ability.mall_statuses or {}
	local status_table = card.ability.mall_statuses[args.key] or {key = args.key,amt = 0}
	status_table.amt = status_table.amt - 1
	if not args.no_juice then card:juice_up() end
	card.ability.mall_statuses[args.key] = status_table.amt > 0 and status_table or nil
end

function G.FUNCS.mall_your_collection_statuses(e)
	G.SETTINGS.paused = true
	G.FUNCS.overlay_menu{
		definition = Mallatro.create_UIBox_your_collection_statuses(),
	}
end