
//{{BLOCK(level3BG)

//======================================================================
//
//	level3BG, 512x512@4, 
//	+ palette 256 entries, not compressed
//	+ 41 tiles (t|f|p reduced) not compressed
//	+ regular map (in SBBs), not compressed, 64x64 
//	Total size: 512 + 1312 + 8192 = 10016
//
//	Time-stamp: 2026-12-09, 23:52:39
//	Exported by Cearn's GBA Image Transmogrifier, v0.8.3
//	( http://www.coranac.com/projects/#grit )
//
//======================================================================

#ifndef GRIT_LEVEL3BG_H
#define GRIT_LEVEL3BG_H

#define level3BGTilesLen 1312
extern const unsigned short level3BGTiles[656];

#define level3BGMapLen 8192
extern const unsigned short level3BGMap[4096];

#define level3BGPalLen 512
extern const unsigned short level3BGPal[256];

#endif // GRIT_LEVEL3BG_H

//}}BLOCK(level3BG)
