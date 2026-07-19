function GMSpout2SendBuffer(_buffer, _format, _width, _height) {
	GMSpout2SetFormat(_format);
	return GMSpout2SendImage(buffer_get_address(_buffer), _width, _height);
}

function GMSpout2SendTexture(_texture, _x, _y, _width, _height) {
	texture_set_stage(0, _texture);
	return GMSpout2SendTextureFromGM(_x, _y, _width, _height);
}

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
	return GMSpout2SendTexture(_texture, _uvs[0], _uvs[1], _uvs[2], _uvs[3]);
}

function GMSpout2SendSurface(_surf, _x = 0, _y = 0, _width = surface_get_width(_surf), _height = surface_get_height(_surf)) {
	GMSpout2SetFormat(surface_get_format(_surf));
	return GMSpout2SendTexture(surface_get_texture(_surf), _x, _y, _width, _height);
}

function GMSpout2SetFormat(_format) {
	return __GMSpout2SetFormat(_format);
}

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
	return _result;
}

function GMSpout2Destroy() {
	static _global = __GMSpout2System();
	if (!_global.state) return false;
	return __GMSpout2Destroy();
}

function __GMSpout2System() {
	static _inst = {
		state: false,
	};

	return _inst;
}