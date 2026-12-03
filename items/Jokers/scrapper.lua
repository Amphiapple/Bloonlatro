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
        extra = { mult = 6, max = 2, current = 2 } --Variables: max = maximum number of uses, current = current number of uses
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
        extra = { mult = 12, max = 2, current = 2 } --Variables: max = maximum number of uses, current = current number of uses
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

SMODS.Joker { --Wider Maw
    key = 'wider_maw',
    name = 'Wider Maw',
	atlas = 'Joker',
	pos = { x = 6, y = 26 },
    rarity = 1,
	cost = 5,
    blueprint_compat = false,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 0, tier = 0 },
        extra = { number = 2, max = 2, current = 2 } --Variables: max = maximum number of uses, current = current number of uses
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

SMODS.Joker { --Long Range Suck
    key = 'long_range_suck',
    name = 'Long Range Suck',
	atlas = 'Joker',
	pos = { x = 11, y = 26 },
    rarity = 1,
	cost = 5,
    blueprint_compat = true,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 0, tier = 0 },
        extra = { retrigger = 1, max = 2, current = 2 } --Variables: max = maximum number of uses, current = current number of uses
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.retrigger, card.ability.extra.max, card.ability.extra.current } }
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
	pos = { x = 11, y = 26 },
    rarity = 1,
	cost = 6,
    blueprint_compat = true,
    config = {
        tower_info = { base = "Bloonscrapper", category = "support", path = 0, tier = 0 },
        extra = { retrigger = 1, max = 3, current = 3 } --Variables: max = maximum number of uses, current = current number of uses
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.retrigger, card.ability.extra.max, card.ability.extra.current } }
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
