BMAP  sd01 <sd01.pcx>;    
BMAP  sd02 <sd02.pcx>;
BMAP  sd03 <sd03.pcx>;    
BMAP  sd04 <sd04.pcx>;
BMAP  se01 <se01.pcx>;    
BMAP  se02 <se02.pcx>;
BMAP  se03 <se03.pcx>;    
BMAP  se04 <se04.pcx>;
#BMAP  sf01 <sf01.pcx>;
#BMAP  sf02 <sf02.pcx>;
#BMAP  sf03 <sf03.pcx>;
#BMAP  sf04 <sf04.pcx>;

BMAP  scorpatk1 <sd05.pcx>;    
BMAP  scorpatk2 <sd06.pcx>;
BMAP  scorpatk3 <sd07.pcx>;    
BMAP  scorpatk4 <sd08.pcx>;

#BMAP  scorphit1 <sd09.pcx>;
#BMAP  scorphit2 <sd10.pcx>;
#BMAP  scorphit3 <sd11.pcx>;    
#BMAP  scorphit4 <sd12.pcx>;

BMAP  scorpdie1 <sd13.pcx>;
BMAP  scorpdie2 <sd14.pcx>;
BMAP  scorpdie3 <sd15.pcx>;
BMAP  scorpdie4 <sd16.pcx>;    


TEXTURE  SCORPwalk {
	SIDES 8;
	CYCLES 4 ;
	SCALE_XY   25,25     ;
	BMAPS           SD01,sd02,sd03,sd04,     
			SD01,sd02,sd03,sd04,
			se01,se02,se03,se04,
			se01,se02,se03,se04,
			se01,se02,se03,se04,
			se01,se02,se03,se04,
			se01,se02,se03,se04,
			se01,se02,se03,se04;
		      
		      #  fred45v1,fred45v2,
		      #  fredsid1,fredsid2,
		      #  fred45h1,fred45h2,
		      #  fredh1,fredh2,
		      #  fred45h1,fred45h2,
		      #  fredsid1,fredsid2,
		      #  fred45v1,fred45v2;
		       
	MIRROR 0,0,0,0,0,1,1,1;   
	DELAY 2,2,2,2;#   3,3;





	SCYCLES 1,0,1,0;
      #  AMBIENT 1;
	SOUND  aliensteps;
	SDIST  200;
       SVOL 0.7 ;

       # SOUND tank;       
       #  FLAGS        SLOOP;
       # SVOL 0.2;
       # SDIST 30;
};


SOUND scorpd, <scorpdie.wav>;

TEXTURE scorpdie {
      SCALE_XY        25,25;
	CYCLES  4;
	#SIDES   2;
	BMAPS   scorpdie1,scorpdie2,scorpdie3,scorpdie4;#'bdie05,bdie06;               
	DELAY           6,6,6,6;#5,5;
	SCYCLES 1,0,0,0;#,0,0;
#      #  AMBIENT 1;
	SOUND  scorpd;
	SDIST  200;
       SVOL 0.6 ;
       FLAGS ONESHOT;
};
TEXTURE scorpdeadt {
      SCALE_XY        25,25;
	CYCLES  1;
	#SIDES   2;
	BMAPS   scorpdie4;#'bdie05,bdie06;               
	DELAY           6;#5,5;
	#SCYCLES 1,0,0,0;#,0,0;
#      #  AMBIENT 1;
	#SOUND  scorpd;
	#SDIST  200;
       #SVOL 0.6 ;
       FLAGS ONESHOT;
};       



#SOUND scorph, <scorphit.wav>;
#TEXTURE scorphit {
#      SCALE_XY        25,25;
#        CYCLES  4;
#        #SIDES   2;
#        BMAPS   scorphit1,scorphit2,scorphit3,scorphit4;#'bdie05,bdie06;               
#        DELAY           4,4,4,4;#5,5;
#        SCYCLES 1,0,0,0;#,0,0;
##      #  AMBIENT 1;
#        SOUND  scorph;
#        SDIST  200;
#       SVOL 0.6 ;
#       FLAGS ONESHOT;
#};       
SOUND scorpatk, <scorpatk.wav>;  
TEXTURE scorpattack {
      SCALE_XY        25,25;
	CYCLES  4;
	#SIDES   2;
	BMAPS   scorpatk1,scorpatk2,scorpatk3,scorpatk4;#'bdie05,bdie06;               
	DELAY           4,4,4,4;#5,5;
	SCYCLES 1,0,0,0;#,0,0;
#      #  AMBIENT 1;
	SOUND  scorpatk;
	SDIST  200;
       SVOL 0.4 ;
      # FLAGS ONESHOT;
};       





