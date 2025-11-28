

BMAP  ho10 <0hwalk1.pcx>;    
#BMAP  ho20 <0horse2.pcx>;
BMAP  ho30 <0hwalk2.pcx>;    
#BMAP  ho40 <0horse4.pcx>;
BMAP  ho50 <0hwalk3.pcx>;    
#BMAP  ho60 <0horse6.pcx>;
#BMAP  ho70 <0horse7.pcx>;    
BMAP  ho80 <0horse8.pcx>;
#BMAP  ho90 <0hwalk4.pcx>;    

BMAP  ho1270 <90hwlk1.pcx>;    
#BMAP  ho2270 <270hor2.pcx>;
BMAP  ho3270 <90hwlk2.pcx>;    
#BMAP  ho4270 <270hor4.pcx>;
BMAP  ho5270 <90hwlk3.pcx>;    
#BMAP  ho6270 <270hor6.pcx>;
#BMAP  ho7270 <270hor7.pcx>;    
BMAP  ho8270 <90hwlk4.pcx>;
#BMAP  ho9270 <270hor9.pcx>;    

BMAP  ho1180 <180hw1.pcx>;    
#BMAP  ho2180 <180hor2.pcx>;
BMAP  ho3180 <180hw2.pcx>;    
#BMAP  ho4180 <180hor4.pcx>;
BMAP  ho5180 <180hw3.pcx>;    
#BMAP  ho6180 <180hor6.pcx>;
#BMAP  ho7180 <180hor7.pcx>;    
BMAP  ho8180 <180hw4.pcx>;
#BMAP  ho9180 <180hor9.pcx>;


#BMAP  hfall1 <hfall4.pcx>;    
BMAP  hfall2 <hfall5.pcx>;
BMAP  hfall3 <hfall6.pcx>;    
BMAP  hfall4 <hfall7.pcx>;
BMAP  hfall5 <hfall8.pcx>;    



BMAP  hshoot1 <hshoot4.pcx>;
BMAP  hshoot2 <hshoot5.pcx>;    
BMAP  hshoot3 <hshoot6.pcx>;
#BMAP  ho9180 <180hor9.pcx>;    


SOUND horsewlk, <horsew.wav>;

TEXTURE  horsewalk {
	SIDES 8;
	CYCLES 4 ;
	SCALE_XY   19,19     ;
	BMAPS           ho10,ho30,ho50,ho80,
			ho1270,ho3270,ho5270,ho8270,
			ho1270,ho3270,ho5270,ho8270,
			ho1180,ho3180,ho5180,ho8180,
			ho1180,ho3180,ho5180,ho8180,
			ho1270,ho3270,ho5270,ho8270,
			ho1270,ho3270,ho5270,ho8270,
			ho1270,ho3270,ho5270,ho8270;

		      #  fred45v1,fred45v2,
		      #  fredsid1,fredsid2,
		      #  fred45h1,fred45h2,
		      #  fredh1,fredh2,
		      #  fred45h1,fred45h2,
		      #  fredsid1,fredsid2,
		      #  fred45v1,fred45v2;
		       
	MIRROR 0,0,0,0,0,1,1,1;   
	DELAY 3,3,3,3;
	SCYCLES 1,0,0,0;
	SOUND horsewlk;       
       #  FLAGS        SLOOP;
	SVOL 0.6;
	SDIST 100;
};
TEXTURE  horsedie {
	SIDES 1;
	CYCLES 10 ;
	SCALE_XY   19,19;
	BMAPS         ho10,ho30,hfall3,hfall2,hfall3,
		      hfall4,hfall2,hfall4,hfall3,hfall5;#
		       
	#MIRROR 0,0,0,0,0,1,1,1;   
	DELAY 5,5,4,5,6,6,8,6,8,7;
        SCYCLES 1,0,0,0,0,0,0,0,0,0;
        SOUND flicsound;       
       # # FLAGS        SLOOP;
        SVOL 0.5;
        SDIST 200;
	FLAGS ONESHOT;

};
TEXTURE  horsedeadt {
	SIDES 1;
	CYCLES 1 ;
	SCALE_XY   19,19;
	BMAPS              hfall5;#
		       
	#MIRROR 0,0,0,0,0,1,1,1;   
	DELAY 5;
	#SCYCLES 1,0,0,0,0,0,0,0,0,0;
	#SOUND flicsound;       
       #  FLAGS        SLOOP;
	#SVOL 0.8;
	#SDIST 100;
	FLAGS ONESHOT;

};

