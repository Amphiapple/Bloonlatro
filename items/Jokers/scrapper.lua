SMODS.Joker { --Bloonscrapper
    key = 'bloonscrapper',
    name = 'Bloonscrapper',
	atlas = 'Joker',
	pos = { x = 0, y = 26 },
    rarity = 1,
	cost = 5,
    blueprint_compat = false,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 0, tier = 0 },
        extra = { max = 2, current = 2 } --Variables: max = maximum number of uses, current = current number of uses
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.max, card.ability.extra.current } }
    end,
    calculate = function(self, card, context)
        if context.before and not context.blueprint and card.ability.extra.current > 0 then
            context.scoring_hand[1].return_to_hand = true
            card.ability.extra.current = card.ability.extra.current - 1
        elseif context.end_of_round then
            card.ability.extra.current = card.ability.extra.max
        end
    end
}

SMODS.Joker { --Suckier
    key = 'suckier',
    name = 'Suckier',
	atlas = 'Joker',
	pos = { x = 1, y = 26 },
    rarity = 1,
	cost = 5,
    blueprint_compat = true,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 1, tier = 1 },
        extra = { mult = 6, max = 2, current = 2 } --Variables: mult = +mult, max = maximum number of uses, current = current number of uses
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult, card.ability.extra.max, card.ability.extra.current } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card == context.scoring_hand[1] and card.ability.extra.current > 0 then
            context.other_card.return_to_hand = true
            card.ability.extra.current = card.ability.extra.current - 1
            return {
                mult = card.ability.extra.mult,
            }
        elseif context.end_of_round then
            card.ability.extra.current = card.ability.extra.max
        end
    end
}

SMODS.Joker { --Heavy Duty Suction
    key = 'heavy_duty_suction',
    name = 'Heavy Duty Suction',
	atlas = 'Joker',
	pos = { x = 2, y = 26 },
    rarity = 1,
	cost = 5,
    blueprint_compat = true,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 1, tier = 2 },
        extra = { mult = 12, max = 2, current = 2 } --Variables: mult = +mult, max = maximum number of uses, current = current number of uses
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult, card.ability.extra.max, card.ability.extra.current } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card == context.scoring_hand[1] and card.ability.extra.current > 0 then
            context.other_card.return_to_hand = true
            card.ability.extra.current = card.ability.extra.current - 1
            return {
                mult = card.ability.extra.mult,
            }
        elseif context.end_of_round then
            card.ability.extra.current = card.ability.extra.max
        end
    end
}

SMODS.Joker { --Xenofitted Bloonchipper
    key = 'xenofitted_bloonchipper',
    name = 'Xenofitted Bloonchipper',
	atlas = 'Joker',
	pos = { x = 3, y = 26 },
    rarity = 2,
	cost = 6,
    blueprint_compat = true,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 1, tier = 2 },
        extra = { Xmult = 2, max = 3, current = 3 } --Variables: Xmult = Xmult, max = maximum number of uses, current = current number of uses
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.Xmult, card.ability.extra.max, card.ability.extra.current } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and context.other_card == context.scoring_hand[1] and card.ability.extra.current > 0 then
            context.other_card.return_to_hand = true
            card.ability.extra.current = card.ability.extra.current - 1
            return {
                Xmult = card.ability.extra.Xmult,
            }
        elseif context.end_of_round then
            card.ability.extra.current = card.ability.extra.max
        end
    end
}

SMODS.Joker { --Super Warp Funnel
    key = 'super_warp_funnel',
    name = 'Super Warp Funnel',
	atlas = 'Joker',
	pos = { x = 4, y = 26 },
    rarity = 2,
	cost = 7,
    blueprint_compat = false,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 1, tier = 2 },
        extra = { max = 3, current = 3 } --Variables: max = maximum number of uses, current = current number of uses
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.max, card.ability.extra.current } }
    end,
    calculate = function(self, card, context)
        if context.before and not context.blueprint and card.ability.extra.current > 0 then
            for k, v in ipairs(context.scoring_hand) do
                v.return_to_hand = true
            end
            card.ability.extra.current = card.ability.extra.current - 1
        elseif context.end_of_round then
            card.ability.extra.current = card.ability.extra.max
        end
    end
}

