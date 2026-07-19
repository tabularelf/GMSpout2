/*/// @macro {String} Path to the GMD3D11 dynamic library.
/// Default value is "GMD3D11.dll".
#macro GMSpout2_PATH "GMSpout2.dll"

/// @macro {Bool} Expands to `true` if GMD3D11 is supported on the current
/// platform.
#macro GMD3D11_IS_SUPPORTED (os_type == os_windows)

/*
/// @func d3d11_texture_set_stage_vs(_slot, _texture)
///
/// @desc Passes a texture to a vertex shader.
///
/// @param {Real} _slot The vertex texture slot index. Must be in range
/// 0..{@link D3D11_COMMONSHADER_INPUT_RESOURCE_SLOT_COUNT}-1.
/// @param {Pointer.Texture} _texture The texture to pass.
///
/// @return {Real} Returns 1 on success or 0 on fail.
function d3d11_texture_set_stage_vs(_slot, _texture)
{
	static _fn = external_define(
		GMSpout2_PATH, "d3d11_texture_set_stage_vs", dll_cdecl, ty_real,
		1, ty_real);
	texture_set_stage(0, _texture);
	return external_call(_fn, _slot);
}

/// @func texture_set_stage_vs(_slot, _texture)
///
/// @desc If GMD3D11 is supported, then uses {@link d3d11_texture_set_stage_vs}
/// to pass a texture to a vertex shader, otherwise uses `texture_set_stage`
/// (which should work on OpenGL platforms).
///
/// @param {Real} _slot The vertex texture slot index. Must be in range 0..7.
/// @param {Pointer.Texture} _texture The texture to pass.
///
/// @see GMD3D11_IS_SUPPORTED
function texture_set_stage_vs(_slot, _texture)
{
	gml_pragma("forceinline");
	if (GMD3D11_IS_SUPPORTED)
	{
		d3d11_texture_set_stage_vs(_slot, _texture);
		return;
	}
	texture_set_stage(_slot, _texture);
}

/// @func d3d11_texture_set_stage_ps(_slot, _texture)
///
/// @desc Passes a texture to a pixel shader.
///
/// @param {Real} _slot The pixel texture slot index. Must be in range
/// 0..{@link D3D11_COMMONSHADER_INPUT_RESOURCE_SLOT_COUNT}-1.
/// @param {Pointer.Texture} _texture The texture to pass.
///
/// @return {Real} Returns 1 on success or 0 on fail.
function d3d11_texture_set_stage_ps(_slot, _texture)
{
	static _fn = external_define(
		GMSpout2_PATH, "d3d11_texture_set_stage_ps", dll_cdecl, ty_real,
		1, ty_real);
	texture_set_stage(0, _texture);
	return external_call(_fn, _slot);
}*/

////////////////////////////////////////////////////////////////////////////////
// Initialize the library
/*
if (GMD3D11_IS_SUPPORTED)
{
	var _init = external_define(
		GMSpout2_PATH, "d3d11_init", dll_cdecl, ty_real, 2, ty_string, ty_string);
	var _osInfo = os_get_info();
	var _device = _osInfo[? "video_d3d11_device"];
	var _context = _osInfo[? "video_d3d11_context"];
	show_debug_message($"Init: {external_call(_init, _device, _context)}");
	ds_map_destroy(_osInfo);
	GMSpout2SetFormat();
}

function GMSpout2SendImage(_buffer, _width, _height)
{
	gml_pragma("forceinline");
	static _fn = external_define(
		GMSpout2_PATH, "GMSpout2SendImage", dll_cdecl, ty_real, 
		3, ty_string, ty_real, ty_real
	);

	return external_call(_fn, buffer_get_address(_buffer), _width, _height);
}

function GMSpout2SendSurface(_surf, _x = 0, _y = 0, _width = surface_get_width(_surf), _height = surface_get_height(_surf))
{
	return GMSpout2SendTexture(surface_get_texture(_surf), _x, _y, _width, _height);
}

function GMSpout2SendSprite(_sprite, _index)
{
	var _uvs = sprite_get_uvs(_sprite, _index);
	var _texture = sprite_get_texture(_sprite, _index);
	_uvs[0] /= texture_get_texel_width(_texture);
	_uvs[1] /= texture_get_texel_height(_texture);
	_uvs[2] /= texture_get_texel_width(_texture);
	_uvs[3] /= texture_get_texel_height(_texture);
	return GMSpout2SendTexture(_texture, _uvs[0], _uvs[1], _uvs[2], _uvs[3]);
}

function GMSpout2SetSenderName(_name) {
	gml_pragma("forceinline");
	static _fn = external_define(
		GMSpout2_PATH, "GMSpout2SetSenderName", dll_cdecl, ty_real, 
		1, ty_string
	);

	return external_call(_fn, _name);
}

function GMSpout2GetFPS() {
	gml_pragma("forceinline");
	static _fn = external_define(
		GMSpout2_PATH, "GMSpout2GetFPS", dll_cdecl, ty_real, 
		0
	);

	return external_call(_fn);
}

function GMSpout2IsInitialized() {
	gml_pragma("forceinline");
	static _fn = external_define(
		GMSpout2_PATH, "GMSpout2IsInitialized", dll_cdecl, ty_real, 
		0
	);

	return external_call(_fn);
}

function GMSpout2GetFrame() {
	gml_pragma("forceinline");
	static _fn = external_define(
		GMSpout2_PATH, "GMSpout2GetFrame", dll_cdecl, ty_real, 
		0
	);

	return external_call(_fn);
}

function GMSpout2SetFormat() {
	gml_pragma("forceinline");
	static _fn = external_define(
		GMSpout2_PATH, "GMSpout2SetFormat", dll_cdecl, ty_real, 
		0
	);

	return external_call(_fn);
}