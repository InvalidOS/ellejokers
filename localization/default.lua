-- Text Prefix Shortcuts
local caption = '{C:elle,s:0.7,E:1}'

return {
	descriptions = {
		mall_Resident = {
			-- Bio stuff :)
			undiscovered = {
				name="Not Discovered",
				res_bio = {
					"Purchase or obtain this resident",
					"in an unseeded run to learn more",
				}
			},
			undiscovered_plural = {
				name="Not Discovered",
				res_bio = {
					"Purchase or obtain these residents",
					"in an unseeded run to learn more",
				}
			},

			shame = {
				name = "{C:red}Lazy ass.",
				res_bio = {
					"Pls add a bio.",
					" ",
					"Poke Elle with a pointy stick if",
					"this appears in a release build"
				}
			},
			
			res_mall_chloe = {
				name = 'Chloe',
				text = {
					"No effect. The standard",
					"{C:attention}Balatro{} experience.",
				},
				res_bio = {
					"A completely average {C:mall_Resident}Resident{}.",
					"Didn't have the best home life",
					"and ran away after having a",
					"falling out with her {C:green}sister{}...",
					" ",
					"When she discovered {C:res_set_canon}The Mall",
					"it didn't take long for her to",
					"make up her mind."
				}
			},
			res_mall_furry = {
				name = "Furry",
				text = {
					"Destroy a {C:attention}random{} held",
					"card before scoring",
					"and gain {X:mult,C:white}X#1#{} Mult",
					"{C:inactive}(Currently {X:mult,C:white}X#3#{C:inactive} Mult)",
					"{s:.75}Scores after everything else"
				},
				res_bio = {
					"A birthday gift gone wrong.",
					"Months of prototyping to",
					"create a tail for {C:res_mall_chloe}Chloe{}...",
					" ",
					"...It just turned out a little",
					"more {C:red}sentient{} than intended."
				}
			},
			res_mall_cheshire = {
				name = "Cheshire",
				text = {
					"Spend {C:green}charges{} to {C:red}destroy",
					"selected cards and",
					"draw from your {C:attention}Deck",
					"{C:red}#1#{} discard"
				},
				res_bio = {
					"After being forced out of",
					"{C:res_mall_chloe}Chloe{}'s body and destroying",
					"the mind of her {C:res_mall_sarah}creator{},",
					"{C:res_mall_chloe}Chloe{}'s tail eventually made",
					"a return, with her own full",
					"body and the freedom to",
					"be unapologetically herself."
				}
			},
			res_mall_sophie = {
				name = 'Sophie',
				text = {
					"There is a {C:attention}#1#{} second",
					"{C:red}time limit{} while you",
					"select your {C:attention}Hand{},",
					"{C:attention}Use{} to apply {C:red}Burnt",
					"to a random held card",
					"but {C:red}speed up{} the {attention}timer",
					"{C:red}X#2#{} base Blind size"
				}
			},
			res_mall_p41 = {
				name = 'Prototype #1#41',
				text = {
					"Copy abilities of {C:attention}#2#{} random",
					"{C:attention}copyable{} Jokers, changes",
					"when {C:attention}Blind{} is selected",
					"{C:red}#3#{} Joker slots"
				},
				res_bio = {
					"The experiments to create",
					"{C:res_mall_chloe}Chloe{}'s tail were repurposed",
					"from experiments aiming to",
					"create artificial {C:mall_Resident}Residents{}.",
					" ",
					"This {C:res_mall_p41}Prototype{} marks the",
					"point when the experiments",
					"pivoted towards making a tail."
				}
			},
			res_mall_feri = {
				name = 'Feri',
				text = {
					--Heart Cards can be consumed by this card to increase the amount of +mult permanently added to scored hearts cards, needed amount of hearts to increase Mult given increases each time it increases
				},
				res_bio = {
					"This energetic {C:res_mall_feri}Pop Star{} is all",
					"over {C:green}Plantoid{} society, and her",
					"songs are real earworms!",
					"Some have said that she can",
					"be rather moody at home,",
					"though when you have so",
					"much on your plate, a little",
					"tenseness should be expected."
				}
			},
		},
		Joker = {
			j_mall_charging_cable = {
				name = 'Charging Cable',
				text = {
					"{C:mall_Resident}Residents{} gain {C:attention}+#1#{} full",
					"bar of max {C:green}charge"
				}
			}
		},
		Edition = {
			e_mall_burnt = {
				name = "Burnt",
				text = {
					"{X:mult,C:white}X#1#{} Mult",
					"{X:mult,C:white}X#2#{} Mult when",
					"held or unscoring",
					"{C:red}#3#{} seconds on {C:attention}discard",
					"{C:inactive}(lasts only 1 hand)"
				}
			}
		},
		Tarot = {
			c_mall_charged = {
				name = 'The Charged',
				text = {
					"Fully {C:green}charge{} the",
					"held {C:mall_Resident}Resident"
				}
			}
		},
		Spectral = {
			c_mall_overcharged = {
				name = "Overcharged",
				text = {
					"{C:mall_Resident}Residents{} permanently",
					"gain {C:attention}#1#{} max {C:green}charge",
					"{C:red}#2#{} hand size"
				}
			}
		},
		Other = {
			undiscovered_mall_resident = {
				name="Not Discovered",
				text={
					"Purchase or obtain",
					"this resident in an",
					"unseeded run to",
					"learn more",
				}
			}
		},
	},
	misc = {
		dictionary = {
			k_mall_resident = "Resident",
			k_mall_visitor = "Visitor",
			b_mall_residents = "Residents",
			--b_mall_statuses = "Statuses",

			mall_res_set_all = "All Cards",
			mall_res_set_canon = "The Mall",
			mall_res_set_cameo = "Friends/Extras",

			mall_prototype_activate = "Yeah~!",

			run_select_mall_residents = "Select Resident",
			run_select_mall_residents_random = "Random Resident",
		}
	}
}

