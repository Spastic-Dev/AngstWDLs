SOUND planes, <plane1.wav>;

#IF_e,plane2dead;

BMAP  plex1 <plex1.pcx>;
BMAP  plex2 <plex2.pcx>;
BMAP  plex3 <plex3.pcx>;
#BMAP  plex <plex1.pcx>;


TEXTURE  planeexplode {
	CYCLES 5;
	SCALE_XY   10,10     ;
	SIDES 1 ;
	BMAPS          plex1,plex2,plex3,plex2,NULL;
	#MIRROR 0,0,0,0,1,1,1,1;
	SOUND explode;
	SCYCLES 1,0,1,0,0;
	SVOL 0.3;
	DELAY 4,4,4,4,4;
	SDIST 400;
	FLAGS ONESHOT;
	AMBIENT 1;
};



BMAP  plv <plvo.pcx>;
#BMAP  car45v <carv128.LBM>   ;
BMAP  plsid <plsid.pcx>  ;
BMAP  plhi <plhi.pcx> ;
BMAP  plfire <plfire.pcx>;   

TEXTURE  plane1b {
	#CYCLES 1;
	SCALE_XY   10,10     ;
	SIDES 8 ;
	BMAPS          plv,plv,plsid,plsid,plhi,plsid,plsid,plsid;
	MIRROR 0,0,0,0,1,1,1,1;
	SOUND planes;
	FLAGS        SLOOP;
	SVOL 0.4;

	SDIST 400;
};
TEXTURE  plane2lowtex {
	#CYCLES 1;
	SCALE_XY   10,10     ;
	SIDES 8 ;
	BMAPS          plv,plv,plsid,plsid,plhi,plsid,plsid,plsid;
	MIRROR 0,0,0,0,1,1,1,1;
	SOUND planes;
	FLAGS        SLOOP;
	SVOL 0.4;

	SDIST 200;
};
 SOUND planeshoot, <planesht.wav>;
TEXTURE  planefire {
	CYCLES 5;
	SCALE_XY   10,10     ;
	SIDES 1 ;
	BMAPS          plv,plfire,plv,plfire,plv;
	#MIRROR 0,0,0,0,1,1,1,1;
	SOUND planeshoot;
	#SCYCLES 1,0,0,0,0;
	SVOL 0.7;
	#DELAY 3,3,3,3,3;
	SDIST 200;
	FLAGS SLOOP;
	AMBIENT 0.6;
};


ACTOR plane1 {

 WAY plan1w; 
 
 TEXTURE plane1b ;
 SPEED 5   ;
 DIST 100;
 SKILL1 10;
 IF_FAR plane1normal;
 IF_NEAR,plane1attack ;
 IF_HIT,plane1dead;
 MAP_COLOR 1;
 HEIGHT 20;
 #FLAGS CAREFULLY;
};




ACTOR plane2lowa {

 WAY plan2loww; 
 
 TEXTURE plane2lowtex ;
 SPEED 3   ;
 DIST 100;
 SKILL1 10;
 IF_FAR, plane2normal;
 IF_NEAR,plane1attack ;
 IF_HIT,  plane2dead;
 MAP_COLOR 1;
 HEIGHT 6;
 #FLAGS CAREFULLY;
};



THING plane1thing {

 #WAY plan1w; 
 
 TEXTURE plane1b ;
 #SPEED 6   ;
 #DIST 200;
 #IF_FAR plane1normal;
 #IF_NEAR,plane1attack ;
# IF_HIT  medattack;
 #MAP_COLOR 1;
 HEIGHT 0;
 #FLAGS CAREFULLY;
};

ACTION plane1noattack {
SET plane1.IF_NEAR,NULL;
}
ACTION plane1doattack {
SET plane1.IF_NEAR,plane1attack;
}


ACTION plane1attack {
#beep;
#SET plane1.HEIGHT 15;
SET plane1.TEXTURE,planefire;
SET plane2lowa.TEXTURE,planefire;
SET PLANE1.each_CYCLE,pointswegplane;
SET PLANE2lowa.each_CYCLE,pointswegplane; 
};
ACTION pointswegplane {
RULE PLAYER_TILT     = PLAYER_TILT + 1.2*(PLAYER_HGT+0.3);  
ADD PLAYER_HEALTH,-50;
DO playerhit;
};

ACTION plane1normal {
#SET plane1.HEIGHT 45;
SET plane1.TEXTURE,plane1b;
SET PLANE1.each_CYCLE,NULL;


};


ACTION plane2normal {
SET plane2lowa.TEXTURE,plane2lowtex;
SET PLANE2lowa.each_CYCLE,NULL;  
};


ACTION plane2dead {
#beep;
ADD plane2lowa.Skill1,gunstrength;

IF_ABOVE plane2lowa.Skill1,5;
END;
SET plane2lowa.TEXTURE,planeexplode;
SET PLANE2lowa.PLAY,1;
ADD AMBIENT, 0.3;
WAIT 16;
ADD AMBIENT, -0.3;  
SET plane2lowa.IF_HIT,NULL;
SET plane2lowa.IF_NEAR,NULL;
SET plane2lowa.IF_FAR,NULL;
SET plane2lowa.EACH_CYCLE,NULL;
SET plane2lowa.INVISIBLE,1;

};

ACTION plane1dead {
#beep;
ADD plane1.Skill1,gunstrength;

IF_ABOVE plane1.Skill1,5;
END;
SET plane1.TEXTURE,planeexplode;
SET PLANE1.PLAY,1;
ADD AMBIENT, 0.3;
WAIT 16;
ADD AMBIENT, -0.3;  
SET plane1.IF_HIT,NULL;
SET plane1.IF_NEAR,NULL;
SET plane1.IF_FAR,NULL;
SET plane1.EACH_CYCLE,NULL;
SET plane1.INVISIBLE,1;

};















ACTION plane1bview {
 
	 SET EACH_TICK.16,plane1view;
};
ACTION plane1view {
SET PLAYER_ANGLE,plane1.ANGLE;
SET PLAYER_X,plane1.X;                  
SET PLAYER_Y,plane1.Y;                  
SET PLAYER_Z,plane1.HEIGHT;                  



   
};