ACTOR   scorp1 {
	
	WAY scorp1a;
	TEXTURE scorpwalk;
	HEIGHT  -23;
	SPEED           0.3;
	DIST            60;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,3;
      #  IF_FAR,aliennormal;
      #  IF_HIT,scorphita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK scorpinit;
};
ACTOR   scorp2 {
	
	WAY scorp2a;
	TEXTURE scorpwalk;
	HEIGHT  -10;
	SPEED           0.3;
	DIST            30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,3;
      #  IF_FAR,aliennormal;
      #  IF_HIT,scorphita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK scorpinit;
};
ACTOR   scorp3 {
	
	WAY scorp3a;
	TEXTURE scorpwalk;
	HEIGHT  -10;
	SPEED           0.3;
	DIST            100;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,3;
      #  IF_FAR,aliennormal;
      #  IF_HIT,scorphita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK scorpinit;
};
ACTOR   scorp4 {
	
	WAY scorp3a;
	TEXTURE scorpwalk;
	HEIGHT  -10;
	SPEED           0.3;
	DIST            30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,3;
      #  IF_FAR,aliennormal;
      #  IF_HIT,scorphita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK scorpinit;
};


ACTION scorpinit {
	SET     MY.SKILL1,100;          // Panzerung
       # SET     MY.SKILL2,200;          // Treffer-Reichweite
       # SET     MY.SKILL3,-40;          // Treffer-Wirkung
       # SET     MY.SKILL4,10;
		 // Points pro Abschuss
	SET     MY.IF_NEAR,scorpattacka ;
	SET     MY.IF_FAR,scorpnormal;
	SET     MY.IF_HIT,scorphita;    
       
}                                 



ACTION scorpattacka {
###
IF_ABOVE alienmaskeda,1;
  END;
##



SET MY.EACH_TICK,scorpattacka;
SET MY.SPEED 0.01;

SET MY.TEXTURE,scorpattack;
SET MY.PLAY,1;
SET MY.EACH_TICK, NULL;
#SET MY.PLAY,1;
SET MY.SPEED 0.3;
#SET MY.TEXTURE,scorpwalk;
SET MY.EACH_CYCLE,pointswegscorp1;
SET MY.TARGET, FOLLOW;
};


ACTION scorpnormal {
SET MY.SPEED 0.3;
SET MY.TEXTURE,scorpwalk;
SET MY.EACH_CYCLE,NULL;
};

ACTION scorpdead {
SET MY.SPEED 0.01;
SET MY.TEXTURE,scorpdie;
SET MY.PLAY,1;
WAIT 12;
SET MY.TEXTURE,scorpdeadt;
SET MY.PLAY,1;

SET MY.TARGET,NULL;     
SET MY.IF_FAR,NULL;
SET MY.IF_NEAR,NULL ;
SET MY.IF_HIT,NULL;
SET MY.PASSABLE,1;

};


ACTION scorphita {


SET MY.EACH_TICK,scorphita;



#SET MY.TEXTURE,scorphit; 
#SET MY.PLAY,1;

SET MY.SPEED 0.01;


SET MY.TEXTURE,scorpattack;

SET MY.TARGET,FOLLOW;
SET MY.SPEED 0.8; 
    ADD MY.SKILL1,gunstrength;
    
   IF_BELOW     MY.SKILL1,5;
     CALL scorpdead;
SET MY.EACH_TICK, NULL;
};


ACTION pointswegscorp1 {
RULE PLAYER_TILT     = PLAYER_TILT + 0.3*(PLAYER_HGT+0.3);

  ADD PLAYER_HEALTH,-10;   
  DO playerhit;
};



