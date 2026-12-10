
//{{BLOCK(level1BG)

//======================================================================
//
//	level1BG, 512x512@4, 
//	+ palette 256 entries, not compressed
//	+ 25 tiles (t|f|p reduced) not compressed
//	+ regular map (in SBBs), not compressed, 64x64 
//	Total size: 512 + 800 + 8192 = 9504
//
//	Time-stamp: 2026-12-09, 21:11:04
//	Exported by Cearn's GBA Image Transmogrifier, v0.8.3
//	( http://www.coranac.com/projects/#grit )
//
//======================================================================

#ifndef GRIT_LEVEL1BG_H
#define GRIT_LEVEL1BG_H

#define level1BGTilesLen 800
extern const unsigned short level1BGTiles[400];

#define level1BGMapLen 8192
extern const unsigned short level1BGMap[4096];

#define level1BGPalLen 512
extern const unsigned short level1BGPal[256];

#endif // GRIT_LEVEL1BG_H

//}}BLOCK(level1BG)