SMODS.Joker { --Omni-Scrapper
    key = 'omni_scrapper',
    name = 'Omni-Scrapper',
	atlas = 'Joker',
	pos = { x = 5, y = 26 },
    rarity = 3,
	cost = 8,
    blueprint_compat = false,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 1, tier = 2 },
        extra = { max = 4, current = 4 } --Variables: max = maximum number of uses, current = current number of uses
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.max, card.ability.extra.current } }
    end,
    calculate = function(self, card, context)
        if context.before and not context.blueprint and card.ability.extra.current > 0 then
            for k, v in ipairs(context.scoring_hand) do
                v.return_to_hand = true
            end
            G.hand:change_size(#context.scoring_hand)
            G.GAME.round_resets.temp_handsize = (G.GAME.round_resets.temp_handsize or 0) + #context.scoring_hand
            card.ability.extra.current = card.ability.extra.current - 1
        elseif context.end_of_round then
            card.ability.extra.current = card.ability.extra.max
        end
    end
}

SMODS.Joker { --Wider Maw
    key = 'wider_maw',
    name = 'Wider Maw',
	atlas = 'Joker',
	pos = { x = 6, y = 26 },
    rarity = 1,
	cost = 5,
    blueprint_compat = false,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 2, tier = 1 },
        extra = { number = 2, max = 2, current = 2 } --Variables: number = number of cards to return, max = maximum number of uses, current = current number of uses
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.number, card.ability.extra.max, card.ability.extra.current } }
    end,
    calculate = function(self, card, context)
        if context.before and not context.blueprint and card.ability.extra.current > 0 then
            for i = 1, card.ability.extra.number do
                if context.scoring_hand[i] then
                    context.scoring_hand[i].return_to_hand = true
                end
            end
            card.ability.extra.current = card.ability.extra.current - 1
        elseif context.end_of_round then
            card.ability.extra.current = card.ability.extra.max
        end
    end
}

SMODS.Joker { --Metal Muncher
    key = 'metal_muncher',
    name = 'Metal Muncher',
	atlas = 'Joker',
	pos = { x = 7, y = 26 },
    rarity = 1,
	cost = 5,
    blueprint_compat = false,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 2, tier = 2 },
        extra = { max = 1, current = 1 } --Variables: number = number of cards to destroy, max = maximum number of uses, current = current number of uses
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.max, card.ability.extra.current } }
    end,
    calculate = function(self, card, context)
         if context.destroying_card and context.cardarea == G.play and context.other_card == context.scoring_hand[1] and card.ability.extra.current > 0 then
            card.ability.extra.current = card.ability.extra.current - 1
            return {remove = true}
        elseif context.end_of_round then
            card.ability.extra.current = card.ability.extra.max
        end
    end
}

SMODS.Joker { --Scrap Chomper
    key = 'scrap_chomper',
    name = 'Scrap Chomper',
	atlas = 'Joker',
	pos = { x = 8, y = 26 },
    rarity = 2,
	cost = 6,
    blueprint_compat = false,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 2, tier = 3 },
        extra = { money = 5, scrap = 0 } --Variables: money = end of round dollars for each scrap
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.money, card.ability.extra.scrap } }
    end,
    calculate = function(self, card, context)
        if context.before and not context.blueprint then
            local enhanced = {}
            for k, v in ipairs(context.scoring_hand) do
                if v.config.center ~= G.P_CENTERS.c_base and not v.debuff and not v.vampired then 
                    enhanced[#enhanced+1] = v
                    v.vampired = true
                    v:set_ability(G.P_CENTERS.c_base, nil, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            v:juice_up()
                            v.vampired = nil
                            return true
                        end
                    }))
                end
            end
            card.ability.extra.scrap = card.ability.extra.scrap + #enhanced
        end
    end,
    calc_dollar_bonus = function(self, card)
        if card.ability.extra.scrap > 0 then
            local temp_money = card.ability.extra.money * card.ability.extra.scrap
            card.ability.extra.scrap = 0
            return temp_money
        end
    end
}

