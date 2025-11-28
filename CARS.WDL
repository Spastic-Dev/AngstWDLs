#IF_C,car1bview;




####22-11 alle autos halten zweimal und fahren dann weiter;
####jedesmal steigt ein fred aus.
##### Sollen die Autos dann den Player jagen?

SOUND carx, <carx.wave>;

BMAP  carex1 <carex1.PCX>;
BMAP  carex2 <carex2.PCX>;
BMAP  carex3 <carex3.PCX>;
BMAP  carex4 <carex4.PCX>;
BMAP  carex5 <carex5.PCX>;


BMAP  carv <carv128.PCX>;


BMAP  carsid <carsd128.PCX>  ;

BMAP  carh <carh128.PCX>;   

TEXTURE  car1b {
	#CYCLES 1;
	SCALE_XY   9,9     ;
	SIDES 8 ;
	BMAPS          carv,carv,carsid,carsid,carh,carh,carsid,carsid;
	MIRROR 0,0,1,1,0,0,0,0;
	SOUND carx;
	FLAGS        SLOOP;
	SVOL 0.2;
	SDIST 800;
};

SOUND carbreaks, <carbreak.wav>;
TEXTURE  carstop {
	#CYCLES 1;
	SCALE_XY   9,9     ;
	SIDES 1 ;
	BMAPS          carsid;#carsid,carh,carh,carsid,carsid;
	#MIRROR 0,0,1,1,0,0,0,0;
	SOUND carbreaks;
	#FLAGS        SLOOP;
	SCYCLES 1;#0,1,0;#0,0,0,0;
	SVOL 0.3;
	SDIST 400;
	FLAGS ONESHOT;
};




TEXTURE  carexplode {
	CYCLES 8;
	SCALE_XY   10,10     ;
	SIDES 1 ;
	BMAPS          carex1,carex2,carex3,carex4,carex3,
		       carex2,carex4,carex3;
	DELAY 3,4,2,4,4,4,4,4;#,0,0,0;
	SOUND explode;
	SCYCLES 1,0,1,1,0,1,1,0;#
	#FLAGS        SLOOP;
	SVOL 0.3;
	FLAGS        ONESHOT;
	SDIST 800;
	AMBIENT 0.6;
};

TEXTURE  cardeadt {
	CYCLES 1;
	SCALE_XY   9,14     ;
	SIDES 1 ;
	BMAPS          carex5;#carh,carsid,carsid;
	DELAY 3;
	#SOUND explode;
	#SCYCLES 1,0,1,1,0,0;#
	#FLAGS        SLOOP;
	#SVOL 0.3;
	FLAGS        ONESHOT;
	#SDIST 800;
	AMBIENT 0;
};


ACTOR car1 {

 WAY car1w; 
 
 TEXTURE car1b ;
 SPEED 4   ;
 DIST 100;
 SKILL1 50;
 #IF_FAR manfar;
 IF_NEAR,car1break  ;
 #IF_HIT  carhit;
 MAP_COLOR 1;
 FLAGS CAREFULLY;
};


ACTOR car2 {

 WAY car2w; 
 
 TEXTURE car1b ;
 SPEED 4   ;
 DIST 100;
# IF_FAR manfar;
# IF_NEAR  ;

 SKILL1 100;
 IF_NEAR,car2break  ;
# IF_HIT  carhit;
 MAP_COLOR 1;
 FLAGS CAREFULLY;
};
ACTOR car3 {

 WAY car3w; 
 SKILL1 500;
 TEXTURE car1b ;
 SPEED 4   ;
 DIST 100;
# IF_FAR manfar;
# IF_NEAR  ;

   IF_NEAR,car3break  ;
 #IF_HIT  carhit;
 MAP_COLOR 1;
 FLAGS CAREFULLY;
};


ACTION car1hit   {
ADD car1.skill1,gunstrength;
IF_BELOW CAR1.skill1,5;
Do car1explodea;

};

ACTION car2hit   {
ADD car2.skill1,gunstrength;
IF_BELOW CAR2.skill1,5;
Do car2explodea;

};

ACTION car3hit   {
ADD car3.skill1,gunstrength;
IF_BELOW CAR3.skill1,5;
Do car3explodea;

};





ACTION car1break   {
SET car1.TEXTURE,carstop;
SET car1.IF_NEAR,NULL;


PLAY_SOUND carbreaks,0.3;
SET car1.PLAY,1;
SET CAR1.SPEED, 0.01;

SET fred1.x,car1.X;
SET fred1.y,car1.y;
SET fred1.region,car1.REGION;
SET fred1.INVISIBLE,0;
SET fred1.SPEED,1.7;
SET fred1.TARGET,FOLLOW;

WAIT 160;
#IF_EQUAL car1gone,1;
#END;
SET car1.TEXTURE,car1b;
SET CAR1.SPEED, 4.01;
WAIT 32;
SET car1.IF_NEAR,Car1break2;

};

