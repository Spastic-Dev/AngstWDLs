BMAP  me1 <0me1.pcx>;    
#BMAP  me2 <0me2.pcx>;
BMAP  me3 <0me3.pcx>;    
#BMAP  me4 <0me4.pcx>;
BMAP  me5 <0me5.pcx>;    
#BMAP  me6 <0me6.pcx>;
#BMAP  me7 <0me7.pcx>;    
BMAP  me8 <0me8.pcx>;
#BMAP  me9 <0me9.pcx>;    
#BMAP  me10 <0me10.pcx>;

BMAP  me1180 <180mec1.pcx>;    
#BMAP  me2180 <180mec2.pcx>;
BMAP  me3180 <180mec3.pcx>;    
#BMAP  me4180 <180mec4.pcx>;
BMAP  me5180 <180mec5.pcx>;    
#BMAP  me6180 <180mec6.pcx>;
#BMAP  me7180 <180mec7.pcx>;    
BMAP  me8180 <180mec8.pcx>;
#BMAP  me9180 <180mec9.pcx>;    
#BMAP  me10180 <180mec10.pcx>;

BMAP  me190 <90mecb1.pcx>;    
#BMAP  me290 <90mecb2.pcx>;
BMAP  me390 <90mecb3.pcx>;    
#BMAP  me490 <90mecb4.pcx>;
BMAP  me590 <90mecb5.pcx>;    
#BMAP  me690 <90mecb6.pcx>;
#BMAP  me790 <90mecb7.pcx>;    
BMAP  me890 <90mecb8.pcx>;
#BMAP  me990 <90mecb9.pcx>;    
#BMAP  me10180 <180mec10.pcx>;






BMAP  0mefire1 <mfire1a.pcx>;
BMAP  0mefire2 <mfire2a.pcx>;
BMAP  0mefire3 <mfire3a.pcx>;


BMAP  mex1 <mechex1.pcx>;
BMAP  mex2 <mechex2.pcx>;
BMAP  mex3 <mechex3.pcx>;
BMAP  mex4 <mechex4.pcx>;
BMAP  mex5 <mechex5.pcx>;
BMAP  mex6 <mechex6.pcx>;




###mech1


 SOUND mechwalks, <mwalk.wav>;   

TEXTURE  mechwalk {
	SIDES 8;
	CYCLES 4 ;
	SCALE_XY   30,30     ;
	BMAPS           me1,me3,me5,me8,                              #  me9,me10;
			me190,me390,me590,me890,
			me190,me390,me590,me890,
			me190,me390,me590,me890,
			me1180,me3180,me5180,me8180,
			me190,me390,me590,me890,
			me190,me390,me590,me890,
			me190,me390,me590,me890;


		      #  fred45v1,fred45v2,                                                                            
		      #  fredsid1,fredsid2, 
		      #  fred45h1,fred45h2,
		      #  fredh1,fredh2,
		      #  fred45h1,fred45h2,
		      #  fredsid1,fredsid2,
		      #  fred45v1,fred45v2;
		       
	MIRROR 0,1,1,1,0,0,0,0;   
	DELAY 4,4,4,4;  #,3,3;
	SCYCLES 1,0,1,0;
     
	SOUND mechwalks;      
	SDIST  200;
	SVOL 0.2 ;

       #   FLAGS SKIP_FRAMES 0;  
       #  FLAGS        SLOOP;
       # SVOL 0.2;
       # SDIST 30;
};

SOUND mechshoot, <mechsht.wav>;  
TEXTURE  mech1fire {
	SIDES 1;
	CYCLES 3 ;
	SCALE_XY   32,32     ;
	BMAPS         0mefire1,0mefire2,0mefire3;
		      #  fred45v1,fred45v2,
		      #  fredsid1,fredsid2,
		      #  fred45h1,fred45h2,
		      #  fredh1,fredh2,
		      #  fred45h1,fred45h2,
		      #  fredsid1,fredsid2,
		      #  fred45v1,fred45v2;
		       
	#MIRROR 0,0,0,0,0,1,1,1;   
	DELAY 3,5,3;  ####3;    # 3,3,3,3,3;
	SCYCLES 1,0,0;
	AMBIENT 1;
	SOUND  mechshoot;
	SDIST  100;
	SVOL 0.6;

};

