
BMAP  grimace1 <grimace1.pcx>;
BMAP  grimace2 <grimace3.pcx>;    
BMAP  grimace3 <grimace5.pcx>;    

BMAP  4aclaw1 <sclaw1.pcx>;
BMAP  4aclaw2 <sclaw2.pcx>;  
BMAP  4aclaw3 <sclaw3.pcx>;



BMAP  4asaw1 <slugsaw1.pcx>;
BMAP  4asaw2 <slugsaw4.pcx>;  
BMAP  4asaw3 <slugsaw6.pcx>;


BMAP  lgunf1 <sluglgf1.pcx>;
BMAP  lgunf2 <sluglgf2.pcx>;  
#BMAP  4algun3 <bw01.pcx>;

#BMAP  lgun1 <slugrgf1.pcx>;
#BMAP  lgun2 <slugrgf2.pcx>;  


#BMAP  slugdie1 <slugdie1.pcx>;
BMAP  slugdie2 <slugdie2.pcx>;  
BMAP  slugdie3 <slugdie3.pcx>;
BMAP  slugdie4 <slugdie4.pcx>;





SOUND slugdi,<slugdie.wav>;
SOUND slugall3, <slugall4.wav>;

TEXTURE  sluggrimace {
	SIDES 1;
	CYCLES 4 ;
	SCALE_XY   16,16     ;
	BMAPS           grimace1,grimace2,grimace3,grimace2;     
		       
	#MIRROR 0,1,1,1,0,0,0,0;   
	DELAY 6,6,6,6;        #,3;#   3,3;


	AMBIENT 0;


	SCYCLES 1,0,0,0;
      #  AMBIENT 1;
	SOUND  slugall3;
	SDIST  200;
       SVOL 0.3 ;
	#FLAGS SLOOP;
};
TEXTURE  slughit {
	SIDES 1;
	CYCLES 4 ;
	SCALE_XY   20,20     ;
	BMAPS           grimace1,grimace2,grimace3,grimace2;     
		       
	#MIRROR 0,1,1,1,0,0,0,0;   
	DELAY 5,5,5,5;        #,3;#   3,3;


	AMBIENT 0;


	SCYCLES 1,0,1,0;
      #  AMBIENT 1;
	SOUND  slugdi;
	SDIST  200;
       SVOL 0.3 ;
       FLAGS ONESHOT;
};



SOUND slugclaw, <slugclaw.wav>;







TEXTURE slughit4aclaw {
       SCALE_XY        20,20;
	CYCLES  5;
	#SIDES   2;
	BMAPS   4aclaw1,4aclaw2,4aclaw3,4aclaw2,
		4aclaw1;
		

	DELAY           4,4,4,4,4;

	SCYCLES 1,0,0,0,0;
	AMBIENT 0;
	SOUND  slugclaw;
	SDIST  100;
       SVOL 0.2 ;
       FLAGS ONESHOT;
};

SOUND slugsaw, <slugsaw.wav>;
TEXTURE slughit4asaw {
       SCALE_XY        20,20;
	CYCLES  15;
	#SIDES   2;
	BMAPS   4asaw1,4asaw2,4asaw1,
		4asaw2,4asaw1,4asaw2,
		4asaw1,4asaw2,4asaw1,
		4asaw1,4asaw2,4asaw1,
		4asaw2,4asaw3,4asaw1;

		
	       
	DELAY           6,6,6,6,6,
			5,5,5,5,5,
			7,7,7,7,7;
			
	SCYCLES 1,0,0,0,0,
		0,0,0,0,0,
		0,0,0,0,0;
	       

	AMBIENT 0;
	SOUND  slugsaw;
	SDIST  300;
       SVOL 0.2 ;
       FLAGS ONESHOT;
};
#SOUND slugshoot, <slugshot.wav>;
TEXTURE slugleftgunfire {
       SCALE_XY        20,20;
	CYCLES  3;
	#SIDES   2;
	BMAPS   lgunf1,lgunf2,lgunf1;

		
	       
	DELAY           6,2,6;
			
	SCYCLES 0,2,0;
	       

	AMBIENT 0.2;
	SOUND  explode;
	SDIST  400;
       SVOL 0.2 ;
       FLAGS ONESHOT;
};
TEXTURE slugsmallleftgunfire {
       SCALE_XY        20,20;
	CYCLES  3;
	#SIDES   2;
	BMAPS   lgunf1,lgunf2,lgunf1;

		
	       
	DELAY           6,2,6;
			
	SCYCLES 0,2,0;
	       

	AMBIENT 0.2;
	SOUND  explode;
	SDIST  400;
       SVOL 0.3 ;
       #FLAGS ONESHOT;
};



