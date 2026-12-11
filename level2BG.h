
//{{BLOCK(level2BG)

//======================================================================
//
//	level2BG, 512x512@4, 
//	+ palette 256 entries, not compressed
//	+ 25 tiles (t|f|p reduced) not compressed
//	+ regular map (in SBBs), not compressed, 64x64 
//	Total size: 512 + 800 + 8192 = 9504
//
//	Time-stamp: 2026-12-11, 01:28:16
//	Exported by Cearn's GBA Image Transmogrifier, v0.8.3
//	( http://www.coranac.com/projects/#grit )
//
//======================================================================

#ifndef GRIT_LEVEL2BG_H
#define GRIT_LEVEL2BG_H

#define level2BGTilesLen 800
extern const unsigned short level2BGTiles[400];

#define level2BGMapLen 8192
extern const unsigned short level2BGMap[4096];

#define level2BGPalLen 512
extern const unsigned short level2BGPal[256];

#endif // GRIT_LEVEL2BG_H

//}}BLOCK(level2BG)
