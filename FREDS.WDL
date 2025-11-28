


#TEXTURE fmorf {
 #      SCALE_XY        45,45;
  #      CYCLES  8;
   #     BMAPS   morf1,morf2,morf3,morf4, morf5,morf6,morf7,morf9;
    #    DELAY           5,5,5,5 ,5,5,5,5;
     #   AMBIENT 1;
      #  SOUND  hey;
       # SDIST  5;
       # SVOL 0.5 ;
       # FLAGS           ONESHOT;
	
#};


     

 SOUND monstshoot, <monst.wav>;   

TEXTURE fmonshoot {
       SCALE_XY        40,40;
	CYCLES  4;
	#SIDES   2;
	BMAPS   monswafv1,monshot1,monswafv2,monshot1;
	       
	DELAY           5,2,2,5;
	SCYCLES 0,1,0,1;
      #  AMBIENT 1;
	SOUND  monstshoot;
	SDIST  50;
       SVOL 0.5 ;
      
       
};

SOUND monsdie,<monsdie.wav>;

TEXTURE freddead {
       SCALE_XY        40,40;
	CYCLES  4;
	#SIDES   2;
	BMAPS   freddie1,freddie3,
		freddie6,freddie7;
	       
	DELAY           5,5,5,5;
	SCYCLES 1,0,0,0;
	AMBIENT 1;
	SOUND  monsdie;
	SDIST  80;
	SVOL 0.5 ;
	FLAGS           ONESHOT;
	
};
TEXTURE freddeadt {
       SCALE_XY        40,40;
	CYCLES  1;
	#SIDES   2;
	BMAPS   freddie7;
		
	       
	DELAY           5;
       #SCYCLES 1,0,0,0,0,0,0;
       # AMBIENT 1;
	#SOUND  monsdie;
       # SDIST  50;
       # SVOL 0.7 ;
	FLAGS           ONESHOT;
	
};


TEXTURE fmonswalk {
       SCALE_XY        40,40;
	CYCLES  2;
	SIDES   2;
	BMAPS   monswafv1,monswafv2,
		monswafv1,monswafv2;

	DELAY           5,5;
	AMBIENT 1;
	#SOUND  hey;
	#SDIST  5;
	#SVOL 0.5 ;
	#FLAGS           ONESHOT;
	
};



ACTOR   fred1 {
	WAY fred1a;
	TEXTURE fmonswalk;
	HEIGHT  0;
	SPEED           0.5;
	DIST            50;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      FLAGS CAREFULLY;
      #   FLAGS GROUND; 
      #  IF_HIT,medhit;
      #  SET MY.SKILL1,100;
	MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}
ACTOR   fred2 {
	WAY fred2a;
	TEXTURE fmonswalk;
       # HEIGHT  0;
	SPEED           0.5;
	DIST            50;                     // Anfangs-Reaktionsradius
       # IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      FLAGS CAREFULLY; 
       # IF_HIT,dhit;
	#SET MY.SKILL1,100;
	MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}
ACTOR   fred3 {
	WAY fred3a;
	TEXTURE fmonswalk;
	HEIGHT  0;
	SPEED           0.5;
	DIST            50;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      FLAGS CAREFULLY; 
       MAP_COLOR 1; 
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}
ACTOR   fred4 {
	WAY fred4a;
	TEXTURE fmonswalk;
	HEIGHT  0;
	SPEED           0.5;
	DIST            50;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      FLAGS CAREFULLY; 
      #  IF_HIT,medhit;
       MAP_COLOR 1; 
       # SET MY.SKILL1,100;
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}
ACTOR   fred5 {
	WAY fred5a;
	TEXTURE fmonswalk;
	HEIGHT  0;
	SPEED           0.5;
	DIST            50;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
      FLAGS CAREFULLY; 
       # SET MY.SKILL1,100;
	MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}
ACTOR   fred6 {
	WAY fred6a;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST            50;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
      FLAGS CAREFULLY; 
       # SET MY.SKILL1,100;
	MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}
ACTOR   fred7 {
	WAY fred7a;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST            50;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
      FLAGS CAREFULLY; 
       # SET MY.SKILL1,100;
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}

ACTOR   fred8 {
	WAY fred8a;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.3;
	DIST            50;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY,CAREFULLY; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}
ACTOR   fred9 {
	WAY fred9a;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.2;
	DIST            50;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
	  FLAGS BERKELEY,CAREFULLY; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}

ACTOR   fred10 {
	WAY fred10a;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.2;
	DIST            50;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY,CAREFULLY; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}
ACTOR   fred11 {
	WAY fred11a;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.2;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY,CAREFULLY; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}

ACTOR   fred12 {
	WAY fred12a;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.2;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}

ACTOR   fred13 {
	WAY fred13a;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}

ACTOR   fred14 {
	WAY fred14a;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}

ACTOR   fred15 {
	WAY fred15a;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST           20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}

ACTOR   fred16 {
	WAY fred16a;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST           20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}

ACTOR   fred17 {
	WAY fred17a;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST           20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY;
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}

ACTOR   fred18 {
	WAY fred18a;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.3;
	DIST           20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS CAREFULLY,BERKELEY;    
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}
ACTOR   fred19 {
	WAY fred19a;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST           20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
      #  SKILL5  2;                              // Schwierigkeitslevel
      #FLAGS GROUND;
      FLAGS CAREFULLY,BERKELEY;     
	EACH_TICK fredinit;
}