TEXTURE slugdie {
       SCALE_XY        30,30;
	CYCLES  3;
	#SIDES   2;
	BMAPS  slugdie2,slugdie3,slugdie4;               
	DELAY           10,10,10;
	SCYCLES 1,0,0;
      #  AMBIENT 1;
	SOUND  slugdi;
	SDIST  500;
       SVOL 0.4 ;
       FLAGS ONESHOT;
};       

TEXTURE slugdeadt {
       SCALE_XY        30,30;
	CYCLES  1;
	#SIDES   2;
	BMAPS   slugdie4;               
	DELAY           6;
	#SCYCLES 1,0,0,0,0,0;
      #  AMBIENT 1;
	SOUND  slugdi;
	SDIST  200;
       SVOL 0.4 ;
       FLAGS ONESHOT;
};       


ACTOR   slugbig {
	
	WAY slugbig1a;
	TEXTURE sluggrimace;
	HEIGHT  3;
	SPEED           1;
	DIST            30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,3;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK sluginit;
};

ACTION sluginit {
	SET     MY.SKILL1,2000;          // Panzerung
       # SET     MY.SKILL2,200;          // Treffer-Reichweite
       # SET     MY.SKILL3,-40;          // Treffer-Wirkung
       # SET     MY.SKILL4,10;
		 // Points pro Abschuss
	SET     MY.IF_NEAR,slugattacka ;
	#SET     MY.IF_FAR,bionormal;
	SET     MY.IF_HIT,slughita;    
	#SET    MY.VSPEED,1;          ##mod 18-11-96
	 SET    MY.TARGET,FOLLOW;
	SET     MY.EACH_TICK,NULL;
	
}                                 





ACTION slugattacka {
IF_BELOW MY.SKILL1,5;
END;


#SET MY.VSPEED,0;    
SET MY.SPEED 1;


#SET SHOOT_RANGE,100;    #mod 18-11
#SHOOT MY;              #mod 18-11
#SET VIECH, HIT_DIST;
#IF_EQUAL HIT_DIST,0;   #mod 18-11
#  END;                 #mod 18-11

SET MY.TEXTURE,sluggrimace;

SET MY.TARGET, FOLLOW;

SET MY.EACH_CYCLE,pointswegslugbig1;
};




ACTION slugdead {
#beep;
SET SLUGTOT,0;
#SET endepic,0;
#BEEP;
SET MY.SKILL1,0;   
SET SLUGtot,MY.skilL1;

#SET endepic,MY.skilL1;   
SET MY.VSPEED,0.01;
SET MY.EACH_TICK,NULL;
SET MY.EACH_CYCLE,NULL;

SET MY.TARGET,NULL;
SET MY.IF_FAR,NULL;
SET MY.IF_NEAR,NULL ;
SET MY.IF_HIT,NULL;
SET MY.PASSABLE,1;
SET MY.CAREFULLY,0;
SET MY.SPEED 0.01;
SET MY.TEXTURE,slugdie;
SET MY.PLAY,1;
SET MY.EACH_CYCLE,slugdeadt2;   
WAIT 16;
#SET MY.EACH_CYCLE,slugdeadt2;     ##damit auf dem letzten frame slug tot ist
#SET MY.PLAY,1;                     # und richtig abgesavt wird.

SET SLUGTOT,0;
#SET endepic,1;

};
ACTION SLUGDEADT2 {
SET SLUGTOT,0;
#SET endepic,1;

#SET SLUGTOT,5;
SET MY.HEIGHT 0.01;
SET MY.TEXTURE,slugdeadt;
SET MY.PLAY,1;
};

ACTION slughita {
   # SET MY.VSPEED,0;    
    SET MY.SPEED 0.01;

    ADD MY.SKILL1,gunstrength;
    SET SLUGTOT,MY.SKILL1;

    IF_BELOW     MY.SKILL1,10;
     DO slugdead;


    SET MY.TEXTURE,slughit;
    SET MY.PLAY,1;
    WAIT 16; 
    SET MY.TEXTURE,slughit4aclaw;
    SET MY.PLAY,1;
    WAIT 40;
    SET MY.TEXTURE,slughit4asaw;
    SET MY.PLAY,1;
    WAIT 32;
    SET MY.TEXTURE,slugleftgunfire;
    SET MY.PLAY,1;
    RULE PLAYER_TILT     = PLAYER_TILT + 0.8*(PLAYER_HGT+0.3);
    WAIT 16;

    DO slugattacka;

};


