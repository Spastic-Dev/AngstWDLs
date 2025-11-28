
BMAP  termona <termonp.pcx>;        
BMAP  termoffa <termoffp.pcx>;  


#SKILL download1 { DEFAULT 0;};
#SKILL download2 { DEFAULT 0;};
#SKILL download3 { DEFAULT 0;};
#SKILL download4 { DEFAULT 0;};
#SKILL download5 { DEFAULT 0;};

#SOUND   energy,<lx.wav>;
TEXTURE  termoffb {
	SIDES 1;
        SCALE_XY        25,25;
	  BMAPS           termoffa;
	   
     
};
TEXTURE  termonb {
	SIDES 1;
        SCALE_XY        25,25;
	  BMAPS           termona;
	   
       
};

THING terminal {

# WAY terminal1; 
 
 TEXTURE termonb ;
 #SPEED 1   ;
  DIST 10;
 #IF_FAR settermoff;

 IF_NEAR, switchenergy;
  SKILL1 1;

 
 MAP_COLOR 2;
# FLAGS CAREFULLY,BERKELEY;
 # EACH_TICK,terminit;
};
ACTION loadenergy {

IF_ABOVE terminal.SKILL1,1 ;
 END;
#PLAY_SOUND energy,0.5;
PLAY_SOUND intro,0.5;
SET  terminal.TEXTURE,termoffb;
ADD PLAYER_HEALTH, 500;  

ADD TERMINAL.SKILL1,5;   
SET EACH_TICK.13,NULL;
};
ACTION switchenergy {
SET EACH_TICK.13,switchenergy;
IF_EQUAL        KEY_SPACE,1;   
 BRANCH loadenergy;
};






THING terminal1 {

# WAY terminal1; 
 
 TEXTURE termonb ;
 #SPEED 1   ;
  DIST 10;
 #IF_FAR settermoff;

 IF_NEAR, switchenergy1;
  SKILL1 1;

 
 MAP_COLOR 2;
# FLAGS CAREFULLY,BERKELEY;
 # EACH_TICK,terminit;
};
ACTION loadenergy1 {

IF_ABOVE terminal1.SKILL1,1 ;
 END;
#PLAY_SOUND energy,0.5;
PLAY_SOUND intro,0.5;
SET  terminal1.TEXTURE,termoffb;
ADD PLAYER_HEALTH, 300;  

ADD TERMINAL1.SKILL1,5;   
SET EACH_TICK.13,NULL;
};

ACTION switchenergy1 {
SET EACH_TICK.13,switchenergy1;
IF_EQUAL        KEY_SPACE,1;   
 BRANCH loadenergy1;
};






THING terminal2 {

# WAY terminal1; 
 
 TEXTURE termonb ;
 #SPEED 1   ;
  DIST 10;
 #IF_FAR settermoff;

 IF_NEAR, switchenergy2;
 SKILL1 1;
 MAP_COLOR 2;

 #FLAGS CAREFULLY,BERKELEY;
 # EACH_TICK,terminit;
};


ACTION loadenergy2 {

IF_ABOVE terminal2.skill1,1 ;
 END;
#PLAY_SOUND energy,0.5;
PLAY_SOUND intro,0.5;
SET  terminal2.TEXTURE,termoffb;
ADD PLAYER_HEALTH, 400;  

ADD terminal2.SKILL1,5;   
SET EACH_TICK.13,NULL;
};

ACTION switchenergy2 {
SET EACH_TICK.13,switchenergy2;
IF_EQUAL        KEY_SPACE,1;   
 BRANCH loadenergy2;
};





THING terminal3 {

# WAY terminal1; 
 
 TEXTURE termonb ;
 #SPEED 1   ;
  DIST 10;
 #IF_FAR settermoff;

 IF_NEAR, switchenergy3;
 SKILL1 1;
 MAP_COLOR 2;

 #FLAGS CAREFULLY,BERKELEY;
 # EACH_TICK,terminit;
};

