# GMSpout2
Spout2 support for GameMaker
DLL from [Spout2](https://github.com/leadedge/Spout2/) (license included with repo/yymps)

## Instructions on use
1. Download and import the package as per the releases tab.
2. Call `GMSpout2Create()` in the create event.
3. Use `GMSpout2SendSprite()`, `GMSpout2SendSurface()`, `GMSpout2SendTexture()` and `GMSpout2SetFormat()`, or `GMSpout2SendBuffer()`
4. When done, call `GMSpout2Destroy()` to terminate the Spout2 session.

Special thanks to [@kraifpatrik](https://github.com/blueburncz/) for GMD3D11 and initial guidance on retrieving textures from GameMaker.