ACTION pointswegslugbig1 {
SET SHOOT_RANGE,100;    #mod 18-11
SHOOT MY;              #mod 18-11
SET VIECH, HIT_DIST;
IF_EQUAL VIECH,0;   #mod 18-11
  END;                 #mod 18-11

#SET MY.TEXTURE,4aclaw;   

#SET MY.VSPEED,0;    
RULE PLAYER_TILT     = PLAYER_TILT + 0.8*(PLAYER_HGT+0.3);

  ADD PLAYER_HEALTH,-200;   
  DO playerhit;
SET MY.EACH_CYCLE,NULL;
};

########################slugsmall
ACTOR   slugsmall1 {
	
	WAY slugsmall1a;
	TEXTURE sluggrimace;
	HEIGHT  2;
	SPEED           1;
	DIST            5;                     // Anfangs-Reaktionsradius
       # IF_NEAR,slugsmallshoot;
      #  IF_FAR,aliennormal;
       # IF_HIT,slugsmallhit;
	FLAGS CAREFULLY,sensitive;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK slugsmallinit;
};

ACTION slugsmallinit {
	SET     MY.SKILL1,1500;          // Panzerung
       # SET     MY.SKILL2,200;          // Treffer-Reichweite
       # SET     MY.SKILL3,-40;          // Treffer-Wirkung
       # SET     MY.SKILL4,10;
		 // Points pro Abschuss

	SET     MY.IF_NEAR,slugsmallattack ;
	#SET     MY.IF_FAR,bionormal;
	SET     MY.IF_HIT,slugsmallhit;    
	#SET    MY.VSPEED,1;          ##mod 18-11-96
	 SET    MY.TARGET,FOLLOW;
	SET     MY.EACH_TICK,NULL;
	
}                                 

ACTION slugsmallattack {
IF_BELOW MY.SKILL1,5;
END;


#SET MY.VSPEED,0;    
SET MY.SPEED 1;


SET SHOOT_RANGE,100;    #mod 18-11
SHOOT MY;              #mod 18-11
SET VIECH, HIT_DIST;
IF_EQUAL HIT_DIST,0;   #mod 18-11
  END;                 #mod 18-11

SET MY.TEXTURE,slugsmallleftgunfire;

SET MY.TARGET, FOLLOW;

SET MY.EACH_CYCLE,pointswegslugsmall;
};

ACTION pointswegslugsmall {
SET SHOOT_RANGE,100;    #mod 18-11
SHOOT MY;              #mod 18-11
SET VIECH, HIT_DIST;
IF_EQUAL VIECH,0;   #mod 18-11
  END;                 #mod 18-11

#SET MY.TEXTURE,4aclaw;   

#SET MY.VSPEED,0;    
RULE PLAYER_TILT     = PLAYER_TILT + 0.8*(PLAYER_HGT+0.3);

  ADD PLAYER_HEALTH,-200;   
  DO playerhit;
SET MY.EACH_CYCLE,NULL;
};
ACTION slugsmallhit {
   # SET MY.VSPEED,0;    
    #SET MY.SPEED 0.01;

    ADD MY.SKILL1,gunstrength;
    #SET SLUGTOT,MY.SKILL1;

    IF_BELOW     MY.SKILL1,10;
     DO slugdeadsmall;
    SET MY.TARGET,REPEL;
    WAIT 4;

#    SET MY.TEXTURE,slughit;
#    SET MY.PLAY,1;
    
    WAIT 16;
    SET MY.TARGET,FOLLOW;
    SET MY.TEXTURE,slugsmallleftgunfire;
    SET MY.PLAY,1;
    WAIT 3; 

    DO slugsmallattack;

};
ACTION slugdeadsmall {

SET SLUGTOT,0;
SET MY.SKILL1,0;   

SET MY.VSPEED,0.01;
SET MY.EACH_TICK,NULL;
SET MY.EACH_CYCLE,NULL;

SET MY.TARGET,NULL;
SET MY.IF_FAR,NULL;
SET MY.IF_NEAR,NULL ;
SET MY.IF_HIT,NULL;
SET MY.PASSABLE,1;
SET MY.CAREFULLY,0;
SET MY.SPEED 0.01;
SET MY.TEXTURE,slugdie;
SET MY.PLAY,1;
SET MY.EACH_CYCLE,slugdeadt2;   
WAIT 16;
#SET MY.EACH_CYCLE,slugdeadt2;     ##damit auf dem letzten frame slug tot ist
#SET MY.PLAY,1;                     # und richtig abgesavt wird.
};
ACTION SLUGDEADT2 {
#SET SLUGTOT,5;
SET MY.HEIGHT 0.01;
SET MY.TEXTURE,slugdeadt;
SET MY.PLAY,1;
};