SMODS.Joker { --Scrap Belcher
    key = 'scrap_belcher',
    name = 'Scrap Belcher',
	atlas = 'Joker',
	pos = { x = 9, y = 26 },
    rarity = 2,
	cost = 7,
    blueprint_compat = true,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 2, tier = 4 },
        extra = { Xmult = 1, scrap = 0 } --Variables: Xmult = Xmult for each scrap
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.Xmult, card.ability.extra.scrap } }
    end,
    calculate = function(self, card, context)
        if context.before then
            local enhanced = {}
            for k, v in ipairs(context.scoring_hand) do
                if v.config.center ~= G.P_CENTERS.c_base and not v.debuff and not v.vampired then 
                    enhanced[#enhanced+1] = v
                    v.vampired = true
                    v:set_ability(G.P_CENTERS.c_base, nil, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            v:juice_up()
                            v.vampired = nil
                            return true
                        end
                    }))
                end
            end
            card.ability.extra.scrap = card.ability.extra.scrap + #enhanced
        elseif context.joker_main and G.GAME.current_round.hands_left == 0 then
            return {
                Xmult = 1 + card.ability.extra.Xmult * card.ability.extra.scrap,
            }
        elseif context.end_of_round then
            card.ability.extra.scrap = 0
        end
    end,
}

SMODS.Joker { --Molten Maw
    key = 'molten_maw',
    name = 'Molten Maw',
	atlas = 'Joker',
	pos = { x = 10, y = 26 },
    rarity = 3,
	cost = 9,
    blueprint_compat = true,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 2, tier = 5 },
        extra = { Xmult = 0.5, scrap = 0 } --Variables: Xmult = Xmult for each scrap
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.Xmult, card.ability.extra.scrap } }
    end,
    calculate = function(self, card, context)
        if context.before then
            local enhanced = {}
            for k, v in ipairs(context.scoring_hand) do
                if v.config.center ~= G.P_CENTERS.c_base and not v.debuff and not v.vampired then 
                    enhanced[#enhanced+1] = v
                    v.vampired = true
                    v:set_ability(G.P_CENTERS.c_base, nil, true)
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            v:juice_up()
                            v.vampired = nil
                            return true
                        end
                    }))
                end
            end
            card.ability.extra.scrap = card.ability.extra.scrap + #enhanced
        elseif context.joker_main then
            if G.GAME.blind and G.GAME.blind.boss and not G.GAME.blind.disabled then
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('ph_boss_disabled')})
                G.GAME.blind:disable_blind_modifiers()
                G.GAME.blind:disable()
            end
            return {
                Xmult = 1 + card.ability.extra.Xmult * card.ability.extra.scrap,
            }
        elseif context.end_of_round then
            card.ability.extra.scrap = 0
        end
    end,
}

SMODS.Joker { --Long Range Suck
    key = 'long_range_suck',
    name = 'Long Range Suck',
	atlas = 'Joker',
	pos = { x = 11, y = 26 },
    rarity = 1,
	cost = 5,
    blueprint_compat = true,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 3, tier = 1 },
        extra = { retrigger = 1, max = 2, current = 2 } --Variables: retrigger = retrigger amount, max = maximum number of uses, current = current number of uses
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.max, card.ability.extra.current } }
    end,
    calculate = function(self, card, context)
        if context.before and not context.blueprint and card.ability.extra.current > 0 then
            context.scoring_hand[1].return_to_hand = true
            card.ability.extra.current = card.ability.extra.current - 1
        elseif context.repetition and context.cardarea == G.play and context.other_card == context.scoring_hand[1] then
            return {
                message = localize('k_again_ex'),
                repetitions = card.ability.extra.retrigger,
            }
        elseif context.end_of_round then
            card.ability.extra.current = card.ability.extra.max
        end
    end
}

