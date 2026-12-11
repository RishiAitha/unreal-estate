
//{{BLOCK(opening)

//======================================================================
//
//	opening, 256x256@4, 
//	+ palette 256 entries, not compressed
//	+ 48 tiles (t|f|p reduced) not compressed
//	+ regular map (in SBBs), not compressed, 32x32 
//	Total size: 512 + 1536 + 2048 = 4096
//
//	Time-stamp: 2026-12-10, 20:55:47
//	Exported by Cearn's GBA Image Transmogrifier, v0.8.3
//	( http://www.coranac.com/projects/#grit )
//
//======================================================================

#ifndef GRIT_OPENING_H
#define GRIT_OPENING_H

#define openingTilesLen 1536
extern const unsigned short openingTiles[768];

#define openingMapLen 2048
extern const unsigned short openingMap[1024];

#define openingPalLen 512
extern const unsigned short openingPal[256];

#endif // GRIT_OPENING_H

//}}BLOCK(opening)
