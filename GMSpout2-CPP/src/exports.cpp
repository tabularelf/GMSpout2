#include <d3d11.h>

#include "SpoutDX.h"

#define GM_EXPORT extern "C" __declspec (dllexport)

spoutDX gSpout;

ID3D11Device* gDevice;

ID3D11DeviceContext* gContext;

GM_EXPORT double __GMSpout2InitDLL(void* device, void* context)
{
	gDevice = (ID3D11Device*)device;
	gContext = (ID3D11DeviceContext*)context;
	
	if (!gSpout.OpenDirectX11(gDevice))
		return 0.0;
	
	return 1.0;
}

GM_EXPORT double GMSpout2IsInitialized()
{
	return gSpout.IsInitialized() ? 1.0 : 0.0;
}

GM_EXPORT double GMSpout2SetSenderName(const char* name)
{
    return gSpout.SetSenderName(name) ? 1.0 : 0.0;
}

GM_EXPORT double GMSpout2GetFPS(const char* name)
{
    return (double)gSpout.GetFps();
}

GM_EXPORT double GMSpout2GetFrame(const char* name)
{
    return (double)gSpout.GetFrame();
}



GM_EXPORT double __GMSpout2SetFormat(double format)
{
	int gm_format = (int)format;
	DXGI_FORMAT dxFormat;
	switch(gm_format) {
		case 4: dxFormat = DXGI_FORMAT_B8G8R8A8_UNORM; break;
		case 8: dxFormat = DXGI_FORMAT_R16G16B16A16_FLOAT; break;
		default: return 0.0;
	}
    gSpout.SetSenderFormat(dxFormat);
    return 1.0;
}

GM_EXPORT double GMSpout2SendImage(char* address, double width, double height)
{
	unsigned char* pBuffer = (unsigned char*)address;
	unsigned int i_width = static_cast<unsigned int>(width);
	unsigned int i_height = static_cast<unsigned int>(height);
	return gSpout.SendImage(pBuffer, i_width, i_height) ? 1.0 : 0.0;
}

GM_EXPORT double GMSpout2SendTextureFromGM(double xoffset, double yoffset, double width, double height)
{
	bool result = false;
	
	unsigned int i_xoffset = static_cast<unsigned int>(xoffset);
	unsigned int i_yoffset = static_cast<unsigned int>(yoffset);
	unsigned int i_width = static_cast<unsigned int>(width);
	unsigned int i_height = static_cast<unsigned int>(height);
	
	ID3D11ShaderResourceView* srv = nullptr;
	gContext->PSGetShaderResources(0, 1, &srv);

	if (srv)
	{
		ID3D11Resource* resource = nullptr;
		srv->GetResource(&resource);
	
		ID3D11Texture2D* texture = nullptr;
		if (SUCCEEDED(resource->QueryInterface(
			__uuidof(ID3D11Texture2D),
			(void**)&texture)))
		{
			result = gSpout.SendTexture(texture, i_xoffset, i_yoffset, i_width, i_height);
			texture->Release();
		}
	
		resource->Release();
		srv->Release();
	}
	
	return result ? 1.0 : 0.0;
}

GM_EXPORT double __GMSpout2Destroy()
{
    gSpout.ReleaseSender();
    gSpout.CloseDirectX11();

    gDevice = nullptr;
    gContext = nullptr;

    return 1.0;
}

GM_EXPORT const char* GMSpout2GetSenderName()
{
	return (char*)gSpout.GetName();
}

GM_EXPORT double GMSpout2GetWidth()
{
	return (double)gSpout.GetWidth();
}

GM_EXPORT double GMSpout2GetHeight()
{
	return (double)gSpout.GetHeight();
}

GM_EXPORT double GMSpout2SendBackBuffer()
{
	return gSpout.SendBackBuffer() ? 1.0 : 0.0;
}

GM_EXPORT double GMSpout2IsFrameCountEnabled()
{
	return gSpout.IsFrameCountEnabled() ? 1.0 : 0.0;
}

GM_EXPORT double GMSpout2SetFrameSync(const char* senderName)
{
	gSpout.SetFrameSync(senderName);
	return 1.0;
}

GM_EXPORT double GMSpout2WaitFrameSync(const char* senderName, double timeout)
{
	DWORD dwTimeout = (DWORD)timeout;
	gSpout.WaitFrameSync(senderName, dwTimeout);
	return 1.0;
}

GM_EXPORT double GMSpout2DisableFrameCount()
{
	gSpout.DisableFrameCount();
	return 1.0;
}