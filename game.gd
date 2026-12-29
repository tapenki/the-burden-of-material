extends Control

@onready var player_equipment = get_node("PlayerEquipment")
@onready var enemy_equipment = get_node("EnemyEquipment")

var day = 1
var running = false

var lives = 3
var trader_selling: String
var trader_sells = [
	"defense",
	"offense",
	"scaling",
	"utility",
	"economy",
]

var battle: Dictionary
var won_battle = false
var seen_encounters = []
var next_encounter: String

signal battle_initiated()
signal battle_ended()

signal tick(time)

func start_run():
	running = true
	var proceed_button = get_node("ProceedToBattle")
	proceed_button.position += Vector2(0, 120)
	player_equipment.character_sprite.get_node("Cash").visible = true
	get_node("CharacterPicker").visible = false
	get_node("DayCounter").visible = true
	get_node("Restart").visible = true
	update_lives()
	get_node("DayCounter").text = tr("ui_day_counter").format({day = day})

func init_battle(encounter):
	var encounter_data = Registry.encounter_data[encounter]
	battle = {teams = [[player_equipment], [enemy_equipment]], active = true}
	
	#player_equipment.stat_changes.clear()
	player_equipment.team = 0
	player_equipment.target_team = 1
	player_equipment.target_enemy = 0
	player_equipment.add_stat("charge", 0.5)
	
	player_equipment.character_sprite.get_node("LifeBar").visible = true
	player_equipment.character_sprite.get_node("ChargeBar").visible = true
	player_equipment.can_edit = false
	
	enemy_equipment.team = 1
	enemy_equipment.target_team = 0
	enemy_equipment.target_enemy = 0
	
	var enemy_data = encounter_data["enemies"][0]
	
	enemy_equipment.character_sprite.get_node("Title").text = "encounter_" + enemy_data["title"] + "_title"
	enemy_equipment.character_sprite.texture = enemy_data["sprite"]
	enemy_equipment.layout = enemy_data["layout"].duplicate(true)
	enemy_equipment.equipment = enemy_data["equipment"].duplicate(true)
	enemy_equipment.cash = 0
	if enemy_data.has("cash"):
		enemy_equipment.add_cash(enemy_data["cash"])
		enemy_equipment.character_sprite.get_node("Cash").visible = true
	else:
		enemy_equipment.character_sprite.get_node("Cash").visible = false
	
	
	enemy_equipment.visible = true
	enemy_equipment.character_sprite.visible = true
	
	get_node("BattleTimer").visible = true
	get_node("SpeedButton").visible = true
	get_node("RewardBackground").visible = false
	get_node("TraderUI").visible = false
	get_node("ProceedToBattle").visible = false
	
	get_node("DayCounter").text = tr("ui_day_counter").format({day = day})
	
	for team in battle["teams"]:
		for battler in team:
			var cleared_items = []
			for item in battler.equipment:
				if not item.get("equipped", true):
					item["item_scene"].kill()
					cleared_items.append(item)
			for item in cleared_items:
				battler.equipment.erase(item)
			battler.load_grid()
	
	battle_initiated.emit()

func end_battle():
	for team in battle["teams"]:
		for battler in team:
			battler.stat_changes.clear()
			for item in battler.equipment:
				if item.has("stat_changes"):
					item["stat_changes"] = {}
				item["used"] = false
			battler.load_grid()
			#if team.has(player_equipment):
				#pass
				#battler.character_sprite.get_node("LifeBar").visible = false
				#battler.character_sprite.get_node("ChargeBar").visible = false
			#else:
				#battler.visible = false
				#battler.character_sprite.visible = false
	battle_ended.emit()

func win_battle():
	enemy_equipment.character_sprite.get_node("DeathOverlay").visible = true
	get_node("BattleEndLabel").visible = true
	get_node("BattleEndLabel").text = "ui_you_win"
	won_battle = true
	battle["active"] = false
	battle_ended.emit()

func update_lives():
	var i = 0
	for life_texture in player_equipment.character_sprite.get_node("Lives").get_children():
		if i < lives:
			life_texture.visible = true
		else:
			life_texture.visible = false
		i += 1