TEXTURE  mechexplode {
	SIDES 1;
	CYCLES 9 ;
	SCALE_XY   32,32     ;
	BMAPS         mex1,mex2,mex3,mex4,mex5,mex6,mex3,mex4,mex6;
		      #  fred45v1,fred45v2,
		      #  fredsid1,fredsid2,
		      #  fred45h1,fred45h2,
		      #  fredh1,fredh2,
		      #  fred45h1,fred45h2,
		      #  fredsid1,fredsid2,
		      #  fred45v1,fred45v2;
		       
	#MIRROR 0,0,0,0,0,1,1,1;   
	DELAY 4,4,4,4,4,4,4,4,7;  ####3;    # 3,3,3,3,3;
	SCYCLES 1,0,1,0,0,1,1,0,0;
	AMBIENT 1;
	SOUND  explode;
	SDIST  200;
	SVOL 0.2 ;
       FLAGS ONESHOT;
};

TEXTURE  mechdeadt {
	SIDES 1;
	CYCLES 1 ;
	SCALE_XY   32,32     ;
	BMAPS         mex6;
		      #  fred45v1,fred45v2,
		      #  fredsid1,fredsid2,
		      #  fred45h1,fred45h2,
		      #  fredh1,fredh2,
		      #  fred45h1,fred45h2,
		      #  fredsid1,fredsid2,
		      #  fred45v1,fred45v2;
		       
	#MIRROR 0,0,0,0,0,1,1,1;   
	DELAY 4;  ####3;    # 3,3,3,3,3;
	#SCYCLES 1,0,1,0,0,1,1,0,0;
      #  AMBIENT 1;
	#SOUND  explode;
	#SDIST  100;
	#SVOL 0.5 ;
       FLAGS ONESHOT;
};



ACTION mechattack {
#SET EACH_TICK.12,mechattack;
SET MY.SPEED 0;
#SET MY.TEXTURE,mech1fire; #mod 18-11
SET MY.EACH_CYCLE,pointswegmech1;

RULE PLAYER_TILT     = PLAYER_TILT + 0.8*(PLAYER_HGT+0.3);
#SHOOT;
       # SET     rakete.ANGLE,SHOOT_ANGLE;#winkel actor-player;
	
       ##SET     MY.PLAY,1;              // Animation starten
       # SET     rakete.DIST,HIT_DIST;  // Trefferdistanz
       # #ADD     rakete.DIST,-0.5;
								// Ungefaehre Treffer-Hoehe berechnen
     ## RULE    hgt = PLAYER_Z+ -0.83*hdist*PLAYER_TILT + 0.8*RANDOM - 2;
       # SET     rakete.INVISIBLE,0;
       # SET     Rakete.HEIGHT,4;
       # SET     rakete.TARGET,DROP; // Flash vor getroffenem Objekt plazieren
	
       
       # SET     rakete.SPEED,3;          // Blitz kommt auf Player zu
       # SET     rakete.TARGET,FOLLOW;
      ## SET     MY.EACH_TICK,NULL;
      ## SET     MY.EACH_CYCLE,init_wolke;       // Nach Animation steigt Wolke auf

};
ACTION mechnormal {
SET MY.SPEED 0.3;

SET MY.TEXTURE,mechwalk;
#SET EACH_TICK.12,NULL;
SET MY.EACH_CYCLE,NULL;
};

ACTION mechdead {
SET MY.SPEED 0.0;

SET MY.TEXTURE,mechexplode;
SET MY.PLAY,1;
WAIT 16;
SET MY.TEXTURE,mechdeadt;
SET MY.PLAY,1;

#SET EACH_TICK.12,NULL;
SET MY.EACH_CYCLE,NULL;
SET MY.IF_NEAR,NULL;
SET MY.IF_FAR,NULL;
SET MY.IF_HIT,NULL;
SET MY.PASSABLE,1;
SET MY.CAREFULLY,0;
SET MY.EACH_TICK, NULL;
};


