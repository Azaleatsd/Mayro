var width = sprite_get_width(sprite_index)
var height = sprite_get_height(sprite_index)

for (var i = 0; i < image_xscale; i++) {
    for (var j = 0; j < image_yscale; j++) {
        draw_sprite(sprite_index, image_index, x + i * width, y + j * height);
    }
}