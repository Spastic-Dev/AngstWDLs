BMAP  0bio01 <biowlk1.pcx>;    
#######BMAP  0bio02 <biowlk2.pcx>;
BMAP  0bio03 <biowlk3.pcx>;    
#######BMAP  0bio04 <biowlk4.pcx>;
BMAP  0bio05 <biowlk5.pcx>;    
######BMAP  0bio06 <biowlk6.pcx>;
######BMAP  0bio07 <biowlk7.pcx>;    
BMAP  0bio08 <biowlk8.pcx>;
#######BMAP  ho90 <0horse9.pcx>;    

BMAP  90bio01 <bw01.pcx>;    
#BMAP  90bio02 <bw02.pcx>;
BMAP  90bio03 <bw03.pcx>;    
#BMAP  90bio04 <bw04.pcx>;
BMAP  90bio05 <bw04.pcx>;    
#BMAP  90bio06 <bw06.pcx>;
#BMAP  90bio07 <bw07.pcx>;    
BMAP  90bio08 <bw08.pcx>;

BMAP  180bio01 <bw001.pcx>;    
#BMAP  180bio02 <bw002.pcx>;
BMAP  180bio03 <bw003.pcx>;    
#BMAP  180bio04 <bw004.pcx>;
BMAP  180bio05 <bw005.pcx>;    
#BMAP  180bio06 <bw006.pcx>;
#BMAP  180bio07 <bw007.pcx>;    
BMAP  180bio08 <bw008.pcx>;

BMAP  bdie01 <bdie4.pcx>;    
#BMAP  bdie02 <bdie5.pcx>;
BMAP  bdie03 <bdie7.pcx>;    
BMAP  bdie04 <bdie8.pcx>;
#BMAP  bdie05 <bdie9.pcx>;    
BMAP  bdie06 <bdie10.pcx>;

BMAP  bhit01 <bhit1.pcx>;    
#BMAP  bhit02 <bhit2.pcx>;
BMAP  bhit03 <bhit3.pcx>;    
#BMAP  bhit04 <bhit4.pcx>;
BMAP  bhit05 <bhit5.pcx>;    
#BMAP  bhit06 <bhit6.pcx>;
#BMAP  bhit07 <bhit7.pcx>;    
#BMAP  bhit08 <bhit8.pcx>;
BMAP  bhit09 <bhit9.pcx>;

BMAP  bsht03 <bsht5.pcx>;    
BMAP  bsht04 <bsht6.pcx>;
#BMAP  bsht03 <bshootm1.pcx>;    
#BMAP  bsht04 <bshootm2.pcx>;
#BMAP  bsht05 <bsht8.pcx>;    
#BMAP  bsht06 <bsht9.pcx>;
#BMAP  bsht07 <bsht10.pcx>;


#BMAP  bioup1 <bioup1x.pcx>;    
#BMAP  bioup2 <bioup2x.pcx>;
#BMAP  bioup3 <bioup3x.pcx>;    
BMAP  bioup4 <bioup5xb.pcx>;  # wird fÅr horse ohne reiter-bild gebraucht.




