extends Node

var basic_layout = [
	[false, false, false, false, false, false, false, false],
	[false, false, false, false, false, false, false, false],
	[false, false, true , true , true , true , false, false],
	[false, false, true , true , true , true , false, false],
	[false, false, true , true , true , true , false, false],
	[false, false, true , true , true , true , false, false],
	[false, false, false, false, false, false, false, false],
	[false, false, false, false, false, false, false, false]
]

func register() -> void:
	## knight
	Registry.register_item("zweihander", {
		scene = preload("res://characters/knight/zweihander/zweihander.tscn"),
		shape = [
			[true ],
			[true ],
			[true ],
			[true ]
		],
		stats = {
			damage = 10,
			status_applied_0 = 1
		},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var cycle = grid.get_item_stat(this, "cycle")["final"]
			if cycle % 2 == 0:
				var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
				enemy.add_status("exposure", status_applied_0)
			else:
				var damage = grid.get_item_stat(this, "damage")
				damage["item_source"] = this
				grid.attack(enemy, damage)
			grid.add_item_stat(this, "cycle", 1),
				#var hp = enemy.get_stat("health")["final"]
				#var max_hp = enemy.get_stat("max_health")["final"]
				#if hp > 0 and hp < max_hp * 0.2:
					#enemy.set_stat("health", 0)
					#enemy.text_effect("message_execution", Color.RED),
		tags = ["heirloom"]
	})
	
	Registry.register_item("whetstone", {
		scene = preload("res://characters/knight/whetstone/whetstone.tscn"),
		shape = [
			[true ],
		],
		connections = [
			{
				active = preload("res://ui/diamonds_connection_active.tscn"),
				inactive = preload("res://ui/diamonds_connection_inactive.tscn"),
				shape = [
					[true , true , true ],
				],
				offset = Vector2i(-1, -1)
			}
		],
		passive_ability = {
			item_stat_modifiers = func(stat, modifiers, grid, item, this):
				if stat == "damage" and grid.get_connected_items(this, 0).has(item):
					modifiers["add_mult"] += 0.15},
		tags = ["treasure_loot", "passive", "offense"]
	})
	
	Registry.register_character("knight", {
		character = preload("res://characters/knight/knight.png"),
		button_scene = preload("res://characters/knight/knight_button.tscn"),
		layout = basic_layout,
		equipment = [{
			type = "zweihander",
			position = Vector2(3, 2),
			rotation = 0,
		},{
			type = "whetstone",
			position = Vector2(4, 4),
			rotation = 0,
		}]
	})
	
	## chef
	Registry.register_item("frying_pan", {
		scene = preload("res://characters/chef/frying_pan/frying_pan.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		connections = [
			{
				active = preload("res://ui/hearts_connection_active.tscn"),
				inactive = preload("res://ui/hearts_connection_inactive.tscn"),
				shape = [
					[false, true , true , false],
					[true , false, false, true ],
					[true , false, false, true ],
					[false, true , true , false],
				],
				offset = Vector2i(-1, -1)
			}
		],
		stats = {
			damage = 8
		},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var damage = grid.get_item_stat(this, "damage")
			damage["item_source"] = this
			grid.attack(enemy, damage),
		passive_ability = {
			item_stat_modifiers = func(stat, modifiers, grid, item, this):
				if stat == "health_gain" and grid.get_connected_items(this, 0).has(item):
					modifiers["add_mult"] += 1},
		tags = ["heirloom"]
	})
	
	Registry.register_item("egg", {
		scene = preload("res://characters/chef/egg/egg.tscn"),
		shape = [
			[true ],
		],
		stats = {
			health_gain = 4,
			status_applied_0 = 1
		},
		active_ability = func(grid, this):
			var health_gain = grid.get_item_stat(this, "health_gain")
			grid.recover_health(health_gain)
			var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
			grid.add_status("strength", status_applied_0),
		tags = ["treasure_loot", "active", "food", "defence", "scaling"]
	})
	
	Registry.register_character("chef", {
		character = preload("res://characters/chef/chef.png"),
		button_scene = preload("res://characters/chef/chef_button.tscn"),
		layout = basic_layout,
		equipment = [{
			type = "frying_pan",
			position = Vector2(3, 3),
			rotation = 0,
		},{
			type = "egg",
			position = Vector2(3, 2),
			rotation = 0,
		}]
	})
	
	## bomber
	
	Registry.register_item("matches", {
		scene = preload("res://characters/bomber/matches/matches.tscn"),
		shape = [
			[true ],
		],
		connections = [
			{
				active = preload("res://ui/diamonds_connection_active.tscn"),
				inactive = preload("res://ui/diamonds_connection_inactive.tscn"),
				shape = [
					[true ],
					[true ],
					[true ],
				],
				offset = Vector2i(0, -3)
			}
		],
		passive_ability = {
			item_stat_modifiers = func(stat, modifiers, grid, item, this):
				if stat == "damage" and grid.get_connected_items(this, 0).has(item):
					modifiers["add_mult"] += 0.25},
		stats = {
			damage = 6
		},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var damage = grid.get_item_stat(this, "damage")
			damage["item_source"] = this
			grid.attack(enemy, damage),
		tags = ["treasure_loot", "active", "passive", "weapon", "offense"]
	})
	
	Registry.register_item("bomb", {
		scene = preload("res://characters/bomber/bomb/bomb.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		stats = {
			damage = 20
		},
		passive_ability = {
			game_tick = func(tick, grid, this):
				grid.add_item_stat(this, "charge", tick, "base")
				if grid.get_item_stat(this, "charge")["final"] >= 8:
					var enemy = grid.get_enemy()
					var damage = grid.get_item_stat(this, "damage")
					damage["item_source"] = this
					if grid.attack(enemy, damage):
						enemy.add_stat("charge", -3)
					grid.disable_item(this)
					this["item_scene"].pop()},
		tags = ["heirloom", "passive", "weapon", "offense"]
	})
	
	Registry.register_character("bomber", {
		character = preload("res://characters/bomber/bomber.png"),
		button_scene = preload("res://characters/bomber/bomber_button.tscn"),
		layout = basic_layout,
		equipment = [{
			type = "bomb",
			position = Vector2(3, 3),
			rotation = 0,
		}, {
			type = "matches",
			position = Vector2(3, 5),
			rotation = 0,
		}]
	})
	
	## bum
	
	Registry.register_item("fisticuffs", {
		scene = preload("res://characters/brawler/fisticuffs/fisticuffs.tscn"),
		shape = [
			[true ,true ],
		],
		stats = {
			damage = 6
		},
		active_ability = func(grid, this):
			var hp = grid.get_stat("health")["final"]
			var max_hp = grid.get_stat("max_health")["final"]
			var enemy = grid.get_enemy()
			var damage
			if hp <= max_hp * 0.5:
				damage = grid.get_item_stat(this, "damage")
				damage["item_source"] = this
				grid.attack(enemy, damage)
			damage = grid.get_item_stat(this, "damage")
			damage["item_source"] = this
			grid.attack(enemy, damage),
		tags = ["treasure_loot", "active", "weapon", "offense"]
	})
	
	Registry.register_item("bleach", {
		scene = preload("res://characters/brawler/bleach/bleach.tscn"),
		shape = [
			[true ],
			[true ]
		],
		stats = {
			status_applied_0 = 4,
			uses = 1
		},
		active_requirement = func(grid, this):
			return grid.get_item_stat(this, "uses")["final"] >= 1,
		active_ability = func(grid, this):
			var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
			grid.add_status("poison", status_applied_0)
			grid.add_status("strength", status_applied_0)
			grid.add_item_stat(this, "uses", -1, "base"),
		tags = ["heirloom"]
	})
	
	Registry.register_character("brawler", {
		character = preload("res://characters/brawler/brawler.png"),
		button_scene = preload("res://characters/brawler/brawler_button.tscn"),
		layout = basic_layout,
		equipment = [{
			type = "bleach",
			position = Vector2(2, 3),
			rotation = 0,
		}, {
			type = "fisticuffs",
			position = Vector2(3, 4),
			rotation = 0,
		}]
	})
	
	## alchemist
	
	Registry.register_item("philosophers_stone", {
		scene = preload("res://characters/alchemist/philosophers_stone/philosophers_stone.tscn"),
		shape = [
			[true ],
		],
		connections = [
			{
				active = preload("res://ui/hearts_connection_active.tscn"),
				inactive = preload("res://ui/hearts_connection_inactive.tscn"),
				shape = [
					[true ],
					[true ],
				],
				offset = Vector2i(0, -2)
			},
			{
				active = preload("res://ui/diamonds_connection_active.tscn"),
				inactive = preload("res://ui/diamonds_connection_inactive.tscn"),
				shape = [
					[true , true ],
				],
				offset = Vector2i(1, 0)
			},
			{
				active = preload("res://ui/spades_connection_active.tscn"),
				inactive = preload("res://ui/spades_connection_inactive.tscn"),
				shape = [
					[true ],
					[true ],
				],
				offset = Vector2i(0, 1)
			},
			{
				active = preload("res://ui/clubs_connection_active.tscn"),
				inactive = preload("res://ui/clubs_connection_inactive.tscn"),
				shape = [
					[true , true ],
				],
				offset = Vector2i(-2, 0)
			},
		],
		stats = {
			status_applied_0 = 1,
		},
		passive_ability = {
			battle_start = func(grid, this):
				for i in grid.get_connected_items(this, 0):
					var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
					grid.add_status("regeneration", status_applied_0)
					grid.add_status("slow", status_applied_0)
				for i in grid.get_connected_items(this, 1):
					var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
					grid.add_status("haste", status_applied_0)
					grid.add_status("exposure", status_applied_0)
				for i in grid.get_connected_items(this, 2):
					var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
					grid.add_status("dodge", status_applied_0)
					grid.add_status("weakness", status_applied_0)
				for i in grid.get_connected_items(this, 3):
					var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
					grid.add_status("strength", status_applied_0)
					grid.add_status("poison", status_applied_0)
				this["item_scene"].pop()},
		tags = ["heirloom"]
	})
	
	Registry.register_item("flask", {
		scene = preload("res://characters/alchemist/flask/flask.tscn"),
		shape = [
			[true ],
			[true ]
		],
		connections = [
			{
				active = preload("res://ui/spades_connection_active.tscn"),
				inactive = preload("res://ui/spades_connection_inactive.tscn"),
				shape = [
					[false, false, true ],
					[true , false, false],
				],
				offset = Vector2i(-1, 0)
			}
		],
		stats = {
			uses = 3,
			status_applied_0 = 2
		},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
			enemy.add_status("poison", status_applied_0)
			grid.add_item_stat(this, "uses", -1, "base"),
		passive_ability = {
			can_use_item = func(modifiers, item, grid, this):
				if item == this and grid.get_item_stat(this, "uses")["final"] <= 0:
					modifiers["usable"] = false
				if grid.get_connected_items(this, 0).has(item) and grid.get_item_stat(this, "uses")["final"] > 0:
					modifiers["usable"] = false,
			item_used = func(item, grid, this):
				if grid.get_connected_items(this, 0).has(item):
					var enemy = grid.get_enemy()
					var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
					enemy.add_status("poison", status_applied_0)
					this["item_scene"].pop(),},
		tags = ["treasure_loot", "passive", "active", "offense", "scaling"]
	}) 
	
	Registry.register_character("alchemist", {
		character = preload("res://characters/alchemist/alchemist.png"),
		button_scene = preload("res://characters/alchemist/alchemist_button.tscn"),
		layout = basic_layout,
		equipment = [{
			type = "philosophers_stone",
			position = Vector2(2, 4),
			rotation = 0,
		}, {
			type = "flask",
			position = Vector2(3, 2),
			rotation = 1,
		} ,{
			type = "flask",
			position = Vector2(4, 3),
			rotation = 0,
		} ]
	})
