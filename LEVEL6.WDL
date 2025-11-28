

#BMAP egypt1 <egypt1.pcx>;

#TEXTURE  egypt1t {
#        #CYCLES 1;
#        SCALE_XY   8,8     ;
#        SIDES 1 ;
#        BMAPS          egypt1;
#        Ambient  0.3;
#};

#WALL egypt1w {

#TEXTURE egypt1t;

#};
#BMAP egypt2 <egypt2.pcx>;

#TEXTURE  egypt2t {
#        #CYCLES 1;
#        SCALE_XY   15,15     ;
#        SIDES 1 ;
#        BMAPS          egypt2;
#        Ambient  0.1;
#};

#WALL egypt2w {

#TEXTURE egypt2t;

#};


BMAP quaderold <quader3.pcx>;
TEXTURE  quaderoldt {
        SIDES 1;
        SCALE_XY        20,20;
          BMAPS           quaderold;
         AMBIENT 0.2;
};
WALL  quaderoldw {
Texture quaderoldt;
};




REGION  level6liftm {
 FLOOR_TEX  gerustb;
 FLOOR_HGT  2;
 CEIL_TEX   gerustb;
 CEIL_HGT   89;
 CLIP_DIST      2000;       
 IF_ENTER lift_upm;
};


# SOUND a5, <a5.wav>;

ACTION lift_upm {
#PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_upm;  
ADD        level6liftm.FLOOR_HGT,0.5;   
IF_ABOVE   level6liftm.FLOOR_HGT,15; 
DO endem;
};
ACTION endem{
SET        EACH_TICK.6, NULL;

};
########
REGION  level6liftm2 {
 FLOOR_TEX  gerustb;
 FLOOR_HGT  15;
 CEIL_TEX   gerustb;
 CEIL_HGT   89;
 CLIP_DIST      500;       
 IF_ENTER lift_upm2;
};


# SOUND a5, <a5.wav>;

ACTION lift_upm2 {
#PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_upm2;  
ADD        level6liftm2.FLOOR_HGT,0.5;   
IF_ABOVE   level6liftm2.FLOOR_HGT,34; 
DO endem2;
};
ACTION endem2{
SET        EACH_TICK.6, NULL;

};
########
########
REGION  level6liftm3 {
 FLOOR_TEX  gerustb;
 FLOOR_HGT  36;
 CEIL_TEX   gerustb;
 CEIL_HGT   89;
 CLIP_DIST      500;       
 IF_ENTER lift_upm3;
};


# SOUND a5, <a5.wav>;

ACTION lift_upm3 {
#PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_upm3;  
ADD        level6liftm3.FLOOR_HGT,0.5;   
IF_ABOVE   level6liftm3.FLOOR_HGT,54; 
DO endem3;
};
ACTION endem3{
SET        EACH_TICK.6, NULL;

};
########




####monumentalbau

REGION  level6dachkante {
 FLOOR_TEX  stoneb;
 FLOOR_HGT 1;
 CEIL_TEX   roadb;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   90;
 CLIP_DIST      5000;       
#AMBIENT 0.5;
};





REGION  level6monumentalbau{
 FLOOR_TEX  stoneb;
 FLOOR_HGT 1;
 CEIL_TEX   snakert;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   89;
 CLIP_DIST      1500;       
AMBIENT -0.2;
}; 


REGION  level6monumentalbautor{
 FLOOR_TEX  stoneb;
 FLOOR_HGT 1;
 CEIL_TEX   roadb;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   7;
 CLIP_DIST      500;       
AMBIENT 0.3;
}; 



####innenregionen fuer monumbau
REGION  level6monuminnenstck1{
 FLOOR_TEX  stoneb;
 FLOOR_HGT 14;
 CEIL_TEX   snakert;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   89;
 CLIP_DIST      400;       
AMBIENT -0.3;
}; 

REGION  level6monuminnenstck2{
 FLOOR_TEX  stoneb;
 FLOOR_HGT 33;
 CEIL_TEX   snakert;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   89;
 CLIP_DIST      400;       
AMBIENT -0.3;
};

REGION  level6monuminnenstck3{
 FLOOR_TEX  snakert;
 FLOOR_HGT 53;
 CEIL_TEX   snakert;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   89;
 CLIP_DIST      400;       
AMBIENT -0.3;
}; 

REGION  level6monuminnensaule{
 FLOOR_TEX  stoneb;
 FLOOR_HGT 89;
 CEIL_TEX   snakert;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   89;
 CLIP_DIST      200;       
AMBIENT 0.3;
}; 






REGION  level6monumentalbaustutze{
 FLOOR_TEX  snakert;
 FLOOR_HGT 70;
 CEIL_TEX   snakert;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   900;
 CLIP_DIST      5000;       
AMBIENT 0.4;

FLAGS LIFTED;
}; 

#############################
REGION  level6grabenvormonumentalbau{
 FLOOR_TEX  erdet;
 FLOOR_HGT -15;
 CEIL_TEX   snakert;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   900;
 CLIP_DIST      1000;       
AMBIENT -0.3;

FLAGS LIFTED;
}; 
REGION  level6grabenschraeg{
 FLOOR_TEX  erdet;
 FLOOR_HGT -15;
 CEIL_TEX   snakert;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   900;
 CLIP_DIST      1000;       
AMBIENT -0.3;

FLAGS LIFTED;
}; 

###




REGION  level6hauptmauer {
 FLOOR_TEX  stoneb;
 FLOOR_HGT 18;
 CEIL_TEX   deckeunsichtbar;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   1000;
 CLIP_DIST      5000;       
AMBIENT 0.2;
}; 




#####turme
REGION  level6turm {
 FLOOR_TEX  stoneb;
 FLOOR_HGT 32;
 CEIL_TEX   deckeunsichtbar;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   1000;
 CLIP_DIST      1000;       
AMBIENT 0.2;
}; 
REGION  level6turmzinnebelow {
 FLOOR_TEX  stoneb;
 FLOOR_HGT 1;
 CEIL_TEX   grauquadert;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT  28 ;
 CLIP_DIST      1000;       
#AMBIENT 0.5;
}; 
REGION  level6turmzinne {
 FLOOR_TEX  stoneb;
 FLOOR_HGT 38;
 CEIL_TEX   deckeunsichtbar;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   1000;
 CLIP_DIST      5000;       
AMBIENT 0.3;
FLAGS LIFTED;
BELOW level6turmzinnebelow;
}; 
