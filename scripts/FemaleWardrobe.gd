extends RefCounted

const ITEMS = {
    "gear_darkcloak_back": {"gender": "female", "set": "darkcloak", "slot": "back", "mesh": "Back_DarkCloak", "name": "ผ้าคลุมทมิฬ", "price": 0},
    "gear_darkrune_headwear": {"gender": "female", "set": "darkrune", "slot": "headwear", "mesh": "F_DarkRune_Head", "name": "เครื่องประดับเกราะทมิฬ", "price": 0},
    "gear_darkrune_top": {"gender": "female", "set": "darkrune", "slot": "top", "mesh": "F_DarkRune_Shirt", "name": "เสื้อเกราะทมิฬ", "price": 0},
    "gear_darkrune_gloves": {"gender": "female", "set": "darkrune", "slot": "gloves", "mesh": "F_DarkRune_Gloves", "name": "ถุงมือเกราะทมิฬ", "price": 0},
    "gear_darkrune_bottom": {"gender": "female", "set": "darkrune", "slot": "bottom", "mesh": "F_DarkRune_Pants", "name": "กางเกง/กระโปรงเกราะทมิฬ", "price": 0},
    "gear_darkrune_shoes": {"gender": "female", "set": "darkrune", "slot": "shoes", "mesh": "F_DarkRune_Boots", "name": "รองเท้าเกราะทมิฬ", "price": 0},
    "gear_villager_top": {"gender": "female", "set": "villager", "slot": "top", "mesh": "F_Villager_Shirt", "name": "เสื้อชาวบ้าน", "price": 0},
    "gear_villager_bottom": {"gender": "female", "set": "villager", "slot": "bottom", "mesh": "Villager_Pants", "name": "กางเกง/กระโปรงชาวบ้าน", "price": 0},
    "gear_villager_shoes": {"gender": "female", "set": "villager", "slot": "shoes", "mesh": "F_Villager_Boots", "name": "รองเท้าชาวบ้าน", "price": 0},
    "female_orange_headwear": {"gender": "female", "set": "orange", "slot": "headwear", "mesh": "Female_Orange_Mic", "name": "Orange Mic", "price": 0},
    "female_orange_top": {"gender": "female", "set": "orange", "slot": "top", "mesh": "Female_Orange_Shirt", "name": "Orange Shirt", "price": 0},
    "female_orange_gloves": {"gender": "female", "set": "orange", "slot": "gloves", "mesh": "Female_Orange_Gloves", "name": "Orange Gloves", "price": 0},
    "female_orange_bottom": {"gender": "female", "set": "orange", "slot": "bottom", "mesh": "Female_Orange_Skirt", "name": "Orange Skirt", "price": 0},
    "female_orange_shoes": {"gender": "female", "set": "orange", "slot": "shoes", "mesh": "Female_Orange_Boots", "name": "Orange Boots", "price": 0},
    "female_kungfu_headwear": {"gender": "female", "set": "kungfu", "slot": "headwear", "mesh": "Female_KungFu_Head", "name": "KungFu Mask", "price": 0},
    "female_kungfu_top": {"gender": "female", "set": "kungfu", "slot": "top", "mesh": "Female_KungFu_Shirt", "name": "KungFu Shirt", "price": 0},
    "female_kungfu_gloves": {"gender": "female", "set": "kungfu", "slot": "gloves", "mesh": "Female_KungFu_Gloves", "name": "KungFu Gloves", "price": 0},
    "female_kungfu_bottom": {"gender": "female", "set": "kungfu", "slot": "bottom", "mesh": "Female_KungFu_Skirt", "name": "KungFu Skirt", "price": 0},
    "female_kungfu_shoes": {"gender": "female", "set": "kungfu", "slot": "shoes", "mesh": "Female_KungFu_Boots", "name": "KungFu Boots", "price": 0},
    "female_black_red_shoes": {
        "gender": "female",
        "set": "black_red",
        "slot": "shoes",
        "mesh": "Black_Red_shoes",
        "name": "BlackRed Boots",
        "price": 155
    },
    "female_black_red_gloves": {
        "gender": "female",
        "set": "black_red",
        "slot": "gloves",
        "mesh": "Black_Red_gloves",
        "name": "BlackRed Gloves",
        "price": 145
    },
    "female_black_red_headwear": {
        "gender": "female",
        "set": "black_red",
        "slot": "headwear",
        "mesh": "Black_Red_headwear",
        "name": "BlackRed Mask",
        "price": 145
    },
    "female_black_red_bottom": {
        "gender": "female",
        "set": "black_red",
        "slot": "bottom",
        "mesh": "Black_Red_bottom",
        "name": "BlackRed Pants",
        "price": 160
    },
    "female_black_red_top": {
        "gender": "female",
        "set": "black_red",
        "slot": "top",
        "mesh": "Black_Red_top",
        "name": "BlackRed Shirt",
        "price": 170
    },
    "female_pink_shoes": {
        "gender": "female",
        "set": "pink",
        "slot": "shoes",
        "mesh": "Pink_shoes",
        "name": "Pink Boots",
        "price": 185
    },
    "female_pink_headwear": {
        "gender": "female",
        "set": "pink",
        "slot": "headwear",
        "mesh": "Pink_headwear",
        "name": "Pink Glasses",
        "price": 175
    },
    "female_pink_gloves": {
        "gender": "female",
        "set": "pink",
        "slot": "gloves",
        "mesh": "Pink_gloves",
        "name": "Pink Gloves",
        "price": 175
    },
    "female_pink_top": {
        "gender": "female",
        "set": "pink",
        "slot": "top",
        "mesh": "Pink_top",
        "name": "Pink Shirt",
        "price": 200
    },
    "female_pink_bottom": {
        "gender": "female",
        "set": "pink",
        "slot": "bottom",
        "mesh": "Pink_bottom",
        "name": "Pink Skirt",
        "price": 190
    }
}
