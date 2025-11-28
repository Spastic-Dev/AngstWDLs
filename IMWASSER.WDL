SOUND wassernorm, <water.wav>;

BMAP  wass1,        <nass.pcx>,0,0,64,64; # wasseroberfl„che 10 Phasen
BMAP  wass2,        <nass.pcx>,64,0,64,64;
BMAP  wass3,        <nass.pcx>,128,0,64,64;
BMAP  wass4,        <nass.pcx>,192,0,64,64;
BMAP  wass5,        <nass.pcx>,256,0,64,64;
BMAP  wass6,        <nass.pcx>,0,64,64,64;
BMAP  wass7,        <nass.pcx>,64,64,64,64;
BMAP  wass8,        <nass.pcx>,128,64,64,64;
BMAP  wass9,        <nass.pcx>,192,64,64,64;
#BMAP  wass10,       <nass.pcx>,256,64,64,64;

TEXTURE  Wassert {
     SCALE_XY       10,10;
     CYCLES         8;
     BMAPS          wass1,wass2,wass3,wass4,wass6,wass7,wass8,wass9;
     DELAY          3,3,3,3,3,3,3,3;
     SOUND          WasserNorm;
	  SVOL			  0.5;
}

WALL  Wasserw {

TEXTURE  wassert;
}







REGION  wasser {
 FLOOR_TEX  wassert;
 FLOOR_HGT 1;
 CEIL_TEX   deckeunsichtbar;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   1000;
 CLIP_DIST      5000;       
#AMBIENT 0.5;

IF_ENTER, set_swim;
IF_LEAVE, set_walk;
}; 

