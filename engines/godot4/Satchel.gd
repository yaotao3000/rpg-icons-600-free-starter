extends Node2D
## Standalone desktop demo. Reads the free PNGs directly from the unpacked repository.
var names: Array[String] = []
var tiers: Array[String] = []
var icons: Array[Texture2D] = []
var marks: Dictionary = {}
var selected := 0
var portrait := TextureRect.new()
var ring := ReferenceRect.new()
var item := Label.new()
var category := Label.new()
var action := Button.new()
var counter := Label.new()
var grid := GridContainer.new()

func position_control(ctrl: Control, x: int, y: int, w: int, h: int) -> void:
	ctrl.position = Vector2(x,y)
	ctrl.size = Vector2(w,h)
	add_child(ctrl)

func caption(label: Label, value: String, x: int, y: int, w: int, pt: int, color: String) -> void:
	label.text = value
	label.add_theme_font_size_override("font_size", pt)
	label.add_theme_color_override("font_color", Color(color))
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	position_control(label, x,y,w,52)

func choose(i: int) -> void:
	selected = i
	portrait.texture = icons[i]
	category.text = tiers[i].to_upper()
	item.text = names[i]
	item.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	action.text = "Unpin item" if marks.has(i) else "Pin item"
	counter.text = "%02d / 60    •    %d pinned" % [i+1,marks.size()]
	ring.position = grid.position + grid.get_child(i).position - Vector2(4,4)

func toggle_pin() -> void:
	if marks.has(selected):
		marks.erase(selected)
	else:
		marks[selected] = true
	grid.get_child(selected).modulate = Color(0.5,1,0.78) if marks.has(selected) else Color.WHITE
	choose(selected)

func _ready() -> void:
	RenderingServer.set_default_clear_color(Color("101a1d"))
	var panel := ColorRect.new()
	panel.color = Color("1a282a")
	position_control(panel, 937,112,303,598)
	caption(Label.new(), "S M A L L   H O U R S      /      F I E L D   S A T C H E L", 40,38,862,23,"efcb88")
	caption(Label.new(), "SELECT AN ITEM   /   PIN YOUR FAVORITES", 40,718,862,16,"91b8ad")
	caption(counter, "", 935,38,308,20,"a7ded1")
	caption(category, "", 944,144,287,17,"accbc3")
	caption(item, "", 944,413,287,26,"ffe3b4")
	portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	position_control(portrait, 1001,217,176,176)
	position_control(action, 982,563,211,61)
	action.pressed.connect(toggle_pin)
	grid.columns = 10
	grid.add_theme_constant_override("h_separation",10)
	grid.add_theme_constant_override("v_separation",14)
	position_control(grid,40,140,870,538)
	var base := ProjectSettings.globalize_path("res://").path_join("../../framed").simplify_path()
	for group in DirAccess.get_directories_at(base):
		for file in DirAccess.get_files_at(base.path_join(group)):
			if not file.ends_with(".png"):
				continue
			var img := Image.load_from_file(base.path_join(group).path_join(file))
			if img == null or img.get_size() != Vector2i(128,128):
				push_error(file)
				get_tree().quit(1)
				return
			var i := icons.size()
			var slot := TextureButton.new()
			slot.ignore_texture_size = true
			slot.stretch_mode = TextureButton.STRETCH_SCALE
			slot.custom_minimum_size = Vector2(78,78)
			slot.texture_normal = ImageTexture.create_from_image(img)
			slot.pressed.connect(choose.bind(i))
			slot.focus_entered.connect(choose.bind(i))
			grid.add_child(slot)
			icons.append(slot.texture_normal)
			tiers.append(group)
			names.append(file.get_basename().trim_prefix(group + "-").capitalize())
			slot.tooltip_text = names[i]
	if icons.size() != 60:
		push_error("Expected 60 slots. Unpack the entire ZIP and retain framed/.")
		get_tree().quit(1)
		return
	ring.editor_only = false
	ring.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ring.border_width = 2
	ring.border_color = Color("f9d189")
	position_control(ring,0,0,86,86)
	await get_tree().process_frame
	choose(37)
	if OS.get_cmdline_user_args().has("--check"):
		for i in icons.size():
			choose(i)
			toggle_pin()
			assert(marks.has(i) and portrait.texture == icons[i])
			toggle_pin()
		print("PASS • 60 icons / 60 pins / 60 unpins")
		get_tree().quit()
