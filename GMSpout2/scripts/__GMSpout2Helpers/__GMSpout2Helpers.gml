/// @param {id.buffer} buffer Buffer to send
/// @param {constant.SurfaceFormatType} format The surface format to use. Supports surface_rgba8unorm or surface_rgba16float.
/// @param {real} width Width of image
/// @param {real} height Height of image
function GMSpout2SendBuffer(_buffer, _format, _width, _height) {
	GMSpout2SetFormat(_format);
	return bool(GMSpout2SendImage(buffer_get_address(_buffer), _width, _height));
}

/// @param {id.buffer} texture Texture id to send
/// @param {real} xoffset x start of image
/// @param {real} yoffset y start of image
/// @param {real} width Width of image
/// @param {real} height Height of image
function GMSpout2SendTexture(_texture, _x, _y, _width, _height) {
	texture_set_stage(0, _texture);
	return bool(GMSpout2SendTextureFromGM(_x, _y, _width, _height));
}

/// @param {Asset.GMSprite} texture sprite id to send
/// @param {real} index index of sprite
function GMSpout2SendSprite(_sprite, _index) {
	var _uvs = sprite_get_uvs(_sprite, _index);
	var _texture = sprite_get_texture(_sprite, _index);
	var _texelWidth = texture_get_texel_width(_texture);
	var _texelHeight = texture_get_texel_height(_texture);
	_uvs[0] /= _texelWidth;
	_uvs[1] /= _texelHeight;
	_uvs[2] /= _texelWidth;
	_uvs[3] /= _texelHeight;
	GMSpout2SetFormat(surface_rgba8unorm);
	return bool(GMSpout2SendTexture(_texture, _uvs[0], _uvs[1], _uvs[2], _uvs[3]));
}

/// @param {id.surface} texture Surface id to send
/// @param {real} xoffset x start of image
/// @param {real} yoffset y start of image
/// @param {real} width Width of image
/// @param {real} height Height of image
function GMSpout2SendSurface(_surf, _x = 0, _y = 0, _width = surface_get_width(_surf), _height = surface_get_height(_surf)) {
	GMSpout2SetFormat(surface_get_format(_surf));
	return GMSpout2SendTexture(surface_get_texture(_surf), _x, _y, _width, _height);
}

/// @param {constant.SurfaceFormatType} format The surface format to use. Supports surface_rgba8unorm or surface_rgba16float.
function GMSpout2SetFormat(_format) {
	return bool(__GMSpout2SetFormat(_format));
}

/// @description Starts up Spout2
function GMSpout2Create() {
	static _global = __GMSpout2System();
	if (_global.state) return false;

	var _osInfo = os_get_info();
	var _device = _osInfo[? "video_d3d11_device"];
	var _context = _osInfo[? "video_d3d11_context"];
	var _result = __GMSpout2InitDLL(_device, _context);
	ds_map_destroy(_osInfo);
	if (_result) {
		GMSpout2SetFormat(surface_rgba8unorm);
		_global.state = true;
	}
	return bool(_result);
}

/// @description Stops Spout2.
function GMSpout2Destroy() {
	static _global = __GMSpout2System();
	if (!_global.state) return false;
	return bool(__GMSpout2Destroy());
}

function __GMSpout2System() {
	static _inst = {
		state: false,
	};

	return _inst;
}