func lose_battle():
	player_equipment.character_sprite.get_node("DeathOverlay").visible = true
	get_node("BattleEndLabel").visible = true
	get_node("BattleEndLabel").text = "ui_you_lose"
	won_battle = false
	battle["active"] = false
	lives -= 1
	update_lives()
	battle_ended.emit()

func select_encounter():
	if won_battle:
		if Registry.encounter_schedule.has(day + 1):
			day += 1
		next_encounter = Registry.encounter_schedule[day].pick_random()
		seen_encounters = [next_encounter]
	else:
		var valid_encounters = Registry.encounter_schedule[day].duplicate()
		for i in seen_encounters:
			if valid_encounters.has(i):
				valid_encounters.erase(i)
		if valid_encounters.size() > 0:
			next_encounter = valid_encounters.pick_random()
		else:
			next_encounter = Registry.encounter_schedule[day].pick_random()
		seen_encounters.append(next_encounter)

func proceed_to_battle():
	play_sound("Click", 1)
	
	if not running:
		start_run()
		player_equipment.add_cash(10)
	else:
		write_run()
	
	if not next_encounter:
		select_encounter()
	init_battle(next_encounter)

func items_from_pool(list, pool, quantity):
	if not Registry.item_tag_lists.has(pool):
		return
	var valid_items = Registry.item_tag_lists[pool]#.duplicate()
	#for item in list:
	#	valid_items.erase(item)
	for i in quantity:
		if valid_items.size() == 0:
			return
		var chosen_item = valid_items.pick_random()
		list.append(chosen_item)
		#valid_items.erase(chosen_item)

func generate_reward(items):
	var prize_items = []
	for i in items.size():
		var item = items[i]
		var prize_item = {}
		prize_item["type"] = item
		prize_item["rotation"] = 0
		var item_data = Registry.item_data[item]
		var offset = Vector2(item_data["shape"][0].size(), item_data["shape"].size()) * 0.5
		if items.size()== 1:
			prize_item["position"] = Vector2(14, 4) - offset
		else:
			prize_item["position"] = Vector2(0, 2).rotated(TAU/items.size()*i) - offset + Vector2(14, 4)
		prize_item["equipped"] = false
		prize_items.append(prize_item)
		player_equipment.equipment.append(prize_item)
	return prize_items

func proceed_to_rewards():
	play_sound("Click", 1)
	var rewards = []
	var pocket_reward = []
	
	if won_battle:
		if not Registry.encounter_schedule.has(day + 1):
			erase_run()
			get_tree().reload_current_scene()
			return
		
			#get_node("RewardBackground/Title").text = "ui_stolen_goods"
	else:
		if lives <= 0:
			erase_run()
			get_tree().reload_current_scene()
			return
		#else:
			#get_node("RewardBackground/Title").text = "ui_gift_from_grandma"
	
	items_from_pool(rewards, "treasure_loot", 4)
	
	player_equipment.generate_loot.emit([rewards, player_equipment])
	
	generate_reward(rewards)
	
	items_from_pool(pocket_reward, "pockets", 1)
	generate_reward(pocket_reward)
	
	player_equipment.add_cash(3)
	
	trader_selling = trader_sells.pick_random()
	get_node("TraderUI/Product").text = "ui_product_" + trader_selling
	
	for team in battle["teams"]: ## reset battlers
		for battler in team:
			battler.character_sprite.get_node("DeathOverlay").visible = false
			battler.stat_changes.clear()
			for item in battler.equipment:
				if item.has("stat_changes"):
					item["stat_changes"] = {}
				item["used"] = false
				item["destroyed"] = false
				item["disabled"] = false
			for status in battler.statuses.keys():
				battler.remove_status(status)
			battler.load_grid()
			#if team.has(player_equipment):
			#	battler.character_sprite.get_node("LifeBar").visible = false
			#	battler.character_sprite.get_node("ChargeBar").visible = false
			if not team.has(player_equipment):
				battler.visible = false
				battler.character_sprite.visible = false
	
	get_node("RewardBackground").visible = true
	get_node("ProceedToBattle").visible = true
	get_node("TraderUI").visible = true
	get_node("BattleTimer").visible = false
	get_node("SpeedButton").visible = false
	get_node("BattleEndLabel").visible = false
	player_equipment.can_edit = true
	
	select_encounter()
	get_node("ProceedToBattle/NextEncounter").visible = true
	get_node("ProceedToBattle/NextEncounter").text = tr("ui_next_encounter").format({encounter = tr("encounter_" + next_encounter + "_title")})
	
	write_run()