TEXTURE  biowalk {
	SIDES 8;
	CYCLES 4 ;
	SCALE_XY   30,30     ;
	BMAPS           0bio01,0bio03,0bio05,0bio08,     
			90bio01,90bio03,90bio05,90bio08,
			90bio01,90bio03,90bio05,90bio08,
			90bio01,90bio03,90bio05,90bio08,
			180bio01,180bio03,180bio05,180bio08,
			90bio01,90bio03,90bio05,90bio08,
			90bio01,90bio03,90bio05,90bio08,
			90bio01,90bio03,90bio05,90bio08;
		      
		      #  fred45v1,fred45v2,
		      #  fredsid1,fredsid2,
		      #  fred45h1,fred45h2,
		      #  fredh1,fredh2,
		      #  fred45h1,fred45h2,
		      #  fredsid1,fredsid2,
		      #  fred45v1,fred45v2;
		       
	MIRROR 0,1,1,1,0,0,0,0;   
	DELAY 3,3,3,3;        #,3;#   3,3;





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


SOUND biosht, <biosht2.wav>;





TEXTURE bioshoot {
       SCALE_XY        30,30;
	CYCLES  16;
	#SIDES   2;
	BMAPS   bsht03,bsht04,bsht03,bsht04,
		bsht03,bsht04,bsht03,bsht04,
		bsht03,bsht04,bsht03,bsht04,
		bsht03,bsht04,bsht03,bsht04;
	       
	DELAY          2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2;
	SCYCLES 0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0;
      #  AMBIENT 1;
	SOUND  biosht;
	SDIST  150;
       SVOL 0.4 ;
      
       
};

#TEXTURE bioshoot {
#       SCALE_XY        30,30;
#        CYCLES  15;
#        #SIDES   2;
#        BMAPS   bsht01,bsht03,bsht02,bsht03,bsht02,bsht03,
#        bsht02,bsht03,bsht02,bsht03,bsht02,bsht03,bsht02,bsht03,bhit01;
#               
#        DELAY          2,2,2,2,2,2,2,2,2,2,2,2,2,2,7;
#        SCYCLES 1,0,0,0,0,0,0,0,0,0,0,0,0,0,0;
#      #  AMBIENT 1;
#        SOUND  biosht;
#        SDIST  100;
#       SVOL 0.7 ;
      
       
#};
SOUND biohits, <biohit.wav>;

TEXTURE biohit {
       SCALE_XY        30,30;
	CYCLES  4;
	#SIDES   2;
	BMAPS   bhit01,bhit03,bhit05,bhit09;#,mohit6,mohit5,mohit4,mohit3,mohit2,mohit1;
	       
	DELAY           3,4,3,4;#,4,2,2,2,2,2;
	SCYCLES 1,0,0,0;#,0,0,0,0,0,0;
      #  AMBIENT 1;
	SOUND  biohits;
	SDIST  100;
       SVOL 0.3 ;
       FLAGS ONESHOT;
};


TEXTURE biodie {
       SCALE_XY        30,30;
	CYCLES  6;
	#SIDES   2;
	BMAPS   bdie01,bdie03,bdie04,bdie06,bdie04,bdie06;               
	DELAY           2,2,5,5,3,6;
	SCYCLES 1,0,0,0,0,0;
      #  AMBIENT 1;
	SOUND  aliendi;
	SDIST  200;
       SVOL 0.5 ;
       FLAGS ONESHOT;
};       

TEXTURE biodeadt {
       SCALE_XY        30,30;
	CYCLES  1;
	#SIDES   2;
	BMAPS   bdie06;               
	DELAY           6;
	#SCYCLES 1,0,0,0,0,0;
      #  AMBIENT 1;
	#SOUND  aliendi;
	#SDIST  200;
       #SVOL 0.6 ;
       FLAGS ONESHOT;
};       

#TEXTURE biogetup {
#       SCALE_XY        25,25;
#        CYCLES  4;
#        #SIDES   2;
#        BMAPS   bioup1,bioup2,bioup3,bioup4;#bdie04,bdie06;               
#        DELAY           4,4,4,4;
#        SCYCLES 1,0,0,0;
#      #  AMBIENT 1;
#        SOUND  biohits;
#        SDIST  200;
#       SVOL 0.6 ;
#       FLAGS ONESHOT;
#};       


TEXTURE  horsedeadliz {
	SIDES 1;
	CYCLES 1 ;
	SCALE_XY   23,23;
	BMAPS              bioup4;#
		       
	#MIRROR 0,0,0,0,0,1,1,1;   
	DELAY 5;
	#SCYCLES 1,0,0,0,0,0,0,0,0,0;
	#SOUND flicsound;       
       #  FLAGS        SLOOP;
	#SVOL 0.8;
	#SDIST 100;
	FLAGS ONESHOT;

};



ACTOR   bioliz1 {
	
	WAY bioliz1a;
	TEXTURE biowalk;
	HEIGHT  0;
	SPEED           0.65;
        DIST            50;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,3;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
        FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK bioinit;
};
ACTOR   bioliz2 {
	
	WAY bioliz2a;
	TEXTURE biowalk;
	HEIGHT  0;
	SPEED           0.65;
	DIST            30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,3;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK bioinit;
};
ACTOR   bioliz3 {
	
	WAY bioliz3a;
	TEXTURE biowalk;
	HEIGHT  0;
	SPEED           0.65;
	DIST            30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,3;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK bioinit;
};

ACTOR   bioliz4 {
	
	WAY bioliz4a;
	TEXTURE biowalk;
	HEIGHT  0;
	SPEED           0.65;
	DIST            30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,3;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK bioinit;
};

ACTOR   bioliz5 {
	
	WAY bioliz5a;
	TEXTURE biowalk;
	HEIGHT  0;
	SPEED           0.65;
	DIST            30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,3;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK bioinit;
};
ACTOR   bioliz6 {
	
	WAY bioliz7a;
	TEXTURE biowalk;
	HEIGHT  0;
	SPEED           0.65;
	DIST            30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,3;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK bioinit;
};

ACTOR   bioliz7 {
	
	WAY bioliz7a;
	TEXTURE biowalk;
	HEIGHT  0;
	SPEED           0.65;
	DIST            30;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,3;
      #  IF_FAR,aliennormal;
      #  IF_HIT,alienhita;
	FLAGS CAREFULLY;
      #   FLAGS GROUND; 
	
       # SET MY.SKILL1,100;
	 MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK bioinit;
};

ACTION bioinit {
	SET     MY.SKILL1,500;          // Panzerung
       # SET     MY.SKILL2,200;          // Treffer-Reichweite
       # SET     MY.SKILL3,-40;          // Treffer-Wirkung
       # SET     MY.SKILL4,10;
		 // Points pro Abschuss
	SET     MY.IF_NEAR,bioattacka ;
	SET     MY.IF_FAR,bionormal;
	SET     MY.IF_HIT,biohita;    
	SET    MY.VSPEED,0.1;          ##mod 18-11-96
	SET     MY.EACH_TICK,NULL;
	
}                                 




ACTION bioattacka {

###
IF_ABOVE alienmaskeda,1;
  END;
##

IF_BELOW MY.SKILL1,5;
END;

#SET MY.DIST,15;

#SET MY.VSPEED,0;    
SET MY.SPEED 0.01;


#SET SHOOT_RANGE,100;    #mod 18-11
#SHOOT MY;              #mod 18-11
#SET VIECH, HIT_DIST;
#IF_EQUAL HIT_DIST,0;   #mod 18-11
#  END;                 #mod 18-11

#SET MY.TEXTURE,bioshoot;
SET MY.EACH_CYCLE,pointswegbioliz1;
};



ACTION bionormal {


SET MY.SPEED 0.5;

SET MY.TEXTURE,biowalk;

SET MY.TARGET,FOLLOW;
#SET MY.VSPEED,0;    
SET MY.EACH_CYCLE,NULL;
};

ACTION biodead {
  SET MY.SKILL1,0;   
SET MY.VSPEED,0.01;    
SET MY.EACH_TICK,NULL;
SET MY.EACH_CYCLE,NULL;
#SET MY.EACH_CYCLE,biodead;
SET MY.TARGET,NULL;
SET MY.IF_FAR,NULL;
SET MY.IF_NEAR,NULL ;
SET MY.IF_HIT,NULL;
SET MY.PASSABLE,1;
SET MY.CAREFULLY,0;
SET MY.SPEED 0.01;
SET MY.TEXTURE,biodie;
SET MY.PLAY,1;
WAIT 8;
SET MY.TEXTURE,biodeadt;
SET MY.PLAY,1;
};


ACTION biohita {
   # SET MY.VSPEED,0;    
    SET MY.SPEED 0.01;

    ADD MY.SKILL1,gunstrength;
    
    IF_BELOW     MY.SKILL1,5;
     DO biodead;

     

    SET MY.TEXTURE,biohit;
    SET MY.PLAY,1;
    WAIT 12;
    DO bioattacka;

};


ACTION pointswegbioliz1 {
SET SHOOT_RANGE,100;       #mod 18-11
SHOOT MY;                  #mod 18-11
SET VIECH, HIT_DIST;
IF_EQUAL VIECH,0;          #mod 18-11
  END;                     #mod 18-11
SET MY.SPEED 0.1; 
SET MY.TEXTURE,bioshoot;   #mod 18-11
#WAIT 16;

#SET MY.TEXTURE,biowalk;    #mod 18-11

#SET MY.SPEED 0.8;          #neu 27-11
#SET MY.TARGET FOLLOW;     #neu 27-11  

#SET MY.DIST,50;

#SET MY.VSPEED,0;    
RULE PLAYER_TILT     = PLAYER_TILT + 0.6*(PLAYER_HGT+0.3);

  ADD PLAYER_HEALTH,-100;   
  DO playerhit;
};



