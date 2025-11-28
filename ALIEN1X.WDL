
BMAP  mpaper1 <mpaper1.pcx>;    
BMAP  mpaper2 <mpaper2.pcx>;    



BMAP  mo1 <0mo1.pcx>;    
#BMAP  mo2 <0mo2.pcx>;
BMAP  mo3 <0mo3.pcx>;    
#BMAP  mo4 <0mo4.pcx>;
BMAP  mo5 <0mo5.pcx>;    
#BMAP  mo6 <0mo6.pcx>;
#BMAP  mo7 <0mo7.pcx>;    
BMAP  mo8 <0mo8.pcx>;
#BMAP  mo9 <0mo9.pcx>;    
#BMAP  mo10 <0mo10.pcx>;

BMAP  mo190 <90mo1.pcx>;    
#BMAP  mo290 <90mo2.pcx>;
BMAP  mo390 <90mo3.pcx>;    
#BMAP  mo490 <90mo4.pcx>;
BMAP  mo590 <90mo5.pcx>;    
#BMAP  mo690 <90mo6.pcx>;
#BMAP  mo790 <90mo7.pcx>;    
BMAP  mo890 <90mo8.pcx>;
#BMAP  mo990 <90mo9.pcx>;    
#BMAP  mo1090 <90mo10.pcx>;

BMAP  mo1180 <180mo1.pcx>;    
#BMAP  mo2180 <180mo2.pcx>;
BMAP  mo3180 <180mo3.pcx>;    
#BMAP  mo4180 <180mo4.pcx>;
BMAP  mo5180 <180mo5.pcx>;    
#BMAP  mo6180 <180mo6.pcx>;
#BMAP  mo7180 <180mo7.pcx>;    
BMAP  mo8180 <180mo8.pcx>;
#BMAP  mo9180 <180mo9.pcx>;    
#BMAP  mo10180 <180mo10.pcx>;  

BMAP  aliensht1 <0mosh1.pcx>;    
BMAP  aliensht2 <0mosh2.pcx>;
BMAP  aliensht3 <mshootx1.pcx>;    
BMAP  aliensht4 <mshootx2.pcx>;
BMAP  aliensht5 <mshootx3.pcx>; 


#BMAP  mohit1 <mohit1.pcx>;    
#BMAP  mohit2 <mohit2.pcx>;
#BMAP  mohit3 <mohit3.pcx>;    
BMAP  mohit4 <mohit4.pcx>;
#BMAP  mohit5 <mohit5.pcx>;    
BMAP  mohit6 <mohit6.pcx>;
#BMAP  mohit7 <mohit7.pcx>;    
BMAP  mohit8 <mohit8.pcx>;
#BMAP  mo9180 <180mo9.pcx>;

BMAP  mgrowl1 <mgrowl1.pcx>;    
BMAP  mgrowl2 <mgrowl2.pcx>;


BMAP  mofall1 <mofall2.pcx>;    
BMAP  mofall2 <mofall3.pcx>;
#BMAP  mofall3 <mofall4.pcx>;    
#BMAP  mofall4 <mofall5.pcx>;
BMAP  mofall5 <mofall6.pcx>;


#BMAP  motlk1 <mtlk5.pcx>;    
#BMAP  motlk2 <mtlk6.pcx>;
BMAP  motlk3 <mtlk7.pcx>;    
BMAP  motlk4 <mtlk8.pcx>;
BMAP  motlk5 <mtlk9.pcx>;    


###Trigger der transporter durch IF_ENTER von festungsrampe

SOUND aliensteps, <step1.wav>;

