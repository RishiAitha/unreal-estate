
//{{BLOCK(collisionBG)

//======================================================================
//
//	collisionBG, 512x512@4, 
//	+ palette 256 entries, not compressed
//	+ 4 tiles (t|f|p reduced) not compressed
//	+ regular map (in SBBs), not compressed, 64x64 
//	Total size: 512 + 128 + 8192 = 8832
//
//	Time-stamp: 2026-12-05, 21:48:50
//	Exported by Cearn's GBA Image Transmogrifier, v0.8.3
//	( http://www.coranac.com/projects/#grit )
//
//======================================================================

#ifndef GRIT_COLLISIONBG_H
#define GRIT_COLLISIONBG_H

#define collisionBGTilesLen 128
extern const unsigned short collisionBGTiles[64];

#define collisionBGMapLen 8192
extern const unsigned short collisionBGMap[4096];

#define collisionBGPalLen 512
extern const unsigned short collisionBGPal[256];

#endif // GRIT_COLLISIONBG_H

//}}BLOCK(collisionBG)
