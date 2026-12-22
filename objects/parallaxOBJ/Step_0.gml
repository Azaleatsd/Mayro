var camera_x = camera_get_view_x(view_camera) + (camera_get_view_width(view_camera) / 2);
var camera_y = camera_get_view_y(view_camera) + (camera_get_view_height(view_camera) / 2);

x = base_x + (camera_x * parallax)
y = base_y + (camera_y * parallax)