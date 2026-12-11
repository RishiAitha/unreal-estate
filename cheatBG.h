
//{{BLOCK(cheatBG)

//======================================================================
//
//	cheatBG, 512x512@4, 
//	+ palette 256 entries, not compressed
//	+ 9 tiles (t|f|p reduced) not compressed
//	+ regular map (in SBBs), not compressed, 64x64 
//	Total size: 512 + 288 + 8192 = 8992
//
//	Time-stamp: 2026-12-11, 01:23:06
//	Exported by Cearn's GBA Image Transmogrifier, v0.8.3
//	( http://www.coranac.com/projects/#grit )
//
//======================================================================

#ifndef GRIT_CHEATBG_H
#define GRIT_CHEATBG_H

#define cheatBGTilesLen 288
extern const unsigned short cheatBGTiles[144];

#define cheatBGMapLen 8192
extern const unsigned short cheatBGMap[4096];

#define cheatBGPalLen 512
extern const unsigned short cheatBGPal[256];

#endif // GRIT_CHEATBG_H

//}}BLOCK(cheatBG)
