# Graphics Drivers 
## Tiles and Sprites drivers 
 Driver name | Location | Resolution (WxH) | Tiles | Sprites | [[Color|Colors]] [[Palette|Palette Mode]] | [[Cogs|Propeller Lingo#cog]] | Source files 
----|----|----|----|----|----|----|----
COP | On [[Hydra Book|Game Programming for the Propeller Powered Hydra]] CD |   |   |   |   |   | cop_drv_010.spin
[[DK|DK Graphics Driver]] | As part of latest [Dodgy Kong](http://forums.parallax.com/discussion/94733/donkey-kong-now-playable) zip | 256x224 | 32x28 map|8x8 pixels/tile | 34 total <br> Number per line depends on cogs used <br> 16x16 pixels | 4 colors per individual tilehttp://forums.parallax.com/discussion/94733/donkey-kong-now-playable <br> 4 colors per individual sprite | 3+ | sw_dk_gfx_renderer_015.spin sw_dk_tv_drv_022.spin
HEL | On [[Hydra Book|Game Programming for the Propeller Powered Hydra]] CD | 160x192? | 10x12 map <br> 16x16 pixels/tile <br> Horizontally scrollable | 8 total <br> 5 per line <br> 16x16 pixels | 4 colors per individual tile <br> Sprites share palettes of tiles they overlap with | 1 | HEL_GFX_ENGINE_050.spin
JLC Spectrum | [Parallax Hydra forum](http://forums.parallax.com/forums/default.aspx?f=33&m=190254&g=190268#m190268) | 256x192 | 32x24 map <br> 8x8 tiles | No sprites. | 2 colors per individual tile chosen from a palette of 16 plus flashing colors. | 1? | JLC_Spectrum_TV_010.spin
REM | On [[Hydra Book|Game Programming for the Propeller Powered Hydra]] CD |   |   |   |   |   | rem_gfx_engine_017.spin, rem_tv_017.spin
VGA Learning Driver | [Propeller forum](http://forums.parallax.com/forums/default.aspx?f=25&m=247936) | 640x480 | N/A | N/A | 64 color (4 color / 16pixel mode) | 1 | VGA Learn.spin
NTSC Tutorial | [Hydra forum](http://forums.parallax.com/forums/default.aspx?f=33&m=277812) | 188x244 | N/A | N/A | N/A | 1 | BAM_50_Line_Driver_01.spin
8x8 Tile Driver Tutorial | [Hydra forum](http://forums.parallax.com/forums/default.aspx?f=33&m=288732) | 376x240 | 30x64 tile map, 8x8 tiles, smooth scroll in X and Y, rows can be added but need to be at least 30. | Any height, width can be 4, 8, 16, 32, 64, etc. pixels. Add sprites until the driver chokes, then add more cogs... ;-) | One byte per pixel, use the Hydra palette. | 5+ | See post in forum.



## Character mode driver 

TV_Text is in the standard library. PAL/NTSC support, 40 columns, 12 lines. or 16 lines for NTSC and PAL respectively.

<range type="comment" id="57952104_1">[8x8 NTSC driver](http://obex.parallax.com/object/434)</range id="57952104_1"> (up to 70 chars / line, 25 display lines 2 colors / screen or up to 40 chars / line, 25 display lines 2 colors per char displayed)
This driver was further developed in this [thread](http://forums.parallax.com/forums/default.aspx?f=25&p=2&m=220192), into 2 versions plus some derived works to make it compatable with TV_Text. Look for the downloads from Hippy for the merged versions that have added easy to use Pin and mode selection.

Note that there is a improved graphics driver [SDM_graphics_XOR](http://obex.parallax.com/objects/310/), that is an extension to the standard graphics.spin to support XOR mode that can replace double buffering, and uses the internal fonts. This reduced memory usage might mean you do not need a text mode driver.


## raster-based, non-tiled graphics system(s) 

* ["Amazing Sand Physics demo uses 6 cogs to animate 10,000 grains of sand in realtime"](http://forums.parallax.com/forums/default.aspx?f=25&m=174335)
* [Variable resolution simple bitmap high-color NTSC driver](http://forums.parallax.com/forums/?f=33&m=195345&g=195345#m195345) (horizontal 20, 40, 80, 160, 256, 320 pixels Vertical 48, 64, 96, 192 x 1 byte / pixel)