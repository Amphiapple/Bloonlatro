JokerDisplay.Definitions["j_bloons_bloonscrapper"] = { --Bloonscrapper
    reminder_text = {
        { text = "(" },
        { ref_table = "card.ability.extra", ref_value = "current" },
        { text = "/" },
        { ref_table = "card.ability.extra", ref_value = "max" },
        { text = ")" },
    },
}

JokerDisplay.Definitions["j_bloons_suckier"] = { --Suckier
    text = {
        { text = "+", colour = G.C.MULT },
        { ref_table = "card.joker_display_values", ref_value = "mult", colour = G.C.MULT },
    },
    reminder_text = {
        { text = "(" },
        { ref_table = "card.ability.extra", ref_value = "current" },
        { text = "/" },
        { ref_table = "card.ability.extra", ref_value = "max" },
        { text = ")" },
    },
    calc_function = function(card)
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        local first_card

        if text ~= 'Unknown' then
            first_card = JokerDisplay.calculate_leftmost_card(scoring_hand)
        end
        card.joker_display_values.mult = first_card and card.ability.extra.current > 0 and
            (card.ability.extra.mult * JokerDisplay.calculate_card_triggers(first_card, scoring_hand)) or 0
    end
}

JokerDisplay.Definitions["j_bloons_heavy_duty_suction"] = { --Heavy Duty Suction
    text = {
        { text = "+", colour = G.C.MULT },
        { ref_table = "card.joker_display_values", ref_value = "mult", colour = G.C.MULT },
    },
    reminder_text = {
        { text = "(" },
        { ref_table = "card.ability.extra", ref_value = "current" },
        { text = "/" },
        { ref_table = "card.ability.extra", ref_value = "max" },
        { text = ")" },
    },
    calc_function = function(card)
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        local first_card

        if text ~= 'Unknown' then
            first_card = JokerDisplay.calculate_leftmost_card(scoring_hand)
        end
        card.joker_display_values.mult = first_card and card.ability.extra.current > 0 and
            (card.ability.extra.mult * JokerDisplay.calculate_card_triggers(first_card, scoring_hand)) or 0
    end
}

JokerDisplay.Definitions["j_bloons_xenofitted_bloonchipper"] = { --Xenofitted Bloonchipper
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "Xmult" }
            }
        }
    },
    reminder_text = {
        { text = "(" },
        { ref_table = "card.ability.extra", ref_value = "current" },
        { text = "/" },
        { ref_table = "card.ability.extra", ref_value = "max" },
        { text = ")" },
    },
    calc_function = function(card)
        local text, _, scoring_hand = JokerDisplay.evaluate_hand()
        local first_card

        if text ~= 'Unknown' then
            first_card = JokerDisplay.calculate_leftmost_card(scoring_hand)
        end
        card.joker_display_values.Xmult = first_card and card.ability.extra.current > 0 and
            (card.ability.extra.Xmult ^ JokerDisplay.calculate_card_triggers(first_card, scoring_hand)) or 1
    end
}

JokerDisplay.Definitions["j_bloons_super_warp_funnel"] = { --Super Warp Funnel
    reminder_text = {
        { text = "(" },
        { ref_table = "card.ability.extra", ref_value = "current" },
        { text = "/" },
        { ref_table = "card.ability.extra", ref_value = "max" },
        { text = ")" },
    },
}

JokerDisplay.Definitions["j_bloons_omni_scrapper"] = { --Omni-Scrapper
    reminder_text = {
        { text = "(" },
        { ref_table = "card.ability.extra", ref_value = "current" },
        { text = "/" },
        { ref_table = "card.ability.extra", ref_value = "max" },
        { text = ")" },
    },
}

JokerDisplay.Definitions["j_bloons_wider_maw"] = { --Wider Maw
    reminder_text = {
        { text = "(" },
        { ref_table = "card.ability.extra", ref_value = "current" },
        { text = "/" },
        { ref_table = "card.ability.extra", ref_value = "max" },
        { text = ")" },
    },
}

JokerDisplay.Definitions["j_bloons_metal_muncher"] = { --Metal Muncher
    reminder_text = {
        { text = "(" },
        { ref_table = "card.ability.extra", ref_value = "current" },
        { text = "/" },
        { ref_table = "card.ability.extra", ref_value = "max" },
        { text = ")" },
    },
}

JokerDisplay.Definitions["j_bloons_scrap_chomper"] = { --Scrap Chomper
    text = {
        { text = "+$", colour = G.C.MONEY },
        { ref_table = "card.joker_display_values", ref_value = "money", colour = G.C.MONEY },
    },
    reminder_text = {
        { text = "(Round)" }
    },
    calc_function = function(card)
        card.joker_display_values.money = card.ability.extra.money * card.ability.extra.scrap
    end
}

