BMAP   hrpicon   <hrpicon.pcx>;
TEXTURE hrpicont {
  SIDES 1;
  SCALE_XY   30,30;
  BMAPS hrpicon;
};
WALL hrpiconw {
  
  TEXTURE hrpicont;
  
};
THING hrpiconthing {

 #WAY denkmal; 
 
 TEXTURE hrpicont ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 IF_NEAR harpunepickup ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS BERKELY;
};



ACTION harpunepickup {
SET  IF_3,setharpune;
SET  hrpiconthing.INVISIBLE,1;
PLAY_SOUND intro,0.4;
SET  welchegun,3;
DO setharpune;
};

BMAP   881icon   <881icon.pcx>;
TEXTURE 881icont {
  SIDES 1;
  SCALE_XY   30,30;
  BMAPS 881icon;
};
WALL 881iconw {
  
  TEXTURE 881icont;
  
};
THING 881iconthing {

 #WAY denkmal; 
 
 TEXTURE 881icont ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 IF_NEAR 881pickup ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS BERKELY;
};



ACTION 881pickup {
SET  IF_4,set88;
SET  881iconthing.INVISIBLE,1;
PLAY_SOUND intro,0.4;
SET  welchegun,4;
DO set88;
};

BMAP   882icon   <882icon.pcx>;
TEXTURE 882icont {
  SIDES 1;
  SCALE_XY   30,30;
  BMAPS 882icon;
};
WALL 882iconw {
  
  TEXTURE 882icont;
  
};
THING 882iconthing {

 #WAY denkmal; 
 
 TEXTURE 882icont ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 IF_NEAR 882pickup ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS BERKELY;
};



ACTION 882pickup {
SET  IF_5,set882;
SET  882iconthing.INVISIBLE,1;
PLAY_SOUND intro,0.4;
SET  welchegun,5;
DO set882;
};

SOUND fahnes , <fahne.wav>;
ACTION fahnefire {

	SET gunstrength,-1000;
	SET     SHOOT_RANGE,50;
	SHOOT;
	WAIT    2;      
	PLAY_SOUND fahnes,0.5;
	SET     LAYERS.6,fahne2;
	SHOOT;
	WAIT    4;
	
	SET     LAYERS.6,fahne1;
	WAIT    1;
	#DO noammo;       
};


ACTION gunfire {

	SET gunstrength,-5;
       
#        SET EACH_TICK.1,gunfire;   
	 ADD     ammocntr,-1;           
	IF_BELOW ammocntr,5;
	 DO noammo;
       
       
	 SET     SHOOT_RANGE,100;
	# SET     SHOOT_Y,-1;     
	 SHOOT;


	# SET     SHOOT_Y,-.5;
	# SHOOT;
	   
	# SET     SHOOT_Y,0.0;
	# SHOOT;
	# SET     SHOOT_Y,0.5;
	# SHOOT;
	 

       
        # WAIT    1;      
	# SET     LAYERS.2,gun3x;
       
       
	 

       # ADD AMBIENT,.2;
	
       
	SET     LAYERS.2,gun2x;
	
        WAIT    1;
         PLAY_SOUND  gunshot,0.2; 



	SET     LAYERS.2,gun1x;

       # ADD AMBIENT,-.2;
	
       # WAIT    one_corr;
	
       # IF_EQUAL        KEY_SPACE,1;
		SKIP    3;
       # IF_EQUAL        KEY_CTRL,1;
       #         SKIP    1;
       # IF_EQUAL        MOUSE_LEFT,1;
		SKIP    -30;
	#DO              fire_stop;
       # SET EACH_TICK.1,NULL; 
       # PLAY_SOUND  gunload ,0.2;       

};

SOUND mp, <trplsht.wav>;

ACTION mpfire {
	 SET gunstrength,-30;  
       # SET EACH_TICK.1,mpfire;   
	ADD     ammocntr,-5;   
	IF_BELOW ammocntr,5;
	 DO noammo;
       
       
	 SET     SHOOT_RANGE,400;
	 SHOOT;
       
	WAIT    1;      
	PLAY_SOUND  mp,0.4;
	#ADD AMBIENT,.2;

	SET     LAYERS.4,mp2;
	#ADD AMBIENT,-.2;
	
	WAIT    1;
	
	SET     LAYERS.4,mp1;
	#ADD AMBIENT,.2;

	#WAIT    1;
	SET     LAYERS.4,mp2;   
       # WAIT    1;   

	#ADD AMBIENT,-.2;
	SET     LAYERS.4,mp1;
       
	IF_EQUAL        KEY_SPACE,1;
		SKIP    3;
	IF_EQUAL        KEY_CTRL,1;
		SKIP    1;
	#IF_EQUAL        MOUSE_LEFT,1;
	#        SKIP    -30;
	#DO              fire_stop;
	#SET EACH_TICK.1,NULL; 
	   


};