SMODS.Joker { --Larger Capacity
    key = 'larger_capacity',
    name = 'Larger Capacity',
	atlas = 'Joker',
	pos = { x = 12, y = 26 },
    rarity = 1,
	cost = 6,
    blueprint_compat = true,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 3, tier = 2 },
        extra = { retrigger = 1, max = 3, current = 3 } --Variables: retrigger = retrigger amount, max = maximum number of uses, current = current number of uses
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.max, card.ability.extra.current } }
    end,
    calculate = function(self, card, context)
        if context.before and not context.blueprint and card.ability.extra.current > 0 then
            context.scoring_hand[1].return_to_hand = true
            card.ability.extra.current = card.ability.extra.current - 1
        elseif context.repetition and context.cardarea == G.play and context.other_card == context.scoring_hand[1] then
            return {
                message = localize('k_again_ex'),
                repetitions = card.ability.extra.retrigger,
            }
        elseif context.end_of_round then
            card.ability.extra.current = card.ability.extra.max
        end
    end
}

SMODS.Joker { --All-Terrain Vac
    key = 'all_terrain_vac',
    name = 'All-Terrain Vac',
	atlas = 'Joker',
	pos = { x = 13, y = 26 },
    rarity = 2,
	cost = 6,
    blueprint_compat = true,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 3, tier = 3 },
        extra = { num = 1, denom = 2, retrigger = 1 } --Variables: num/denom = probability fraction, retrigger = number of times to retrigger
    },

    loc_vars = function(self, info_queue, card)
        local n, d = SMODS.get_probability_vars(card, card.ability.extra.num, card.ability.extra.denom, 'all_terrain_vac')
        return { vars = { n, d } }
    end,

    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play and SMODS.pseudorandom_probability(card, 'all_terrain_vac', card.ability.extra.num, card.ability.extra.denom, 'all_terrain_vac') then
            context.other_card.return_to_hand = true
            return {
                message = localize('k_again_ex'),
                repetitions = card.ability.extra.retrigger,
            }
        end
    end
}

SMODS.Joker { --Red-Activated Grind Engine
    key = 'red_activated_grind_engine',
    name = 'Red-Activated Grind Engine',
	atlas = 'Joker',
	pos = { x = 14, y = 26 },
    rarity = 2,
	cost = 6,
    blueprint_compat = true,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 3, tier = 4 },
        extra = { retrigger = 1 } --Variables: retrigger = number of times to retrigger
    },

    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play and context.other_card:is_suit('Hearts') then
            context.other_card.return_to_hand = true
            return {
                message = localize('k_again_ex'),
                repetitions = card.ability.extra.retrigger,
            }
        end
    end
}

SMODS.Joker { --Roving Instrument of Termination
    key = 'roving_instrument_of_termination',
    name = 'Roving Instrument of Termination',
	atlas = 'Joker',
	pos = { x = 15, y = 26 },
    rarity = 3,
	cost = 9,
    blueprint_compat = true,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 3, tier = 5 },
        extra = { Xmult = 1.2, retrigger = 1 } --Variables: Xmult = Xmult
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.Xmult } }
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.hand and context.other_card:is_suit('Hearts') and not context.end_of_round then
            return {
                Xmult = card.ability.extra.Xmult,
            }
        elseif context.retrigger and context.cardarea == G.play and context.other_card:is_suit('Hearts') then
            return {
                message = localize('k_again_ex'),
                repetitions = card.ability.extra.retrigger,
            }
        end
    end
}
