extends RefCounted
## The pictures on cards (O10): our own models, photographed by dev/faces.gd into art/pics. The rules still write a picture
## as an svg and mark the part that is the creature with data-pic="NAME"; that part is taken out and our photograph put in
## its place, with whatever the rules drew round it (a halo, motes, a glint) laid on top.

const DIR := "res://art/pics/"
static var _shots := {}   # name -> Image, or null when there is none


static func file_of(key: String) -> String:
	return DIR + key.replace(",", "").replace("?", "") + ".png"


static func shot(key: String) -> Image:
	if not _shots.has(key):
		var img: Image = null
		if ResourceLoader.exists(file_of(key)):
			img = (load(file_of(key)) as Texture2D).get_image()
			if img.is_compressed():
				img.decompress()
			img.convert(Image.FORMAT_RGBA8)
		_shots[key] = img
	return _shots[key]


## The picture an svg stands for, px wide, or null if it would not load.
static func texture(svg: String, px: int) -> Texture2D:
	if svg == "":
		return null
	var img: Image = null
	var at := svg.find("<g data-pic=\"")
	if at >= 0:
		var q := at + 13
		img = shot(svg.substr(q, svg.find("\"", q) - q))
		if img:
			img = img.duplicate()
			img.resize(px, px, Image.INTERPOLATE_LANCZOS)
			var rest := svg.substr(0, at) + svg.substr(_end(svg, at))
			if rest.contains("<path") or rest.contains("<circle") or rest.contains("<ellipse"):
				var over := Image.new()
				if over.load_svg_from_string(rest, px / 64.0) == OK and not over.is_empty():
					over.convert(Image.FORMAT_RGBA8)
					over.resize(px, px)
					img.blend_rect(over, Rect2i(0, 0, px, px), Vector2i.ZERO)
	if img == null:
		img = Image.new()
		if img.load_svg_from_string(svg, px / 64.0) != OK:
			return null
	img.generate_mipmaps()
	return ImageTexture.create_from_image(img)


## Where the group that opens at `at` ends.
static func _end(svg: String, at: int) -> int:
	var deep := 0
	var i := at
	while true:
		var o := svg.find("<g", i)
		var c := svg.find("</g>", i)
		if c < 0:
			return svg.length()
		if o >= 0 and o < c:
			if svg[o + 2] in [" ", ">"]:   # <g and not <glyph
				deep += 1
			i = o + 2
		else:
			deep -= 1
			i = c + 4
			if deep == 0:
				return i
	return svg.length()
