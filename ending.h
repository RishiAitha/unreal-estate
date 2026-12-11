
//{{BLOCK(ending)

//======================================================================
//
//	ending, 256x256@4, 
//	+ palette 256 entries, not compressed
//	+ 46 tiles (t|f|p reduced) not compressed
//	+ regular map (in SBBs), not compressed, 32x32 
//	Total size: 512 + 1472 + 2048 = 4032
//
//	Time-stamp: 2026-12-10, 20:20:34
//	Exported by Cearn's GBA Image Transmogrifier, v0.8.3
//	( http://www.coranac.com/projects/#grit )
//
//======================================================================

#ifndef GRIT_ENDING_H
#define GRIT_ENDING_H

#define endingTilesLen 1472
extern const unsigned short endingTiles[736];

#define endingMapLen 2048
extern const unsigned short endingMap[1024];

#define endingPalLen 512
extern const unsigned short endingPal[256];

#endif // GRIT_ENDING_H

//}}BLOCK(ending)