ACTION loadenergy3 {

IF_ABOVE terminal3.SKILL1,1 ;
 END;
#PLAY_SOUND energy,0.5;
PLAY_SOUND intro,0.5;
SET  terminal3.TEXTURE,termoffb;
ADD PLAYER_HEALTH, 300;  

ADD terminal3.SKILL1,5;   
SET EACH_TICK.13,NULL;
};

ACTION switchenergy3 {
SET EACH_TICK.13,switchenergy3;
IF_EQUAL        KEY_SPACE,1;   
 BRANCH loadenergy3;
};




THING terminal4 {

# WAY terminal1; 
 
 TEXTURE termonb ;
 #SPEED 1   ;
  DIST 10;
 #IF_FAR settermoff;

 IF_NEAR, switchenergy4;
 SKILL1 1; 
 MAP_COLOR 2;


 #FLAGS CAREFULLY,BERKELEY;
 # EACH_TICK,terminit;
};

ACTION loadenergy4 {

IF_ABOVE terminal4.SKILL1,1 ;
 END;
#PLAY_SOUND energy,0.5;
PLAY_SOUND intro,0.5;
SET  terminal4.TEXTURE,termoffb;
ADD PLAYER_HEALTH, 400;  

ADD terminal4.SKILL1,5;   
SET EACH_TICK.13,NULL;
};

ACTION switchenergy4 {
SET EACH_TICK.13,switchenergy4;
IF_EQUAL        KEY_SPACE,1;   
 BRANCH loadenergy4;
};





THING terminal5 {

# WAY terminal1; 
 
 TEXTURE termonb ;
 #SPEED 1   ;
  DIST 10;
 #IF_FAR settermoff;

 IF_NEAR, switchenergy5;
 SKILL1 1;
 MAP_COLOR 2;

 #FLAGS CAREFULLY,BERKELEY;
 # EACH_TICK,terminit;
};




ACTION loadenergy5 {

IF_ABOVE Terminal5.SKILL1,1 ;
 END;
#PLAY_SOUND energy,0.5;
PLAY_SOUND intro,0.5;
SET  terminal5.TEXTURE,termoffb;
ADD PLAYER_HEALTH, 300;  

ADD terminal5.SKILL1,5;   
SET EACH_TICK.13,NULL;
};

ACTION switchenergy5 {
SET EACH_TICK.13,switchenergy5;
IF_EQUAL        KEY_SPACE,1;   
 BRANCH loadenergy5;
};

######

THING terminal6 {

# WAY terminal1; 
 
 TEXTURE termonb ;
 #SPEED 1   ;
  DIST 10;
 #IF_FAR settermoff;

 IF_NEAR, switchenergy6;
 SKILL1 1;
 MAP_COLOR 2;


 #FLAGS CAREFULLY,BERKELEY;
 # EACH_TICK,terminit;
};



ACTION loadenergy6 {

IF_ABOVE terminal5.SKILL1,1 ;
 END;

PLAY_SOUND intro,0.5;
SET  terminal6.TEXTURE,termoffb;
ADD PLAYER_HEALTH, 300;  

ADD terminal6.SKILL1,5;   
SET EACH_TICK.13,NULL;
};

ACTION switchenergy6 {
SET EACH_TICK.13,switchenergy6;
IF_EQUAL        KEY_SPACE,1;   
 BRANCH loadenergy6;
};



###########
THING terminal7 {

# WAY terminal1; 
 
 TEXTURE termonb ;
 #SPEED 1   ;
  DIST 10;
 #IF_FAR settermoff;

 IF_NEAR, switchenergy7;
 SKILL1 1;
 MAP_COLOR 2;


 #FLAGS CAREFULLY,BERKELEY;
 # EACH_TICK,terminit;
};



ACTION loadenergy7 {

IF_ABOVE terminal7.SKILL1,1 ;
 END;

PLAY_SOUND intro,0.5;
SET  terminal7.TEXTURE,termoffb;
ADD PLAYER_HEALTH, 300;  

ADD terminal7.SKILL1,5;   
SET EACH_TICK.13,NULL;
};

ACTION switchenergy7 {
SET EACH_TICK.13,switchenergy7;
IF_EQUAL        KEY_SPACE,1;   
 BRANCH loadenergy7;
};



