BMAP  biofront   <biov128.pcx>;  
BMAP  bio45   <biv45128.pcx>;    
BMAP  bioside   <bios128.pcx>;  
BMAP  bio45h   <bih45128.pcx>;  
BMAP  bioh   <biohi128.pcx>;  

BMAP  abiofront   <bfv128.pcx>;  
BMAP  abio45   <bf45128.pcx>;    
BMAP  abioside   <bfs128.pcx>;  
BMAP  abio45h   <bfi45128.pcx>;  
BMAP  abioh   <bfhi128.pcx>;  




BMAP  bioexp1   <bioexp1.pcx>;  
#BMAP  bioexp2   <bioexp2.LBM>;  
#BMAP  bioexp3   <bioexp3.LBM>;  
BMAP  bioexp4   <bioexp4.pcx>;  
BMAP  bioexp5   <bioexp5.pcx>;             




SOUND bioshoots, <robosht.wav>;
 
SOUND biodrive, <biomed.wav>;



TEXTURE  biomedic {
	SIDES 8;
	SCALE_XY   20,20     ;
	BMAPS           biofront,bio45,bioside,bio45h,bioh,bio45h,bioside,bio45;
	MIRROR 0,0,0,0,0,1,1,1;   
	SOUND biodrive;
	FLAGS        SLOOP;
	SVOL 0.6;
	SDIST 40;
};

TEXTURE  biomedichunter {
	SIDES 8;
	SCALE_XY   26,26     ;
	BMAPS           biofront,bio45,bioside,bio45h,bioh,bio45h,bioside,bio45;
	MIRROR 0,0,0,0,0,1,1,1;   
	SOUND trans;
	FLAGS        SLOOP;
	SVOL 0.6;
	SDIST 200;
};

TEXTURE  bioexplode {
	#SIDES 8;
	CYCLES  3;       
	SCALE_XY   20,20     ;
	BMAPS           bioexp1,bioexp4,bioexp5;
	DELAY           3,3,3;       
	SCYCLES 1,0,0;
      
	SOUND  explode;
	SDIST  5000;
	SVOL 0.3 ;
       # SVIS
	FLAGS           ONESHOT;    
};
TEXTURE  biomdeadt {
	#SIDES 8;
	CYCLES  1;       
	SCALE_XY   20,20     ;
	BMAPS           bioexp5;
	DELAY           5;       
	#SCYCLES 1,0,0,0,0;
      
	#SOUND  explode;
	#SDIST  5000;
	#SVOL 0.3 ;
       # SVIS
	FLAGS           ONESHOT;    
};

TEXTURE  bioattack2 {
	SIDES 8;
	CYCLES 2;
	SCALE_XY   20,20     ;
	BMAPS           biofront,abiofront,
			bio45,abio45,
			bioside,abioside,
			bio45h,abio45h,
			bioh,abioh,
			bio45h,abio45h,
			bioside,abioside,
			bio45,abio45;
	MIRROR 0,0,0,0,0,1,1,1;
	DELAY 4,4;
	SOUND bioshoots;
	#FLAGS        SLOOP;
	SCYCLES 1,0;
	SVOL 0.6;
	SDIST 200;
};

TEXTURE  bioattack3 {
	SIDES 1;
	CYCLES 2;
	SCALE_XY   20,20     ;
	BMAPS           biofront,abiofront;
	#MIRROR 0,0,0,0,0,1,1,1;
	DELAY 4,4;
	SOUND bioshoots;
	#FLAGS        SLOOP;
	SCYCLES 1,0;
	SVOL 0.6;
	SDIST 200;
};

####
#############my
ACTOR BIOKILLER {
 WAY biokillerw;
TEXTURE biomedic;
SPEED 0;
DIST 30;
HEIGHT 1;
#SKILL1 150;
#If_NEAR,myattack;
#IF_FAR,mynormal;

FLAGS GROUND;
EACH_TICK biokillerinit;
};

