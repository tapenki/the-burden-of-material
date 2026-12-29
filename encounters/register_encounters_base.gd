extends Node

func register() -> void:
	Registry.register_encounter("bandit", {
		enemies = [
			{
				title = "bandit",
				sprite = preload("res://encounters/1/bandit/bandit.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, false, false, false, false, false, false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, false, false, false, false, false, false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "shiv",
						position = Vector2(2, 3),
						rotation = 0,
					}, {
						type = "bandana",
						position = Vector2(3, 3),
						rotation = 0,
					}],
				#cash = 10
			}
		]
	}, [1])
	
	Registry.register_encounter("rester", {
		enemies = [
			{
				title = "rester",
				sprite = preload("res://encounters/1/rester/rester.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, false, false, false, false, false, false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, false, false, false, false, false, false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "pillow",
						position = Vector2(3, 3),
						rotation = 0,
					}],
			}
		]
	}, [1])
	
	Registry.register_encounter("flower", {
		enemies = [
			{
				title = "flower",
				sprite = preload("res://encounters/2/flower/flower.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, false, false, false, false, false, false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, false, false, false, false, false, false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "roots",
						position = Vector2(3, 5),
						rotation = 0,
					}, {
						type = "flower",
						position = Vector2(3, 3),
						rotation = 0,
					}]
			}
		]
	}, [2])
	
	Registry.register_encounter("scarecrow", {
		enemies = [
			{
				title = "scarecrow",
				sprite = preload("res://encounters/2/scarecrow/scarecrow.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, false, false, false, false, false, false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, false, false, false, false, false, false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "pitchfork",
						position = Vector2(2, 4),
						rotation = 1,
					},
					{
						type = "straw_hat",
						position = Vector2(3, 2),
						rotation = 0,
					},]
			}
		]
	}, [2])
	
	Registry.register_encounter("cow", {
		enemies = [
			{
				title = "cow",
				sprite = preload("res://encounters/2/cow/cow.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, false, false, false, false, false, false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, false, false, false, false, false, false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "cow_tools",
						position = Vector2(2, 2),
						rotation = 0,
					}, {
						type = "beef",
						position = Vector2(4, 4),
						rotation = 0,
					}]
			}
		]
	}, [2])
	
	Registry.register_encounter("bees", {
		enemies = [
			{
				title = "bees",
				sprite = preload("res://encounters/3/bees/bees.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, false, false, true , true , false, false, false],
					[false, false, true , true , true , true , false, false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, false, true , true , true , true , false, false],
					[false, false, false, true , true , false, false, false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "stinger",
						position = Vector2(2, 3),
						rotation = 0,
					}, {
						type = "beehive",
						position = Vector2(3, 4),
						rotation = 0,
					}, {
						type = "honeycomb",
						position = Vector2(3, 3),
						rotation = 0,
					}, {
						type = "flower",
						position = Vector2(3, 1),
						rotation = 0,
					}]
			}
		]
	}, [3])
	
	Registry.register_encounter("bear", {
		enemies = [
			{
				title = "bear",
				sprite = preload("res://encounters/3/bear/bear.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, false, false, false, false, false, false, false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, false, false, false, false, false, false, false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "pillow",
						position = Vector2(1, 3),
						rotation = 0,
					}, {
						type = "fish",
						position = Vector2(4, 4),
						rotation = 0,
					}, {
						type = "berries",
						position = Vector2(4, 3),
						rotation = 0,
					}, {
						type = "honeycomb",
						position = Vector2(5, 3),
						rotation = 0,
					}]
			}
		]
	}, [3])
	
	Registry.register_encounter("wise_mystical_tree", {
		enemies = [
			{
				title = "wise_mystical_tree",
				sprite = preload("res://encounters/4/wise_mystical_tree/wise_mystical_tree.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, false, false, true , true , false, false, false],
					[false, false, true , true , true , true , false, false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, false, true , true , true , true , false, false],
					[false, false, false, true , true , false, false, false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "wood",
						position = Vector2(2, 3),
						rotation = 1,
					}, {
						type = "wood",
						position = Vector2(5, 3),
						rotation = 3,
					}, {
						type = "smug_philosophy",
						position = Vector2(3, 3),
						rotation = 0,
					}, {
						type = "roots",
						position = Vector2(3, 5),
						rotation = 0,
					}]
			}
		]
	}, [4])
	
	Registry.register_encounter("woodsman", {
		enemies = [
			{
				title = "woodsman",
				sprite = preload("res://encounters/4/woodsman/woodsman.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, false, false, false, false, false, false, false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, false, false, false, false, false, false, false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "axe",
						position = Vector2(1, 3),
						rotation = 0,
					}, {
						type = "wood",
						position = Vector2(2, 5),
						rotation = 0,
					}, {
						type = "hunting_rifle",
						position = Vector2(3, 4),
						rotation = 0,
					}]
			}
		]
	}, [4])
	
	Registry.register_encounter("orangeface", {
		enemies = [
			{
				title = "orangeface",
				sprite = preload("res://encounters/4/orangeface/orangeface.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, false, false, true , true , false, false, false],
					[false, false, false, true , false, false, false, false],
					[false, false, true , true , true , true , false, false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, false, true , true , true , true , false, false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "berries",
						position = Vector2(2, 5),
						rotation = 0,
					}, {
						type = "berries",
						position = Vector2(3, 4),
						rotation = 0,
					}, {
						type = "berries",
						position = Vector2(4, 5),
						rotation = 0,
					}, {
						type = "berries",
						position = Vector2(5, 4),
						rotation = 0,
					}, {
						type = "shiv",
						position = Vector2(1, 4),
						rotation = 3,
					}, {
						type = "spinach",
						position = Vector2(5, 5),
						rotation = 0,
					}, {
						type = "spinach",
						position = Vector2(6, 5),
						rotation = 0,
					}]
			}
		]
	}, [4])
	
	Registry.register_encounter("snail", {
		enemies = [
			{
				title = "snail",
				sprite = preload("res://encounters/5/snail/snail.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, false, true , true , true , true , false, false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, false, true , true , true , true , false, false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "antenna",
						position = Vector2(1, 3),
						rotation = 0,
					}, {
						type = "snail_shell",
						position = Vector2(3, 3),
						rotation = 0,
					}, {
						type = "mushroom",
						position = Vector2(5, 4),
						rotation = 0,
					}, {
						type = "mushroom",
						position = Vector2(6, 4),
						rotation = 0,
					}, {
						type = "flower",
						position = Vector2(5, 2),
						rotation = 0,
					}, ]
			}
		]
	}, [5])
	
	Registry.register_encounter("worm", {
		enemies = [
			{
				title = "worm",
				sprite = preload("res://encounters/5/worm/worm.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, false, false, false, false, false, false, false],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[false, false, false, false, false, false, false, false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "spinach",
						position = Vector2(0, 2),
						rotation = 0,
					}, {
						type = "sippy_straw",
						position = Vector2(1, 2),
						rotation = 1,
					}, {
						type = "shovel",
						position = Vector2(0, 3),
						rotation = 3,
					}, {
						type = "shovel",
						position = Vector2(0, 4),
						rotation = 1,
					}, {
						type = "roots",
						position = Vector2(0, 5),
						rotation = 0,
					}, {
						type = "roots",
						position = Vector2(2, 5),
						rotation = 0,
					},{
						type = "regenerative_tissue",
						position = Vector2(5, 2),
						rotation = 0,
					},]
			}
		]
	}, [5])
	
	Registry.register_encounter("witch", {
		enemies = [
			{
				title = "witch",
				sprite = preload("res://encounters/6/witch/witch.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, false, true , true , true , true , false, false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, false, true , true , true , true , false, false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "cauldron",
						position = Vector2(3, 4),
						rotation = 0,
					}, {
						type = "mushroom",
						position = Vector2(3, 1),
						rotation = 1,
					}, {
						type = "mushroom",
						position = Vector2(3, 2),
						rotation = 3,
					}, {
						type = "mushroom",
						position = Vector2(3, 3),
						rotation = 1,
					}, {
						type = "evil_eye_charm",
						position = Vector2(2, 3),
						rotation = 0,
					}, {
						type = "pickled_eyeball",
						position = Vector2(5, 3),
						rotation = 0,
					}, {
						type = "enchanted_broom",
						position = Vector2(2, 6),
						rotation = 1,
					},]
			}
		]
	}, [6])
	
	Registry.register_encounter("skeleton", {
		enemies = [
			{
				title = "skeleton",
				sprite = preload("res://encounters/6/skeleton/skeleton.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true ,false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, false, true , false, false, true , false, false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "skull",
						position = Vector2(3, 1),
						rotation = 0,
					}, {
						type = "bones",
						position = Vector2(2, 3),
						rotation = 0,
					}, {
						type = "bones",
						position = Vector2(4, 3),
						rotation = 0,
					}, {
						type = "trumpet",
						position = Vector2(1, 1),
						rotation = 1,
					}, {
						type = "milk",
						position = Vector2(6, 1),
						rotation = 0,
					}, {
						type = "salt",
						position = Vector2(3, 5),
						rotation = 0,
					}, {
						type = "salt",
						position = Vector2(4, 5),
						rotation = 0,
					}, {
						type = "shiv",
						position = Vector2(2, 5),
						rotation = 0,
					}, {
						type = "shiv",
						position = Vector2(5, 5),
						rotation = 0,
					}]
			}
		]
	}, [6])
	
	Registry.register_encounter("cactus", {
		enemies = [
			{
				title = "cactus",
				sprite = preload("res://encounters/7/cactus/cactus.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, false, false, false, false, false, false, false],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[false, false, false, false, false, false, false, false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "cactus",
						position = Vector2(1, 3),
						rotation = 0,
					}, {
						type = "flower",
						position = Vector2(3, 3),
						rotation = 0,
					}, {
						type = "cactus",
						position = Vector2(5, 3),
						rotation = 0,
					}, {
						type = "roots",
						position = Vector2(1, 5),
						rotation = 0,
					}, {
						type = "roots",
						position = Vector2(3, 5),
						rotation = 0,
					}, {
						type = "roots",
						position = Vector2(5, 5),
						rotation = 0,
					},]
			}
		]
	}, [7])
	
	Registry.register_encounter("alien", {
		enemies = [
			{
				title = "alien",
				sprite = preload("res://encounters/7/alien/alien.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, false, true , true , true , true , false, false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, false, true , true , true , true , false, false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "alien_beacon",
						position = Vector2(3, 2),
						rotation = 0,
					},{
						type = "beef",
						position = Vector2(5, 2),
						rotation = 0,
					},{
						type = "milk",
						position = Vector2(1, 2),
						rotation = 0,
					},{
						type = "cheese",
						position = Vector2(2, 2),
						rotation = 1,
					},{
						type = "ray_gun",
						position = Vector2(1, 4),
						rotation = 0,
					},{
						type = "regenerative_tissue",
						position = Vector2(2, 4),
						rotation = 1,
					},{
						type = "regenerative_tissue",
						position = Vector2(4, 4),
						rotation = 1,
					},]
			}
		]
	}, [7])
	
	Registry.register_encounter("sun", {
		enemies = [
			{
				title = "sun",
				sprite = preload("res://encounters/8/sun/sun.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "magnifying_glass",
						position = Vector2(1, 2),
						rotation = 0,
					},{
						type = "magnifying_glass",
						position = Vector2(3, 2),
						rotation = 0,
					},{
						type = "sunglasses",
						position = Vector2(2, 1),
						rotation = 0,
					},{
						type = "spinach",
						position = Vector2(5, 2),
						rotation = 0,
					},{
						type = "spinach",
						position = Vector2(5, 3),
						rotation = 0,
					},{
						type = "plasma_core",
						position = Vector2(4, 4),
						rotation = 0,
					},{
						type = "globe",
						position = Vector2(1, 5),
						rotation = 0,
					},]
			}
		]
	}, [8])
	
	Registry.register_encounter("slot_machine", {
		enemies = [
			{
				title = "slot_machine",
				sprite = preload("res://encounters/8/slot_machine/slot_machine.png"),
				cash = 99,
				layout = [
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false]
				],
				equipment = [{
						type = "slots",
						position = Vector2(2, 1),
						rotation = 0,
					},{
						type = "slots",
						position = Vector2(3, 2),
						rotation = 0,
					},{
						type = "poker_chip",
						position = Vector2(5, 1),
						rotation = 0,
					},{
						type = "poker_chip",
						position = Vector2(2, 2),
						rotation = 0,
					},{
						type = "crank",
						position = Vector2(5, 3),
						rotation = 0,
					},{
						type = "money_bag",
						position = Vector2(3, 3),
						rotation = 0,
					},{
						type = "sheet_metal",
						position = Vector2(2, 5),
						rotation = 0,
					},{
						type = "sheet_metal",
						position = Vector2(3, 6),
						rotation = 0,
					},]
			}
		]
	}, [8])
	
	Registry.register_encounter("police", {
		enemies = [
			{
				title = "police",
				sprite = preload("res://encounters/9/police/police.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "riot_shield",
						position = Vector2(1, 1),
						rotation = 0,
					}, {
						type = "baton",
						position = Vector2(3, 1),
						rotation = 0,
					}, {
						type = "baton",
						position = Vector2(4, 1),
						rotation = 0,
					}, {
						type = "sulfur",
						position = Vector2(6, 1),
						rotation = 3,
					}, {
						type = "sulfur",
						position = Vector2(6, 2),
						rotation = 3,
					}, {
						type = "sulfur",
						position = Vector2(6, 3),
						rotation = 3,
					}, {
						type = "badge",
						position = Vector2(5, 2),
						rotation = 0,
					}, {
						type = "bulletproof_vest",
						position = Vector2(1, 5),
						rotation = 0,
					}, {
						type = "bulletproof_vest",
						position = Vector2(3, 5),
						rotation = 0,
					}, {
						type = "deal_with_the_devil",
						position = Vector2(5, 5),
						rotation = 0,
					},]
			}
		]
	}, [9])
	
	Registry.register_encounter("grey_goo", {
		enemies = [
			{
				title = "grey_goo",
				sprite = preload("res://encounters/9/grey_goo/grey_goo.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "attack_drone",
						position = Vector2(4, 5),
						rotation = 0,
					}, {
						type = "attack_drone",
						position = Vector2(1, 1),
						rotation = 0,
					}, {
						type = "attack_drone",
						position = Vector2(4, 1),
						rotation = 0,
					}, {
						type = "attack_drone",
						position = Vector2(1, 5),
						rotation = 0,
					}, {
						type = "forcefield_generator",
						position = Vector2(1, 3),
						rotation = 0,
					}, {
						type = "complex_electronics",
						position = Vector2(3, 3),
						rotation = 0,
					}, {
						type = "forcefield_generator",
						position = Vector2(5, 3),
						rotation = 0,
					}, ]
			}
		]
	}, [9])
	
	Registry.register_encounter("big_pharma", {
		enemies = [
			{
				title = "big_pharma",
				sprite = preload("res://encounters/9/big_pharma/big_pharma.png"),
				cash = 99,
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "money_bag",
						position = Vector2(5, 1),
						rotation = 0,
					}, {
						type = "money_bag",
						position = Vector2(5, 3),
						rotation = 0,
					}, {
						type = "money_bag",
						position = Vector2(5, 5),
						rotation = 0,
					}, {
						type = "regenerative_tissue",
						position = Vector2(1, 4),
						rotation = 2,
					}, {
						type = "regenerative_tissue",
						position = Vector2(2, 1),
						rotation = 0,
					}, {
						type = "first_aid_kit",
						position = Vector2(2, 3),
						rotation = 0,
					}, {
						type = "adrenochrome",
						position = Vector2(1, 2),
						rotation = 1,
					}, {
						type = "adrenochrome",
						position = Vector2(4, 4),
						rotation = 3,
					}]
			}
		]
	}, [9])
	
	Registry.register_encounter("president", {
		enemies = [
			{
				title = "president",
				sprite = preload("res://encounters/10/president/president.png"),
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "attack_drone",
						position = Vector2(1, 2),
						rotation = 0,
					}, {
						type = "defense_drone",
						position = Vector2(4, 2),
						rotation = 0,
					}, {
						type = "globe",
						position = Vector2(1, 5),
						rotation = 0,
					}, {
						type = "beef",
						position = Vector2(3, 5),
						rotation = 0,
					}, {
						type = "deal_with_the_devil",
						position = Vector2(5, 5),
						rotation = 0,
					}, {
						type = "cheese",
						position = Vector2(4, 1),
						rotation = 0,
					}, {
						type = "salt",
						position = Vector2(1, 1),
						rotation = 0,
					}, {
						type = "spinach",
						position = Vector2(6, 1),
						rotation = 0,
					}, {
						type = "sulfur",
						position = Vector2(1, 4),
						rotation = 0,
					}, {
						type = "sulfur",
						position = Vector2(2, 4),
						rotation = 0,
					}, {
						type = "sulfur",
						position = Vector2(3, 4),
						rotation = 0,
					}, {
						type = "sunglasses",
						position = Vector2(2, 1),
						rotation = 0,
					}, {
						type = "nuclear_launch_codes",
						position = Vector2(4, 4),
						rotation = 0,
					},]
			}
		]
	}, [10])
	
	Registry.register_encounter("capitalist", {
		enemies = [
			{
				title = "capitalist",
				sprite = preload("res://encounters/10/capitalist/capitalist.png"),
				cash = 999,
				layout = [
					[false, false, false, false, false, false, false, false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "slots",
						position = Vector2(2, 1),
						rotation = 0,
					},{
						type = "slots",
						position = Vector2(2, 2),
						rotation = 0,
					},{
						type = "slots",
						position = Vector2(2, 3),
						rotation = 0,
					},{
						type = "slots",
						position = Vector2(2, 4),
						rotation = 0,
					},{
						type = "top_hat",
						position = Vector2(5, 1),
						rotation = 0,
					},{
						type = "money_bag",
						position = Vector2(5, 3),
						rotation = 0,
					},{
						type = "money_bag",
						position = Vector2(5, 5),
						rotation = 0,
					},{
						type = "adrenochrome",
						position = Vector2(3, 5),
						rotation = 0,
					},{
						type = "adrenochrome",
						position = Vector2(3, 6),
						rotation = 0,
					}]
			}
		]
	}, [10])
	
	Registry.register_encounter("ufo", {
		enemies = [
			{
				title = "ufo",
				sprite = preload("res://encounters/11/ufo/ufo.png"),
				layout = [
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[false, true , true , true , true , true , true , false],
					[false, false, false, false, false, false, false, false]
				],
				equipment = [{
						type = "complex_electronics",
						position = Vector2(2, 0),
						rotation = 0,
					},{
						type = "alien_beacon",
						position = Vector2(4, 0),
						rotation = 0,
					},{
						type = "forcefield_generator",
						position = Vector2(0, 2),
						rotation = 0,
					},{
						type = "forcefield_generator",
						position = Vector2(0, 4),
						rotation = 0,
					},{
						type = "tractor_beam",
						position = Vector2(6, 2),
						rotation = 0,
					},{
						type = "ray_gun",
						position = Vector2(2, 2),
						rotation = 0,
					},{
						type = "ray_gun",
						position = Vector2(2, 3),
						rotation = 2,
					},{
						type = "adrenochrome",
						position = Vector2(4, 2),
						rotation = 0,
					},{
						type = "adrenochrome",
						position = Vector2(4, 3),
						rotation = 1,
					},{
						type = "adrenochrome",
						position = Vector2(5, 3),
						rotation = 1,
					},{
						type = "sheet_metal",
						position = Vector2(1, 5),
						rotation = 0,
					},{
						type = "sheet_metal",
						position = Vector2(3, 5),
						rotation = 0,
					},{
						type = "sheet_metal",
						position = Vector2(5, 5),
						rotation = 0,
					}]
			}
		]
	}, [11])
	
	Registry.register_encounter("monument", {
		enemies = [
			{
				title = "monument",
				sprite = preload("res://encounters/11/monument/monument.png"),
				layout = [
					[false, false, true , true , true , true , false, false],
					[false, false, true , true , true , true , false, false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false],
					[false, true , true , true , true , true , true , false]
				],
				equipment = [{
						type = "emerald_tablet",
						position = Vector2(3, 3),
						rotation = 0,
					},{
						type = "grow_cake",
						position = Vector2(3, 5),
						rotation = 0,
					},{
						type = "crank",
						position = Vector2(3, 0),
						rotation = 0,
					},{
						type = "torch",
						position = Vector2(4, 0),
						rotation = 0,
					},{
						type = "magnifying_glass",
						position = Vector2(1, 4),
						rotation = 0,
					},{
						type = "magnifying_glass",
						position = Vector2(1, 2),
						rotation = 0,
					},{
						type = "mecha_beef",
						position = Vector2(1, 6),
						rotation = 0,
					},{
						type = "mecha_beef",
						position = Vector2(3, 6),
						rotation = 0,
					},{
						type = "sheet_metal",
						position = Vector2(5, 1),
						rotation = 1,
					},{
						type = "sheet_metal",
						position = Vector2(5, 3),
						rotation = 1,
					},{
						type = "sheet_metal",
						position = Vector2(5, 5),
						rotation = 1,
					},{
						type = "salt",
						position = Vector2(2, 0),
						rotation = 0,
					},{
						type = "salt",
						position = Vector2(2, 1),
						rotation = 0,
					}]
			}
		]
	}, [11])
	
	Registry.register_encounter("pestilence", {
		enemies = [
			{
				title = "pestilence",
				sprite = preload("res://encounters/12/pestilence/pestilence.png"),
				layout = [
					[false, false, true , true , true , true , false, false],
					[false, true , true , true , true , true , true , false],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[false, true , true , true , true , true , true , false],
					[false, false, true , true , true , true , false, false]
				],
				equipment = [{
						type = "pox",
						position = Vector2(2, 0),
						rotation = 1,
					},{
						type = "pox",
						position = Vector2(4, 0),
						rotation = 1,
					},{
						type = "pox",
						position = Vector2(1, 1),
						rotation = 1,
					},{
						type = "pox",
						position = Vector2(3, 1),
						rotation = 1,
					},{
						type = "pox",
						position = Vector2(5, 1),
						rotation = 1,
					}, {
						type = "pox",
						position = Vector2(2, 2),
						rotation = 1,
					},{
						type = "pox",
						position = Vector2(4, 2),
						rotation = 1,
					}, {
						type = "pox",
						position = Vector2(2, 7),
						rotation = 1,
					},{
						type = "pox",
						position = Vector2(4, 7),
						rotation = 1,
					},{
						type = "pox",
						position = Vector2(1, 6),
						rotation = 1,
					},{
						type = "pox",
						position = Vector2(3, 6),
						rotation = 1,
					},{
						type = "pox",
						position = Vector2(5, 6),
						rotation = 1,
					},{
						type = "pox",
						position = Vector2(2, 5),
						rotation = 1,
					},{
						type = "pox",
						position = Vector2(4, 5),
						rotation = 1,
					},{
						type = "skull",
						position = Vector2(3, 3),
						rotation = 0,
					},{
						type = "leftovers",
						position = Vector2(0, 3),
						rotation = 0,
					},{
						type = "leftovers",
						position = Vector2(1, 3),
						rotation = 0,
					},{
						type = "leftovers",
						position = Vector2(2, 3),
						rotation = 0,
					},{
						type = "leftovers",
						position = Vector2(5, 3),
						rotation = 0,
					},{
						type = "leftovers",
						position = Vector2(6, 3),
						rotation = 0,
					},{
						type = "leftovers",
						position = Vector2(7, 3),
						rotation = 0,
					},{
						type = "fly",
						position = Vector2(0, 2),
						rotation = 0,
					},{
						type = "fly",
						position = Vector2(6, 2),
						rotation = 0,
					},{
						type = "fly",
						position = Vector2(1, 5),
						rotation = 0,
					},{
						type = "fly",
						position = Vector2(7, 5),
						rotation = 0,
					}]
			}
		]
	}, [12])
	
	Registry.register_encounter("war", {
		enemies = [
			{
				title = "war",
				sprite = preload("res://encounters/12/war/war.png"),
				layout = [
					[false, false, true , true , true , true , false, false],
					[false, true , true , true , true , true , true , false],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[false, true , true , true , true , true , true , false],
					[false, false, true , true , true , true , false, false]
				],
				equipment = [{
						type = "banner",
						position = Vector2(0, 3),
						rotation = 0,
					},{
						type = "banner",
						position = Vector2(6, 3),
						rotation = 0,
					},{
						type = "skull",
						position = Vector2(3, 2),
						rotation = 0,
					},{
						type = "bones",
						position = Vector2(3, 4),
						rotation = 0,
					},{
						type = "iron_helmet",
						position = Vector2(1, 1),
						rotation = 0,
					},{
						type = "iron_helmet",
						position = Vector2(5, 1),
						rotation = 0,
					},{
						type = "iron_helmet",
						position = Vector2(3, 0),
						rotation = 0,
					},{
						type = "shiv",
						position = Vector2(2, 5),
						rotation = 2,
					},{
						type = "shiv",
						position = Vector2(3, 6),
						rotation = 0,
					},{
						type = "shiv",
						position = Vector2(4, 6),
						rotation = 0,
					},{
						type = "shiv",
						position = Vector2(5, 5),
						rotation = 2,
					},{
						type = "shiv",
						position = Vector2(2, 3),
						rotation = 0,
					},{
						type = "shiv",
						position = Vector2(5, 3),
						rotation = 0,
					}]
			}
		]
	}, [12])
	
	Registry.register_encounter("death", {
		enemies = [
			{
				title = "death",
				sprite = preload("res://encounters/13/death/death.png"),
				layout = [
					[false, true , true , true , true , true , true , false],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[true , true , true , true , true , true , true , true ],
					[false, true , true , true , true , true , true , false]
				],
				equipment = [{
						type = "scythe",
						position = Vector2(1, 2),
						rotation = 0,
					}, {
						type = "scythe",
						position = Vector2(1, 3),
						rotation = 2,
					}, {
						type = "skull",
						position = Vector2(3, 2),
						rotation = 0,
					}, {
						type = "bones",
						position = Vector2(3, 4),
						rotation = 0,
					}, {
						type = "wanted_poster",
						position = Vector2(3, 0),
						rotation = 0,
					}, {
						type = "wanted_poster",
						position = Vector2(3, 6),
						rotation = 0,
					}, {
						type = "cloak",
						position = Vector2(5, 2),
						rotation = 0,
					}, {
						type = "cyanide",
						position = Vector2(5, 5),
						rotation = 0,
					}, {
						type = "cyanide",
						position = Vector2(6, 5),
						rotation = 0,
					}, {
						type = "evil_eye_charm",
						position = Vector2(0, 3),
						rotation = 0,
					}, {
						type = "evil_eye_charm",
						position = Vector2(7, 3),
						rotation = 0,
					}, {
						type = "ectoplasm",
						position = Vector2(0, 0),
						rotation = 1,
					}, {
						type = "ectoplasm",
						position = Vector2(0, 6),
						rotation = 2,
					}, {
						type = "ectoplasm",
						position = Vector2(6, 5),
						rotation = 3,
					}, {
						type = "ectoplasm",
						position = Vector2(5, 0),
						rotation = 0,
					}]
			}
		]
	}, [13])