func buy_from_trader():
	play_sound("Click", 1)
	if player_equipment.cash >= 10:
		player_equipment.add_cash(-10)
		var bought = []
		items_from_pool(bought, trader_selling, 3)
		var given = generate_reward(bought)
		for item in given:
			player_equipment.load_item(item)
		write_run()

func _ready() -> void:
	read_run()

func _physics_process(_delta: float) -> void:
	if not battle.get("active"):
		return
	tick.emit(0.05)
	
	var enemy_dead = true
	var enemy_health = 0
	var player_dead = true
	var player_health = 0
	for team in battle["teams"]:
		for battler in team:
			if team.has(player_equipment):
				player_health += battler.get_stat("health")["final"]
				if battler.get_stat("health")["final"] > 0:
					player_dead = false
			else:
				enemy_health += battler.get_stat("health")["final"]
				if battler.get_stat("health")["final"] > 0:
					enemy_dead = false
	if enemy_dead and player_dead:
		if player_health < enemy_health:
			lose_battle()
		else:
			win_battle()
	elif enemy_dead:
		win_battle()
	elif player_dead:
		lose_battle()

func play_sound(sound, pitch = 1.0):
	var sound_node = get_node_or_null("Sounds/"+sound)
	if sound_node:
		sound_node.pitch_scale = pitch
		sound_node.play()

func erase_run(savepath = "user://run_save"):
	DirAccess.remove_absolute(savepath)

func write_run(savepath = "user://run_save"):
	var save_items = []
	for item in player_equipment.equipment:
		var save_item = {
			"type" = item["type"],
			"position" = item["position"],
			"rotation" = item["rotation"],
			"equipped" = item.get("equipped", true)
		}
		save_items.append(save_item)
	var save_data = {
		"version" = ProjectSettings.get_setting("application/config/version"),
		"day" = day,
		"won_battle" = won_battle,
		"lives" = lives,
		"trader_selling" = trader_selling,
		"seen_encounters" = seen_encounters,
		"next_encounter" = next_encounter,
		"character" = player_equipment.character,
		"cash" = player_equipment.cash,
		"layout" = player_equipment.layout,
		"equipment" = save_items,
	}
	var save_file = FileAccess.open(savepath, FileAccess.WRITE)
	save_file.store_var(save_data)

func read_run(savepath = "user://run_save"):
	if not FileAccess.file_exists(savepath):
		return false
	var save_file = FileAccess.open(savepath, FileAccess.READ)
	var save_data = save_file.get_var()
	if save_data["version"] != ProjectSettings.get_setting("application/config/version"):
		return false
	day = save_data["day"]
	won_battle = save_data["won_battle"]
	lives = save_data["lives"]
	trader_selling = save_data["trader_selling"]
	seen_encounters = save_data["seen_encounters"]
	next_encounter = save_data["next_encounter"]
	player_equipment.character = save_data["character"]
	player_equipment.cash = save_data["cash"]
	player_equipment.equipment = save_data["equipment"]
	player_equipment.layout = save_data["layout"]
	start_run() ## bit of a jank right here
	var character_data = Registry.character_data[save_data["character"]]
	player_equipment.character_sprite.get_node("Title").text = "character_" + save_data["character"] + "_title"
	player_equipment.character_sprite.texture = character_data["sprite"]
	get_node("RewardBackground").visible = true
	get_node("ProceedToBattle").visible = true
	get_node("ProceedToBattle/NextEncounter").visible = true
	get_node("ProceedToBattle/NextEncounter").text = tr("ui_next_encounter").format({encounter = tr("encounter_" + next_encounter + "_title")})
	get_node("TraderUI").visible = true
	get_node("TraderUI/Product").text = "ui_product_" + trader_selling
	player_equipment.load_grid()
	player_equipment.add_cash(0)
	return true