JokerDisplay.Definitions["j_bloons_scrap_belcher"] = { --Scrap Belcher
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "Xmult" }
            }
        }
    },
    calc_function = function(card)
        local active = G.GAME and (G.GAME.current_round.hands_left == 1 and not next(G.play.cards) or G.GAME.current_round.hands_left == 0 and next(G.play.cards))
        card.joker_display_values.Xmult = active and 1 + card.ability.extra.Xmult * card.ability.extra.scrap or 1
    end
}

JokerDisplay.Definitions["j_bloons_molten_maw"] = { --Molten Maw
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "Xmult" }
            }
        }
    },
    calc_function = function(card)
        card.joker_display_values.Xmult = 1 + card.ability.extra.Xmult * card.ability.extra.scrap
    end
}

JokerDisplay.Definitions["j_bloons_long_range_suck"] = { --Long Range Suck
    reminder_text = {
        { text = "(" },
        { ref_table = "card.ability.extra", ref_value = "current" },
        { text = "/" },
        { ref_table = "card.ability.extra", ref_value = "max" },
        { text = ")" },
    },
    retrigger_function = function(playing_card, scoring_hand, held_in_hand, joker_card)
        if held_in_hand then return 0 end
        local first_card = scoring_hand and JokerDisplay.calculate_leftmost_card(scoring_hand)
        return first_card and playing_card == first_card and joker_card.ability.extra.current > 0 and
                joker_card.ability.extra.retrigger * JokerDisplay.calculate_joker_triggers(joker_card) or 0
    end
}

JokerDisplay.Definitions["j_bloons_larger_capacity"] = { --Larger Capacity
    reminder_text = {
        { text = "(" },
        { ref_table = "card.ability.extra", ref_value = "current" },
        { text = "/" },
        { ref_table = "card.ability.extra", ref_value = "max" },
        { text = ")" },
    },
    retrigger_function = function(playing_card, scoring_hand, held_in_hand, joker_card)
        if held_in_hand then return 0 end
        local first_card = scoring_hand and JokerDisplay.calculate_leftmost_card(scoring_hand)
        return first_card and playing_card == first_card and joker_card.ability.extra.current > 0 and
                joker_card.ability.extra.retrigger * JokerDisplay.calculate_joker_triggers(joker_card) or 0
    end
}

JokerDisplay.Definitions["j_bloons_all_terrain_vac"] = { --All-Terrain Vac
    extra = {
        {
            { text = "(", colour = G.C.GREEN, scale = 0.3 },
            { ref_table = "card.joker_display_values", ref_value = "odds", colour = G.C.GREEN, scale = 0.3 },
            { text = ")", colour = G.C.GREEN, scale = 0.3 },
        }
    },
    calc_function = function(card)
        local n, d = SMODS.get_probability_vars(card, card.ability.extra.num, card.ability.extra.denom, 'all_terrain_vac')
        card.joker_display_values.odds = localize { type = 'variable', key = "jdis_odds", vars = { n, d } }
    end
}

JokerDisplay.Definitions["j_bloons_red_activated_grind_engine"] = { --Red-Activated Grind Engine
    reminder_text = {
        { text = "(" },
        { text = "Hearts", colour = lighten(G.C.SUITS["Hearts"], 0.35) },
        { text = ")" },
    },
    retrigger_function = function(playing_card, scoring_hand, held_in_hand, joker_card)
        if held_in_hand then return 0 end
        return SMODS.in_scoring(playing_card, scoring_hand) and
                playing_card:is_suit('Hearts', true) and
                joker_card.ability.extra.retrigger * JokerDisplay.calculate_joker_triggers(joker_card) or 0
    end
}

JokerDisplay.Definitions["j_bloons_roving_instrument_of_termination"] = { --Robing Instrument of Termination
    text = {
        {
            border_nodes = {
                { text = "X" },
                { ref_table = "card.joker_display_values", ref_value = "Xmult" }
            }
        }
    },
    reminder_text = {
        { text = "(" },
        { text = "Hearts", colour = lighten(G.C.SUITS["Hearts"], 0.35) },
        { text = ")" },
    },
    retrigger_function = function(playing_card, scoring_hand, held_in_hand, joker_card)
        return held_in_hand and playing_card:is_suit('Hearts', true) and
                joker_card.ability.extra.retrigger * JokerDisplay.calculate_joker_triggers(joker_card) or 0
    end,
    calc_function = function(card)
        local playing_hand = next(G.play.cards)
        local count = 0
        for _, playing_card in ipairs(G.hand.cards) do
            if playing_hand or not playing_card.highlighted then
                if playing_card.facing and not (playing_card.facing == 'back') and not playing_card.debuff and playing_card:is_suit('Hearts', nil, true) then
                    count = count + JokerDisplay.calculate_card_triggers(playing_card, nil, true)
                end
            end
        end
        card.joker_display_values.Xmult = card.ability.extra.Xmult ^ count
    end
}
