
//{{BLOCK(ending)

//======================================================================
//
//	ending, 256x256@4, 
//	+ palette 256 entries, not compressed
//	+ 38 tiles (t|f|p reduced) not compressed
//	+ regular map (in SBBs), not compressed, 32x32 
//	Total size: 512 + 1216 + 2048 = 3776
//
//	Time-stamp: 2026-12-10, 22:30:45
//	Exported by Cearn's GBA Image Transmogrifier, v0.8.3
//	( http://www.coranac.com/projects/#grit )
//
//======================================================================

#ifndef GRIT_ENDING_H
#define GRIT_ENDING_H

#define endingTilesLen 1216
extern const unsigned short endingTiles[608];

#define endingMapLen 2048
extern const unsigned short endingMap[1024];

#define endingPalLen 512
extern const unsigned short endingPal[256];

#endif // GRIT_ENDING_H

//}}BLOCK(ending)