ACTION mechhit {
IF_BELOW MY.SKILL1,5;
 DO MECHDEAD;
SET MY.SPEED 0;
SET MY.TEXTURE,mech1fire;
};
ACTION pointswegmech1 {
SET SHOOT_RANGE,100;    #mod 18-11
SHOOT MY;              #mod 18-11
SET VIECH, HIT_DIST;
IF_EQUAL VIECH,0;   #mod 18-11
  END;                 #mod 18-11

SET MY.TEXTURE,mech1fire;






RULE PLAYER_TILT     = PLAYER_TILT + 0.8*(PLAYER_HGT+0.3);

  ADD PLAYER_HEALTH,-30;   
  DO playerhit;
  SET MY.EACH_CYCLE,NULL; 
};


SYNONYM mechall {
TYPE ACTOR ;
};

ACTOR   mech1 {
	WAY mech1a;
	TEXTURE mechwalk;
	HEIGHT  0;
	SPEED           0.6;
	DIST            40;                     // Anfangs-Reaktionsradius
       # IF_NEAR,mechattack;
       # IF_FAR,mechnormal;
       # IF_HIT,mechhit;
     # FLAGS BERKELEY;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
       
       # SET MY.SKILL1,100;
	MAP_COLOR 1; 
       # SKILL1  300;
      #SET MECHALL,mech1;                            // Schwierigkeitslevel
	EACH_TICK mechinit;
}



ACTOR   mech2 {
	WAY mech2a;
	TEXTURE mechwalk;
	HEIGHT  0;
	SPEED           0.6;
	DIST            40;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      FLAGS CAREFULLY;
      #   FLAGS GROUND; 
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
	MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK mechinit;
}
ACTOR   mech3 {
	WAY mech3a;
	TEXTURE mechwalk;
	HEIGHT  0;
	SPEED           0.6;
	DIST            40;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
     # FLAGS BERKELEY;
     FLAGS CAREFULLY;
     #    FLAGS GROUND; 
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
	MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK mechinit;
}

ACTOR   mech4 {
	WAY mech4a;
	TEXTURE mechwalk;
	HEIGHT  0;
	SPEED           0.6;
	DIST            40;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;
      FLAGS CAREFULLY;
     # FLAGS BERKELEY;
     #    FLAGS GROUND; 
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
	MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK mechinit;
};
ACTOR   mech5 {
	WAY mech5a;
	TEXTURE mechwalk;
	HEIGHT  0;
	SPEED           0.60;
	DIST            40;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      FLAGS CAREFULLY;
     #    FLAGS GROUND; 
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
	MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK mechinit;
}
ACTOR   mech6 {
	WAY mech6a;
	TEXTURE mechwalk;
	HEIGHT  0;
	SPEED           0.60;
	DIST            40;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      FLAGS CAREFULLY;
     #    FLAGS GROUND; 
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
	MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK mechinit;
}
ACTOR   mech7 {
	WAY mech7a;
	TEXTURE mechwalk;
	HEIGHT  0;
	SPEED           0.60;
	DIST            40;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      FLAGS CAREFULLY;
     #    FLAGS GROUND; 
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
	MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK mechinit;
}


ACTION mechinit {
	SET     MY.SKILL1,200;          // Panzerung
       # SET     MY.SKILL2,200;          // Treffer-Reichweite
       # SET     MY.SKILL3,-40;          // Treffer-Wirkung
       # SET     MY.SKILL4,10;           // Points pro Abschuss
	SET    MY.IF_NEAR,mechattack;
	SET     MY.IF_FAR,mechnormal;
	SET     MY.IF_HIT,mechdead;

       # IF_NEAR,mechattack;
       # IF_FAR,mechnormal;
       # IF_HIT,mechhit;

       # DO              virus_init;
       SET MY.EACH_TICK, NULL;
};