SOUND explode, <boom1b.wav>;     


BMAP            explsm1,<explsm1.pcx>;
BMAP            explsm2,<explsm2.pcx>;
BMAP            explsm3,<explsm3.pcx>;  
BMAP            explsm4,<explsm4.pcx>;  
BMAP            explsm5,<explsm5.pcx>;  
BMAP            explsm6,<explsm6.pcx>;


TEXTURE flashexplodet {

	SCALE_XY        5,5;
	CYCLES  8;
	BMAPS           explsm1,explsm2,explsm3,explsm4,explsm5,explsm6,explsm5,explsm1;
	DELAY           2,2,2,2,2,2,2,2;
	SOUND           EXPLODE;
	SVOL            0.2;
	SDIST           600;
	SCYCLES          1,0,0,0,0,0,0,0;   
	AMBIENT 1;
       FLAGS ONESHOT; #mod 1-11

};

BMAP            flasha,<hspitze.pcx>;
#BMAP            flashexplode,<flashc.lbm>;          

TEXTURE flashtex {
	SCALE_XY        10,10;
	#CYCLES  4;
	BMAPS           flasha;
       # DELAY           1,1,1,1;
       # AMBIENT 1;
};

ACTOR flash  {
TEXTURE flashtex;
#Eeach_cycle Flash_weg
FLAGS INVISIBLE,GROUND,LIBER;   # carefully neu!
};
ACTOR flash2  {
TEXTURE flashtex;
#Eeach_cycle Flash_weg
FLAGS INVISIBLE,GROUND,LIBER;
};
ACTOR flash3  {
TEXTURE flashtex;
#Eeach_cycle Flash_weg
FLAGS INVISIBLE,GROUND,LIBER;
};
ACTOR flash4  {
TEXTURE flashtex;
#Eeach_cycle Flash_weg
FLAGS INVISIBLE,GROUND,LIBER;
};




ACTION init_flashball {
	SET     MY.PASSABLE,0;
	SET     MY.CAREFULLY,1;
	#SET     MY.FRAGILE,1;
	SET     MY.GROUND,1;
	
	SET     MY.TEXTURE,flashtex;
	SET     MY.SKILL8,0;
	SET     MY.HEIGHT,PLAYER_Z;
	ADD     MY.HEIGHT,-2;
	SET     MY.ANGLE,PLAYER_ANGLE;
	SET     MY.DIST,0;
	SET     MY.REGION,HERE;
	SET     MY.TARGET,DROP;
       # IF_EQUAL HERE,MY.REGION;
       #  BEEP;

	RULE MY.VSPEED =-.83*PLAYER_TILT;
#        SET     MY.VSPEED,0.5;
	SET     MY.SPEED,5;
	SET     MY.TARGET,STRAIGHT;
	SET     MY.TARGET,BULLET;
	SET     MY.EACH_TICK,flashball_count;
	SET     MY.EACH_CYCLE,NULL;
	SET     MY.IF_HIT,flashball_hit;
}

ACTION flashball_count {
	IF_BELOW        MY.SPEED,8;
		ADD     MY.SPEED,0.5;
	ADD             MY.SKILL8,TIME_CORR;
	IF_BELOW        MY.SKILL8,32;   // max. 2 Sekunden Laufzeit
		END;
	#DO              flashball_explo;
}
   
ACTION flashball_hit {
	SET MY.EACH_TICK,NULL; #new 1-11
	SET gunstrength,-200;
	SET     MY.CAREFULLY,1; #vorher gesetzt!

	EXPLODE MY;

       
	PLAY_SOUND explode,0.2;
	WAIT 1;
	EXPLODE MY;
	SHOOT;
	# SET     MY.CAREFULLY,1;
	SET     MY.SPEED,0.1;
       
	SET     MY.TARGET,NULL;
	SET     MY.TARGET,FOLLOW;  #mod 1-11

	
	SET     MY.HEIGHT,-3;
	SET     MY.TEXTURE,flashexplodet;  # aus flashball_x2 kopiert;
	SET     MY.PLAY,1;   #mod 1-11
	WAIT   10;
	SET MY.INVISIBLE,1;
       # DO              flashball_explo;
}
#g3