#############my
ACTOR BIOKILLER2 {
 WAY biokillerw2;
TEXTURE biomedic;
SPEED 0;
DIST 30;
HEIGHT 1;
#SKILL1 150;
#If_NEAR,myattack;
#IF_FAR,mynormal;

FLAGS GROUND;
EACH_TICK biokillerinit;
};

#############my
ACTOR BIOKILLER3 {
 WAY biokillerw3;
TEXTURE biomedic;
SPEED 0;
DIST 30;
HEIGHT 1;
#SKILL1 150;
#If_NEAR,myattack;
#IF_FAR,mynormal;

FLAGS GROUND;
EACH_TICK biokillerinit;
};
 
#############my
ACTOR BIOKILLER4 {
 WAY biokillerw4;
TEXTURE biomedic;
SPEED 0;
DIST 30;
HEIGHT 1;
#SKILL1 150;
#If_NEAR,myattack;
#IF_FAR,mynormal;

FLAGS GROUND;
EACH_TICK biokillerinit;
};

#############my
ACTOR BIOKILLER5 {
 WAY biokillerw5;
TEXTURE biomedic;
SPEED 0;
DIST 30;
HEIGHT 1;
#SKILL1 150;
#If_NEAR,myattack;
#IF_FAR,mynormal;

FLAGS GROUND;
EACH_TICK biokillerinit;
};

#############my
ACTOR BIOKILLER6 {
 WAY biokillerw6;
TEXTURE biomedic;
SPEED 0;
DIST 30;
HEIGHT 1;
#SKILL1 150;
#If_NEAR,myattack;
#IF_FAR,mynormal;

FLAGS GROUND;
EACH_TICK biokillerinit;
};








ACTION biokillerattack{
IF_BELOW MY.skill1,5;
END;

PLAY_SOUND hey,0.7;  
SET MY.TEXTURE,biomedichunter;
#WAIT 8;
SET MY.TEXTURE,bioattack3;
SET MY.EACH_CYCLE,biokillerpointsweg;
};

ACTION biokillerpointsweg {
ADD PLAyER_HEALTH,-10;
RULE PLAYER_TILT     = PLAYER_TILT + 0.8*(PLAYER_HGT+0.3);   
Do Playerhit;
};

ACTION BIOKILLERnormal {

#SET my.EACH_CYCLE,NULL; 
SET MY.TEXTURE,biomedic;        
#WAIT 10;
SET MY.HEIGHT,1; 


};


ACTION BIOKILLERhit {
###BEEP;
ADD MY.skill1,gunstrength;
IF_BELOW MY.skill1,5;
Do biokillerdead;

};

ACTION BIOKILLERdead{
#BEEP;
SET my.EACH_CYCLE,NULL;
SET my.IF_FAR,NULL;
SET my.IF_NEAR,NULL ;
SET my.IF_HIT,NULL;
SET my.target,NULL;
#SET my.texture,biomedic;
SET my.HEIGHT,NULL;
SET my.TEXTURE,bioexplode;     
SET my.PLAY,1;
WAIT 12;
SET my.TEXTURE,biomdeadt;     
SET my.PLAY,1;
SET my.TARGET,NULL;
SET my.PASSABLE,1;
SET my.CAREFULLY,0;
SET my.EACH_TICK,NULL; 
#PLAY_SOUND explode,0.6;
 
};

ACTION biokillerinit {
	SET     MY.SKILL1,30;          // Panzerung
       # SET     MY1.SKILL2,200;          // Treffer-Reichweite
       # SET     MY.SKILL3,-40;          // Treffer-Wirkung
       # SET     med1.SKILL4,10;           // Points pro Abschuss
	SET     MY.IF_NEAR,biokillerattack;
	SET     MY.IF_FAR,biokillernormal;
	SET     MY.IF_HIT,biokillerhit;    
       # DO              virus_init;
	SET MY.EACH_TICK,NULL;
}



####