ACTION car1break2   {
SET car1.TEXTURE,carstop;
SET car1.IF_NEAR,NULL;


PLAY_SOUND carbreaks,0.3;
SET car1.PLAY,1;
SET CAR1.SPEED, 0.01;

SET fred4.x,car1.X;
SET fred4.y,car1.y;
SET fred4.region,car1.REGION;
SET fred4.INVISIBLE,0;
SET fred4.SPEED,1.7;
SET fred4.TARGET,FOLLOW;

SET CAR1.IF_HIT, car1explodea;        
};



ACTION car2break   {
PLAY_SOUND carbreaks,0.3;
SET car2.TEXTURE,carstop;
SET car2.IF_NEAR,NULL;
SET car2.PLAY,1;
SET CAR2.SPEED, 0.01;


SET fred2.x,car2.X;
SET fred2.y,car2.y;
SET fred2.region,car2.REGION;
SET fred2.INVISIBLE,0;
SET fred2.SPEED,1.7;
SET fred2.TARGET,FOLLOW;

WAIT 160;
SET car2.TEXTURE,car1b;
SET CAR2.SPEED, 4.01;
WAIT 32;
SET car2.IF_NEAR,Car2break2;

};

ACTION car2break2   {
SET car2.TEXTURE,carstop;
SET car2.IF_NEAR,NULL;


PLAY_SOUND carbreaks,0.3;
SET car2.PLAY,1;
SET CAR2.SPEED, 0.01;

SET fred5.x,car2.X;
SET fred5.y,car2.y;
SET fred5.region,car2.REGION;
SET fred5.INVISIBLE,0;
SET fred5.SPEED,1.7;
SET fred5.TARGET,FOLLOW;

SET CAR2.IF_HIT, car2explodea;        
};




ACTION car3break   {
PLAY_SOUND carbreaks,0.3;
SET car3.TEXTURE,carstop;
SET car3.IF_NEAR,NULL;
SET car3.PLAY,1;
SET CAR3.SPEED, 0.01;


SET fred3.x,car3.X;
SET fred3.y,car3.y;
SET fred3.region,car3.REGION;
SET fred3.INVISIBLE,0;
SET fred3.SPEED,1.7;
SET fred3.TARGET,FOLLOW;

WAIT 160;
SET car3.TEXTURE,car1b;
SET CAR3.SPEED, 4.01;
WAIT 32;
SET car3.IF_NEAR,Car3break2;



};

ACTION car3break2   {
SET car3.TEXTURE,carstop;
SET car3.IF_NEAR,NULL;


PLAY_SOUND carbreaks,0.3;
SET car3.PLAY,1;
SET CAR3.SPEED, 0.01;

SET fred6.x,car3.X;
SET fred6.y,car3.y;
SET fred6.region,car3.REGION;
SET fred6.INVISIBLE,0;
SET fred6.SPEED,1.7;
SET fred6.TARGET,FOLLOW;

SET CAR3.IF_HIT, car3explodea;
};




##### viewangel umschaltung
ACTION car1bview {
SET EACH_TICK.16,car1view;
};



#IF_E, car1explodea;


#SKILL CARgone { DEFAULT 0;};   # skill fuer abbruch der aussteige und fahracts

ACTION car1explodea {
#SET CARGONE,1;
SET car1.IF_NEAR,NULL;
SET car1.IF_HIT,NULL;
SET car1.SPEED,0;
SET car1.TEXTURE,carexplode;
SET car1.PLAY,1;
SET CAR1.EACH_CYCLE,car1dead;
   
};

ACTION car1dead {
 
SET car1.TEXTURE,cardeadt;
SET car1.PLAY,1;

};

ACTION car2explodea {
#SET CARGONE,1;
SET car2.IF_NEAR,NULL;
SET car2.IF_HIT,NULL;
SET car2.SPEED,0;
SET car2.TEXTURE,carexplode;
SET car2.PLAY,1;
SET CAR2.EACH_CYCLE,car2dead;
   
};

ACTION car2dead {
 
SET car2.TEXTURE,cardeadt;
SET car2.PLAY,1;

};
ACTION car3explodea {
#SET CARGONE,1;
SET car3.IF_NEAR,NULL;
SET car3.IF_HIT,NULL;
SET car3.SPEED,0;
SET car3.TEXTURE,carexplode;
SET car3.PLAY,1;
SET CAR3.EACH_CYCLE,car3dead;
   
};

ACTION car3dead {
 
SET car3.TEXTURE,cardeadt;
SET car3.PLAY,1;

};





ACTION car1view {
 
SET PLAYER_ANGLE,car1.ANGLE;
SET PLAYER_X,car1.X;                  
SET PLAYER_Y,car1.Y;                  
SET PLAYER_Z,car1.HEIGHT;                  
   
};
THING auto1 {

 #WAY autodenkmal; 
 
 TEXTURE car1b ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 #IF_NEAR manclose ;
 #IF_HIT  medattack;
 MAP_COLOR 2;
# FLAGS CAREFULLY,BERKELEY;
};

