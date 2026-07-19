if (!surface_exists(surf)) {
	surf = surface_create(1920, 1080, surface_rgba4unorm);
}

surface_set_target(surf);
//draw_clear_alpha(0, 0);

draw_circle(mouse_x, mouse_y, 32, false);
//draw_text(8, 8, "Can you see me?");
surface_reset_target();

GMSpout2SendSurface(surf);
//GMSpout2SendTexture(0, surface_get_texture(application_surface));

draw_surface(surf, 0, 0);

draw_text(8, 8, "This you can definitely see");

draw_text(8, 24, $"FPS: {GMSpout2GetFPS()}, Frame: {GMSpout2GetFrame()}, Game FPS: {fps}/{fps_real}\nInitialized: {GMSpout2IsInitialized()}\nName: {GMSpout2GetSenderName()}\nWidth: {GMSpout2GetWidth()}\nHeight: {GMSpout2GetHeight()}\nFrame Count Enabled: {GMSpout2IsFrameCountEnabled()}");