ACTOR   med1 {
	WAY med1a;
	TEXTURE biomedic;
       # HEIGHT  2;
	SPEED           0.5;
	DIST            15;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
	 IF_NEAR,medattacka1;
	SKILL2  200;                              // Schwierigkeitslevel

	FLAGS CAREFULLY;
	#FLAGS BERKELEY; 
	EACH_TICK medinit;
}
ACTOR   med2 {
       WAY med2a;
	TEXTURE biomedic;
       # HEIGHT  2;
	SPEED           0.5;
	DIST            15;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
      IF_NEAR,medattacka2;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY; 
	SKILL3  300;                              // Schwierigkeitslevel
	EACH_TICK medinit;
}


ACTOR   med3 {
	WAY med3a;
	TEXTURE biomedic;
       # HEIGHT  2;
	SPEED           0.5;
	DIST            15;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
       # IF_HIT,medhit;
	 IF_NEAR,medattacka3;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY,CAREFULLY; 
	SKILL4  400;                              // Schwierigkeitslevel
	EACH_TICK medinit;
}




//////////////////////////////////////////////////////////////
// Virus auf Standardwerte initialisieren
ACTION medinit {
	SET     MY.SKILL1,250;          // Panzerung
       # SET     MY1.SKILL2,200;          // Treffer-Reichweite
       # SET     MY.SKILL3,-40;          // Treffer-Wirkung
       # SET     med1.SKILL4,10;           // Points pro Abschuss
       # SET     MY.IF_NEAR,medattacka;
       # SET     MY.IF_FAR,mednormal;
	SET     MY.IF_HIT,medhit;    
       # DO              virus_init;
}






SKILL welcherbot {DEFAULT 1;}

ACTION medattacka1 {
		 
	 SET my.EACH_TICK,medattacka1;
	 SET  my.SPEED 0.1;  
	 PLAY_SOUND hey,0.7;


	 SET MY.EACH_TICK,NULL;
	 IF_BELOW botkitda,1;
	 END;


	 IF_ABOVE botkitda,0;
	 SET welcherbot,1;
	 DO UPGRADEjanein;

};
ACTION medattacka2 {
		 
	 SET my.EACH_TICK,medattacka2;
	 SET  my.SPEED 0.1;  
	 PLAY_SOUND hey,0.7;


	 SET MY.EACH_TICK,NULL;
	 IF_ABOVE botkitda,0;
	 SET welcherbot,2;  
	 DO UPGRADEjanein;

};

ACTION medattacka3 {
		 
	 SET my.EACH_TICK,medattacka3;
	 SET  my.SPEED 0.1;  
	 PLAY_SOUND hey,0.7;


	 SET MY.EACH_TICK,NULL;
	 IF_ABOVE botkitda,0;
	 SET welcherbot,3;  
	 DO UPGRADEjanein;

};


ACTION upgradejanein {
	 
	 SET EACH_TICK.7, upgradejanein;
	 SET PANELS.4,upgrade;
	 IF_ABOVE  KEY_ENTER,0;
	 DO  upgradebiomedic;

};


ACTION upgradebiomedic {
  SET EACH_TICK.7,NULL;      #janein abschalten;    
  SET botkitda,0;
  IF_EQUAL welcherbot,1;
  SET med1.TEXTURE,biomedichunter;
  IF_EQUAL welcherbot,2;
  SET med2.TEXTURE,biomedichunter;
  IF_EQUAL welcherbot,3;
  SET med3.TEXTURE,biomedichunter;

  #SET MY.HEIGHT,3;
  SET PANELS.4,robotup;
  SET IF_M,sethunter;   
  
};

ACTION sethunter {
#BEEP;
SET IF_M,NULL;
SET PANELS.4,NULL;
SET botkitda,0;
SET PANELS.3,NULL;
IF_EQUAL welcherbot,1;
DO settargetbioliz1;
IF_EQUAL welcherbot,2;
DO settargetslugbig;
};

ACTION settargetbioliz1 {
SET MED1.HEIGHT,3;
SET med1.target,bioliz1;
SET med1.texture,bioattack2;
SET med1.SPEED,0.7;
SET med1.EACH_CYCLE,killliz1;
};