TEXTURE  alienwalk {
	SIDES 8;
	CYCLES 4 ;
	SCALE_XY   38,38     ;
	BMAPS           mo1,mo3,mo5,mo8,   #mo9,mo10;
			mo190,mo390,mo590,mo890,
			mo190,mo390,mo590,mo890,
			mo190,mo390,mo590,mo890,
			mo1180,mo3180,mo5180,mo8180,
			mo190,mo390,mo590,mo890,
			mo190,mo390,mo590,mo890,
			mo190,mo390,mo590,mo890;
		      
		      #  fred45v1,fred45v2,
		      #  fredsid1,fredsid2,
		      #  fred45h1,fred45h2,
		      #  fredh1,fredh2,
		      #  fred45h1,fred45h2,
		      #  fredsid1,fredsid2,
		      #  fred45v1,fred45v2;
		       
	MIRROR 0,0,0,0,0,1,1,1;   
	DELAY 4,4,4,4;#   3,3;





	SCYCLES 1,0,1,0;#0,0,0,0;
      #  AMBIENT 1;
	SOUND  aliensteps;
	SDIST  200;
       SVOL 0.7 ;

       # SOUND tank;       
       #  FLAGS        SLOOP;
       # SVOL 0.2;
       # SDIST 30;
};
 SOUND alien1shoot, <alien2s.wav>;
# SOUND alien2shoot, <alien1s.wav>;   
TEXTURE alienshoot2 {
       SCALE_XY        38,38;
	CYCLES  4;
	#SIDES   2;
	BMAPS   aliensht2,aliensht1,aliensht2,aliensht1;
	       
	DELAY          3,3,3,3;
	SCYCLES 1,0,1,0;
      #  AMBIENT 1;
	SOUND  alien1shoot;  #doppelschuss
	SDIST  200;
       SVOL 0.4 ;
      
       
};

TEXTURE alienshoot {
       SCALE_XY        38,38;
	CYCLES  4;
	#SIDES   2;
	BMAPS   aliensht4,aliensht5,aliensht3,aliensht4;#,aliensht3;
	       
	DELAY          4,4,4,6;#4;
	SCYCLES 0,1,0,0;#0;
      #  AMBIENT 1;
	SOUND  alien1shoot;
	SDIST  200;
       SVOL 0.5 ;
      
       
};


SOUND alien1scream, <alien1.wav>;   
TEXTURE alienhit {
       SCALE_XY        38,38;
	CYCLES  7;
	#SIDES   2;
	BMAPS   mohit6,mohit4,mohit6,mohit8,mohit6,mohit4,mgrowl1;
	       
	DELAY           2,2,2,4,2,2,2;
	SCYCLES 1,0,0,0,0,0,0;
      #  AMBIENT 1;
	SOUND  alien1scream;
	SDIST  200;
       SVOL 0.2 ;
       FLAGS ONESHOT;
};

SOUND mgrowl, <mgrowl.wav>;

TEXTURE aliengrowl {
       SCALE_XY        38,38;
	CYCLES  6;
	#SIDES   2;
	BMAPS   mgrowl1,mgrowl2,mgrowl1,mgrowl2,mgrowl1,mgrowl2;
	       
	DELAY           4,6,4,6,4,4;
	SCYCLES 1,0,0,0,0,0;
      #  AMBIENT 1;
	SOUND  mgrowl;
	SDIST  200;
       SVOL 0.4 ;
       FLAGS ONESHOT;
};



SOUND monstalk, <monstalk.wav>;   

TEXTURE alientalk {
       SCALE_XY        38,38;
	CYCLES  10;
	#SIDES   2;
	BMAPS   motlk3,motlk4,motlk3,motlk4,motlk5,motlk4,motlk5,
	       motlk4,motlk5,motlk3;
	       
	DELAY           2,2,2,4,4,4,4,4,4,4;
	SCYCLES 0,0,0,0,1,0,0,0,1,0;
      #  AMBIENT 1;
	SOUND  monstalk;
	SDIST  200;
       SVOL 0.3 ;
       FLAGS ONESHOT;
};

TEXTURE alienread {
       SCALE_XY        38,38;
	CYCLES  2;
	#SIDES   2;
	BMAPS   mpaper1,mpaper2;
	       
	DELAY           8,8;
	SCYCLES 1,0,;
      #  AMBIENT 1;
	SOUND  mgrowl;
	SDIST  50;
       SVOL 0.1 ;
       #FLAGS ONESHOT;
};