ACTION flashball_explo {
	SET     MY.IF_HIT,NULL;
	
       # SET     MY.PLAY,1; #mod 1-11
	SET     MY.EACH_TICK,flashball_x2;
	SET     MY.PASSABLE,1;
	SET     MY.CAREFULLY,0;
       # SET     SHOOT_RANGE,30;
       # WAIT    8;
	#SET     MY.INVISIBLE,1; #mod 1-11
       # EXPLODE MY;
      # SET     debug_3,MY.DISTANCE;
      # SET     debug_4,HIT_DIST;
	IF_EQUAL        HIT_DIST,0;     // Player selbst getroffen?
		END;
	#RULE            health = health + -200*RESULT + -30;
	#RULE            RESULT = 0.5*RESULT;
	#FADE_PAL        red_pal,RESULT;
	#SET             EACH_TICK.12,flash_off;   !!!!!!!fragen??
}

ACTION flashball_x2 {
	SET     MY.EACH_TICK,flashball_x3;
}

ACTION flashball_x3 {
	SET     MY.TEXTURE,flashtex;    #explode;            #flashball_extex;
	#SET     MY.EACH_CYCLE,flashball_weg;
       # ADD     MY.HEIGHT,-4;
	SET     MY.SPEED,10;
       # ADD     PLAYER_LIGHT,0.5;
	SET     MY.EACH_TICK,flashball_x4;
}

ACTION flashball_x4 {
	IF_BELOW        MY.CYCLE,4;
		END;
	#ADD     PLAYER_LIGHT,-0.5;
	SET     MY.EACH_TICK,NULL;
}

#ACTION flashball_weg {
       # SET     MY.INVISIBLE,1;
#}


ACTION fire3 {


#fire3_loop:

	
	
	
	
	

	
	IF_EQUAL flash.INVISIBLE,0;     // flash 1 noch unterwegs?
	#        SKIP    3;
	SET             flash.INVISIBLE,0;
	SET             flash.EACH_TICK,init_flashball;
	#SKIP            12;
	IF_EQUAL flash2.INVISIBLE,0;
		SKIP    3;
	SET             flash2.INVISIBLE,0;
	SET             flash2.EACH_TICK,init_flashball;
	SKIP            7;
	IF_EQUAL flash3.INVISIBLE,0;
		SKIP    3;
	SET             flash3.INVISIBLE,0;
	SET             flash3.EACH_TICK,init_flashball;
	SKIP            2;
	SET             flash4.INVISIBLE,0;
	SET             flash4.EACH_TICK,init_flashball;

       
	#ADD     ahead_speed,-0.15;      // Rueckstoss
	#ADD     tilt_speed,-0.07;
	 
};


///////////////////////////////////////////////////////////////////








SOUND harpune, <hrpune.wav>;
ACTION harpunefire {
       # SET EACH_TICK.14,NULL;
       # WAITT    3;
       # SET gunstrength,-100;  ###zum geschoss versetzt, damit timing stimmt

	#SET EACH_TICK.1,harpunefire;



	harpuneloop:
	ADD     ammocntr,-50;   
	IF_BELOW ammocntr,5;
	 DO noammo;
       


	 #SET     SHOOT_RANGE,600;
	
       
	WAIT    2;      
	PLAY_SOUND  harpune,0.5; 
	SET     LAYERS.5,harpunex;
	#WAIT    TIME_FAC;
	#WAIT    TIME_FAC;
	#WAIT    TIME_FAC;
	WAIT 6;

	SET     LAYERS.5,harpune2;
	#WAIT    TIME_FAC;
	#WAIT    TIME_FAC;

	WAIT 3;
	PLAY_SOUND gunload,0.4;
	SET     LAYERS.5,harpune1;


	# SET EACH_TICK.1,NULL;

	 CALL              fire3;
	 WAIT    4;
	# IF_EQUAL KEY_CTRL,1;
	# GOTO harpuneloop;
};

SOUND biggun, <biggun.wav>;

