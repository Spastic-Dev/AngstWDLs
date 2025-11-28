#SOUND tank, <tank.wav>;
 
SOUND biodrives, <biomed.wav>;



TEXTURE  abiomedic {
	SIDES 8;
	SCALE_XY   30,30     ;
	BMAPS           biofront,bio45,bioside,bio45h,bioh,bio45h,bioside,bio45;
	MIRROR 0,0,0,0,0,1,1,1;   
	SOUND biodrives;
	FLAGS        SLOOP;
	SVOL 0.9;
	SDIST 400;
};
TEXTURE  abiomedicstand {
	SIDES 8;
	SCALE_XY   30,30     ;
	BMAPS           biofront,bio45,bioside,bio45h,bioh,bio45h,bioside,bio45;
	MIRROR 0,0,0,0,0,1,1,1;   
	#SOUND biodrives;
	#FLAGS        SLOOP;
	#SVOL 0.9;
	#SDIST 400;
};

TEXTURE  abioexplode {
	#SIDES 8;
	CYCLES  5;       
	SCALE_XY   30,30     ;
	BMAPS           NULL,bioexp1,bioexp4,bioexp5,NULL;
	DELAY           1,3,3,3,3;       
	SCYCLES 0,1,0,0,0;
      
	SOUND  explode;
	SDIST  5000;
	SVOL 0.3 ;
       # SVIS
	FLAGS           ONESHOT;    
};
TEXTURE  abiomdeadt {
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





THING killbotthing {

 #WAY denkmal; 
 
 TEXTURE abiomedicstand ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 IF_NEAR killbotpickup ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS BERKELY;
};



ACTION killbotpickup {
ADD ammocntr,800;
SET  IF_6,botfire;
SET  killbotthing.INVISIBLE,1;
PLAY_SOUND intro,0.4;
SET IF_6,setbot;
SET  welchegun,6;
DO setbot;
};



ACTOR   amed1 {
       # WAY amed1a;
	TEXTURE abiomedic;
       # HEIGHT  2;
	#SPEED           0.5;
       # DIST            15;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
      #  SKILL5  2;                              // Schwierigkeitslevel

	FLAGS CAREFULLY;
	FLAGS INVISIBLE; 
	#EACH_TICK amedinit;
}
ACTOR   amed2 {
	#WAY2, amed2;
	TEXTURE abiomedic;
       # HEIGHT  2;
	SPEED           0.5;
	DIST            15;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK amedinit;
}


ACTOR   amed3 {
	#WAY med3;
	TEXTURE abiomedic;
       # HEIGHT  2;
	SPEED           0.5;
	DIST            15;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY,CAREFULLY; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK amedinit;
}



//////////////////////////////////////////////////////////////
// Virus auf Standardwerte initialisieren
ACTION amedinit {
	SET     amed1.SKILL1,250;          // Panzerung
       # SET     med1.SKILL2,200;          // Treffer-Reichweite
       # SET     med1.SKILL3,-40;          // Treffer-Wirkung
       # SET     med1.SKILL4,10;           // Points pro Abschuss
       # SET     MY.IF_NEAR,amedattacka;
       # SET     MY.IF_FAR,amednormal;
       # SET     MY.IF_HIT,amedhit;    
       # DO              virus_init;
       SET MY.EACH_TICK, NULL;
}






SKILL killbotunterwegs  {  DEFAULT 0;};




ACTOR bflash  {
TEXTURE abiomedic;
#Eeach_cycle Flash_weg
FLAGS INVISIBLE,LIBER;   # fragile weg 27-11
IF_HIT,aflashball_hit;

};









ACTION ainit_flashball {
	SET     bflash.PASSABLE,0;
	SET     bflash.CAREFULLY,1;
       # SET     bflash.FRAGILE,1;
       
       #SET     bflash.GROUND,1;
	SET     bflash.TEXTURE,abiomedic;
	SET     bflash.SKILL8,0;
	SET     bflash.HEIGHT,0;
	ADD     bflash.HEIGHT,0;
     

	
	SET     bflash.DIST,2;
	

	DROP  bflash;
	   
     
	SET     bflash.ANGLE,PLAYER_ANGLE;       
	RULE bflash.VSPEED =-.83*PLAYER_TILT;
	SET     bflash.SPEED,0.2;

	SET     killbotunterwegs,1;

	SET     bflash.TARGET,BULLET;    
	
	SET     bflash.EACH_TICK,aflashball_count;      #mod 26.10
	SET     bflash.EACH_CYCLE,NULL;
	SET     bflash.IF_HIT,aflashball_hit;
}

ACTION aflashball_count {
      

	IF_BELOW        bflash.SPEED,3;
		ADD     bflash.SPEED,0.5;
	ADD             bflash.SKILL8,TIME_CORR;
}
   
ACTION aflashball_hit {
	SET     bflash.IF_HIT,NULL; 
	SET gunstrength,-200;
	SET     SHOOT_RANGE,100;  #neu 26.10
	SHOOT;
	SET     bflash.TEXTURE,abioexplode;
	SET bflash.PLAY,1;

	

	WAIT 16;
	#SET     bflash.TEXTURE,abiomdeadt;
	#SET bflash.PLAY,1;
	SET     bflash.SPEED,.01;
	SET     bflash.VSPEED,.01;
	SET     bflash.TARGET,NULL;
	SET bflash.INVISIBLE,1;
	SET bflash.PASSABLE,1;
	    
	SET  bflash.EACH_TICK,NULL;       #27-11
	SET  bflash.EACH_CYCLE,NULL;      #27-11
	


	SET     bflash.VSPEED,.01;
	SET     bflash.TARGET,NULL;


	ADD AMBIENT,.4;
	 WAIT 1;
	ADD AMBIENT,-.4;
	 WAIT 1;

	SET     killbotunterwegs,0;  
      
}








ACTION botfire {
	 ADD     ammocntr,-300;           
	IF_BELOW ammocntr,5;
	 DO noammo;

	IF_ABOVE killbotunterwegs,0;
	END;
	SET             bflash.INVISIBLE,0;    #aus botfire kopiert
	SET             bflash.EACH_TICK,ainit_flashball;

       
       # ADD     ahead_speed,-0.15;      // Rueckstoss
       # ADD     tilt_speed,-0.07;
	 
};





