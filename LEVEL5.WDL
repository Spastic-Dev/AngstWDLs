####hangende platform
REGION  level5haengendeplatformbelow {
 FLOOR_TEX  fliessen1b;
 FLOOR_HGT 5 ;
 CEIL_TEX   metallboden;
 CEIL_HGT  65 ;
 CLIP_DIST      800;       
# FLAGS LIFTED;

};
REGION  level5haengendeplatform {
 FLOOR_TEX  fliessen1b;
 FLOOR_HGT  70;
 CEIL_TEX   metallboden;
 CEIL_HGT  80;
 CLIP_DIST      800;       
# FLAGS LIFTED;
BELOW level5haengendeplatformbelow;
};

###### lift  zur haengenden platform

REGION  level5liftplatform {
 FLOOR_TEX  gerustb;
 FLOOR_HGT  -9;
 CEIL_TEX   gerustb;
 CEIL_HGT   500;
 CLIP_DIST      1000;       
 IF_ENTER lift_upplatform;
 IF_LEAVE lift_downplatform;   
};



ACTION lift_upplatform {
PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_upplatform;  
#PLAY_SOUND lifte,0.1;
ADD        level5liftplatform.FLOOR_HGT,1;   
IF_ABOVE   level5liftplatform.FLOOR_HGT,70; 
SET        EACH_TICK.6, NULL;
};

ACTION lift_downplatform {
PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_downplatform;  
ADD        level5liftplatform.FLOOR_HGT,-1;   
IF_BELOW   level5liftplatform.FLOOR_HGT,-9; 
SET        EACH_TICK.6, NULL;
};

###### lift  zur hauptebene

REGION  level5lifthauptebene {
 FLOOR_TEX  gerustb;
 FLOOR_HGT  60;
 CEIL_TEX   gerustb;
 CEIL_HGT   500;
 CLIP_DIST      1000;       
 IF_ENTER lift_updown;
 #IF_LEAVE lift_downebene;   
};
REGION  level5lifthauptebenetrigger {
 FLOOR_TEX  rosttex;
 FLOOR_HGT  20;
 CEIL_TEX   Metallboden;
 CEIL_HGT   80;
 CLIP_DIST      1000;       
 IF_ENTER lift_downebene;
 #IF_LEAVE lift_downebene;   
};



SKILL liftda {default 1;};
ACTION lift_updown {

IF_EQUAL 1,liftda;
DO lift_downebene;

IF_EQUAL 0,liftda;
DO lift_upebene;

#SET liftda,2;
};



ACTION lift_upebene {
PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_upebene;  
#PLAY_SOUND lifte,0.1;
ADD        level5lifthauptebene.FLOOR_HGT,1;   
IF_ABOVE   level5lifthauptebene.FLOOR_HGT,60; 
SET        EACH_TICK.6, NULL;

SET liftda,1;
};

ACTION lift_downebene {
SET RENDER_MODE,1;
PLAY_SOUND lifte,0.1;
SET        EACH_TICK.6, lift_downebene;  
ADD        level5lifthauptebene.FLOOR_HGT,-1;   
IF_BELOW   level5lifthauptebene.FLOOR_HGT,22; 
SET        EACH_TICK.6, NULL;
SET liftda,0;
};




######

#######################
##


###riesentransporter

REGION  level5transporteraussenboden {
 FLOOR_TEX  erdet;
 FLOOR_HGT  -10;
 CEIL_TEX   metallboden;
 CEIL_HGT  2 ;
 CLIP_DIST      800;       
# FLAGS LIFTED;
};
REGION  level5transporteraussendecke {
 FLOOR_TEX  rautet;
 FLOOR_HGT 5 ;
 CEIL_TEX   metallboden;
 CEIL_HGT  45 ;
 CLIP_DIST      800;       
# FLAGS LIFTED;
BELOW level5transporteraussenboden;
};


REGION  level5transporteraussen {
 FLOOR_TEX  fliessen1b;
 FLOOR_HGT  50;
 CEIL_TEX   metallboden;
 CEIL_HGT  80;
 CLIP_DIST      800;       
# FLAGS LIFTED;
BELOW level5transporteraussendecke;
};
REGION  level5transporterwand {
 FLOOR_TEX  fliessen1b;
 FLOOR_HGT  50;
 CEIL_TEX   metallboden;
 CEIL_HGT  80 ;
 CLIP_DIST      800;       
# FLAGS LIFTED;
};

REGION  level5transportertriebwerk {
 FLOOR_TEX  fliessen1b;
 FLOOR_HGT  50;
 CEIL_TEX   metallboden;
 CEIL_HGT  80 ;
 CLIP_DIST      800;       
 FLAGS LIFTED;
};


REGION  level5transportertor {
 FLOOR_TEX  fliessen1b;
 FLOOR_HGT  20;
 CEIL_TEX   metallboden;
 CEIL_HGT  40 ;
 CLIP_DIST      800;       
# FLAGS LIFTED;
};
#######################




###


REGION  level5fiefebene {
 FLOOR_TEX  erdet;
 FLOOR_HGT  -10;
 CEIL_TEX   metallboden;
 CEIL_HGT  80 ;
 CLIP_DIST      800;       
# FLAGS LIFTED;
};

REGION  level5hauptebene {
 FLOOR_TEX  fliessen1b;
 FLOOR_HGT  60;
 CEIL_TEX   metallboden;
 CEIL_HGT  80 ;
 CLIP_DIST      800;       
# FLAGS LIFTED;
};


REGION  level5rampezurhauptebene {
 FLOOR_TEX  fliessen1b;
 FLOOR_HGT  33;
 CEIL_TEX   metallboden;
 CEIL_HGT  80 ;
 CLIP_DIST      800;       
 FLAGS LIFTED;
 IF_ENTER,plane1noattack;
};

REGION  level5hauptwand {
 FLOOR_TEX  fliessen1b;
 FLOOR_HGT  80;
 CEIL_TEX   metallboden;
 CEIL_HGT  80 ;
 CLIP_DIST      800;       
# FLAGS LIFTED;
};