ACTION 88firea {

       
       
       # SET EACH_TICK.1,88firea;   
	 ADD     ammocntr,-100;           
	IF_BELOW ammocntr,5;
	 DO noammo;
       
       
	 SET     SHOOT_RANGE,1000;
	# SET     SHOOT_Y,-1;     
	 


	# SET     SHOOT_Y,-.5;
	# SHOOT;
	   
	# SET     SHOOT_Y,0.0;
	# SHOOT;
	# SET     SHOOT_Y,0.5;
	# SHOOT;
	 

	 WAIT    one_corr;
	 WAIT    one_corr;
	 WAIT    one_corr;
	 PLAY_SOUND  gunswitch,0.5; 
	 SET     LAYERS.6,88spiglx;
	 WAIT    one_corr;
	 WAIT    one_corr;
	 WAIT    one_corr;
	 WAIT    one_corr;
	 WAIT    one_corr;
       
	 
	 
	SET     LAYERS.6,88firex;
	#ADD AMBIENT,.6;
	PLAY_SOUND  biggun,0.5;
	SET gunstrength,-500;
	SHOOT;
	 WAIT    one_corr;
	 WAIT    one_corr;

	WAIT    one_corr;
	WAIT    one_corr;
	WAIT    one_corr;
	# PLAY_SOUND  gunswitch,0.15; 
	 SET     LAYERS.6,88spiglx;
	#ADD AMBIENT,-.6;

	 WAIT    one_corr;
	 WAIT    one_corr;
	 WAIT    one_corr;

	PLAY_SOUND  gunswitch,0.5; 
	SET     LAYERS.6,88outx;
	WAIT    one_corr;
	
	WAIT    one_corr;
       # SET EACH_TICK.1,NULL; 
       # PLAY_SOUND  gunload ,0.2;       

};

///////////////////////////////////////////////////////////////////
SOUND smallgunf, <smallg.wav>;

ACTION 882firea {

       
       
       # SET EACH_TICK.1,88firea;   
	 ADD     ammocntr,-100;           
	IF_BELOW ammocntr,5;
	 DO noammo;
       
       
	 SET     SHOOT_RANGE,1000;
	# SET     SHOOT_Y,-1;     
	 


	# SET     SHOOT_Y,-.5;
	# SHOOT;
	   
	# SET     SHOOT_Y,0.0;
	# SHOOT;
	# SET     SHOOT_Y,0.5;
	# SHOOT;
	 

	 #WAIT    one_corr;
	 #WAIT    one_corr;
	 #WAIT    one_corr;
	 #PLAY_SOUND  gunswitch,0.5; 
	 #SET     LAYERS.6,88spiglx;
	 WAIT    one_corr;
	 WAIT    one_corr;
	 WAIT    one_corr;
       
	 
	 
	SET     LAYERS.6,882firex;
	ADD AMBIENT,.6;
	PLAY_SOUND  biggun,0.5;
	SET gunstrength,-500;
	SHOOT;
	 WAIT    one_corr;
	 WAIT    one_corr;

	WAIT    one_corr;
	WAIT    one_corr;
	WAIT    one_corr;
	# PLAY_SOUND  gunswitch,0.15; 
	 SET     LAYERS.6,882outx;
	ADD AMBIENT,-.6;

	# WAIT    one_corr;
	# WAIT    one_corr;
	# WAIT    one_corr;

	PLAY_SOUND  gunswitch,0.5; 
       # SET     LAYERS.6,88outx;
	WAIT    one_corr;
	PLAY_SOUND  gunswitch,0.5; 
	SET     LAYERS.6,882obenx;
	WAIT    one_corr;
	PLAY_SOUND  smallgunf,0.3; 
	SET     LAYERS.6,882firesmallx;
	WAIT    one_corr;
	SET     LAYERS.6,882obenx;
	WAIT    one_corr;
	SET     LAYERS.6,882firesmallx;
	WAIT    one_corr;
	SET     LAYERS.6,882obenx;
	WAIT    one_corr;
	SET     LAYERS.6,882firesmallx;
	WAIT    one_corr;
	SHOOT;
	SET     LAYERS.6,882obenx;
	WAIT    one_corr;

	PLAY_SOUND  gunswitch,0.7;
	SET     LAYERS.6,882outx;
	PLAY_SOUND  gunswitch,0.5; 
	WAIT    one_corr;
       # SET EACH_TICK.1,NULL; 
       # PLAY_SOUND  gunload ,0.2;       

};







