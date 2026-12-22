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
			damage_0 = 10,
			shield_gain_0 = 10,
			status_applied_0 = 5
		},
		passive_ability = {
			damage_dealt = func(damage, target, grid, this):
				if damage.has("item_source") and damage["item_source"] == this:
					if damage["final"] >= 20:
						var shield_gain_0 = grid.get_item_stat(this, "shield_gain_0")
						grid.recover_shield(shield_gain_0)
						#this["item_scene"].pop()
					if damage["final"] >= 40:
						var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
						target.add_status("slow", status_applied_0)
						#this["item_scene"].pop()
					},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var damage_0 = grid.get_item_stat(this, "damage_0")
			damage_0["item_source"] = this
			grid.attack(enemy, damage_0),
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
				if stat.substr(0, 7) == "damage_" and grid.get_connected_items(this, 0).has(item):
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
			damage_0 = 8
		},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var damage_0 = grid.get_item_stat(this, "damage_0")
			damage_0["item_source"] = this
			grid.attack(enemy, damage_0),
		passive_ability = {
			item_stat_modifiers = func(stat, modifiers, grid, item, this):
				if stat.substr(0, 12) == "health_gain_" and grid.get_connected_items(this, 0).has(item):
					modifiers["add_mult"] += 1},
		tags = ["heirloom"]
	})
	
	Registry.register_item("egg", {
		scene = preload("res://characters/chef/egg/egg.tscn"),
		shape = [
			[true ],
		],
		stats = {
			health_gain_0 = 4,
			status_applied_0 = 1
		},
		active_ability = func(grid, this):
			var health_gain_0 = grid.get_item_stat(this, "health_gain_0")
			grid.recover_health(health_gain_0)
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
				active = preload("res://ui/spades_connection_active.tscn"),
				inactive = preload("res://ui/spades_connection_inactive.tscn"),
				shape = [
					[true , false, true ],
					[false, true , false],
					[true , false, true ],
				],
				offset = Vector2i(-1, -3)
			}
		],
		stats = {
			damage_0 = 6
		},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var damage_0 = grid.get_item_stat(this, "damage_0")
			damage_0["item_source"] = this
			grid.attack(enemy, damage_0)
			for item in grid.get_connected_items(this, 0):
				var item_data = Registry.item_data[item["type"]]
				if item_data.has("passive_ability"):
					var callable = item_data["passive_ability"].get("game_tick")
					if callable:
						callable.call(2.0, grid, item), ## force game_tick trigger
		tags = ["treasure_loot", "active", "weapon", "offense", "utility"]
	})
	
	Registry.register_item("bomb", {
		scene = preload("res://characters/bomber/bomb/bomb.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		stats = {
			damage_0 = 25
		},
		passive_ability = {
			game_tick = func(tick, grid, this):
				grid.add_item_stat(this, "charge", tick, "base")
				var charge = grid.get_item_stat(this, "charge")["final"]
				if (is_equal_approx(charge, 12.0) or charge > 12.0) and grid.get_item_stat(this, "flag")["final"] == 0:
					var enemy = grid.get_enemy()
					var damage_0 = grid.get_item_stat(this, "damage_0")
					damage_0["item_source"] = this
					grid.attack(enemy, damage_0)
					enemy.progress_charge(-3)
					grid.add_item_stat(this, "flag", 1, "base")
					this["disabled"] = true
					this["item_scene"].pop()},
		tags = ["heirloom"]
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
			position = Vector2(2, 4),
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
			damage_0 = 6,
			damage_1 = 8
		},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var cycle = grid.get_item_stat(this, "cycle")["final"]
			if cycle % 3 == 2:
				var damage_1 = grid.get_item_stat(this, "damage_1")
				damage_1["item_source"] = this
				grid.attack(enemy, damage_1)
				enemy.progress_charge(-1)
			else:
				var damage_0 = grid.get_item_stat(this, "damage_0")
				damage_0["item_source"] = this
				grid.attack(enemy, damage_0)
			grid.add_item_stat(this, "cycle", 1),
		passive_ability = {
			damage_taken = func(_damage, grid, this):
				grid.add_item_stat(this, "damage_0", 0.12, "add_mult")
				grid.add_item_stat(this, "damage_1", 0.12, "add_mult")
				this["item_scene"].pop(), },
		tags = ["heirloom"]
	})
	
	Registry.register_item("bleach", {
		scene = preload("res://characters/brawler/bleach/bleach.tscn"),
		shape = [
			[true ],
			[true ]
		],
		stats = {
			status_applied_0 = 1,
		},
		passive_ability = {
			battle_start = func(grid, this):
				var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
				grid.add_status("poison", status_applied_0),
			damage_taken = func(_damage, grid, this):
				var statuses = grid.get_statuses_of_tag("debuff")
				statuses.erase("poison")
				if statuses.size() > 0:
					var status = statuses.pick_random()
					grid.add_status(status, -1)
					this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "utility"]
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
					[true , true , true ],
					[true , true , true ],
					[false, true , false],
				],
				offset = Vector2i(-1, -3)
			},
			{
				active = preload("res://ui/diamonds_connection_active.tscn"),
				inactive = preload("res://ui/diamonds_connection_inactive.tscn"),
				shape = [
					[false, true , true ],
					[true , true , true ],
					[false, true , true ],
				],
				offset = Vector2i(1, -1)
			},
			{
				active = preload("res://ui/spades_connection_active.tscn"),
				inactive = preload("res://ui/spades_connection_inactive.tscn"),
				shape = [
					[false, true , false],
					[true , true , true ],
					[true , true , true ],
				],
				offset = Vector2i(-1, 1)
			},
			{
				active = preload("res://ui/clubs_connection_active.tscn"),
				inactive = preload("res://ui/clubs_connection_inactive.tscn"),
				shape = [
					[true , true , false],
					[true , true , true ],
					[true , true , false],
				],
				offset = Vector2i(-3, -1)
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
		stats = {
			uses = 3,
			damage_0 = 4,
			status_applied_0 = 1,
		},
		active_requirement = func(grid, this):
			return grid.get_item_stat(this, "uses")["final"] >= 1 and grid.get_statuses_of_tag("debuff").size() > 0,
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var damage_0 = grid.get_item_stat(this, "damage_0")
			damage_0["item_source"] = this
			grid.attack(enemy, damage_0)
			var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
			var statuses = grid.get_statuses_of_tag("debuff")
			if statuses.size() > 0:
				for status in statuses:
					enemy.add_status(status, status_applied_0)
			var health_gain_0 = grid.get_item_stat(this, "health_gain_0")
			grid.recover_health(health_gain_0)
			grid.add_item_stat(this, "uses", -1, "base"),
		tags = ["treasure_loot", "active", "offense", "scaling"]
	}) 
	
	Registry.register_character("alchemist", {
		character = preload("res://characters/alchemist/alchemist.png"),
		button_scene = preload("res://characters/alchemist/alchemist_button.tscn"),
		layout = basic_layout,
		equipment = [{
			type = "philosophers_stone",
			position = Vector2(5, 2),
			rotation = 0,
		}, {
			type = "flask",
			position = Vector2(3, 3),
			rotation = 0,
		}, {
			type = "flask",
			position = Vector2(4, 3),
			rotation = 0,
		}]
	})
	
	## palladin
	
	Registry.register_item("cross", {
		scene = preload("res://characters/paladin/cross/cross.tscn"),
		shape = [
			[false, true , false],
			[true , true , true ],
			[false, true , false],
		],
		stats = {
			shield_gain_0 = 10,
		},
		passive_ability = {
			battle_start = func(grid, this):
				var shield_gain_0 = grid.get_item_stat(this, "shield_gain_0")
				grid.recover_shield(shield_gain_0)
				this["item_scene"].pop(), 
			game_tick = func(tick, grid, this):
				grid.add_item_stat(this, "charge", tick, "base")
				var charge = grid.get_item_stat(this, "charge")["final"]
				if (is_equal_approx(charge, 8.0) or charge > 8.0) and grid.get_item_stat(this, "flag")["final"] == 0:
					var shield_gain_0 = grid.get_stat("shield")
					grid.recover_shield(shield_gain_0)
					grid.add_item_stat(this, "flag", 1, "base")
					this["disabled"] = true
					this["item_scene"].pop() },
		tags = ["heirloom"]
	})
	
	Registry.register_item("shield_of_faith", {
		scene = preload("res://characters/paladin/shield_of_faith/shield_of_faith.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		stats = {
			shield_gain_0 = 12,
			status_applied_0 = 1
		},
		active_ability = func(grid, this):
			var shield_gain_0 = grid.get_item_stat(this, "shield_gain_0")
			grid.recover_shield(shield_gain_0)
			var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
			grid.add_status("slow", status_applied_0),
		tags = ["treasure_loot", "active", "defense"]
	}) 
	
	Registry.register_character("paladin", {
		character = preload("res://characters/paladin/paladin.png"),
		button_scene = preload("res://characters/paladin/paladin_button.tscn"),
		layout = basic_layout,
		equipment = [{
			type = "cross",
			position = Vector2(2, 3),
			rotation = 0,
		}, {
			type = "shield_of_faith",
			position = Vector2(4, 2),
			rotation = 0,
		}, ]
	})
