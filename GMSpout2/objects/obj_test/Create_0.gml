surf = -1;
GMSpout2Create();

GMSpout2SetSenderName("Test");

window_set_size(1920, 1080);
surface_resize(application_surface, 1920, 1080);

buffer = buffer_create(128*128*4, buffer_fixed, 1);
var _surf = surface_create(128, 128);
surface_set_target(_surf);
draw_circle(64, 64, 8, false);
surface_reset_target();
buffer_get_surface(buffer, _surf, 0);
surface_free(_surf);