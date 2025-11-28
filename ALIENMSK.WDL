SKILL countmask { DEFAULT 100;}; ########counter fÅr alienmaske


SKILL alienmaskeda { default 0;};

BMAP  alienmaskebmap <alienmsk.pcx>;

TEXTURE  alienmasket {
	#CYCLES 1;
        SCALE_XY   25,25     ;
        SIDES 1 ;
        BMAPS          alienmaskebmap;
        AMBIENt 0;
        #MIRROR 0,0,1,1,0,0,0,0;
        #SOUND carx;
        #FLAGS        SLOOP;
        #SVOL 0.2;
        #SDIST 800;
};

THING  Alienmaske{

TEXTURE alienmasket;

HEIGHT 0;
DIST 5;
IF_NEAR,alienmaskepickup;

};

#### diese palette ist die aleinpalette, 
PALETTE alienpal {
#PALFILE <wand3.lbm>; 
PALFILE <greenpal.pcx>;

                RANGE   2,252;       // shade any color above #16 into black
                FLAGS   AUTORANGE;
                #FLAGS BLUR;

};






###gamepalette;
PALETTE test {
PALFILE <shade2.pcx>;
                RANGE   2,252;       // shade any color above #16 into black
                FLAGS   AUTORANGE;
                #FLAGS BLUR;


};

ACTION  alienmaskepickup {

PLAY_SOUND intro, 0.4;
SET alienmaske.invisible,1;
SET alienmaskeda,3;

FADE_PAL alienpal,0.1;
SET EACH_TICK.5,maskecounter;
};
##SKILL countmask { DEFAULT 2;};   # an Anfang von nl3incl. gesetzt;



ACTION  maskecounter {
    
    RULE  countmask = countmask -0.1;
    IF_BELOW countmask,1;
    DO stopmaskecounter;

    
};
ACTION  stopmaskecounter {
    
    SET EACH_TICK.5,NULL;
    FADE_PAL alienpal,0;
    SET alienmaskeda,0;
};