SOUND aliendi, <aliendi.wav>;  
TEXTURE aliendie {
       SCALE_XY        38,38;
	CYCLES  5;
	#SIDES   2;
	BMAPS   mofall1,mofall2,mofall1,mofall2,mofall5;               
	DELAY          4,4,4,5,5;# 2,2,2,5,5,5,5;
	SCYCLES 1,0,0,0,0;
      #  AMBIENT 1;
	SOUND  aliendi;
	SDIST  200;
       SVOL 0.8 ;
       FLAGS ONESHOT;
};       
TEXTURE aliendeadt {
       SCALE_XY        38,38;
	CYCLES  1;
	#SIDES   2;
	BMAPS   mofall5;               
	DELAY           2;
	#SCYCLES 1,0,0,0,0,0,0;
      #  AMBIENT 1;
	#SOUND  aliendi;
	#SDIST  200;
       #SVOL 0.8 ;
       FLAGS ONESHOT;
};       




ACTOR   alien1 {
	
	WAY alien1a;
	TEXTURE alienwalk;
	HEIGHT  0;
	SPEED           0.4;
	DIST            40;                     // Anfangs-Reaktionsradius
      # IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL1  100;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};
ACTOR   alien1slaveguard {
	
	WAY alien1slaveguarda;
	TEXTURE alienwalk;
	HEIGHT  0;
	SPEED           0.8;
	DIST            5;                     // Anfangs-Reaktionsradius
      # IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL1  100;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};

ACTOR   alien2 {
	
	WAY alien2a;
	TEXTURE alienwalk;
	HEIGHT  0;
	SPEED           0.3;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};

ACTOR   alien2slaveguard {
	
	WAY alien2slaveguarda;
	TEXTURE alienwalk;
	HEIGHT  0;
	SPEED           0.8;
	DIST            5;                     // Anfangs-Reaktionsradius
      # IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL1  100;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};

ACTOR   alien3 {
	
	WAY alien3a;
	TEXTURE alienwalk;
	HEIGHT  0;
	SPEED           0.3;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};

ACTOR   alien3slaveguard {
	
	WAY alien3slaveguarda;
	TEXTURE alienwalk;
	HEIGHT  0;
	SPEED           0.8;
	DIST            5;                     // Anfangs-Reaktionsradius
      # IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL1  100;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};


ACTOR   alien4 {
	
	WAY alien4a;
	TEXTURE alienwalk;
	HEIGHT  0;
	SPEED           0.3;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};
ACTOR   alien5 {
	
	WAY alien5a;
	TEXTURE alienwalk;
	HEIGHT  0;
	SPEED           0.3;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};

ACTOR   alien6 {
	
	WAY alien6a;
	TEXTURE alienwalk;
	HEIGHT  0;
	SPEED           0.3;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};


ACTOR   alien1read {
	
	WAY alien1reada;
	TEXTURE alienread;
	HEIGHT  0;
	SPEED           0;
	DIST            10;                     // Anfangs-Reaktionsradius
      # IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;#SENSITIVE;
	#TARGET FOLLOW;

      #   FLAGS GROUND;
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL1  100;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};


ACTOR   alien2read {
	
	WAY alien2reada;
	TEXTURE alienread;
	HEIGHT  0;
	SPEED           0;
	DIST            10;                     // Anfangs-Reaktionsradius
      # IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;#SENSITIVE;
	#TARGET FOLLOW;

      #   FLAGS GROUND;
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL1  100;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};
ACTOR   alien3read {
	
	WAY alien3reada;
	TEXTURE alienread;
	HEIGHT  0;
	SPEED           0;
	DIST            10;                     // Anfangs-Reaktionsradius
      # IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;#SENSITIVE;
	#TARGET FOLLOW;

      #   FLAGS GROUND;
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL1  100;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};
ACTOR   alien4read {
	
	WAY alien4reada;
	TEXTURE alienread;
	HEIGHT  0;
	SPEED           0;
	DIST            10;                     // Anfangs-Reaktionsradius
      # IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;#SENSITIVE;
	#TARGET FOLLOW;

      #   FLAGS GROUND;
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL1  100;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};

ACTOR   alien5read {
	
        WAY alien5reada;
	TEXTURE alienread;
	HEIGHT  0;
	SPEED           0;
	DIST            10;                     // Anfangs-Reaktionsradius
      # IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;#SENSITIVE;
	#TARGET FOLLOW;

      #   FLAGS GROUND;
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL1  100;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};



####aliens die sofort den player jagen


ACTOR   alien1sensitive {
	
	WAY alien1sensitivea;
	TEXTURE alienwalk;
	HEIGHT  0;
	SPEED           0.4;
	DIST            20;                     // Anfangs-Reaktionsradius
      # IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY,SENSITIVE;
	#TARGET FOLLOW;

      #   FLAGS GROUND;
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL1  100;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};

ACTOR   alien2sensitive {
	
	WAY alien2sensitivea;
	TEXTURE alienwalk;
	HEIGHT  0;
	SPEED           0.6;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY,SENSITIVE;
	#TARGET FOLLOW;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};
ACTOR   alien3sensitive {
	
	WAY alien3sensitivea;
	TEXTURE alienwalk;
	HEIGHT  0;
	SPEED           0.3;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY,sensitive;
	TARGET FOLLOW;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};

ACTOR   alien4sensitive {
	
	WAY alien4sensitivea;
	TEXTURE alienwalk;
	HEIGHT  0;
	SPEED           0.3;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY,sensitive;
	TARGET FOLLOW;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};
ACTOR   alien5sensitive {
	
	WAY alien5sensitivea;
	TEXTURE alienwalk;
	HEIGHT  0;
	SPEED           0.3;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY,sensitive;
	TARGET FOLLOW; 
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};

ACTOR   alien6sensitive {
	
	WAY alien6sensitivea;
	TEXTURE alienwalk;
	HEIGHT  0;
	SPEED           0.3;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY,sensitive;
	TARGET FOLLOW; 
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};


####   alientransporter besatzung, nur alien1trans verwenden!
####wird durch festungsrampe betreten ausgel”st;;

ACTOR   alien6trans {
	
	WAY alien6a;
	TEXTURE alienwalk;
       # HEIGHT  0;
	SPEED           0.7;
	DIST            20;
	TARGET FOLLOW;                    // Anfangs-Reaktionsradius
      #  IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};
ACTOR   alien7trans {
	
	WAY alien7a;
	TEXTURE alienwalk;
	HEIGHT  0;
	SPEED           0.4;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK alieninit;
};


#####  alienwaechter################
####alien1-3slaveguard werde von ihm benachrichtigt;


ACTOR   alien1guard {
	
	WAY alien1guarda;
	TEXTURE alienwalk;
	HEIGHT  0;
	SPEED           0.4;
	DIST            30;                     // Anfangs-Reaktionsradius
      # IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;#SENSITIVE;
	#TARGET FOLLOW;

      #   FLAGS GROUND;
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL1  100;                              // Schwierigkeitslevel
	EACH_TICK alienguardinit;
};
ACTION alienguardinit {
	SET     MY.SKILL1,100;          // Panzerung
       # SET     MY.SKILL2,200;          // Treffer-Reichweite
       # SET     MY.SKILL3,-40;          // Treffer-Wirkung
       # SET     MY.SKILL4,10;           // Points pro Abschuss
	SET     MY.IF_NEAR,alienattackguard ;
	SET     MY.IF_FAR,aliennormalguard;
	SET     MY.IF_HIT,alienhitaguard;    
	# DO              virus_init;  
	SET MY.EACH_TICK,NULL;
	#SET MY.VSPEED,0.5;
};

SKILL havetalked{ };

ACTION alienattackguard {

#SET MY.VSPEED,0;
IF_BELOW MY.SKILL1,5;
  END;
###
IF_ABOVE alienmaskeda,1;
  END;
##

SET MY.SPEED 0.01;

### alien spricht einmal block--
IF_ABOVE havetalked,0;
  GOTO niemehrtalk;

SET MY.TEXTURE,alienhit;   #alien regt sich auf
SET MY.PLAY,1;
WAIT 16;

SET MY.TEXTURE,alientalk;      #alien greift walkie
SET MY.PLAY,1;
WAIT 40;
IF_BELOW MY.SKILL1,5;
  END;

SET MY.TEXTURE, alienwalk;
SET MY.TARGET,FOLLOW;
SET havetalked,1;

niemehrtalk:
##### alien spricht einmal block--ENDE

SET ALIEN1SLAVEGUARD.TARGET,FOLLOW;  ###alienslaveguards zur hilfe holen
SET ALIEN2SLAVEGUARD.TARGET,FOLLOW;
SET ALIEN3SLAVEGUARD.TARGET,FOLLOW;

SET MY.TEXTURE,alienshoot;
SET MY.EACH_CYCLE,pointswegalien1guard;
};


ACTION aliennormalguard {

IF_BELOW MY.SKILL1,5;
  END;

SET MY.SPEED 0.6;
SET MY.TEXTURE,alienwalk;
SET MY.TARGET,FOLLOW;
#SET MY.VSPEED,0;
SET MY.EACH_CYCLE,NULL;
};

ACTION aliendeadguard {
SET MY.EACH_CYCLE, NULL;
SET MY.TARGET,NULL;    

SET MY.EACH_TICK, NULL;

SET MY.IF_FAR,NULL;
SET MY.IF_NEAR,NULL ;
SET MY.IF_HIT,NULL;

SET MY.SPEED 0.01;
SET MY.TEXTURE,aliendie;
SET MY.PLAY,1;
WAIT 12;
SET MY.TEXTURE,aliendeadt;
SET MY.PLAY,1;

 
#SET MY.IF_FAR,NULL;
#SET MY.IF_NEAR,NULL ;
#SET MY.IF_HIT,NULL;
SET MY.PASSABLE,1;
SET MY.DIST,NULL;
SET MY.CAREFULLY,0;
};


ACTION alienhitaguard {
    IF_BELOW     MY.SKILL1,5;
    DO  aliendeadguard;

SET MY.EACH_CYCLE,NULL;
#SET MY.EACH_TICK,alienhita;


SET MY.SPEED 0.01;
#SET MY.VSPEED,0;

ADD MY.SKILL1,gunstrength;
SET MY.TEXTURE,alienhit;     
SET MY.PLAY,1;





#SET MY.DIST,5;


#SET MY.EACH_TICK, NULL;
WAIT 14;

DO alienattackguard;
};


ACTION pointswegalien1guard {


SET SHOOT_RANGE,100;    #mod 18-11
SHOOT MY;              #mod 18-11
SET VIECH, HIT_DIST;
IF_EQUAL VIECH,0;   #mod 18-11
  END;                 #mod 18-11

IF_BELOW MY.SKILL1,5;
  END;

#SET MY.TEXTURE,alienshoot;   #!!
###SET MY.EACH_CYCLE,NULL; #mod22-11
RULE PLAYER_TILT     = PLAYER_TILT + 0.3*(PLAYER_HGT);

  ADD PLAYER_HEALTH,-20;   
  DO playerhit;
};




##### normalo   Aliens   und Aliensensitive

ACTION alieninit {
	SET     MY.SKILL1,150;          // Panzerung
       # SET     MY.SKILL2,200;          // Treffer-Reichweite
       # SET     MY.SKILL3,-40;          // Treffer-Wirkung
       # SET     MY.SKILL4,10;           // Points pro Abschuss
	SET     MY.IF_NEAR,alienattack ;
	SET     MY.IF_FAR,aliennormal;
	SET     MY.IF_HIT,alienhita;    
	# DO              virus_init;  
	SET MY.EACH_TICK,NULL;
	#SET MY.VSPEED,0.1;
};




////////////////////////////////////////////////////
ACTION alienattack {
###

IF_ABOVE alienmaskeda,1;      # abbruch wenn player alienmaske hat
  END;
##
IF_BELOW MY.SKILL1,5;      # abbruch wenn  alien fast tot
  END;

####


#####

SET MY.TEXTURE,aliengrowl;    #mod 24-11 
SET MY.PLAY,1;
WAIT 16;
#RULE PLAYER_TILT     = PLAYER_TILT + 1.9*(PLAYER_HGT); ##neu 1-12       

ADD     ahead_speed,-0.5;    
SET MY.TEXTURE,alienshoot;    #mod 18-11

#####


SET MY.DIST,15;               # distanz verkuerzen
SET MY.SPEED 0.01; 
#SET MY.VSPEED,0;
IF_BELOW MY.SKILL1,5;
  END;


#SET MY.TEXTURE,alienshoot;    #mod 18-11 
SET MY.EACH_CYCLE,pointswegalien1;
};


ACTION aliennormal {

IF_BELOW MY.SKILL1,5;
END;

SET MY.SPEED 0.7;
SET MY.TEXTURE,alienwalk;
SET MY.TARGET,FOLLOW;
#SET MY.VSPEED,0;
SET MY.EACH_CYCLE,NULL;
};

ACTION aliendead {
#DO POWERUP;
SET MY.TARGET,NULL;     
SET MY.EACH_TICK, NULL;
SET MY.EACH_CYCLE, NULL;
SET MY.IF_FAR,NULL;
SET MY.IF_NEAR,NULL ;
SET MY.IF_HIT,NULL;

SET MY.SPEED 0.01;
SET MY.TEXTURE,aliendie;
SET MY.PLAY,1;
WAIT 12;
SET MY.TEXTURE,aliendeadt;
SET MY.PLAY,1;


#SET MY.IF_FAR,NULL;
#SET MY.IF_NEAR,NULL ;
#SET MY.IF_HIT,NULL;
SET MY.PASSABLE,1;
SET MY.DIST,NULL;
SET MY.CAREFULLY,0;
};


ACTION alienhita {
SET MY.EACH_CYCLE,NULL;
IF_BELOW     MY.SKILL1,5;
    DO  aliendead;
      
SET MY.SPEED 0.01;
ADD MY.SKILL1,gunstrength;
SET MY.TEXTURE,alienhit;     
SET MY.PLAY,1;

WAIT 14;

IF_BELOW MY.SKILL1,5;
END;

SET MY.TEXTURE,alienwalk;
  SET MY.SPEED 1;
  #IF_ABOVE   MY.SKILL1,95;   #mod 21.11
   #   SET MY.WAYPOINT,2;
   #IF_ABOVE   MY.SKILL1,85;
    # SET MY.WAYPOINT,4;  
   #IF_ABOVE   MY.SKILL1,75;
    #  GOTO POINT75;
  #IF_ABOVE   MY.SKILL1,65;
   #   SET MY.WAYPOINT,4;
   #IF_ABOVE   MY.SKILL1,25;
    #   GOTO POINT45;

   #point75:
   #SET MY.WAYPOINT,2;
   #point45:
   #SET MY.WAYPOINT,3; 
   #point15:
   #DO powerup;
   #SET MY.WAYPOINT,4;

   WAIT 15;                #mod 21.11

DO alienattack;
};



ACTION pointswegalien1 {

IF_BELOW MY.SKILL1,5;
END;


SET SHOOT_RANGE,100;    #mod 18-11
SHOOT MY;              #mod 18-11
SET VIECH, HIT_DIST;
IF_EQUAL VIECH,0;   #mod 18-11
  END;                 #mod 18-11




RULE PLAYER_TILT     = PLAYER_TILT + 0.9*(PLAYER_HGT);
ADD     ahead_speed,-0.15; 

  ADD PLAYER_HEALTH,-20;
 #### SET MY.EACH_CYCLE,NULL;       #mod 22-11
IF_BELOW MY.SKILL1,5;
END;



IF_ABOVE MY.SKILL1,80;
SET MY.TEXTURE,alienshoot;

IF_BELOW MY.SKILL1,80;
SET MY.TEXTURE,alienshoot2;

  DO playerhit;
};


#IF_a,POWERUP; 
#IF_y,getenergy; 

ACTION powerup {
#SET EACH_TICK.5,powerup; 
#SET ALIEN1.IF_NEAR, NULL;
#SET ALIEN1.IF_HIT, NULL;
#SET ALIEN1.IF_FAR, NULL; 
#SET ALIEN1.EACH_CYCLE,NULL;
#SET ALIEN1.EACH_TICK,NULL;   

#SET ALIEN1.TEXTURE, alienwalk; 

#SET alien1.WAY,alien1a;   
SET alien1.WAYPOINT,1; 
SET MY.SPEED,3.6;  
SET  ALIEN1.IF_ARRIVED,getenergy; 

};


ACTION getenergy{
 
#SET EACH_TICK.5, NULL;
SET EACH_TICK.6, NULL;    
SET ALIEN1.SPEED,0;
PLAY_SOUND intro, 0.7;
SET ALIEN1.TEXTURE,alienhit;

WAIT 8;
SET ALIEN1.TEXTURE,alienwalk;
SET ALIEN1.TARGET,FOLLOW;
SET ALIEN1.SPEED,3.6;

};





///////////////////////////////////////////////////////////////////
  
#BMAP trans1 <troops2s.pcx>;
BMAP trans2 <troops3s.pcx>;
BMAP trans3 <troops1s.pcx>;

WALL nebeltransporttrigger {
      #DIST 20;
      #IF_NEAR,alientransstart;



      TEXTURE        nebelt;
      OFFSET_X,1;
      FLAGS TRANSPARENT;
      FLAGS FENCE;
      FLAGS IMMATERIAL;
      FLAGS PASSABLE;
      

};

SOUND trans,<trans2.wav>;


TEXTURE alientrans {
       SCALE_XY        28,28;
	CYCLES  2;
	#SIDES   2;
	BMAPS   trans2,trans3;
	       
	DELAY          3,3;
	SCYCLES 1,0;
     # #  AMBIENT 1;
	SOUND  trans;
	SDIST  700;
       SVOL 1 ;
      
       
};
BMAP transleer <trpleer1.pcx>;
TEXTURE atransleer {
       SCALE_XY        28,28;
	CYCLES  1;
	#SIDES   2;
	BMAPS   transleer;#,trans2,trans3;
	       
	DELAY          3;#,3,3;
       # SCYCLES 1,0,0;
     # #  AMBIENT 1;
       # SOUND  alien1shoot;
      #  SDIST  50;
      # SVOL 0.0 ;
      
       
};

ACTOR   alientrans1 {
	
       WAY atrans1a;
	TEXTURE alientrans;
	HEIGHT  1;
	SPEED           0.01;
	DIST            40;                     // Anfangs-Reaktionsradius
      # IF_NEAR,alienattack;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL1  100;                              // Schwierigkeitslevel
	EACH_TICK alientransinit;
};
ACTION alientransinit {
	SET     MY.SKILL1,300;          // Panzerung
       # SET     MY.SKILL2,200;          // Treffer-Reichweite
       # SET     MY.SKILL3,-40;          // Treffer-Wirkung
       # SET     MY.SKILL4,10;           // Points pro Abschuss
       # SET     MY.IF_NEAR,alientransland ;
       # SET     MY.IF_FAR,alientransfar;
       # SET     MY.IF_HIT,alienhita;    
	# DO              virus_init;  
	SET MY.EACH_TICK,NULL;
       # SET MY.VSPEED,0;
       SET MY.EACH_TICK,ALIENland;
      
};

ACTION alientransstart{

  
 
  SET ALIENtrans1.HEIGHT,40;
  SET ALIENtrans1.SPEED 3;
 #SET EACH_TICK.16,view; 


};

#ACTION view {
 
#SET PLAYER_ANGLE,alientrans1.ANGLE;
#SET PLAYER_X,alientrans1.X;                  
#SET PLAYER_Y,alientrans1.Y;                  
#SET PLAYER_Z,alientrans1.HEIGHT;                  
   
#};

ACTION alienland{
 IF_EQUAL MY.WAYPOINT,4;
  DO alienstop;
  
};
ACTION alienstop{
   #BEEP;


  SET MY.TARGET,NULL;
  SET MY.SPEED,0.01;
 
  descent:
  ADD MY.HEIGHT,-.5;
  WAIT 1;

  IF_BELOW MY.HEIGHT,0;
  DO landstop;
  

  goto descent;
  
  
  
};



ACTION landstop {
 
SET MY.TEXTURE,atransleer;


SET ALIEN6trans.x,MY.X;
SET ALIEN6trans.y,MY.y;
SET ALIEN6trans.region,MY.REGION;
SET ALIEN6trans.INVISIBLE,0;

SET FESTUNGSRAMPE.IF_ENTER,NULL;
#SET nebeltransporttrigger.IF_NEAR,NULL; 
#SET EACH_TICK.16,NULL; 
SET MY.EACH_TICK,NULL;  

};







