extends Node

func register() -> void:
	Registry.register_item("salt", {
		scene = preload("res://equipment/s/salt/salt.tscn"),
		shape = [
			[true ],
		],
		passive_ability = {
			item_stat_modifiers = func(stat, modifiers, _grid, _item, _this):
				if stat.substr(0, 12) == "health_gain_" or stat.substr(0, 12) == "shield_gain_":
					modifiers["base"] += 1},
		tags = ["treasure_loot", "passive", "food", "defense"]
	}) 
	
	Registry.register_item("milk", {
		scene = preload("res://equipment/m/milk/milk.tscn"),
		shape = [
			[true ],
			[true ]
		],
		stats = {
			health_gain_0 = 8
		},
		active_requirement = func(grid, _this):
			var hp = grid.get_stat("health")["final"]
			var max_hp = grid.get_stat("max_health")["final"]
			return hp <= max_hp * 0.5,
		active_ability = func(grid, this):
			var health_gain_0 = grid.get_item_stat(this, "health_gain_0")
			grid.recover_health(health_gain_0),
		tags = ["treasure_loot", "active", "food", "defense"]
	})
	
	Registry.register_item("spinach", {
		scene = preload("res://equipment/s/spinach/spinach.tscn"),
		shape = [
			[true ],
		],
		stats = {
			status_applied_0 = 1
		},
		passive_ability = {
			battle_start = func(grid, this):
				var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
				grid.add_status("strength", status_applied_0)
				this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "food", "offense"]
	}) 
	
	Registry.register_item("cheese", {
		scene = preload("res://equipment/c/cheese/cheese.tscn"),
		shape = [
			[true , true ],
		],
		stats = {
			status_applied_0 = 1
		},
		active_requirement = func(grid, _this):
			return grid.statuses.has("poison"),
		active_ability = func(grid, _this):
			grid.add_status("poison", -2),
		tags = ["treasure_loot", "active", "food", "defense"]
	}) 
	
	Registry.register_item("shiv", {
		scene = preload("res://equipment/s/shiv/shiv.tscn"),
		shape = [
			[true ],
			[true ]
		],
		stats = {
			damage_0 = 8
		},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var damage_0 = grid.get_item_stat(this, "damage_0")
			damage_0["item_source"] = this
			grid.attack(enemy, damage_0),
		tags = ["treasure_loot", "active", "weapon", "offense"]
	}) 
	
	Registry.register_item("bandana", {
		scene = preload("res://equipment/b/bandana/bandana.tscn"),
		shape = [
			[true , true ],
			[true , false],
		],
		passive_ability = {
			generate_loot = func(loot, grid, _this):
				if grid.get_node("/root/Game").won_battle:
					var battle = grid.get_battle()
					var enemy = battle["teams"][grid.target_team].pick_random()
					if enemy.equipment.size() > 0:
						var chosen_item = enemy.equipment.pick_random()
						loot.append(chosen_item["type"])
						enemy.equipment.erase(chosen_item)},
		tags = ["treasure_loot", "passive", "economy"]
	}) 
	
	Registry.register_item("axe", {
		scene = preload("res://equipment/a/axe/axe.tscn"),
		shape = [
			[true , true ],
			[true , false],
			[true , false]
		],
		stats = {
			damage_0 = 8
		},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var damage_0
			if enemy.get_stat("shield")["final"] > 0:
				damage_0 = grid.get_item_stat(this, "damage_0")
				damage_0["item_source"] = this
				grid.attack(enemy, damage_0)
			damage_0 = grid.get_item_stat(this, "damage_0")
			damage_0["item_source"] = this
			grid.attack(enemy, damage_0),
		tags = ["treasure_loot", "active", "weapon", "offense"]
	}) 
	
	Registry.register_item("flower", {
		scene = preload("res://equipment/f/flower/flower.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		connections = [
			{
				active = preload("res://ui/hearts_connection_active.tscn"),
				inactive = preload("res://ui/hearts_connection_inactive.tscn"),
				shape = [
					[true , true],
				],
				offset = Vector2i(0, 2)
			}
		],
		passive_ability = {
			item_stat_modifiers = func(stat, modifiers, grid, item, this):
				if stat.substr(0, 12) == "health_gain_" and grid.get_connected_items(this, 0).has(item):
					modifiers["base"] += 3},
		tags = ["treasure_loot", "passive", "defense"]
	}) 
	
	Registry.register_item("roots", {
		scene = preload("res://equipment/r/roots/roots.tscn"),
		shape = [
			[true , true ],
		],
		stats = {
			health_gain_0 = 2
		},
		passive_ability = {
			rested = func(grid, this):
				var health_gain_0 = grid.get_item_stat(this, "health_gain_0")
				grid.add_stat("max_health", health_gain_0["final"])
				grid.recover_health(health_gain_0)
				this["item_scene"].pop(),},
		tags = ["treasure_loot", "passive", "defense"]
	}) 
	 
	Registry.register_item("pitchfork", {
		scene = preload("res://equipment/p/pitchfork/pitchfork.tscn"),
		shape = [
			[true ],
			[true ],
			[true ],
			[true ],
		],
		stats = {
			damage_0 = 2
		},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			for i in 3:
				var damage_0 = grid.get_item_stat(this, "damage_0")
				damage_0["item_source"] = this
				grid.attack(enemy, damage_0),
		tags = ["treasure_loot", "active", "weapon", "offense"]
	}) 
	
	Registry.register_item("straw_hat", {
		scene = preload("res://equipment/s/straw_hat/straw_hat.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		connections = [
			{
				active = preload("res://ui/hearts_connection_active.tscn"),
				inactive = preload("res://ui/hearts_connection_inactive.tscn"),
				shape = [
					[true , true , true , true ],
				],
				offset = Vector2i(-1, 2)
			}
		],
		stats = {
			health_gain_0 = 2
		},
		passive_ability = {
			damage_dealt = func(damage, _target, grid, this):
				if damage.has("item_source") and grid.get_connected_items(this, 0).has(damage["item_source"]):
					var health_gain_0 = grid.get_item_stat(this, "health_gain_0")
					grid.recover_health(health_gain_0)
					this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense"]
	}) 
	
	Registry.register_item("beef", {
		scene = preload("res://equipment/b/beef/beef.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		stats = {
			health_gain_0 = 25
		},
		passive_ability = {
			battle_start = func(grid, this):
				var health_gain_0 = grid.get_item_stat(this, "health_gain_0")
				grid.add_stat("max_health", health_gain_0["final"])
				grid.recover_health(health_gain_0)
				this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense"]
	}) 
	
	Registry.register_item("cow_tools", {
		scene = preload("res://equipment/c/cow_tools/cow_tools.tscn"),
		shape = [
			[true , true , true ],
			[true , true , true ],
		],
		stats = {
			damage_0 = 8,
			health_gain_0 = 8,
			status_applied_0 = 2,
		},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var hp = grid.get_stat("health")["final"]
			var max_hp = grid.get_stat("max_health")["final"]
			if hp <= max_hp * 0.5:
				var health_gain_0 = grid.get_item_stat(this, "health_gain_0")
				grid.recover_health(health_gain_0)
			elif not grid.statuses.has("regeneration") or grid.statuses["regeneration"]["stacks"] < 4:
				var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
				grid.add_status("regeneration", status_applied_0)
			elif not grid.statuses.has("strength") or grid.statuses["strength"]["stacks"] < 4:
				var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
				grid.add_status("strength", status_applied_0)
			else:
				var damage_0 = grid.get_item_stat(this, "damage_0")
				damage_0["item_source"] = this
				grid.attack(enemy, damage_0),
		tags = ["treasure_loot", "active", "defense", "offense"]
	}) 
	
	Registry.register_item("wood", {
		scene = preload("res://equipment/w/wood/wood.tscn"),
		shape = [
			[true , true , true ],
		],
		connections = [
			{
				active = preload("res://ui/hearts_connection_active.tscn"),
				inactive = preload("res://ui/hearts_connection_inactive.tscn"),
				shape = [
					[true , true, true],
					[true , true, true],
				],
				offset = Vector2i(0, -2)
			}
		],
		stats = {
			shield_gain_0 = 3
		},
		passive_ability = {
			item_used = func(item, grid, this):
				if grid.get_connected_items(this, 0).has(item):
					var shield_gain_0 = grid.get_item_stat(this, "shield_gain_0")
					grid.recover_shield(shield_gain_0)
					this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense"]
	}) 
	
	Registry.register_item("smug_philosophy", {
		scene = preload("res://equipment/s/smug_philosophy/smug_philosophy.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		active_ability = func(grid, _this):
			var enemy = grid.get_enemy()
			enemy.progress_fatigue(0.75),
		tags = ["treasure_loot", "active", "scaling"]
	}) 
	
	Registry.register_item("pillow", {
		scene = preload("res://equipment/p/pillow/pillow.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		stats = {
			health_gain_0 = 50
		},
		passive_ability = {
			fatigue_start = func(grid, this):
				var health_gain_0 = grid.get_item_stat(this, "health_gain_0")
				grid.recover_health(health_gain_0)
				for item in grid.equipment:
					grid.add_item_stat(item, "uses", 3, "base")
				this["disabled"] = true
				this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense"]
	}) 
	
	Registry.register_item("beehive", {
		scene = preload("res://equipment/b/beehive/beehive.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		stats = {
			odds_0 = 30,
			status_applied_0 = 3
		},
		passive_ability = {
			damage_taken = func(damage, grid, this):
				if damage.get("attack") and grid.roll_item_chance("odds_0", this):
					var enemy = grid.get_enemy()
					var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
					enemy.add_status("poison", status_applied_0)
					this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense", "scaling"],
	}) 
	
	Registry.register_item("stinger", {
		scene = preload("res://equipment/s/stinger/stinger.tscn"),
		shape = [
			[true ],
			[true ]
		],
		stats = {
			damage_0 = 4,
			status_applied_0 = 1
		},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var damage_0 = grid.get_item_stat(this, "damage_0")
			damage_0["item_source"] = this
			grid.attack(enemy, damage_0)
			var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
			enemy.add_status("poison", status_applied_0),
		tags = ["treasure_loot", "active", "weapon", "offense", "scaling"],
	}) 
	
	Registry.register_item("honeycomb", {
		scene = preload("res://equipment/h/honeycomb/honeycomb.tscn"),
		shape = [
			[true , true ],
		],
		stats = {
			health_gain_0 = 8
		},
		active_ability = func(grid, this):
			var health_gain_0 = grid.get_item_stat(this, "health_gain_0")
			grid.add_stat("max_health", health_gain_0["final"])
			grid.recover_health(health_gain_0),
		tags = ["treasure_loot", "active", "food"]
	}) 
	
	
	Registry.register_item("hunting_rifle", {
		scene = preload("res://equipment/h/hunting_rifle/hunting_rifle.tscn"),
		shape = [
			[true , true , true , true ],
		],
		stats = {
			damage_0 = 15
		},
		active_requirement = func(grid, this):
			var charge = grid.get_item_stat(this, "charge")["final"]
			return is_equal_approx(charge, 8.0) or charge > 8.0,
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var damage_0 = grid.get_item_stat(this, "damage_0")
			damage_0["item_source"] = this
			grid.attack(enemy, damage_0),
		passive_ability = {
			game_tick = func(tick, grid, this):
				grid.add_item_stat(this, "charge", tick, "base")},
		tags = ["treasure_loot", "active", "weapon", "offense"]
	}) 
	
	Registry.register_item("berries", {
		scene = preload("res://equipment/b/berries/berries.tscn"),
		shape = [
			[true ],
		],
		stats = {
			health_gain_0 = 16,
			uses = 1
		},
		active_requirement = func(grid, this):
			var hp = grid.get_stat("health")["final"]
			var max_hp = grid.get_stat("max_health")["final"]
			return hp <= max_hp * 0.5 and grid.get_item_stat(this, "uses")["final"] >= 1,
		active_ability = func(grid, this):
			var health_gain_0 = grid.get_item_stat(this, "health_gain_0")
			grid.recover_health(health_gain_0)
			grid.add_item_stat(this, "uses", -1, "base"),
		tags = ["treasure_loot", "active", "food"]
	}) 
	
	Registry.register_item("fish", {
		scene = preload("res://equipment/f/fish/fish.tscn"),
		shape = [
			[true , true , true ],
		],
		stats = {
			status_applied_0 = 1,
			uses = 3
		},
		active_requirement = func(grid, this):
			return grid.get_item_stat(this, "uses")["final"] >= 1,
		active_ability = func(grid, this):
			var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
			grid.add_status("dodge", status_applied_0)
			grid.add_item_stat(this, "uses", -1, "base"),
		tags = ["treasure_loot", "active", "food"]
	}) 
	
	Registry.register_item("mushroom", {
		scene = preload("res://equipment/m/mushroom/mushroom.tscn"),
		shape = [
			[true ],
			[true ]
		],
		stats = {
			health_gain_0 = 4,
			status_applied_0 = 1
		},
		active_ability = func(grid, this):
			var health_gain_0 = grid.get_item_stat(this, "health_gain_0")
			grid.recover_health(health_gain_0)
			var enemy = grid.get_enemy()
			var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
			enemy.add_status("poison", status_applied_0),
		tags = ["treasure_loot", "active", "food", "defense", "offense", "scaling"]
	}) 
	
	Registry.register_item("snail_shell", {
		scene = preload("res://equipment/s/snail_shell/snail_shell.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		passive_ability = {
			health_gained = func(gain, grid, this):
				var shield_gain_0 = gain.duplicate()
				shield_gain_0["mult_mult"] *= 0.5
				grid.calculate_modifiers(shield_gain_0)
				grid.recover_shield(shield_gain_0)
				this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense"]
	}) 
	
	Registry.register_item("sippy_straw", {
		scene = preload("res://equipment/s/sippy_straw/sippy_straw.tscn"),
		shape = [
			[true ],
			[true ],
		],
		stats = {
			odds_0 = 10,
		},
		passive_ability = {
			item_stat_modifiers = func(stat, modifiers, _grid, _item, _this):
				if stat.substr(0, 12) == "health_gain_":
					modifiers["base"] += 1,
			health_gained = func(_gain, grid, this):
				var statuses = grid.get_statuses_of_tag("debuff")
				if statuses.size() > 0 and grid.roll_item_chance("odds_0", this):
					var status = statuses.pick_random()
					grid.add_status(status, -1)
					this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defence"]
	}) 
	
	Registry.register_item("antenna", {
		scene = preload("res://equipment/a/antenna/antenna.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		passive_ability = {
			item_stat_modifiers = func(stat, modifiers, grid, _item, _this):
				if (stat.substr(0, 12) == "health_gain_" or stat.substr(0, 12) == "shield_gain_"):
					var enemy = grid.get_enemy()
					if enemy:
						var total_statuses = 0
						for status in enemy.statuses:
							total_statuses += enemy.statuses[status]["stacks"]
						modifiers["add_mult"] += total_statuses * 0.04},
		tags = ["treasure_loot", "passive", "defence", "scaling"]
	}) 
	
	Registry.register_item("slime", {
		scene = preload("res://equipment/s/slime/slime.tscn"),
		shape = [
			[true ],
		],
		connections = [
			{
				active = preload("res://ui/spades_connection_active.tscn"),
				inactive = preload("res://ui/spades_connection_inactive.tscn"),
				shape = [
					[true ],
				],
				offset = Vector2i(0, 1)
			}
		],
		passive_ability = {
			can_use_item_modifiers = func(_source, modifiers, item, grid, this):
				var charge = grid.get_item_stat(this, "charge")["final"]
				if grid.get_connected_items(this, 0).has(item) and charge < 8.0 and not is_equal_approx(charge, 8.0):
					modifiers["usable"] = false,
			game_tick = func(tick, grid, this):
				grid.add_item_stat(this, "charge", tick, "base")},
		tags = ["treasure_loot", "passive", "utility"]
	}) 
	
	Registry.register_item("cauldron", {
		scene = preload("res://equipment/c/cauldron/cauldron.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		connections = [
			{
				active = preload("res://ui/spades_connection_active.tscn"),
				inactive = preload("res://ui/spades_connection_inactive.tscn"),
				shape = [
					[true , false],
					[false, true ],
					[true , false],
				],
				offset = Vector2i(0, -3)
			}
		],
		stats = {
			uses = 5,
		},
		active_ability = func(grid, this):
			for item in grid.get_connected_items(this, 0):
				grid.use_item(this, item)
			grid.add_item_stat(this, "uses", -1, "base"),
		passive_ability = {
			can_use_item_modifiers = func(source, modifiers, item, grid, this):
				if item == this and grid.get_item_stat(this, "uses")["final"] <= 0:
					modifiers["usable"] = false
				if source != this and grid.get_connected_items(this, 0).has(item):
					modifiers["usable"] = false,},
		tags = ["treasure_loot", "active", "utility"]
	})
	
	Registry.register_item("leech", {
		scene = preload("res://equipment/l/leech/leech.tscn"),
		shape = [
			[true , true ],
		],
		stats = {
			uses = 3,
		},
		active_requirement = func(grid, this):
			return grid.get_item_stat(this, "uses")["final"] >= 1,
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			enemy.add_stat("health", -10)
			enemy.add_stat("max_health", -10)
			grid.add_item_stat(this, "uses", -1, "base"),
		tags = ["treasure_loot", "active", "offense"]
	}) 
	
	Registry.register_item("pickled_eyeball", {
		scene = preload("res://equipment/p/pickled_eyeball/pickled_eyeball.tscn"),
		shape = [
			[true ],
			[true ]
		],
		stats = {
			status_applied_0 = 2,
			status_applied_1 = 1,
		},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
			enemy.add_status("poison", status_applied_0)
			if enemy.statuses.has("exposure"):
				var status_applied_1 = grid.get_item_stat(this, "status_applied_1")["final"]
				enemy.add_status("weakness", status_applied_1)
				enemy.add_status("slow", status_applied_1)
				enemy.add_status("exposure", -1),
		tags = ["treasure_loot", "active", "offense", "scaling"]
	})
	
	Registry.register_item("enchanted_broom", {
		scene = preload("res://equipment/e/enchanted_broom/enchanted_broom.tscn"),
		shape = [
			[true ],
			[true ],
			[true ],
			[true ],
		],
		stats = {
			status_applied_0 = 2
		},
		active_requirement = func(grid, _this):
			return grid.get_statuses_of_tag("debuff").size() > 0,
		active_ability = func(grid, _this):
			for status in grid.get_statuses_of_tag("debuff"):
				grid.add_status(status, -1),
		passive_ability = {
			battle_start = func(grid, this):
				var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
				grid.add_status("dodge", status_applied_0)
				this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "active", "defense"]
	}) 
	
	Registry.register_item("cactus", {
		scene = preload("res://equipment/c/cactus/cactus.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		stats = {
			odds_0 = 60,
			damage_0 = 4
		},
		passive_ability = {
			damage_taken = func(damage, grid, this):
				if damage.get("attack") and grid.roll_item_chance("odds_0", this):
					var enemy = grid.get_enemy()
					var dealt_damage_0 = grid.get_item_stat(this, "damage_0")
					dealt_damage_0["item_source"] = this
					grid.deal_damage(enemy, dealt_damage_0)
					this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense"]
	}) 
	
	Registry.register_item("plasma_core", {
		scene = preload("res://equipment/p/plasma_core/plasma_core.tscn"),
		shape = [
			[true , true , true ],
			[true , true , true ],
			[true , true , true ],
		],
		stats = {
			shield_gain_0 = 100
		},
		passive_ability = {
			battle_start = func(grid, this):
				var shield_gain_0 = grid.get_item_stat(this, "shield_gain_0")
				grid.recover_shield(shield_gain_0)
				grid.progress_fatigue(5.0)
				this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense"]
	}) 
	
	Registry.register_item("sunglasses", {
		scene = preload("res://equipment/s/sunglasses/sunglasses.tscn"),
		shape = [
			[true , true ],
		],
		connections = [
			{
				active = preload("res://ui/diamonds_connection_active.tscn"),
				inactive = preload("res://ui/diamonds_connection_inactive.tscn"),
				shape = [
					[true , true],
					[true , true],
				],
				offset = Vector2i(0, 1)
			}
		],
		passive_ability = {
			item_stat_modifiers = func(stat, modifiers, grid, item, this):
				var threshold = grid.get_stat("fatigue_threshold")["final"]
				if threshold > 0 and stat.substr(0, 7) == "damage_" and grid.get_connected_items(this, 0).has(item):
					modifiers["add_mult"] += 1.0},
		tags = ["treasure_loot", "passive", "offense"]
	}) 
	
	Registry.register_item("magnifying_glass", {
		scene = preload("res://equipment/m/magnifying_glass/magnifying_glass.tscn"),
		shape = [
			[true , true ],
			[false, true ],
		],
		stats = {
			damage_0 = 4
		},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var damage_0 = grid.get_item_stat(this, "damage_0")
			damage_0["item_source"] = this
			grid.attack(enemy, damage_0)
			enemy.add_stat("health", -4)
			enemy.add_stat("max_health", -4),
		tags = ["treasure_loot", "active", "offense", "technique"]
	}) 
	
	Registry.register_item("globe", {
		scene = preload("res://equipment/g/globe/globe.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		stats = {
			shield_gain_0 = 5,
			status_applied_0 = 1,
		},
		active_ability = func(grid, this):
			var status_applied_0 = grid.get_item_stat(this, "status_applied_0")
			grid.add_status("dodge", status_applied_0["final"])
			var shield_gain_0 = grid.get_item_stat(this, "shield_gain_0")
			grid.recover_shield(shield_gain_0)
			grid.progress_fatigue(0.5),
		tags = ["treasure_loot", "active", "defense"]
	}) 
	
	Registry.register_item("deal_with_the_devil", {
		scene = preload("res://equipment/d/deal_with_the_devil/deal_with_the_devil.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		passive_ability = {
			battle_start = func(grid, this):
				grid.add_stat("max_health", -25)
				grid.add_stat("health", -25)
				this["item_scene"].pop(),
			stat_modifiers = func(stat, modifiers, _grid, _this):
				if stat == "multitasking":
					modifiers["base"] += 1},
		tags = ["treasure_loot", "passive"]
	}) 
	
	Registry.register_item("badge", {
		scene = preload("res://equipment/b/badge/badge.tscn"),
		shape = [
			[true ],
		],
		stats = {
			shield_gain_0 = 5
		},
		passive_ability = {
			battle_start = func(grid, this):
				var shield_gain_0 = grid.get_item_stat(this, "shield_gain_0")
				grid.recover_shield(shield_gain_0)
				var enemy = grid.get_enemy()
				enemy.progress_charge(-0.4)
				this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense"]
	})
	
	Registry.register_item("sulfur", {
		scene = preload("res://equipment/s/sulfur/sulfur.tscn"),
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
				],
				offset = Vector2i(0, -3)
			}
		],
		passive_ability = {
			game_tick = func(tick, grid, this):
				grid.add_item_stat(this, "charge", tick),
			item_stat_modifiers = func(stat, modifiers, grid, item, this):
				if stat.substr(0, 7) == "damage_" and grid.get_connected_items(this, 0).has(item):
					var charge = grid.get_item_stat(this, "charge")["final"]
					if is_equal_approx(charge, 8.0) or charge > 8.0:
						modifiers["base"] += 3},
		tags = ["treasure_loot", "passive", "offense"]
	}) 
	
	Registry.register_item("riot_shield", {
		scene = preload("res://equipment/r/riot_shield/riot_shield.tscn"),
		shape = [
			[true , true ],
			[true , true ],
			[true , true ],
		],
		stats = {
			shield_gain_0 = 10
		},
		active_ability = func(grid, this):
			var shield_gain_0 = grid.get_item_stat(this, "shield_gain_0")
			grid.recover_shield(shield_gain_0)
			var enemy = grid.get_enemy()
			enemy.progress_charge(-0.2),
		tags = ["treasure_loot", "active", "defense"]
	}) 
	
	Registry.register_item("bulletproof_vest", {
		scene = preload("res://equipment/b/bulletproof_vest/bulletproof_vest.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		stats = {
			shield_gain_0 = 25,
		},
		passive_ability = {
			damage_taken = func(damage, grid, this):
				if damage.get("attack") and damage["final"] >= 10:
					var enemy = grid.get_enemy()
					enemy.progress_charge(-0.2)
					this["item_scene"].pop(),
			battle_start = func(grid, this):
				var shield_gain_0 = grid.get_item_stat(this, "shield_gain_0")
				grid.recover_shield(shield_gain_0)
				this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense"]
	}) 
	
	Registry.register_item("baton", {
		scene = preload("res://equipment/b/baton/baton.tscn"),
		shape = [
			[true ],
			[true ],
			[true ]
		],
		stats = {
			damage_0 = 8,
		},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var damage_0 = grid.get_item_stat(this, "damage_0")
			damage_0["item_source"] = this
			grid.attack(enemy, damage_0)
			enemy.progress_charge(-0.2),
		tags = ["treasure_loot", "active", "weapon", "offense"],
	}) 
	
	Registry.register_item("attack_drone", {
		scene = preload("res://equipment/a/attack_drone/attack_drone.tscn"),
		shape = [
			[true , true , true ],
			[true , true , true ],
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
			game_tick = func(tick, grid, this):
				grid.add_item_stat(this, "charge", tick, "base")
				var charge = grid.get_item_stat(this, "charge")["final"]
				if (is_equal_approx(charge, 4.0) or charge > 4.0):
					grid.add_item_stat(this, "charge", -4.0, "base")
					var enemy = grid.get_enemy()
					var damage_0 = grid.get_item_stat(this, "damage_0")
					damage_0["item_source"] = this
					grid.attack(enemy, damage_0)
					this["item_scene"].pop()},
		tags = ["treasure_loot", "active", "passive", "weapon", "offense"]
	}) 
	
	Registry.register_item("defense_drone", {
		scene = preload("res://equipment/d/defense_drone/defense_drone.tscn"),
		shape = [
			[true , true , true ],
			[true , true , true ],
		],
		stats = {
			shield_gain_0 = 8
		},
		active_ability = func(grid, this):
			var shield_gain_0 = grid.get_item_stat(this, "shield_gain_0")
			grid.recover_shield(shield_gain_0),
		passive_ability = {
			game_tick = func(tick, grid, this):
				grid.add_item_stat(this, "charge", tick, "base")
				var charge = grid.get_item_stat(this, "charge")["final"]
				if (is_equal_approx(charge, 4.0) or charge > 4.0):
					grid.add_item_stat(this, "charge", -4.0, "base")
					var shield_gain_0 = grid.get_item_stat(this, "shield_gain_0")
					grid.recover_shield(shield_gain_0)
					this["item_scene"].pop()},
		tags = ["treasure_loot", "active", "passive", "defense"]
	}) 
	
	Registry.register_item("nuclear_launch_codes", {
		scene = preload("res://equipment/n/nuclear_launch_codes/nuclear_launch_codes.tscn"),
		shape = [
			[true , true , true ],
		],
		stats = {
			damage_0 = 25,
			status_applied_0 = 10
		},
		passive_ability = {
			fatigue_start = func(grid, this):
				var enemy = grid.get_enemy()
				var damage_0 = grid.get_item_stat(this, "damage_0")
				damage_0["item_source"] = this
				grid.attack(enemy, damage_0)
				var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
				enemy.add_status("poison", status_applied_0)
				this["disabled"] = true
				this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "weapon", "offense"]
	}) 
	
	Registry.register_item("skull", {
		scene = preload("res://equipment/s/skull/skull.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		passive_ability = {
			stat_modifiers = func(stat, modifiers, grid, _this):
				if stat == "multitasking":
					var hp = grid.get_stat("health")["final"]
					var max_hp = grid.get_stat("max_health")["final"]
					if hp <= max_hp * 0.5:
						modifiers["base"] += 1},
		tags = ["treasure_loot", "passive"]
	}) 
	
	Registry.register_item("bones", {
		scene = preload("res://equipment/b/bones/bones.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		stats = {
			health_gain_0 = 50
		},
		passive_ability = {
			battle_start = func(grid, this):
				var health_gain_0 = grid.get_item_stat(this, "health_gain_0")
				grid.add_stat("max_health", health_gain_0["final"])
				this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense"]
	}) 
	
	Registry.register_item("trumpet", {
		scene = preload("res://equipment/t/trumpet/trumpet.tscn"),
		shape = [
			[true , true , true ],
		],
		stats = {
			uses = 7,
			status_applied_0 = 1
		},
		active_requirement = func(grid, this):
			return grid.get_item_stat(this, "uses")["final"] >= 1,
		active_ability = func(grid, this):
			var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
			grid.add_status("strength", status_applied_0)
			grid.add_item_stat(this, "uses", -1, "base"),
		passive_ability = {
			item_stat_modifiers = func(stat, modifiers, grid, _item, this):
				if stat.substr(0, 7) == "damage_" and grid.get_item_stat(this, "uses")["final"] == 0:
					modifiers["add_mult"] += 0.77},
		tags = ["treasure_loot", "active", "scaling"]
	})
	
	Registry.register_item("regenerative_tissue", {
		scene = preload("res://equipment/r/regenerative_tissue/regenerative_tissue.tscn"),
		shape = [
			[true , false, false],
			[true , true , true ],
			[false, false, true ],
		],
		stats = {
			odds_0 = 30,
			status_applied_0 = 3
		},
		passive_ability = {
			damage_taken = func(damage, grid, this):
				if damage.get("attack") and grid.roll_item_chance("odds_0", this):
					var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
					grid.add_status("regeneration", status_applied_0)
					this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense", "scaling"],
	})
	
	Registry.register_item("shovel", {
		scene = preload("res://equipment/s/shovel/shovel.tscn"),
		shape = [
			[true ],
			[true ],
			[true ],
			[true ],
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
			generate_loot = func(loot, grid, _this):
				grid.get_node("/root/Game").items_from_pool(loot, "treasure_loot", 1)},
		tags = ["treasure_loot", "active", "offense", "economy"]
	}) 
	
	Registry.register_item("slots", {
		scene = preload("res://equipment/s/slots/slots.tscn"),
		shape = [
			[true , true , true ],
		],
		stats = {
			odds_0 = 40,
			damage_0 = 8,
			shield_gain_0 = 8,
			status_applied_0 = 1,
		},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			if grid.roll_item_chance("odds_0", this):
				var damage_0 = grid.get_item_stat(this, "damage_0")
				damage_0["item_source"] = this
				grid.attack(enemy, damage_0)
			if grid.roll_item_chance("odds_0", this):
				var shield_gain_0 = grid.get_item_stat(this, "shield_gain_0")
				grid.recover_shield(shield_gain_0)
			if grid.roll_item_chance("odds_0", this):
				if Registry.status_tag_lists.has("debuff"):
					var status = Registry.status_tag_lists["debuff"].pick_random()
					var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
					enemy.add_status(status, status_applied_0)
			if grid.roll_item_chance("odds_0", this):
				if Registry.status_tag_lists.has("buff"):
					var status = Registry.status_tag_lists["buff"].pick_random()
					var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
					grid.add_status(status, status_applied_0),
		tags = ["treasure_loot", "active", "offense", "defense", "scaling"]
	}) 
	
	Registry.register_item("sheet_metal", {
		scene = preload("res://equipment/s/sheet_metal/sheet_metal.tscn"),
		shape = [
			[false, true , true ],
			[true , true , false],
		],
		stats = {
			odds_0 = 30,
		},
		passive_ability = {
			damage_taken_modifiers = func(damage, grid, this):
				if grid.roll_item_chance("odds_0", this):
					damage["flat"] -= 3
					this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense"]
	})
	
	Registry.register_item("poker_chip", {
		scene = preload("res://equipment/p/poker_chip/poker_chip.tscn"),
		shape = [
			[true ],
		],
		passive_ability = {
			item_stat_modifiers = func(stat, modifiers, _grid, _item, _this):
				if stat.substr(0, 5) == "odds_":
					modifiers["add_mult"] += 0.1},
		tags = ["treasure_loot", "passive"]
	}) 
	
	Registry.register_item("alien_beacon", {
		scene = preload("res://equipment/a/alien_beacon/alien_beacon.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		connections = [
			{
				active = preload("res://ui/clubs_connection_active.tscn"),
				inactive = preload("res://ui/clubs_connection_inactive.tscn"),
				shape = [
					[false, true , true , true , true , false],
					[true , true , true , true , true , true ],
				],
				offset = Vector2i(-2, 2)
			}
		],
		stats = {
			status_applied_0 = 1,
		},
		passive_ability = {
			fatigue_start = func(grid, this):
				for i in grid.get_connected_items(this, 0):
					if Registry.status_tag_lists.has("buff"):
						var status = Registry.status_tag_lists["buff"].pick_random()
						var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
						grid.add_status(status, status_applied_0)
				this["disabled"] = true
				this["item_scene"].pop(),
			item_stat_modifiers = func(stat, modifiers, grid, item, this):
				if stat.substr(0, 15) == "status_applied_" and grid.get_connected_items(this, 0).has(item):
					modifiers["base"] += 1},
		tags = ["treasure_loot", "passive", "utility"]
	})
	
	Registry.register_item("ray_gun", {
		scene = preload("res://equipment/r/ray_gun/ray_gun.tscn"),
		shape = [
			[true , true ],
			[true , false],
		],
		stats = {
			damage_0 = 5,
			status_applied_0 = 1,
		},
		active_requirement = func(grid, this):
			var charge = grid.get_item_stat(this, "charge")["final"]
			return is_equal_approx(charge, 16.0) or charge > 16.0,
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			for i in 3:
				var damage_0 = grid.get_item_stat(this, "damage_0")
				damage_0["item_source"] = this
				grid.attack(enemy, damage_0)
				if Registry.status_tag_lists.has("debuff"):
					var status = Registry.status_tag_lists["debuff"].pick_random()
					var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
					enemy.add_status(status, status_applied_0),
		passive_ability = {
			game_tick = func(tick, grid, this):
				grid.add_item_stat(this, "charge", tick, "base")},
		tags = ["treasure_loot", "active", "weapon", "offense", "scaling"]
	}) 
	
	Registry.register_item("money_bag", {
		scene = preload("res://equipment/m/money_bag/money_bag.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		stats = {
			health_gain_0 = 25
		},
		passive_ability = {
			generate_loot = func(_loot, grid, _this):
				grid.add_cash(2),
			battle_start = func(grid, this):
				if grid.cash >= 25:
					var health_gain_0 = grid.get_item_stat(this, "health_gain_0")
					grid.add_stat("max_health", health_gain_0["final"])
					grid.recover_health(health_gain_0)
					this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense", "economy"]
	})
	
	Registry.register_item("top_hat", {
		scene = preload("res://equipment/t/top_hat/top_hat.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		passive_ability = {
			generate_loot = func(_loot, grid, _this):
				grid.add_cash(2),
			item_stat_modifiers = func(stat, modifiers, grid, _item, _this):
				if stat.substr(0, 5) == "odds_":
					modifiers["add_mult"] += 0.01 * grid.cash},
		tags = ["treasure_loot", "passive", "economy"]
	}) 
	
	Registry.register_item("adrenochrome", {
		scene = preload("res://equipment/a/adrenochrome/adrenochrome.tscn"),
		shape = [
			[true , true ],
		],
		stats = {
			status_applied_0 = 1
		},
		passive_ability = {
			battle_start = func(grid, this):
				var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
				grid.add_status("regeneration", status_applied_0)
				grid.add_stat("fatigue", -2)
				this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense"]
	}) 
	
	Registry.register_item("forcefield_generator", {
		scene = preload("res://equipment/f/forcefield_generator/forcefield_generator.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		passive_ability = {
			game_tick = func(tick, grid, this):
				grid.add_item_stat(this, "charge", tick, "base"),
			damage_taken_modifiers = func(damage, grid, this):
				var charge = grid.get_item_stat(this, "charge")["final"]
				if charge < 8.0 and not is_equal_approx(charge, 8.0):
					damage["mult_mult"] *= 0.6
					this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense"]
	})
	
	Registry.register_item("tractor_beam", {
		scene = preload("res://equipment/t/tractor_beam/tractor_beam.tscn"),
		shape = [
			[true , true ],
			[true , true ],
			[true , true ],
		],
		stats = {
			status_applied_0 = 2
		},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
			enemy.add_status("haste", -1)
			enemy.add_status("slow", status_applied_0),
		tags = ["treasure_loot", "active", "defense", "scaling"]
	}) 
	
	Registry.register_item("complex_electronics", {
		scene = preload("res://equipment/c/complex_electronics/complex_electronics.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		connections = [
			{
				active = preload("res://ui/diamonds_connection_active.tscn"),
				inactive = preload("res://ui/diamonds_connection_inactive.tscn"),
				shape = [
					[true , true ],
					[true , true ],
					[false, false],
					[false, false],
					[true , true ],
					[true , true ],
				],
				offset = Vector2i(0, -2)
			}
		],
		passive_ability = {
			stat_modifiers = func(stat, modifiers, _grid, _this):
				if stat == "stun_recieved":
					modifiers["mult_mult"] *= 0.5,
			item_stat_modifiers = func(stat, modifiers, grid, item, this):
				if stat.substr(0, 7) == "damage_" and grid.get_connected_items(this, 0).has(item):
					modifiers["base"] += 2},
		tags = ["treasure_loot", "passive", "offense"]
	})
	
	Registry.register_item("crank", {
		scene = preload("res://equipment/c/crank/crank.tscn"),
		shape = [
			[true ],
			[true ],
			[true ],
		],
		stats = {
			status_applied_0 = 2,
			uses = 5,
		},
		active_requirement = func(grid, this):
			return grid.get_item_stat(this, "uses")["final"] >= 1,
		active_ability = func(grid, this):
			var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
			grid.add_status("haste", status_applied_0)
			grid.add_item_stat(this, "uses", -1),
		tags = ["treasure_loot", "active", "scaling", "utility"]
	}) 
	
	Registry.register_item("leftovers", {
		scene = preload("res://equipment/l/leftovers/leftovers.tscn"),
		shape = [
			[true ],
			[true ],
		],
		stats = {
			health_gain_0 = 25,
			status_applied_0 = 2,
		},
		passive_ability = {
			battle_start = func(grid, this):
				var health_gain_0 = grid.get_item_stat(this, "health_gain_0")
				grid.add_stat("max_health", health_gain_0["final"])
				grid.recover_health(health_gain_0)
				var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
				grid.add_status("poison", status_applied_0)
				this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense", "utility"]
	}) 
	
	Registry.register_item("pox", {
		scene = preload("res://equipment/p/pox/pox.tscn"),
		shape = [
			[true ],
			[true ],
		],
		stats = {
			odds_0 = 25,
			status_applied_0 = 1,
		},
		passive_ability = {
			battle_start = func(grid, this):
				var enemy = grid.get_enemy()
				var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
				enemy.add_status("poison", status_applied_0)
				this["item_scene"].pop(),
			generate_loot = func(loot, grid, this):
				if grid.roll_item_chance("odds_0", this):
					loot.append("pox")},
		tags = ["treasure_loot", "passive", "offense", "economy"]
	})
	
	Registry.register_item("fly", {
		scene = preload("res://equipment/f/fly/fly.tscn"),
		shape = [
			[true ],
		],
		stats = {
			status_applied_0 = 3
		},
		active_requirement = func(grid, _this):
			return grid.statuses.has("poison"),
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
			enemy.add_status("poison", status_applied_0),
		tags = ["treasure_loot", "active", "offense", "scaling"]
	})
	
	Registry.register_item("iron_helmet", {
		scene = preload("res://equipment/i/iron_helmet/iron_helmet.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		stats = {
			shield_gain_0 = 25,
		},
		passive_ability = {
			stat_modifiers = func(stat, modifiers, _grid, _this):
				if stat == "stun_recieved":
					modifiers["mult_mult"] *= 0.5,
			battle_start = func(grid, this):
				var shield_gain_0 = grid.get_item_stat(this, "shield_gain_0")
				grid.recover_shield(shield_gain_0)
				this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense"]
	})
	
	Registry.register_item("banner", {
		scene = preload("res://equipment/b/banner/banner.tscn"),
		shape = [
			[true , true ],
			[true , true ],
			[true , true ],
		],
		stats = {
			glory = 0
		},
		passive_ability = {
			item_stat_modifiers = func(stat, modifiers, grid, _item, this):
				if stat.substr(0, 7) == "damage_":
					modifiers["base"] += grid.get_item_stat(this, "glory")["final"],
			item_used = func(_item, grid, this):
				grid.add_item_stat(this, "glory", 2, "base")
				this["item_scene"].pop(),
			rested = func(grid, this):
				grid.set_item_stat(this, "glory", 0)
				this["item_scene"].pop(),},
		tags = ["treasure_loot", "passive", "offense"]
	}) 
	
	Registry.register_item("shrink_drink", {
		scene = preload("res://equipment/s/shrink_drink/shrink_drink.tscn"),
		shape = [
			[true ],
			[true ],
		],
		stats = {
			status_applied_0 = 3,
			uses = 1,
		},
		active_requirement = func(grid, this):
			return grid.get_item_stat(this, "uses")["final"] >= 1,
		active_ability = func(grid, this):
			grid.add_stat("max_health", -25)
			grid.add_stat("health", -25)
			var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
			grid.add_status("dodge", status_applied_0)
			grid.add_status("haste", status_applied_0)
			grid.add_item_stat(this, "uses", -1, "base"),
		tags = ["treasure_loot", "active", "defense", "utility"]
	})
	
	Registry.register_item("grow_cake", {
		scene = preload("res://equipment/g/grow_cake/grow_cake.tscn"),
		shape = [
			[true , true ],
		],
		stats = {
			health_gain_0 = 25,
			status_applied_0 = 3,
			uses = 1,
		},
		active_requirement = func(grid, this):
			return grid.get_item_stat(this, "uses")["final"] >= 1,
		active_ability = func(grid, this):
			var health_gain_0 = grid.get_item_stat(this, "health_gain_0")
			grid.add_stat("max_health", health_gain_0["final"])
			grid.recover_health(health_gain_0)
			var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
			grid.add_status("strength", status_applied_0)
			grid.add_status("slow", status_applied_0)
			grid.add_item_stat(this, "uses", -1, "base"),
		tags = ["treasure_loot", "active", "defense", "offense"]
	})
	
	Registry.register_item("root_of_all_evil", {
		scene = preload("res://equipment/r/root_of_all_evil/root_of_all_evil.tscn"),
		shape = [
			[true ],
			[true ],
		],
		stats = {
			damage_0 = 2
		},
		passive_ability = {
			generate_loot = func(_loot, grid, _this):
				grid.add_cash(2),
			rested = func(grid, this):
				var dealt_damage_0 = grid.get_item_stat(this, "damage_0")
				dealt_damage_0["item_source"] = this
				grid.deal_damage(grid, dealt_damage_0)
				this["item_scene"].pop(),},
		tags = ["treasure_loot", "passive", "economy", "utility"]
	})
	
	Registry.register_item("mecha_beef", {
		scene = preload("res://equipment/m/mecha_beef/mecha_beef.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		stats = {
			shield_gain_0 = 30,
			health_gain_0 = 8,
		},
		passive_ability = {
			battle_start = func(grid, this):
				var shield_gain_0 = grid.get_item_stat(this, "shield_gain_0")
				grid.recover_shield(shield_gain_0)
				this["item_scene"].pop(),
			game_tick = func(tick, grid, this):
				grid.add_item_stat(this, "charge", tick, "base")
				var charge = grid.get_item_stat(this, "charge")["final"]
				if (is_equal_approx(charge, 2.0) or charge > 2.0):
					grid.add_item_stat(this, "charge", -2.0, "base")
					if grid.get_stat("shield")["final"] >= 10:
						grid.add_stat("shield", -10)
						var health_gain_0 = grid.get_item_stat(this, "health_gain_0")
						grid.add_stat("max_health", health_gain_0["final"])
						grid.recover_health(health_gain_0)
						this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense"]
	}) 
	
	Registry.register_item("emerald_tablet", {
		scene = preload("res://equipment/e/emerald_tablet/emerald_tablet.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		connections = [
			{
				active = preload("res://ui/clubs_connection_active.tscn"),
				inactive = preload("res://ui/clubs_connection_inactive.tscn"),
				shape = [
					[true , true ],
					[true , true ],
					[false, false],
					[false, false],
					[true , true ],
					[true , true ],
				],
				offset = Vector2i(0, -2)
			}
		],
		stats = {
			shield_gain_0 = 5,
		},
		passive_ability = {
			item_stat_modifiers = func(stat, modifiers, grid, item, this):
				if stat.substr(0, 15) == "status_applied_" and grid.get_connected_items(this, 0).has(item):
					modifiers["base"] += 1,
			game_tick = func(tick, grid, this):
				grid.add_item_stat(this, "charge", tick, "base")
				var charge = grid.get_item_stat(this, "charge")["final"]
				if (is_equal_approx(charge, 8.0) or charge > 8.0) and grid.get_item_stat(this, "flag")["final"] == 0:
					var statuses = grid.statuses.size()
					if statuses > 0:
						var shield_gain = grid.get_item_stat(this, "shield_gain_0")
						shield_gain["base"] *= statuses
						grid.calculate_modifiers(shield_gain)
						grid.recover_shield(shield_gain)
					grid.add_item_stat(this, "flag", 1, "base")
					this["disabled"] = true
					this["item_scene"].pop() },
		tags = ["treasure_loot", "passive", "defense", "utility"]
	})
	
	Registry.register_item("torch", {
		scene = preload("res://equipment/t/torch/torch.tscn"),
		shape = [
			[true ],
			[true ],
			[true ]
		],
		stats = {
			status_applied_0 = 2,
			uses = 3
		},
		active_requirement = func(grid, this):
			return grid.get_item_stat(this, "uses")["final"] >= 1,
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
			enemy.add_status("exposure", status_applied_0)
			grid.add_item_stat(this, "uses", -1),
		tags = ["treasure_loot", "active", "offense"]
	})
	
	Registry.register_item("evil_eye_charm", {
		scene = preload("res://equipment/e/evil_eye_charm/evil_eye_charm.tscn"),
		shape = [
			[true ],
			[true ],
		],
		stats = {
			status_applied_0 = 1
		},
		passive_ability = {
			battle_start = func(grid, this):
				var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
				grid.add_status("dodge", status_applied_0)
				this["item_scene"].pop(),
			damage_taken_modifiers = func(damage, grid, this):
				if grid.statuses.has("dodge"):
					damage["flat"] -= grid.statuses["dodge"]["stacks"]
					this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense"]
	}) 
	
	Registry.register_item("cyanide", {
		scene = preload("res://equipment/c/cyanide/cyanide.tscn"),
		shape = [
			[true ],
		],
		stats = {
			status_applied_0 = 3
		},
		passive_ability = {
			battle_start = func(grid, this):
				var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
				grid.add_status("strength", status_applied_0)
				grid.progress_fatigue(3)
				this["item_scene"].pop(),
			fatigue_start = func(grid, this):
				grid.set_stat("health", 0)
				this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "food", "offense"]
	})
	
	Registry.register_item("cloak", {
		scene = preload("res://equipment/c/cloak/cloak.tscn"),
		shape = [
			[true , true ],
			[true , true ],
			[true , true ],
		],
		stats = {
			odds_0 = 30,
			status_applied_0 = 1
		},
		passive_ability = {
			damage_taken = func(damage, grid, this):
				if damage.get("attack") and grid.roll_item_chance("odds_0", this):
					var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
					grid.add_status("dodge", status_applied_0)
					this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense"],
	})
	
	Registry.register_item("scythe", {
		scene = preload("res://equipment/s/scythe/scythe.tscn"),
		shape = [
			[true , true ],
			[false, true ],
			[false, true ]
		],
		stats = {
			damage_0 = 8
		},
		active_ability = func(grid, this):
			var enemy = grid.get_enemy()
			var damage_0 = grid.get_item_stat(this, "damage_0")
			damage_0["item_source"] = this
			grid.attack(enemy, damage_0)
			var hp = enemy.get_stat("health")["final"]
			var max_hp = enemy.get_stat("max_health")["final"]
			if hp > 0 and hp < max_hp * 0.25:
				enemy.set_stat("health", 0)
				enemy.text_effect("message_execution", Color.RED),
		tags = ["treasure_loot", "active", "weapon", "offense"]
	}) 
	
	Registry.register_item("ectoplasm", {
		scene = preload("res://equipment/e/ectoplasm/ectoplasm.tscn"),
		shape = [
			[true , true , false],
			[false, true , true ],
		],
		stats = {
			status_applied_0 = 1,
			shield_gain_0 = 5
		},
		passive_ability = {
			battle_start = func(grid, this):
				var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
				grid.add_status("dodge", status_applied_0)
				this["item_scene"].pop(),
			evaded = func(_damage, grid, this):
				var shield_gain_0 = grid.get_item_stat(this, "shield_gain_0")
				grid.recover_shield(shield_gain_0)
				this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense"]
	})
	
	Registry.register_item("wanted_poster", {
		scene = preload("res://equipment/w/wanted_poster/wanted_poster.tscn"),
		shape = [
			[true , true ],
			[true , true ],
		],
		stats = {
			status_applied_0 = 1
		},
		passive_ability = {
			generate_loot = func(_loot, grid, _this):
				if grid.get_node("/root/Game").won_battle:
					grid.add_cash(2),
			battle_start = func(grid, this):
				var enemy = grid.get_enemy()
				var status_applied_0 = grid.get_item_stat(this, "status_applied_0")["final"]
				enemy.add_status("exposure", status_applied_0)
				this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "offense", "economy"]
	})
	
	Registry.register_item("essential_oils", {
		scene = preload("res://equipment/e/essential_oils/essential_oils.tscn"),
		shape = [
			[true , false],
			[true , true ],
		],
		stats = {
			shield_gain_0 = 0,
			health_gain_0 = 0,
		},
		passive_ability = {
			generate_loot = func(_loot, grid, _this):
				grid.add_cash(2),
			game_tick = func(tick, grid, this):
				grid.add_item_stat(this, "charge", tick, "base")
				var charge = grid.get_item_stat(this, "charge")["final"]
				if (is_equal_approx(charge, 2.0) or charge > 2.0):
					grid.add_item_stat(this, "charge", -2.0, "base")
					var health_gain_0 = grid.get_item_stat(this, "health_gain_0")
					grid.recover_health(health_gain_0)
					var shield_gain_0 = grid.get_item_stat(this, "shield_gain_0")
					grid.recover_shield(shield_gain_0)
					this["item_scene"].pop()},
		tags = ["treasure_loot", "passive", "defense", "economy"]
	})
	
	Registry.register_item("first_aid_kit", {
		scene = preload("res://equipment/f/first_aid_kit/first_aid_kit.tscn"),
		shape = [
			[true , true ],
			[true , true ]
		],
		stats = {
			health_gain_0 = 8
		},
		active_requirement = func(grid, _this):
			var hp = grid.get_stat("health")["final"]
			var max_hp = grid.get_stat("max_health")["final"]
			return hp < max_hp or grid.get_statuses_of_tag("debuff").size() > 0,
		active_ability = func(grid, this):
			var health_gain_0 = grid.get_item_stat(this, "health_gain_0")
			grid.recover_health(health_gain_0)
			for status in grid.get_statuses_of_tag("debuff"):
				grid.add_status(status, -1),
		tags = ["treasure_loot", "active", "defense"]
	})