ACTION settargetslugbig {
SET my.target,slugbig;
SET my.texture,bioattack2;
SET my.SPEED,0.7;
WAIT 16;
SET my.EACH_CYCLE,killslugbig;
};

ACTION killslugbig {

ADD slugbig.skill1,-100;
IF_BELOW slugbig.skill1,500;
DO med2normal;                  ### slug nicht killen, sondern fast killen
};


ACTION killliz1 {

ADD bioliz1.skill1,-100;
IF_BELOW bioliz1.skill1,5;
DO liz1dead;  
};

ACTION liz1dead{

SET BIOLIZ1.SKILL1,0;   
SET bioliz1.VSPEED,0.01;    
SET bioliz1.EACH_TICK,NULL;
SET bioliz1.EACH_CYCLE,NULL;
#SET bioliz1.EACH_CYCLE,biodead;
SET bioliz1.TARGET,NULL;
SET bioliz1.IF_FAR,NULL;
SET bioliz1.IF_NEAR,NULL ;
SET bioliz1.IF_HIT,NULL;
SET bioliz1.PASSABLE,1;
SET bioliz1.CAREFULLY,0;
SET bioliz1.SPEED 0.01;
SET bioliz1.TEXTURE,biodie;
SET bioliz1.PLAY,1;
WAIT 8;
SET bioliz1.TEXTURE,biodeadt;
SET bioliz1.PLAY,1;
DO MED1normal;

};


ACTION MED1normal{
SET med1.EACH_CYCLE,NULL;
SET med1.IF_FAR,NULL;
SET med1.IF_NEAR,NULL ;
SET med1.IF_HIT,NULL;
SET med1.target,NULL;
SET med1.texture,biomedic;
SET med1.HEIGHT,NULL;
SET med1.TEXTURE,bioexplode;     
SET med1.PLAY,1;
WAIT 12;
SET med1.TEXTURE,biomdeadt;     
SET med1.PLAY,1;
SET med1.TARGET,NULL;
SET med1.PASSABLE,1;
SET med1.CAREFULLY,0;
SET med1.EACH_TICK,NULL; 
#PLAY_SOUND explode,0.6;
 
};
ACTION MED2normal{
SET med2.EACH_CYCLE,NULL;
SET med2.IF_FAR,NULL;
SET med2.IF_NEAR,NULL ;
SET med2.IF_HIT,NULL;
SET med2.target,NULL;
SET med2.texture,biomedic;
SET med2.HEIGHT,NULL;
SET med2.TEXTURE,bioexplode;     
SET med2.PLAY,1;
WAIT 12;
SET med2.TEXTURE,biomdeadt;     
SET med2.PLAY,1;
SET med2.TARGET,NULL;
SET med2.PASSABLE,1;
SET med2.CAREFULLY,0;
SET med2.EACH_TICK,NULL; 
#PLAY_SOUND explode,0.6;
 
};



ACTION medhit {
SET my.EACH_TICK,medhit;        
    # WAIT one_corr;
    WAIT one_corr;   
    WAIT one_corr;   
    WAIT one_corr;     
    #PLAY_SOUND medhita,0.3;
    SET  my.SPEED 0.5;  
    SET my.EACH_TICK,NULL;  
    ADD MY.SKILL1,gunstrength;
    IF_BELOW     MY.SKILL1,5;
    DO meddead;
};

ACTION meddead {
SET med1.TEXTURE,bioexplode;     
SET med1.PLAY,1;
WAIT 12;
SET med1.TEXTURE,biomdeadt;     
SET med1.PLAY,1;

SET med1.TARGET,NULL;
SET med1.IF_FAR,NULL;
SET med1.IF_NEAR,NULL ;
SET med1.IF_HIT,NULL;
SET med1.PASSABLE,1;
SET med1.CAREFULLY,0;
#SET med1.EACH_CYCLE,0;
#PLAY_SOUND explode,0.6;
};