ACTOR   fred20 {
	WAY fred20a;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.2;
	DIST           30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
      # FLAGS GROUND;    
      FLAGS CAREFULLY,BERKELEY;     
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}
ACTOR   fred21 {
	WAY fred21a;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST           30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
      # FLAGS GROUND;    
      FLAGS CAREFULLY,BERKELEY;     
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}
ACTOR   fred22 {
	WAY fred22a;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST           30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
      # FLAGS GROUND;    
      FLAGS CAREFULLY,BERKELEY;     
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}

ACTOR   fred23 {
	#WAY fred23;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST           30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
      # FLAGS GROUND;    
      FLAGS CAREFULLY,BERKELEY;     
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}

ACTOR   fred24 {
	#WAY fred24;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST           30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
      # FLAGS GROUND;    
      FLAGS CAREFULLY,BERKELEY;     
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}

ACTOR   fred25 {
	#WAY fred25;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST           30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
      # FLAGS GROUND;    
      FLAGS CAREFULLY,BERKELEY;     
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}

ACTOR   fred26 {
	#WAY fred26;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST           30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
      # FLAGS GROUND;    
      FLAGS CAREFULLY,BERKELEY;     
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}

ACTOR   fred27 {
	#WAY fred27;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST           30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
      # FLAGS GROUND;    
      FLAGS CAREFULLY,BERKELEY;     
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}

ACTOR   fred28 {
	#WAY fred28;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST           30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
      # FLAGS GROUND;    
      FLAGS CAREFULLY,BERKELEY;     
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}

ACTOR   fred29 {
	#WAY fred29;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST           30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
      # FLAGS GROUND;    
      FLAGS CAREFULLY,BERKELEY;     
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}
ACTOR   fred30 {
	#WAY fred30;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST           30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
      # FLAGS GROUND;    
      FLAGS CAREFULLY,BERKELEY;     
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}
ACTOR   fred31 {
	#WAY fred31;
	TEXTURE fmonswalk;
       # HEIGHT  2;
	SPEED           0.5;
	DIST           30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
      # FLAGS GROUND;    
      #FLAGS CAREFULLY,BERKELEY;     
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK fredinit;
}



//////////////////////////////////////////////////////////////
// Virus auf Standardwerte initialisieren
ACTION fredinit {
	SET     MY.SKILL1,40;          // Panzerung
       # SET     MY.SKILL2,200;          // Treffer-Reichweite
       # SET     MY.SKILL3,-40;          // Treffer-Wirkung
       # SET     MY.SKILL4,10;           // Points pro Abschuss
	SET     MY.IF_NEAR,fredattack ;
	SET     MY.IF_FAR,frednormal;
	SET     MY.IF_HIT,fredhita;
	SET     MY.EACH_TICK,NULL;
	#SET     MY.EACH_CYCLE,NULL; 
	# DO              virus_init;  
}                                 







##atk
ACTION fredattack {
###
IF_ABOVE alienmaskeda,1;
  END;
##



#SET MY.SPEED 0.01;
SET MY.CAREFULLY,1;
#SET MY.EACH_CYCLE,NULL;      #mod 18-11
#SET MY.EACH_TICK,fredshootyesno;


SET MY.TARGET, FOLLOW;  ###  dem  Player folgen
			    




#SET MY.TEXTURE,fmonshoot;         #mod 18-11
SET MY.EACH_CYCLE,fredshoot;      #mod 18-11

};

#ACTION fredshootyesno {
#SET MY.EACH_CYCLE,fredshoot;       #mod 18-11

#};


ACTION fredshoot {

SET SHOOT_RANGE,60;    #mod 18-11
SHOOT MY;              #mod 18-11
#SET VIECH, HIT_DIST;
IF_EQUAL HIT_DIST,0;   #mod 18-11
  END;                 #mod 18-11

SET MY.TEXTURE,fmonshoot;          #mod 18-11


RULE PLAYER_TILT     = PLAYER_TILT + 0.4*(PLAYER_HGT+0.3);
ADD PLAYER_HEALTH,-5;
#SET MY.EACH_CYCLE,NULL;
};


ACTION frednormal {
SET MY.SPEED 1;
SET MY.TEXTURE,fmonswalk;
SET MY.EACH_CYCLE,NULL;
};

ACTION freddeada {
#WAITT 2;
SET MY.TEXTURE,freddead;
SET MY.PLAY,1;
WAIT 18;
SET MY.TEXTURE,freddeadt;
SET MY.PLAY,1;

SET MY.SPEED 0;

SET MY.TARGET,NULL;     
SET MY.IF_FAR,NULL;
SET MY.IF_NEAR,NULL ;
SET MY.IF_HIT,NULL;
SET MY.CAREFULLY,0;
SET MY.PASSABLE,1;
SET MY.EACH_CYCLE,NULL;
SET MY.EACH_TICK,NULL;

};


ACTION fredhita {
SET MY.CAREFULLY,1;
SET MY.EACH_TICK,fredhita;
SET MY.SPEED 1.2; #mod 18-11 fred wird schneller wenn angeballert
SET MY.EACH_TICK, NULL;
    ADD MY.SKILL1,gunstrength;
    
    IF_BELOW     MY.SKILL1,5;
     DO freddeada;


#SET MY.TEXTURE,hit;
#SET MY.SPEED 0.3;

};






#######pointsweg fÅr fredhits an player

ACTION pointsweg {
RULE PLAYER_TILT     = PLAYER_TILT + 0.3*(PLAYER_HGT+0.3);

  ADD PLAYER_HEALTH,-5;   
};