TEXTURE  horseshoot {
	SIDES 1;
	CYCLES 4 ;
	SCALE_XY   19,19     ;
	BMAPS           hshoot1,hshoot2,hshoot3,hshoot2;#
		       
	#MIRROR 0,0,0,0,0,1,1,1;   
	DELAY 3,3,3,3;
	SCYCLES 1,0,0,0,;
	SOUND biosht;       
       #  FLAGS        SLOOP;
	SVOL 0.6;
	SDIST 100;
       #FLAGS ONESHOT;

};


ACTOR   horse1 {
	WAY horse1a;
	TEXTURE horsewalk;
	HEIGHT  0;
	SPEED           0.7;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      FLAGS CAREFULLY;
      #   FLAGS GROUND; 
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
	MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK horseinit;
}
ACTOR   horse2 {
	WAY horse2a;
	TEXTURE horsewalk;
	HEIGHT  0;
	SPEED           0.7;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      FLAGS CAREFULLY;
      #   FLAGS GROUND; 
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
	MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK horseinit;
}

ACTOR   horse3 {
	WAY horse3a;
	TEXTURE horsewalk;
	HEIGHT  0;
	SPEED           0.7;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      FLAGS CAREFULLY;
      #   FLAGS GROUND; 
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
	MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK horseinit;
}
ACTOR   horse4 {
	WAY horse4a;
	TEXTURE horsewalk;
	HEIGHT  0;
	SPEED           0.7;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      FLAGS CAREFULLY;
      #   FLAGS GROUND; 
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
	MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK horseinit;
}
ACTOR   horse5 {
	WAY horse5a;
	TEXTURE horsewalk;
       # HEIGHT  0;
	SPEED           1;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      FLAGS CAREFULLY;
      #   FLAGS GROUND; 
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
	MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK horseinit;
}
ACTOR   horse6 {
	WAY horse6a;
	TEXTURE horsewalk;
      #  HEIGHT  0;
	SPEED           1;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      FLAGS CAREFULLY;
      #   FLAGS GROUND; 
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
	MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK horseinit;
}
ACTOR   horse7 {
	WAY horse7a;
	TEXTURE horsewalk;
       # HEIGHT  0;
	SPEED           1;
	DIST            20;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      FLAGS CAREFULLY;
      #   FLAGS GROUND; 
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
	MAP_COLOR 1; 
      #  SKILL5  2;                              // Schwierigkeitslevel
	EACH_TICK horseinit;
}
ACTION horseinit {
	SET     MY.SKILL1,100;          // Panzerung
       # SET     MY.SKILL2,200;          // Treffer-Reichweite
       # SET     MY.SKILL3,-40;          // Treffer-Wirkung
       # SET     MY.SKILL4,10;
		 // Points pro Abschuss
	SET     MY.IF_NEAR,horseattacka ;
	SET     MY.IF_FAR,horsenormal;
	SET     MY.IF_HIT,horsehita;    
       
}                                 



ACTION horseattacka {
#SET MY.DIST,5;#nn
SET MY.SPEED 0.01;

SET MY.TEXTURE,horseshoot;

SET MY.EACH_CYCLE,pointsweghorse;

SET MY.TARGET, FOLLOW; #neu
};


ACTION horsenormal {
SET MY.SPEED 1.2;

SET MY.TEXTURE,horsewalk;
SET MY.TARGET,FOLLOW;
SET MY.EACH_CYCLE,NULL;
};

ACTION horsedead {

SET MY.EACH_TICK,NULL;
SET MY.EACH_CYCLE,NULL;
SET MY.TARGET,NULL;
SET MY.IF_FAR,NULL;
SET MY.IF_NEAR,NULL ;
SET MY.IF_HIT,NULL;
SET MY.PASSABLE,1;
SET MY.CAREFULLY,0;
SET MY.SPEED 0.01;
SET MY.TEXTURE,horsedie;
SET MY.PLAY,1;
WAIT 20;
SET MY.TEXTURE,horsedeadliz;
SET MY.PLAY,1;
SET bioliz3.X,MY.x;
SET bioliz3.Y,MY.y;
Set bioliz3.region,my.region;

#SET MY.TEXTURE,biogetup;
#SET MY.PLAY,1;
#WAIT 6;
SET BIOLIZ3.INVISIBLE,0;
#SET BIOLIZ3.TARGET, FOLLOW; #neu

};


ACTION horsehita {
    #SET MY.DIST,5;
    SET MY.SPEED 0.01;

    ADD MY.SKILL1,gunstrength;
    
    IF_BELOW     MY.SKILL1,5;
     DO horsedead;

     

   # SET MY.TEXTURE,biohit;
    #WAIT 12;
    #DO horseattacka; #nn

};


ACTION pointsweghorse {
RULE PLAYER_TILT     = PLAYER_TILT + 0.3*(PLAYER_HGT+0.3);

  ADD PLAYER_HEALTH,-140;   
  DO playerhit;
};

