-- Sounds
for _, v in ipairs({
	"charge_small",
	"charge_full",
	"charge_down",
	"charge_max",
	"charge_up",
	"fizz",
	"burn_hurt",
}) do
	SMODS.Sound{key=v, path=v..".ogg"}
end

-- Card-Sized Atlases
for _, v in ipairs({
	"residents",
	"jokers",
	"consumables",
}) do
	SMODS.Atlas{key=v, path=v..".png", px=71, py=95}
end