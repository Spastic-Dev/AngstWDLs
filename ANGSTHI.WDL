#Version 1.2


 



// DANCE
// Demo by AV
// created 1995   / Graphics by CS
/////////////////////////////////////////////
//////////////////////////////////////////////////////
// Movement skills & rules


MAPFILE         <demol3.WMP>;
VIDEO                  s640x480;
BIND                    <angsthi.WDL>;
#IBANK           <gm.ibk>;    
#LIGHT_ANGLE  1.12;

NEXUS 20;
SKILL ACTOR_CLIMB {DEFAULT 8;};

# each_tick 16--walk, 14--map 15--poinstweg 13---harpuneshoot  12-mechacts-shoot
//////////////////////////////////////////////////////
KEY_SENSE     1000;
MOUSE_SENSE   30;
JOY_SENSE     30;  
# SHIFT_SENSE  10   ;      
SKILL  MUSIC_VOL  {DEFAULT 0.9;   MIN 0; MAX 2;};   
SKILL  SOUND_VOL  {DEFAULT 0.9;   MIN 0; MAX 2;};         
#SET MUSIC_VOL  {VALUE 0.5;};


SKILL VIECH { Default 1; };   ########hit-dist auswertung fÅr alle aliens


###vga

#SKILL   SCREEN_Y                        { DEFAULT 3;   }
#SKILL   SCREEN_X                        { DEFAULT 6;   }
#SKILL   SCREEN_HGT              { DEFAULT 316;  }
#SKILL   SCREEN_WIDTH    { DEFAULT 272;  }

###svga
SKILL   SCREEN_Y                        { DEFAULT 0;   }
SKILL   SCREEN_X                        { DEFAULT 0;   }  # war 50
SKILL   SCREEN_HGT              { DEFAULT 398;  }
SKILL   SCREEN_WIDTH    { DEFAULT 640;  }                 # war 540

#SKILL   MAP_EDGE_X1                        { DEFAULT 55;   }
#SKILL   MAP_EDGE_X2                        { DEFAULT 390;   }
#SKILL   MAP_EDGE_Y1                        { DEFAULT 100;   }
#SKILL   MAP_EDGE_Y2                        { DEFAULT 520;   }


#MAP_SCALE, 1;
#

SKILL AMBIENT { DEFAULT .2;};

#PALETTE test {
##PALFILE <wand3.lbm>; 
#PALFILE <shade.pcx>;
#
#                RANGE   2,252;       // shade any color above #16 into black
#                FLAGS   AUTORANGE;
#               # FLAGS BLUR;
#
#};


SKILL counterpeace   {DEFAULT 80;   MIN 0; };                 
RULES countdownpeace {counterpeace = counterpeace-1; };                   

SKILL losung1   {DEFAULT 0;   MIN 0; MAX 4;};    
SKILL losung2   {DEFAULT 0;   MIN 0; MAX 4;};    
SKILL losung3   {DEFAULT 0;   MIN 0; MAX 4;};    

SKILL gunstrength   {DEFAULT -15;   MIN -110; MAX 100;};     
SKILL ammocntr   {DEFAULT 2000;   MIN 0; MAX 5000;}; 

SKILL midivol   {DEFAULT 0.5;   MIN 0; MAX 2;};                

SKILL ERROR   {DEFAULT 1;   MIN 1; MAX 10;};            

SKILL med1hits   {DEFAULT 100;   MIN 0; MAX 100;};   
SKILL med2hits   {DEFAULT 100;   MIN 0; MAX 100;};   
SKILL med2hits   {DEFAULT 100;   MIN 0; MAX 100;};     


SKILL welchegun   {DEFAULT 1;   MIN 1; MAX 7;};       

SKILL nochmal   {DEFAULT 1;   MIN 0; MAX 1;};      

SKILL PLAYER_HEALTH   {DEFAULT 3000;   MIN 0; MAX 5000;};     
SKILL QUIT   {DEFAULT 1;   MIN 0; MAX 2;};  #zwei chancen hat jeder; 

SKILL mons1hits   {DEFAULT 20;   MIN 0; MAX 20;};    



#///////////////////////

SKILL PLAYER_LIGHT             {DEFAULT 0.9;}  

SKILL MOTION_BLUR               {DEFAULT 1;}
SKILL PLAYER_ARC                { VAL 1;                                }
SKILL PLAYER_WIDTH      { VAL 2;                      }
SKILL PLAYER_SIZE               { MIN 0; MAX 10; }
SKILL WALK_PERIOD               { DEFAULT 5.0;          }
SKILL WALK_TIME         { DEFAULT 6.0;          }
SKILL WAVE_PERIOD               { DEFAULT 16.0; }
SKILL PLAYER_TILT               { MIN -4; MAX 3;        }

SKILL ahead_force               { MIN -0.4;                     }
SKILL ahead_speed               { MIN -10;       MAX 10;  }
SKILL strafe_speed      { MIN -0.5; MAX 3;    }
SKILL tilt_speed                { MIN -0.5; MAX 0.5; }
SKILL free_hgt                  { MIN -30;      MAX 2.0;        }
SKILL duck_val                  { MIN -1.5; MAX 0;      }
SKILL gnd_ease                  { MIN 0;        MAX 10; }

SKILL my_size                   { DEFAULT 8;            }
SKILL diff_vz                   { DEFAULT 0;            }
SKILL old_vz                    { DEFAULT 0;            }
SKILL drift_x                   { DEFAULT 0;            }
SKILL drift_y                   { DEFAULT 0;            }

SKILL friction                  { DEFAULT 0.2;          }
SKILL ease                              { DEFAULT 0.1;          }
SKILL s_fric                    { DEFAULT 0.0; }
SKILL s_ease                    { DEFAULT 2;          }
SKILL r_fric                    { DEFAULT 0;          }
SKILL r_ease                    { DEFAULT 1; }
SKILL t_fric                    { DEFAULT 0.0;          }
SKILL t_ease                    { DEFAULT 0.15; }
SKILL i_fric                    { DEFAULT 0.6;          }
SKILL ht_ease                   { DEFAULT 0.03; }
SKILL v_ease                    { DEFAULT 0.9; } ##
SKILL v_fric                    { MIN 0; MAX 1; }
SKILL hu_ease                   { DEFAULT -0.2; }
SKILL air_fric                  { DEFAULT 0.0; }
SKILL gnd_fric                  { DEFAULT 0.10; }
SKILL stiff                             { DEFAULT -7;           } #war-5
SKILL grav                              { DEFAULT -0.3;        }   #war-0.4
SKILL wfac                              { DEFAULT 0.3;  }
SKILL wave_fac                  { MIN 0; MAX 0.2;       }
SKILL uwfac                             { DEFAULT 0.07;         }
SKILL rueck                             { DEFAULT 0.7;          }  ##tilt-stÑrke  #war-0.8
SKILL xy_fric           { DEFAULT 0.0; }
SKILL dt_ease           { DEFAULT 0.08; }
SKILL a_ease            { DEFAULT -0.05;        }
SKILL hgt_ease          { DEFAULT -0.05;        }

SKILL stop                      { DEFAULT 1; }

SKILL airborne                  { MIN 0; MAX 1; }
SKILL undergnd                  { MIN 0; MAX 1; }
SKILL old_ugnd                  { MIN 0; MAX 1; }
SKILL leave_ugnd                { MIN 0; MAX 1; }
SKILL no_jump                   { MIN 0; MAX 1; }

SKILL jump                              { MIN 0; MAX 1; }
SKILL duck                              { MIN -0.7; MAX 0;}

SKILL boolean                   { DEFAULT 100;  }
SKILL mboolean                  { DEFAULT -100; }
SKILL minus                             { DEFAULT -1;           }
SKILL half                              { DEFAULT 0.5;          }
SKILL ten                               { DEFAULT 10;           }

RULES walker {
	ahead_speed     = friction*ahead_speed + ease*ahead_force;
	strafe_speed= s_fric*strafe_speed + s_ease*FORCE_STRAFE;
	PLAYER_VROT     = r_fric*PLAYER_VROT + r_ease*FORCE_ROT;
	PLAYER_VX       = PLAYER_MSIN*strafe_speed + PLAYER_COS*ahead_speed;
	PLAYER_VY       = PLAYER_SIN*ahead_speed + PLAYER_COS*strafe_speed;
	IMPACT_VX       = 0;
	IMPACT_VY       = 0;

	jump                    = boolean*FORCE_UP;
	airborne                = 2*PLAYER_HGT;
	undergnd                = mboolean*PLAYER_HGT+1;
	gnd_ease                = stiff*PLAYER_HGT;
	v_fric          = airborne*air_fric + undergnd*gnd_fric;
	PLAYER_VZ       = PLAYER_VZ + grav*airborne + gnd_ease*undergnd;
	PLAYER_VZ       = v_fric*PLAYER_VZ + jump*undergnd;

	duck                    = boolean*FORCE_UP;
	duck_val                = rueck*duck_val + duck;
	PLAYER_SIZE     = duck_val+my_size;

	leave_ugnd      = old_ugnd + mboolean*undergnd;
	no_jump         = no_jump + boolean*leave_ugnd + mboolean*jump;
	old_ugnd                = undergnd + mboolean*jump;
	free_hgt                = no_jump*PLAYER_HGT;
	tilt_speed      = t_fric*tilt_speed + t_ease*FORCE_TILT + ht_ease*free_hgt;
	PLAYER_TILT     = rueck*PLAYER_TILT + TIME_CORR*tilt_speed;
}

RULES dive {
	wave_fac                = boolean*ahead_force;
	ahead_speed     = friction*ahead_speed + wave_fac*WAVE + ease*ahead_force;
	PLAYER_VROT     = r_fric*PLAYER_VROT + r_ease*FORCE_ROT;
	PLAYER_VX       = xy_fric*PLAYER_VX + PLAYER_COS*ahead_speed;
	PLAYER_VY       = xy_fric*PLAYER_VY + PLAYER_SIN*ahead_speed;
	IMPACT_VX       = 0;
	IMPACT_VY       = 0;

	airborne                = boolean*PLAYER_HGT;
	undergnd                = mboolean*PLAYER_HGT+1;
	gnd_ease                = stiff*PLAYER_HGT;
	v_fric          = airborne*air_fric + undergnd*gnd_fric;
	PLAYER_VZ       = PLAYER_VZ + gnd_ease*undergnd + v_ease*FORCE_UP;
	PLAYER_VZ       = v_fric*PLAYER_VZ;

	PLAYER_SIZE     = my_size;

	tilt_speed      = t_fric*tilt_speed + t_ease*FORCE_TILT;
	PLAYER_TILT     = rueck*PLAYER_TILT + TIME_CORR*tilt_speed + hu_ease*PLAYER_VZ;
}

RULES swim {
	wave_fac                = boolean*ahead_force;
	ahead_speed     = friction*ahead_speed + wave_fac*WAVE + ease*ahead_force;
	PLAYER_VROT     = r_fric*PLAYER_VROT + r_ease*FORCE_ROT;
	PLAYER_VX       = xy_fric*PLAYER_VX + PLAYER_COS*ahead_speed;
	PLAYER_VY       = xy_fric*PLAYER_VY + PLAYER_SIN*ahead_speed;
	IMPACT_VX       = 0;
	IMPACT_VY       = 0;

	duck                    = boolean*FORCE_UP;
	airborne                = boolean*PLAYER_HGT+mboolean*my_size;
	undergnd                = mboolean*PLAYER_HGT+boolean*my_size+1;
	gnd_ease                = stiff*PLAYER_HGT;


	v_fric          = airborne*air_fric + undergnd*gnd_fric;
	PLAYER_VZ       = v_fric*PLAYER_VZ + uwfac*WAVE + gnd_ease
					+ v_ease*FORCE_UP + duck;

	PLAYER_SIZE     = my_size;

	tilt_speed      = t_fric*tilt_speed + t_ease*FORCE_TILT + ht_ease*PLAYER_HGT;
	PLAYER_TILT     = rueck*PLAYER_TILT + TIME_CORR*tilt_speed + hu_ease*PLAYER_VZ;
}

RULES drive {
	ahead_speed     = friction*ahead_speed + ease*ahead_force;
	ahead_speed     = ahead_speed*stop;
	PLAYER_VROT     = r_fric*PLAYER_VROT + r_ease*FORCE_ROT;
	PLAYER_VX       = xy_fric*PLAYER_VX + PLAYER_COS*ahead_speed + i_fric*IMPACT_VX + drift_x;
	PLAYER_VY       = xy_fric*PLAYER_VY + PLAYER_SIN*ahead_speed + i_fric*IMPACT_VY + drift_y;
	IMPACT_VX       = i_fric*IMPACT_VX;
	IMPACT_VY       = i_fric*IMPACT_VY;

	airborne                = boolean*PLAYER_HGT;
	undergnd                = mboolean*PLAYER_HGT;
	gnd_ease                = stiff*PLAYER_HGT;
	v_fric          = airborne*air_fric + undergnd*gnd_fric;
	PLAYER_VZ       = PLAYER_VZ + grav*airborne + gnd_ease*undergnd;
	PLAYER_VZ       = v_fric*PLAYER_VZ;

	PLAYER_SIZE     = my_size;

	tilt_speed      = t_fric*tilt_speed + dt_ease*FORCE_TILT
					+ ht_ease*PLAYER_HGT + a_ease*ACCELERATION;
	PLAYER_TILT     = rueck*PLAYER_TILT + TIME_CORR*tilt_speed;

	diff_vz         = PLAYER_VZ + minus*old_vz;
	old_vz          = PLAYER_VZ;
}

RULES fly {
	ahead_speed     = friction*ahead_speed + ease*ahead_force;
	strafe_speed= s_ease*FORCE_STRAFE;
	PLAYER_VROT     = r_fric*PLAYER_VROT + r_ease*FORCE_ROT;
	PLAYER_VX       = PLAYER_MSIN*strafe_speed + PLAYER_COS*ahead_speed;
	PLAYER_VY       = PLAYER_SIN*ahead_speed + PLAYER_COS*strafe_speed;
	IMPACT_VX       = 0;
	IMPACT_VY       = 0;

	airborne                = boolean*PLAYER_HGT;
	undergnd                = mboolean*PLAYER_HGT+1;
	gnd_ease                = stiff*PLAYER_HGT;
	v_fric          = airborne*air_fric + undergnd*gnd_fric;
	PLAYER_VZ       = PLAYER_VZ + gnd_ease*undergnd + v_ease*FORCE_UP;
	PLAYER_VZ       = v_fric*PLAYER_VZ;

	tilt_speed      = t_fric*tilt_speed + t_ease*FORCE_TILT;
	PLAYER_TILT     = rueck*PLAYER_TILT + TIME_CORR*tilt_speed;
	
}
///////////////////////////////////////////////////////////
SKILL   one_corr                { DEFAULT 0.5; MIN 1; }
RULES   common          {
	one_corr        = TIME_FAC;
	ahead_force = FORCE_AHEAD+MOUSE_MIDDLE;
}

ACTION walking  { EXEC_RULES common; EXEC_RULES walker;   }
ACTION swimming { EXEC_RULES common; EXEC_RULES swim;   }
ACTION diving           { EXEC_RULES common; EXEC_RULES dive;   }
ACTION flying           { EXEC_RULES common; EXEC_RULES fly;    }
ACTION driving          { EXEC_RULES common; EXEC_RULES drive;  }

SKILL fly_mode          { DEFAULT 0; }
ACTION switch_fly {
	ADD             fly_mode,1;
	IF_ABOVE        fly_mode,1;
		SET     fly_mode,0;
	IF_EQUAL        fly_mode,1;
		DO              set_fly;
	DO                      set_drive;
}

ACTION set_walk {
	SET     ease,           2.5;   # war 0.3
	SET     friction,0.10;
	SET     r_ease,0.07; #0.2
	SET     r_fric, 0;   #0.1
	SET     v_ease, 0.1;
	SET     xy_fric,        0.0;
	SET     air_fric,0.90;
	SET     stiff,  -3;
	SET     my_size,        5;
	SET     stop,           1;
	SET     gnd_ease.MIN,0;
	SET     duck.MIN,-0.7;
	SET     PLAYER_ARC,1;
	SET     EACH_TICK.16,walking;
	Do titel;
}




ACTION set_swim {
	SET     ease,           0.10;
	SET     friction,0.50;
	SET     r_ease, 0.07;
	SET     r_fric, 0.60;
	SET     v_ease, 0.08;
	SET     v_fric, 0.60;
	SET     xy_fric,        0.30;
	SET     air_fric,0.90;
	SET     stiff,  -0.5;
	SET     my_size,        0.6;
	SET     stop,           1;
	SET     gnd_ease.MIN,grav;
	SET     duck.MIN,-0.25;
	SET     PLAYER_ARC,1;
	SET     EACH_TICK.16,swimming;
}

ACTION set_dive {
	SET     ease,           0.10;
	SET     friction,0.60;
	SET     r_ease, 0.05;
	SET     r_fric, 0.60;
	SET     v_ease, 0.1;
	SET     xy_fric,        0.30;
	SET     air_fric,0.65;
	SET     stiff,  -3;
	SET     stop,           1;
	SET     my_size,        1;
	SET     gnd_ease.MIN,0;
	SET     PLAYER_ARC,1.5;
	SET     EACH_TICK.16,diving;
}

ACTION set_ice {
	SET     ease,           0.07;
	SET     friction,0.75;
	SET     r_ease, 0.05;
	SET     r_fric, 0.95;
	SET     xy_fric,        0.95;
	SET     i_fric, 0.70;
	SET     air_fric,0.92;
	SET     stiff,  -5;
	SET     EACH_TICK.16,driving;
}

ACTION set_drive {
	SET     ease,           0.10;
	SET     friction,0.75;
	SET     r_ease, 0.05;
	SET     r_fric, 0.70;
	SET     xy_fric,        0.75;
	SET     i_fric, 0.50;
	SET     air_fric,0.92;
	SET     stiff,  -5;
	SET     stop,           1;
	SET     EACH_TICK.16,driving;
}

ACTION set_fly {
	SET     ease,           0.9;
	SET     r_ease, 0.1;
	SET     v_ease, 0.30;
	SET     r_fric, 0.70;
	SET     xy_fric,        0.50;
	SET     i_fric, 0.50;
	SET     air_fric,0.70;
	SET     stiff,  -5;
	SET     EACH_TICK.16,flying;
}

ACTION set_umatma {
	SET     ease,           0.10;
	SET     friction,0.50;
	SET     r_ease, 0.05;
	SET     r_fric, 0.50;
	SET     xy_fric,        0.50;
	SET     i_fric, 0.40;
	SET     air_fric,0.60;
	SET     stiff,  -4;
	SET     EACH_TICK.16,driving;
}

RULES brems {
	stop                    = 0;
	PLAYER_VX       = half*PLAYER_VX;
	PLAYER_VY       = half*PLAYER_VY;
}

#         ende;




SOUND flicsound, <trex3.wav>;


SOUND intro, <intro.wav>;
#MUSIC game1 ,<songtek.mid>;       
#MUSIC game2 ,<gamered2.mid>;

ACTION flicstop{
STOP_FLIC;
SET EACH_TICK.12,NULL;
};

ACTION flic {



IF_EQUAL KEY_SPACE,1;
    DO  flicstop;
 
 
#IF_EQUAL FLIC_FRAME,1;
# PLAY_SOUND flicsound,0.4;

IF_EQUAL FLIC_FRAME,40;
 PLAY_SOUND intro,0.7; 

If_EQUAL FLIC_FRAME,50;
 SET EACH_TICK.12,NULL;

 
};





ACTION ammofull {
SET ammocntr, 1500;
};
#///////////////////////////////////////////////////////////
#SOUND a1 <a1.wav>;

 #FLIC start_flic,<angsta.flc>;

ACTION start{


  






 # PLAY_SOUND intro,0.5;  
 # PLAY_SOUND a1,0.7;       
 # PLAY_SONG  game2,0.9;     
  #SET  IF_P,panell;
  #SET  IF_W,scanwdl;
   SET  IF_D,dunkel;
   SET  IF_B,hell; 
  SET  IF_1,setgun;
  SET  IF_2,setmp;
  #SET  IF_3,setharpune;
  #SET  IF_4,set88;
  #SET  IF_5,set882; 
 # SET  IF_W,setallweapons;       
# SET  IF_+,mapup;  
# SET  IF_-,mapdown;
 # SET  IF_A,ammofull;
  #SET  IF_L,loadmap;

  SET EACH_TICK.12,flic;

# PLAY_FLIC start_flic;                 #play flic from memory
#PLAY_FLICFILE <angst02.fli>;            #play flic from disk
PLAY_SOUND flicsound 0.7;
DO smallscreen;


};

ACTION loadmap {
MAP;

};
#ACTION scanwdl {
#SCAN <panposv.wdl>;

#};



####
INCLUDE <alienmsk.wdl>;



########




#PALETTE shadow {

#PALFILE <shade.pcx>;

#                RANGE   2,252;       // shade any color above #2 into black
#                FLAGS   AUTORANGE;
#                FLAGS BLUR;

#};

ACTION dunkel {

SET AMBIENT,0.2;

};
ACTION hell {

SET AMBIENT,1;

};




#//////////////////////////////////////////////

#///////////////////////////////
#/////////////////////////////////////////////////////////









#IF_F9          switch_fly;    
#IF_F2          smallscreen;         

#IF_F1           mapup;  #  zum saven umfunktioniert       
#IF_F2          mapdown;  #zum laden umfunktioniert;    
# Sound  ratsel, <a3.wav>; 
IF_F4         soundup; 
IF_F3         sounddown;         

#IF_F5         blasternoshot;

#IF_F7         mididown;  
#IF_F8         midiup;  
#IF_F9         lift_up12;           

#   
 IF_F11      start;   
# IF_F12         xvid; 
IF_CTRL      welcheguna;   
IF_LEFT      welcheguna;
IF_TAB      maponoff;
IF_ESC      optionsda;    

IF_START      start;


BMAP  nietenplattena <holznitn.pcx>; # backdrop fur menu     
BMAP  snakeb   <snaker.pcx>;











BMAP  exita   <anti1s.pcx>;
TEXTURE  exitt {
	SIDES 1;
	SCALE_XY        20,20;
	  BMAPS           exita;
	#  AMBIENT -1;   
       
};

WALL exitwall {
      TEXTURE        exitt;
      FLAGS TRANSPARENT;
      FLAGS FENCE;
      DIST 10;
      IF_NEAR, setlevelexit;
      #FLAGS FENCE;


};
SKILL SLUGTOT { DEFAULT 10;};

ACTION setlevelexit {

#IF_ABOVE SLUGTOT,0;
#   END;

SET EACH_TICK.6,setlevelexit;
IF_ABOVE KEY_SPACE,0;
DO levelexit1;
};



#BMAP plattenschwarz <4platten.pcx>;
BMAP titelxx <titelsv.pcx>;

INCLUDE <mgimenus.wdl>;





#ACTION mapup {
#SET EACH_TICK.15,mapup;

#ADD MAP_SCALE,0.1;  
#IF_EQUAL KEY_F1,0;  
#  DO mapupstop;
   
#};
#ACTION mapupstop {
#SET EACH_TICK.15,NULL;       
#};

#ACTION mapdown {
#SET EACH_TICK.15,mapdown;     
#ADD MAP_SCALE,-0.1;   
#IF_EQUAL KEY_F2,0;  
#  DO mapdownstop;

  
#};
#ACTION mapdownstop {
#SET EACH_TICK.15,NULL;       
#};


#////////////////////////
ACTION soundup {
SET EACH_TICK.15,soundup;
#PLAY_SOUND a1,1;
ADD MUSIC_VOL,0.1;  
IF_EQUAL KEY_F4,0;  
  DO soundupstop;
 
};





ACTION soundupstop {
SET EACH_TICK.15,NULL;       
};

ACTION sounddown {
SET EACH_TICK.15,sounddown;     
ADD MUSIC_VOL,-0.1;   
IF_EQUAL KEY_F3,0;  
  DO sounddownstop;

  
};
ACTION sounddownstop {
SET EACH_TICK.15,NULL;       
};

ACTION midiup {
SET EACH_TICK.15,midiup;
#PLAY_SOUND a1,1;
ADD SOUND_VOL,0.1;  
IF_EQUAL KEY_F8,0;  
  DO midiupstop;
 
};





ACTION midiupstop {
SET EACH_TICK.15,NULL;       
};

ACTION mididown {
SET EACH_TICK.15,mididown;     
ADD SOUND_VOL,-0.1;   
IF_EQUAL KEY_F7,0;  
  DO mididownstop;

  
};
ACTION mididownstop {
SET EACH_TICK.15,NULL;       
};



#ACTION sounddown {
#SET MAP_MODE,0.5;  
#};




//////////////////////////////////////////////////////////
#SKILL MOTION_BLUR       { TYPE GLOBAL;  VAL 0.0; }
#SKILL SOUND_VOL                 { TYPE GLOBAL;  VAL 1; }
#SKILL MUSIC_VOL                 { TYPE GLOBAL;  VAL 0.5; }
//////////////////////////////////////////////////////////
#SAVEDIR "C:\\MYGAMES";

#ACTION global_save {
#        SAVE_INFO       "test",0;
#}

#ACTION global_load {
#        LOAD_INFO       "test",0;
#}

///////////////////////////////////////////////////////////////////

#SKILL motion_blur_s { } // Schatten-Skill fuer MOTION_BLUR

#ACTION global_load_vols {               // Soll nur SOUND_VOL und MUSIC_VOL lesen
#        SET             motion_blur_s,MOTION_BLUR;      // alten Wert zwischenspeichern
 #       LOAD_INFO       "test",0;
 #       SET             MOTION_BLUR,motion_blur_s;      // alten Wert zurueckholen
#}


SOUND hey, <hey1.wav>;
SOUND lift, <hey1.wav>;        
SOUND gunshot, <shtgun9c.wav>;     
SOUND medhita, <medhit.wav>;       
SOUND medattack, <medattk.wav>;  
SOUND gunload,<gunload.wav>;

///////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////
																		 //
#Sounds, Musik & Startactions                                                                    //
																	 //
//////////////////////////////////////////////////////////
///////////////////////////////////////////////





////////////////////////////////////////////////////////////////////
#3    dummy                           <dummy.lbm>,0,0,4,4;
#BMAP  opinfo,                   <opinfo.lbm>;
#BMAP  ziel  <ziel.LBM>;




#BMAP  biofront   <biov128.LBM>;  
#BMAP  bio45   <biv45128.LBM>;    
#BMAP  bioside   <bios128.LBM>;  
#BMAP  bio45h   <bih45128.LBM>;  
#BMAP  bioh   <biohi128.LBM>;  

#BMAP  bioattack1   <biofn2ss.LBM>;  
#BMAP  bioattack2   <biofn3ss.LBM>;  
#BMAP  bioattack3   <biofn4ss.LBM>;  
#BMAP  bioattack4   <biofn5ss.LBM>;  
#BMAP  bioexp1   <bioexp1.pcx>;  
#BMAP  bioexp2   <bioexp2.pcx>;  
#BMAP  bioexp3   <bioexp3.pcx>;  
#BMAP  bioexp4   <bioexp4.pcx>;  
#BMAP  bioexp5   <bioexp5.pcx>;

BMAP  wand   <rostmet.pcx>;
BMAP  wandb   <wand1x.pcx>;
BMAP  nebela   <nebel.pcx>;
BMAP schlange <bodentot.pcx>; 
BMAP  signala   <signalx.pcx>;
#BMAP  mosaika   <mosaik.pcx>;

BMAP  nietea   <platte.pcx>;

BMAP  rostb   <metaros2.pcx>;
BMAP  rostgalerieb   <galerie.pcx>;
BMAP  rostwallb   <metlwall.pcx>; 

BMAP  wand2a   <wand1x.pcx>;    
BMAP  wand3a   <wand3.pcx>;
BMAP  graphiti1   <graphiti.lbm>;  
#BMAP land1   <land.LBM>;

#BMAP land2   <landb.pcx>;   
#BMAP land3   <landbc.LBM>;

BMAP land4   <landbc2.pcx>;

#BMAP  glaswandb   <sims.pcx>;         
#BMAP  glaswandka   <wnd3kptb.LBM>;  
BMAP  deckea  <decke1.lbm>;
#BMAP  bodenaa <boden1.lbm>;
BMAP  boden1a <boden2.lbm>;     
BMAP  boden2a <boden3.lbm>;    
BMAP  holza <holzweg1.lbm>;          

#BMAP  roada <road.lbm>;
BMAP  sicken <sicken.pcx>;
BMAP  armiert <armiert.pcx>;


BMAP  stonea <teer.pcx>;
#BMAP  neona <neon.LBM>;     
#BMAP  metlsidea <metlside.pcx>;
BMAP  felsbodena <felsbodn.pcx>;  


BMAP  metallnietena <metaniet.pcx>;
BMAP  vitrinea <vitrine.pcx>;  

#BMAP  waLLROCKa <wallrock.pcx>;     

#BMAP  stoneolda <stonold.lbm>;


BMAP  gerusta <gerust.lbm>;
#BMAP  parketta <parket1.LBM>;   

#BMAP  deckarta <deckart.LBM>;


#BMAP  simsa <sims.pcx>;

BMAP  fliessen1a <fliessn1.lbm>;

BMAP  tapete1a <tapete1.LBM>;

#BMAP  gtca <gtc.LBM>;      
BMAP  comwand1a <comwand1.LBM>;      
BMAP  comwand2a <comwand2.LBM>;  






#BMAP  fr1 <frnt0025.pcx>;    
#BMAP  fr2 <frnt0026.pcx>;
#BMAP  fr3 <frnt0027.pcx>;    
#BMAP  fr4 <frnt0028.pcx>;
#BMAP  fr5 <frnt0029.pcx>;    
#BMAP  fr6 <frnt0030.pcx>;
#BMAP  fr7 <frnt0031.pcx>;    
#BMAP  fr8 <frnt0032.pcx>;  








#BMAP  fredv1 <fredv.LBM>;    
#BMAP  fredv2 <fredv2.LBM>   ;
#BMAP  fred45v1 <fred45v1.LBM>  ;
#BMAP  fred45v2 <fred45v2.LBM> ;
#BMAP  fredsid1 <freds1.LBM>  ;
#BMAP  fredsid2 <freds2.LBM> ;
#BMAP  fred45h1 <fred45h1.LBM>  ;
#BMAP  fred45h2 <fred45h2.LBM> ;
#BMAP  fredh1 <fredh.LBM>;   
#BMAP  fredh2 <fredh2.LBM>;

#BMAP backdr <backdr.pcx>;
#BMAP butdn <butup.pcx>;
#BMAP butup <butdn.pcx>;


#BMAP  morf1 <morph1.LBM> ;
#BMAP  morf2 <morph2.LBM>  ;
#BMAP  morf3 <morph3.LBM> ;
#BMAP  morf4 <morph4.LBM>;   
#BMAP  morf5 <morph5.LBM>;          
#BMAP  morf6 <morph6.LBM>;       
#BMAP  morf7 <morph7.LBM>;            
#BMAP  morf9 <morph9.LBM>;            

BMAP  monswafv1 <monwfv1.LBM>;          
BMAP  monswafv2 <monwfv2.lbm>;       
BMAP  monswafsid1 <monsidw1.LBM>;            
BMAP  monswafsid2 <fredw2.pcx>;            

BMAP sandsteinb <sandst.pcx>;
BMAP sandfensterb <sandwin.pcx>; 
#BMAP flugzeugb <sandst.pcx> 

BMAP  monshot1 <monshot1.pcx>;            
#BMAP  monshot2 <monshot1.pcx>; 
#BMAP  monswafsid2 <monsidw2.LBM>;            

BMAP  brunn1a <brunn1.LBM>;                
#BMAP  brunn2a <brunn2.LBM>;          
#BMAP  laternea <laterne.LBM>;  
#BMAP  biglaternea <0hor2.pcx>;  
BMAP  zauna <zaun.LBM>;  
BMAP  gittera <gitter.LBM>;
BMAP  rautea <raute.pcx>;  

BMAP  freddie1 <monsd1.LBM>;                
#BMAP  freddie2 <monsd2.LBM>;   
BMAP  freddie3 <monsd3.LBM>;   
#BMAP  freddie4 <monsd4.LBM>;   
#BMAP  freddie5 <monsd5.LBM>;   
BMAP  freddie6 <monsd6.LBM>;   
BMAP  freddie7 <monsd8.LBM>;  


#BMAP  switch0 <switch0.LBM>;   
#BMAP  switch1 <switch1.LBM>;  

#BMAP  audiencea <tribne.LBM>;

#BMAP seilea <seilesm.LBM>;


BMAP  deadsec1a <deadsec1.LBM>;   
BMAP  deadsec2a <deadsec2.LBM>;    

#BMAP  litfassa <litfass1.LBM>;         

#BMAP  bahnseite <stravosi.LBM>;   

BMAP  schreibtischa <sreitis.LBM>;

#BMAP  blasterdiscoa <bluster.LBM>;            

BMAP  terrakottaa <terrak1.LBM>;

#BMAP  zeppelina <zepelin.LBM>;

BMAP  trasha <abfall.LBM>;

#BMAP  schildrecha <schilre.LBM>;
#BMAP  schubladea <schublad.LBM>;     

BMAP  stuhla <stuhl.LBM>;

#BMAP  drehstuhla <drehst.LBM>;

BMAP  chefdeada <drehdead.LBM>;
BMAP  cheftota <mochef.LBM>;    
BMAP  banka <bank.LBM>;     
#BMAP  parkett <parket1.LBM>;  
#BMAP  speakera <speaker.LBM>;

BMAP  grauquader <grauqad.pcx>;
BMAP  graumetl <graumetl.pcx>;
BMAP  rohr <rohr.pcx>;
BMAP  erde <erde.pcx>;
#BMAP  erdmetl <erdmetl.pcx>;

BMAP  tekterm <tekterm.pcx>;
BMAP  tekwall <tekwall.pcx>;


BMAP  ammoa <ammo.lbm>;       
BMAP  ammoblta <ammoblt.lbm>;       
BMAP hrpammoa <hrpammo.lbm>;       
BMAP schildammoa <schilmun.LBM>;   
#BMAP schilddantea <schidant.LBM>;     
#BMAP schildammoa <schilmun.LBM>;     

#BMAP schlange <m1.lbm>;   



BMAP kugela <kugel.pcx>;
BMAP kugeloff <kugeloff.pcx>;    
BMAP kugelblitz1 <kugelbl1.pcx>;
BMAP kugelblitz2 <kugelbl2.pcx>;    


#/////////////////////////////////////////////////////
#
#panel_a {
#        POS_X           0;
#        POS_Y           0;
       # PAN_MAP full_cockpit;
#       DIGITS  16,366,4,led,40,show_speed;
#        DIGITS  15,366,4,led,1,points;
#        HBAR            73,359,40,compass,-19.1,PLAYER_ANGLE;
     #   DIGITS  169,347,1,skaph_font,1,damage;
     #   DIGITS  219,359,3,led,1,health;
      #  DIGITS  277,366,3,led,1,energy;
#       VBAR            126,348,34,vbar,33.9,PLAYER_LIGHT;

      #  DIGITS  30,2,3,debug_font,160,fps;
#       DIGITS  80,2,4,debug_font,1,ACTIVE_NEXUS;
#       DIGITS  130,2,4,debug_font,1,ACTIVE_OBJEVENTS;
    #   DIGITS  180,2,2,debug_font,1,ERROR;
     #   DIGITS  230,2,4,debug_font,1,debug_1;
     #   DIGITS  280,2,4,debug_font,1,debug_2;
#}


#TEXTURE  schlangep {
#        SIDES 1;
#        SCALE_XY        100,100;
#          BMAPS           schlange;
       
#};

TEXTURE  schlanget {
	SIDES 1;
	SCALE_XY        30,30;
	  BMAPS           schlange;
	 AMBIENT 0.5;
};
THING schlangething {

 #WAY denkmal; 
 
 TEXTURE schlanget ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 #IF_NEAR, ammopickup1 ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS BERKELY;


};




#SKILL BILD { default 1;};
SKILL alienh { };




//hauptpanel/////////////////////////////////////////////////


INCLUDE <mainpans.wdl>;

################






PANELS maskeb,NULL,NULL,NULL;








##### artwork fÅr levelfertig-ende

#BMAP  fertig1   <fertig.pcx>;

#PANEL exit1 {
#FLAGS REFRESH;
#PAN_MAP fertig1;
#POS_X 162;
#POS_Y 6;
#} ;


ACTION levelexit1 {
#SET PANELS.2,exit1;


PLAY_SOUND flicsound, 0.7;



#PLAY_FLICFILE <angst02.fli>;    #spielen von festplatte

#PLAY_FLIC  start_flic;           #spielen aus speicher

#SET MOVE_MODE,0;




#SET PANELS.1,NULL;
#SET PANELS.2,NULL; 
#SET PANELS.1,maskeb; 

#WAIT 60;
#SET PANELS.1,maskeb;
#BRANCH main_menu;

DO panell;
};

ACTION panell {

#BEEP;
#SET EACH_TICK.15,panell;

SET PANELS.1,NULL;
SET PANELS.2,NULL;
SET PANELS.3,NULL;
#SET PANELS.2,exit1;
#WAIT 40;


#SET PANELS.2,exit1;
SET EACH_TICK.6,NULL;      #if_ near fur selevelexit wieder ausschalten

BRANCH main_menu;

#EXIT;
#SET EACH_TICK.15,NULL;

};





ACTION option1 {
PLAY_SOUND intro,5;
};

ACTION option2 {
PLAY_SOUND intro,5;

};



#SKILL MOUSE_MODE   {DEFAULT 2;   MIN 0; MAX 2;};
#SKILL MOUSE_X   {DEFAULT 0;   MIN 0; MAX 640;};
#SKILL MOUSE_Y   {DEFAULT 0;   MIN 0; MAX 640;};
SKILL mapda   {DEFAULT 0;   MIN 0; MAX 1;};



ACTION optionsda {
IF_EQUAL mapda,1;
Do optionsweg;
#SET MOUSE_MODE 1;
SET MOVE_MODE,0;   
SET PANELS.2,menu;
SET mapda,1;
};


ACTION optionsweg{
SET MOVE_MODE,1;
SET PANELS.2,NULL;
#SET MOUSE_MODE 0;
SET mapda,0;
};



PANELS maskeb,null;

// Waffenoverlays;

INCLUDE <gunssvga.wdl>;

#########################



###diverse overlays############################

#OVLY  sarga, <sargb.lbm>;
#OVERLAY blood4x { POS_X 200 ; POS_Y 142; OVLYS blood4; }    
#OVERLAY sarg { POS_X 70 ; POS_Y 0; OVLYS sarga; }                

OVLY  nochmala, <sarg1avs.pcx>;
#OVERLAY blood4x { POS_X 200 ; POS_Y 142; OVLYS blood4; }    
OVERLAY nochmalxx { POS_X 120 ; POS_Y 100; OVLYS nochmala; }                


#OVLY  fortsetzunga, <forts.lbm>;
#OVERLAY blood4x { POS_X 200 ; POS_Y 142; OVLYS blood4; }    
#OVERLAY fortsetzung { POS_X 10 ; POS_Y 100; OVLYS fortsetzunga; }                

#OVLY  titela, <dance.lbm>;
#OVERLAY blood4x { POS_X 200 ; POS_Y 142; OVLYS titel; }    
#OVERLAY titelx { POS_X 0 ; POS_Y 1; OVLYS titela; }                


     


LAYERS  NULL,gun1x,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL; #gun1x einfugen     
# 7= fortsetzun folgt
# 14= text
# 8= titel
#13=karte
#//////////////////////////////////////////////////////////

# diese Aktion wird von  set walk und set walk wird von set smallscreen angesteuert
ACTION titel {
#SET LAYERS.8,titel;
#SET LAYERS.8,Null;
DO playcd;
};

};

SOUND gunswitch, <gunswtch.wav>;    

ACTION setgun{
PLAY_SOUND gunswitch,0.8;  
SET welchegun,1;
SET  LAYERS.5,NULL; 
SET  LAYERS.4,NULL;  
SET  LAYERS.2,gun1x;                       # layers1=blood,layers2=  guns    
SET LAYERS.6,NULL;    
#////////////////////////////////////////////layers3=sarg,playerhit

};


ACTION setmp{
PLAY_SOUND gunswitch,0.8;
SET welchegun,2;     
SET  LAYERS.2,NULL;   
SET  LAYERS.5,NULL;   
SET LAYERS.4,mp1 ;                       #  ,layers1=blood,layers2=  gun    
SET LAYERS.6,NULL;    
#////////////////////////////////////////////layers3=sarg,playerhit,Layer4=mp
#/////////////////////////////////////////Layer5=harpune 
};


ACTION setharpune{
PLAY_SOUND gunswitch,0.8;  
SET welchegun,3; 
SET LAYERS.2,NULL;     
SET LAYERS.4,NULL;                       #  ,layers1=blood,layers2=  gun    
SET LAYERS.5,harpune1;  
SET LAYERS.6,NULL;    
#////////////////////////////////////////////layers3=sarg,playerhit,Layer4=mp
#/////////////////////////////////////////Layer5=harpune


};

ACTION set88{
PLAY_SOUND gunswitch,0.8;  
SET welchegun,4; 
SET LAYERS.2,NULL;     
SET LAYERS.4,NULL;                       #  ,layers1=blood,layers2=  gun    
SET LAYERS.5,NULL;  
SET LAYERS.6,88outx;    
#////////////////////////////////////////////layers3=sarg,playerhit,Layer4=mp
#/////////////////////////////////////////Layer5=harpune


};
ACTION set882{
PLAY_SOUND gunswitch,0.8;  
SET welchegun,5; 
SET LAYERS.2,NULL;     
SET LAYERS.4,NULL;                       #  ,layers1=blood,layers2=  gun    
SET LAYERS.5,NULL;  
SET LAYERS.6,NULL;
SET LAYERS.6,882outx;   
#////////////////////////////////////////////layers3=sarg,playerhit,Layer4=mp
#/////////////////////////////////////////Layer5=harpune


};

ACTION setbot{
PLAY_SOUND gunswitch,0.8;  
SET welchegun,6; 
SET LAYERS.2,NULL;     
SET LAYERS.4,NULL;                       #  ,layers1=blood,layers2=  gun    
SET LAYERS.5,NULL;  
SET LAYERS.6,NULL;
SET LAYERS.6,killbotss;   
#////////////////////////////////////////////layers3=sarg,playerhit,Layer4=mp
#/////////////////////////////////////////Layer5=harpune


};


ACTION setfahne{
PLAY_SOUND gunswitch,0.8;  
SET welchegun,7; 
SET LAYERS.2,NULL;     
SET LAYERS.4,NULL;                       #  ,layers1=blood,layers2=  gun    
SET LAYERS.5,NULL;  
SET LAYERS.6,NULL;
SET LAYERS.6,fahne1;   
#////////////////////////////////////////////layers3=sarg,playerhit,Layer4=mp
#/////////////////////////////////////////Layer5=harpune


};

ACTION setallweapons {
SET IF_7,setfahne;        
SET IF_6,setbot;
SET IF_5,set882;
SET IF_4,set88;
SET IF_3,setharpune;

};




SKILL MAPMAXX   {DEFAULT 800;   MIN 10; MAX 1000;};     
SKILL MAPMAXY   {DEFAULT 800;   MIN 10; MAX 1000;};    
SKILL MAPMINX   {DEFAULT 800;   MIN 10; MAX 1000;};     
SKILL MAPMINY   {DEFAULT 800;   MIN 10; MAX 1000;};
SKILL MAP_MODE   {DEFAULT 0.0;   MIN 0; MAX 1;};    
#SKILL MAP_SCALE   {DEFAULT 5;   MIN 0.1; MAX 10 ;};     

SKILL MAP_EDGE_X1   {DEFAULT 55;   };
SKILL MAP_EDGE_X2   {DEFAULT 550;   };
SKILL MAP_EDGE_Y1   {DEFAULT 26;   };
SKILL MAP_EDGE_Y2   {DEFAULT 400;  };



SKILL MAP_MODE   {DEFAULT 0.0;   MIN 0; MAX 1;};    





SKILL MAP_LAYER { VAL 1; }

SKILL COLOR_PLAYER { VAL 236; }
SKILL COLOR_ACTORS { VAL 4; }
SKILL COLOR_THINGS { VAL 16; }
SKILL COLOR_WALLS { VAL 253; }
SKILL COLOR_BORDER { VAL 253; }

SKILL MAP_SCALE       { VAL 3; MIN 0.9; MAX 30; }     // Bereich begrenzen



ACTION maponoff{
IF_EQUAL mapda,1;
 DO  mapweg;
IF_EQUAL mapda,0;
  DO map_show;


};

ACTION mapweg{
 SET EACH_TICK.14,NULL;
 SET MAP_MODE,0;
 SET mapda,0;

};


ACTION map_show {
       SET MAPDA,1;
       SET EACH_TICK.14,map_show;
	SET MAP_LAYER,1;
      # PLAY_SOUND intro,0.5;
       # RULE            fps = 0.8*fps + 0.2*TIME_FAC;   // s.o.
#        SET             MAP_MODE,0;
 #       IF_EQUAL        KEY_TAB,0;              // TAB nicht gedrueckt?
  #             END;

	SET             MAP_MODE,1;   // Automapping
	IF_EQUAL        KEY_SZ,1;               // Massstab in 5%-Schritten veraendern
		RULE    MAP_SCALE = MAP_SCALE*0.95;
	IF_EQUAL        KEY_MINUS,1;
		RULE    MAP_SCALE = MAP_SCALE*0.95;
	IF_EQUAL        KEY_APO,1;              // = amerikanische Plustaste
		RULE    MAP_SCALE = MAP_SCALE*1.05;
	IF_EQUAL        KEY_PLUS,1;
		RULE    MAP_SCALE = MAP_SCALE*1.05;
     # pan_nomap:
      #SET EACH_TICK.14,NULL;
};












TEXTURE  wand2b {
	SIDES 1;
	SCALE_XY        50,50;
	  BMAPS           wand2a;
       
};

TEXTURE  rostgaleriet {
	SIDES 1;
	SCALE_XY        30,30;
	  BMAPS           rostgalerieb;
       
};




TEXTURE  sandsteina {
	SIDES 1;
	SCALE_XY        50,50;
	  BMAPS           sandsteinb;
       
};
TEXTURE  vitrinet {
	SIDES 1;
	SCALE_XY        40,40;
	  BMAPS           vitrinea;
       
};

TEXTURE  vitrine2t {
	SIDES 1;
	SCALE_XY        20,20;
	  BMAPS           vitrinea;
       
};

TEXTURE  armiertt {
	SIDES 1;
	SCALE_XY        30,30;
	  BMAPS           armiert;
	#  AMBIENT -1;   
       
};
TEXTURE  sickent {
	SIDES 1;
	SCALE_XY        30,30;
	  BMAPS           sicken;
	#  AMBIENT -1;   
       
};

TEXTURE  kachelbodenb {
	SIDES 1;
	SCALE_XY        20,20;
	  BMAPS           boden2a;
       
};
TEXTURE  metallboden {
	SIDES 1;
	SCALE_XY        20,20;
	  BMAPS           boden1a;
	#  AMBIENT -1;   
       
};

TEXTURE  rostwand {
	SIDES 1;
	SCALE_XY        20,20;
	  BMAPS           rostwallb;
	#  AMBIENT -1;   
       
};


TEXTURE  mosaikt {
	SIDES 1;
	SCALE_XY        30,30;
	  BMAPS          gerusta ;
	#  AMBIENT -1;   
       
};

#TEXTURE  deckartb {
#        SIDES 1;
#        SCALE_XY        10,10;
#          BMAPS           metallboden;
#       #   AMBIENT -1;   
       
#};

TEXTURE  nieteb {
	SIDES 1;
	SCALE_XY        40,40;
	  BMAPS           nietea;
       #   AMBIENT -1;   
       
};

TEXTURE  rautet {
	SIDES 1;
	SCALE_XY        30,30;
	  BMAPS           rautea;
       #   AMBIENT -1;   
       
};


TEXTURE  felsbodent {
	SIDES 1;
	SCALE_XY        30,30;
	  BMAPS           felsbodena;
       #   AMBIENT -1;   
       
};

TEXTURE  snakert {
	SIDES 1;
	SCALE_XY        30,30;
	  BMAPS           snakeb;
       #   AMBIENT -1;   
       
};

TEXTURE  metallnietent {
	SIDES 1;
	SCALE_XY        40,40;
	  BMAPS           metallnietena;
       #   AMBIENT -1;   
       
};
TEXTURE  signalb {
	SIDES 1;
	SCALE_XY        50,50;
	  BMAPS           signala;
       #   AMBIENT -1;   
       
};

######level2stuff
TEXTURE  grauquadert {
	SIDES 1;
	SCALE_XY        20,20;
	  BMAPS           grauquader;
       
};
TEXTURE  tektermt {
	SIDES 1;
	SCALE_XY        20,20;
	  BMAPS           tekterm;
       
};
TEXTURE  tekwallt {
	SIDES 1;
	SCALE_XY        20,20;
	  BMAPS           tekwall;
       
};




TEXTURE  erdet {
	SIDES 1;
	SCALE_XY        10,10;
	  BMAPS           erde;
       
};
TEXTURE  rohrt {
	SIDES 1;
	SCALE_XY        20,20;
	  BMAPS           rohr;
       
};

TEXTURE  erdmetlt {
	SIDES 1;
	SCALE_XY        20,20;
	  BMAPS           rohr;
       
};


TEXTURE  graumetlt {
	SIDES 1;
	SCALE_XY        20,20;
	  BMAPS           graumetl;
       
};

################

TEXTURE  nietenplattent {
	SIDES 1;
	SCALE_XY        30,30;
	  BMAPS           nietenplattena;
       #   AMBIENT -1;   
       
};




TEXTURE  nebelt {
	SIDES 1;
	SCALE_XY       2,20;
	  BMAPS           nebela;
	  FLAGS GHOST;
	  #FLAGS IMMATERIAL;
};



#TEXTURE  wallrockb {

#        SIDES 1;
#        SCALE_XY        60,60;
#          BMAPS           wallrocka;
       #   AMBIENT -1;   
       
#};


#TEXTURE  metlsideb {
#        SIDES 1;
#        SCALE_XY        20,20;
#          BMAPS           metlsidea;
#       #   AMBIENT -1;   
       
#};

#TEXTURE  speakerb {
#        SIDES 1;
#        SCALE_XY        10,10;
#          BMAPS           speakera;
#       #   AMBIENT -1;   
       
#};
TEXTURE  graphitib {
	SIDES 1;
	SCALE_XY        30,30;
	  BMAPS           gerusta;
       #   AMBIENT -1;   
       
};
TEXTURE  rosttex {
	SIDES 1;
	SCALE_XY       50,50;
	  BMAPS           rostb;
       #   AMBIENT -1;   
       
};

#TEXTURE  switch1 {
      #  SIDES 2;
  #      SCALE_XY        10,10;
 #         BMAPS           switch1;
	#  AMBIENT -1;   
       
#};
#TEXTURE  switch0 {
      #  SIDES 2;
 #       SCALE_XY        10,10;
 #         BMAPS           switch0;
	#  AMBIENT -1;   
       
#};

#TEXTURE  neonb {
#        SIDES 1;
	#SCALE_XY        10,10;
#          BMAPS           neona;
	   
       
#};
#TEXTURE  schubladeb {
#        SIDES 1;
#        SCALE_XY        50,50;
#          BMAPS           schubladea;
	   
       
#};



TEXTURE  zaunb {
       
	SIDES 1;
	SCALE_XY        25,25;
	  BMAPS           zauna;
	 
	
       
};



TEXTURE  audienceb {
	SIDES 1;
	#SCALE_XY        10,10;
	  BMAPS           boden2a;
     # FLAGS SKY;   
	
       
};
#TEXTURE  seileb {
#        SIDES 1;
	#SCALE_XY        10,10;
#          BMAPS           seilea;
	 
	
       
#};

TEXTURE  gitterb {
	SIDES 1;
	SCALE_XY        10,10;
	  BMAPS           gittera;
	   
	  
       
};


#TEXTURE  glas {
#        SIDES 1;
   
	
#        BMAPS          glaswandb;
 
#};
#TEXTURE  glaswandkb {
#        SIDES 1;
   
	
#        BMAPS          glaswandka;
       
       
#};
TEXTURE  gerustb {
	SIDES 1;
   
	
	BMAPS          gerusta;
       
       
};
TEXTURE  sandfenstera {
	SIDES 1;
   
	
	BMAPS          sandfensterb;
       
       
};


TEXTURE  wand3b {
	SIDES 1;
	SCALE_XY        50,50;
	BMAPS           wand3a;
};

TEXTURE deckeb {
	SIDES 1;
	#SCALE_XY        10,10;
	BMAPS          deckea;

};
TEXTURE deckebx {
	SIDES 1;
	#SCALE_XY        10,10;
	BMAPS          deckea;

};


TEXTURE brickdunkel {
	SIDES 1;
	#SCALE_XY        10,10;
	BMAPS          wandb;

};

	    
#SOUND noise, <noise.wav>;   
TEXTURE roadb {
	SIDES 1;
	SCALE_XY        10,10;
	BMAPS          stonea;

};


			


#TEXTURE wallunsichtbar {
#        SIDES 1;
	#SCALE_XY        10,10;
#        BMAPS          glaswandka;
	#FLAGS         SKY;
       #SOUND noise;
       #SVOL  0.3;
	#FLAGS SLOOP;
#};
TEXTURE deckeunsichtbar {
	SIDES 1;
	#SCALE_XY        10,10;
	BMAPS          boden2a;
       # FLAGS         SKY;
       #SOUND noise;
       #SVOL  0.3;
	#FLAGS SLOOP;
};
TEXTURE deckeunsichtbaralt {
	SIDES 1;
	#SCALE_XY        10,10;
	BMAPS          land4;
	FLAGS         SKY;
       #SOUND noise;
       #SVOL  0.3;
	#FLAGS SLOOP;
};

TEXTURE bodenbx {
	SIDES 1;
	#SCALE_XY        10,10;
	BMAPS         boden2a ;
};
TEXTURE holzb {
	SIDES 1;
	SCALE_XY        20,20;
	BMAPS         holza ;
};
TEXTURE tapete1b {
	SIDES 1;
	#SCALE_XY        10,10;
	BMAPS         tapete1a ;
};

TEXTURE stoneb {
	SIDES 1;
	SCALE_XY        20,20;
	BMAPS         stonea ;
};

TEXTURE bodenglas {
	SIDES 1;
	#SCALE_XY        10,10;
	BMAPS          boden2a;
};

TEXTURE landb {
	SIDES 1;
#        SCALE_XY        1000,1000;
	
	BMAPS          LAND4;#land2;#,land4;
	FLAGS          SKY;
       
};
#TEXTURE stoneoldb {
#        SIDES 1;
##        SCALE_XY        1000,1000;
	
#        BMAPS          stoneolda;
##        FLAGS          SKY;
       
#};

#TEXTURE  GTCb {
#        SIDES 1;
#        SCALE_XY        20,20;
#          BMAPS           gtca;
       
#};
       



TEXTURE  fliessen1b {
	SIDES 1;
	SCALE_XY        30,30;
	  BMAPS           fliessen1a;
};
       
TEXTURE  terrakottab {
	SIDES 1;
	SCALE_XY        30,30;
	  BMAPS           terrakottaa;
};
       


WALL brick {
      TEXTURE        brickdunkel;
};
#WALL schublade {
#      TEXTURE        schubladeb;
#};

WALL terrakotta {
      TEXTURE        terrakottab;
};

WALL Fliessen {
      TEXTURE        fliessen1b;
};


WALL audience {
      TEXTURE        audienceb;
      

};


WALL felsboden {
      TEXTURE        felsbodent;
      

};
WALL metallnieten {
      TEXTURE        metallnietent;
      

};
WALL niete {
      TEXTURE        nieteb;
      

};


WALL vitrine {
      TEXTURE        vitrinet;
      FLAGS TRANSPARENT;
      FLAGS FENCE;
};
WALL vitrinesolid {
      TEXTURE        vitrinet;
      #FLAGS TRANSPARENT;
      #FLAGS FENCE;
};
WALL vitrinesolidbreit {
      TEXTURE        vitrine2t;
      #FLAGS TRANSPARENT;
      #FLAGS FENCE;
};

WALL signal {
      TEXTURE        signalb;
      #FLAGS TRANSPARENT;
      #FLAGS FENCE;
};
WALL mosaik {
      TEXTURE        mosaikt;
      #FLAGS TRANSPARENT;
      #FLAGS FENCE;
};
WALL sickenmetlw {
      TEXTURE        sickent;
      

};
WALL armiertw {
      TEXTURE        armiertt;
      

};



WALL metlside{
      
      TEXTURE        rosttex;  

};


WALL wallrock {
      
      TEXTURE        graphitib;  

};



WALL sandsteinfenster {
      
      TEXTURE        sandfenstera;  

};


WALL rostwallw {
      
      TEXTURE        rostwand;  

};
WALL nebel {
      
      TEXTURE        nebelt;
      OFFSET_X,1;
      FLAGS TRANSPARENT;
      FLAGS FENCE;
      FLAGS IMMATERIAL;
      FLAGS PASSABLE;

};


WALL flugzeug {
      
      TEXTURE rosttex ;  

};


WALL graphiti {
      
      TEXTURE        graphitib;  

};


WALL snakerw {
      
      TEXTURE        snakert;  

};

WALL rost {
      
      TEXTURE        rosttex;  

};




#WALL speaker {
     
#      TEXTURE        speakerb;  

#};



WALL sandstein {
     
      TEXTURE        sandsteina;  

};
WALL galerie {
     
      TEXTURE        rostgaleriet;  

};

WALL nietenplatten {
     
      TEXTURE        nietenplattent;  

};





#WALL seile {
#      TEXTURE        seileb;
#      FLAGS TRANSPARENT;
#};



WALL  sickenw {
#        SIDES 1;
#        SCALE_XY        30,30;
	 TEXTURE           nietenplattent;
#       #   AMBIENT -1;   
       
};


#SOUND demo, <demo.wav>;  
#SOUND demop1, <demop1.wav>; 
#SOUND demop2, <demop2.wav>;
#SOUND demop3, <demop3.wav>;    


#WALL M1 {
 #     TEXTURE        switch1;
#};
#WALL wallswitchM0 {
 #     TEXTURE        switch0;
  #    DIST 5;
   #   IF_NEAR switchMactivate;

#};
#ACTION switchMactivate {
#SET EACH_TICK.13,switchMactivate;
#IF_EQUAL        KEY_SPACE,1;   
# DO setswitchM;


#};

#ACTION setswitchM{

#PLAY_SOUND demo,0.8;
 
	   
#};






#level2stuff//////////////////////
WALL grauquaderw {
      
      TEXTURE        grauquadert;  

};

WALL tektermw {
      
      TEXTURE        tektermt; 

};
WALL tekwallw {
      
      TEXTURE        tekwallt; 

};



WALL graumetlw {
      
      TEXTURE        graumetlt;  

};
WALL rohrw {
      
      TEXTURE        rohrt;  

};

WALL erdmetlw {
      
      TEXTURE        erdmetlt;  

};

WALL erdew {
      
      TEXTURE        erdet;  

};
###########################

#WALL wallswitchA1 {
 #     TEXTURE        switch1;
#};
#WALL wallswitchA0 {
 #     TEXTURE        switch0;
  #    DIST 5; 


#};
#ACTION switch1activate {
#SET EACH_TICK.13,switch1activate ;
#IF_EQUAL        KEY_SPACE,1;   
# DO setswitch1;


#};

#ACTION setswitch1{

#PLAY_SOUND demop1,0.8;       

#  SET losung1,1;  
#};
#/////////////////////////////////////////'////////                    



#WALL wallswitchB1 {
#      TEXTURE        switch1;
#};
#WALL wallswitchB0 {
#      TEXTURE        switch0;
#      DIST 5; 

  
#};

#ACTION switch2activate {
#SET EACH_TICK.13,switch2activate ;
#IF_EQUAL        KEY_SPACE,1;   
# DO setswitch2;

#};
#ACTION setswitch2{

#PLAY_SOUND demop2,0.7;       

	   
#};

#/////////////////////////////////////
#WALL wallswitchC1 {
#      TEXTURE        switch1;
#};
#WALL wallswitchC0 {
#      TEXTURE        switch0;
#      DIST 5; 


#};
#ACTION switch3activate {
#SET EACH_TICK.13,switch3activate ;
#IF_EQUAL        KEY_SPACE,1;   
# DO setswitch3;


#};
#ACTION setswitch3{

#PLAY_SOUND demop3,0.8;       

       
#};
#////////////////////////////////////    


#WALL wallswitchD1 {
#      TEXTURE        switch1;
#};
#WALL wallswitchD0 {
#      TEXTURE        switch0;
#      DIST 5; 


#};
#ACTION switch4activate {
#SET EACH_TICK.13,switch4activate ; 
#IF_EQUAL        KEY_SPACE,1;   
# DO setswitch4;


#};
#ACTION setswitch4{

#PLAY_SOUND demop3,0.8;       

	   
#};

#/////////////////////////////////////
#WALL wallswitchE1 {
 #     TEXTURE        switch1;
#};
#WALL wallswitchE0 {
 #     TEXTURE        switch0;
  #    DIST 5; 


#};
#ACTION switch5activate {
#SET EACH_TICK.13,switch5activate ; 
#IF_EQUAL        KEY_SPACE,1;   
# DO setswitch5;


#};
#ACTION setswitch5{

#PLAY_SOUND demop2,0.7;       

#SET losung2,1;  
#};




#///////////////////////////////

#WALL wallswitchF1 {
 #     TEXTURE        switch1;
#};
#WALL wallswitchF0 {

 #     TEXTURE        switch0;
 #     DIST 5; 


#};
#ACTION switch6activate {
#SET EACH_TICK.13,switch6activate ;  
#IF_EQUAL        KEY_SPACE,1;   
# DO setswitch6;


};
#ACTION setswitch6{

#PLAY_SOUND demop3,0.8;       

	   
#};



#WALL wallswitchG1 {
 #     TEXTURE        switch1;
#};
#WALL wallswitchG0 {
#      TEXTURE        switch0;
      
#      DIST 5; 


#};
#ACTION switch7activate {
#SET EACH_TICK.13,switch7activate ;  
#IF_EQUAL        KEY_SPACE,1;   
# DO setswitch7;


#};
#ACTION setswitch7{

#PLAY_SOUND demop1,0.8;       
#};
#///////////////////////////////////////
#WALL wallswitchH1 {
 #     TEXTURE        switch1;
#};
#WALL wallswitchH0 {
 #     TEXTURE        switch0;
  #    DIST 5; 
#

#};
#ACTION switch8activate {
#SET EACH_TICK.13,switch8activate; 
#IF_EQUAL        KEY_SPACE,1;   
# DO setswitch8;


#};
#ACTION setswitch8{

#PLAY_SOUND demop2,0.7;       

	   
#};
#WALL wallswitchI1 {
 #     TEXTURE        switch1;
#};
#WALL wallswitchI0 {

 #     TEXTURE        switch0;
  #    DIST 5; 
#};
#ACTION switch9activate {
#SET EACH_TICK.13,switch9activate ;      
#IF_EQUAL        KEY_SPACE,1;   
# DO setswitch9;


#};
#ACTION setswitch9{

#PLAY_SOUND demop3,0.8;       


#SET losung3,1;  
#};


#/////////////////////////////////////////'////////           
#/////////////////////////////////////////'////////                    

#WALL wallswitchT1 {
 #     TEXTURE        switch1;
#};
#WALL wallswitchT0 {
#      TEXTURE        switch0;
#      DIST 5; 


#};
#ACTION switchTactivate {
#SET EACH_TICK.13,switchTactivate ; 

#IF_EQUAL        KEY_SPACE,1;   
 #DO setswitchT;


#};

#ACTION setswitchT{

#PLAY_SOUND demop1,0.8;       

	       
#IF_EQUAL losung1,1;           
#DO testlosung2;

#};
#ACTION testlosung2{
#IF_EQUAL losung2,1;     

#DO testlosung3;   
#};
#ACTION testlosung3{
#IF_EQUAL losung3,1;     

#DO gewinn;
#};


#ACTION gewinn{
#SET EACH_TICK.13,NULL ; 

#DO lift_down3;
#};


WALL metall {
      TEXTURE        metallboden;


};
WALL tapete1 {
      TEXTURE        tapete1b;


};

WALL holz {
      TEXTURE        holzb;
};

WALL glaswandx {
      TEXTURE        deckeb;
};

#WALL stoneold {
#      TEXTURE        stoneoldb;
#};
#WALL unsichtbar {
#      TEXTURE        wallunsichtbar;
#       FLAGS          TRANSPARENT;      
#};

#WALL glaswand {
#      TEXTURE        glas;
#};
#WALL glaswandk {
#      TEXTURE        glaswandkb;
#      FLAGS          TRANSPARENT;
#     FLAGS          PASSABLE; 
#};

WALL raute {
      TEXTURE        rautet;
     # FLAGS          TRANSPARENT;
#     FLAGS          PASSABLE; 
};

WALL gitter {
      TEXTURE        gitterb;
      FLAGS          TRANSPARENT;
#     FLAGS          PASSABLE; 
};
WALL gittersolid {
      TEXTURE        gitterb;
    # FLAGS          TRANSPARENT;
#     FLAGS          PASSABLE; 
};

WALL zaun {
      TEXTURE        zaunb;
       OFFSET_X,-5;
      FLAGS          TRANSPARENT;
     FLAGS            FENCE; 
};
#WALL gtc {
#      TEXTURE        gtcb;
#      FLAGS          TRANSPARENT;
#     FLAGS          PASSABLE; 
#};

WALL teer {
      TEXTURE        roadb;
      

};



WALL land {
      TEXTURE        landb;
OFFSET_Y  50; 
};
WALL gerust{
      TEXTURE        gerustb;
 
};






#//////////////////////////////////////////////




SOUND comwands, <comwand.wav>;
TEXTURE  comwandb {
	#SIDES 8;
	CYCLES  2;       
      #  SCALE_XY  10 ,10     ;
	BMAPS           comwand1a,comwand2a;
	DELAY           5,10;       
       # SCYCLES 1,1;
      
	SOUND  comwands;
	SDIST  60;
	SVOL 0.4 ;
      # FLAGS SVIS;
       FLAGS SLOOP;
       # FLAGS           ONESHOT;    
};
WALL comwand{
      TEXTURE        comwandb;
  #    FLAGS TRANSPARENT;
  #IF_NEAR,rÑtselsound;
};


 
ACTION ratselsound  {
SET EACH_TICK.11, ratselsound;
#PLAY_SOUND ratsel,0.7;
SET EACH_TICK.11,NULL;
};

#REGION  eingangcomputer {
# FLOOR_TEX  neonb;
# FLOOR_HGT  -4;
# CEIL_TEX   neonb;
# CEIL_HGT   500;
# #CLIP_DIST      500;       
# IF_ENTER, ratselsound;
# IF_LEAVE,rÑtselweg;
 
 
 
#};


#ACTION rÑtselweg  {
#SET eingangcomputer.IF_ENTER,NULL;
#};



#TEXTURE  bahnseite {
 #       SIDES 1;
  #      #SCALE_XY        10,10;
   #       BMAPS           bahnseite;
	 
	
       
#};
#WALL bahnseite{
 #     TEXTURE        bahnseite;
  #    FLAGS TRANSPARENT;
#};
#/////////////////////////////////////////////




REGION  boden {
 FLOOR_TEX  felsbodent;
 FLOOR_HGT 1;
 CEIL_TEX   deckeunsichtbar;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   1000;
 CLIP_DIST      5000;       
#AMBIENT 0.5;
};
REGION  bodenfestung {
 FLOOR_TEX  felsbodent;
 FLOOR_HGT 1;
 CEIL_TEX   deckeunsichtbar;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   1000;
 CLIP_DIST      5000;       
#AMBIENT 0.5;
}; 

REGION  bodena {
 FLOOR_TEX  stoneb;
 FLOOR_HGT 1;
 CEIL_TEX   deckeunsichtbar;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   1000;
 CLIP_DIST      2000;       
AMBIENT 0.5;
}; 
REGION  bodenb {
 FLOOR_TEX  stoneb;
 FLOOR_HGT 1;
 CEIL_TEX   deckeunsichtbar;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   1000;
 CLIP_DIST      2000;       
AMBIENT 0.5;
}; 
REGION  bodenc {
 FLOOR_TEX  stoneb;
 FLOOR_HGT 1;
 CEIL_TEX   deckeunsichtbar;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   1000;
 CLIP_DIST      5000;       
#AMBIENT 0.5;
};


INCLUDE <imwasser.wdl>;

########### level2 ##########




REGION  gittereinstock {
 FLOOR_TEX  gitterb;
 FLOOR_HGT 8;
 CEIL_TEX   gitterb;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   500;
 CLIP_DIST      1000;       
#AMBIENT 0.5;
}; 

REGION  gitterzweistock {
 FLOOR_TEX  gitterb;
 FLOOR_HGT 16;
 CEIL_TEX   gitterb;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   500;
 CLIP_DIST      500;       
#AMBIENT 0.5;
 
}; 
REGION  gitterdreistock {
 FLOOR_TEX  gitterb;
 FLOOR_HGT 24;
 CEIL_TEX   gitterb;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   1000;
 CLIP_DIST      5000;       
#AMBIENT 0.5;
 
}; 
REGION  gitterfunfstock {
 FLOOR_TEX  bodenbx;
 FLOOR_HGT 40;
 CEIL_TEX   landb;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   1000;
 CLIP_DIST      5000;       
#AMBIENT 0.5;
 
}; 

REGION  dachkanterampelow {
 FLOOR_TEX  roadb; #war kachelbodenb
 FLOOR_HGT 1 ;
 CEIL_TEX   kachelbodenb;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT  80 ;
  CLIP_DIST      3000;       
};
REGION  dachkantebunker {
 FLOOR_TEX  bodenbx;
 FLOOR_HGT 2;
 CEIL_TEX   bodenbx;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT  40 ;
  CLIP_DIST      10000;       
};
REGION  dachkanterampelow2 {
 FLOOR_TEX  holzb;
 FLOOR_HGT -30;
 CEIL_TEX   landb;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT  60 ;
  CLIP_DIST      10000;       
};

SOUND lifte ,<lift.wav>;

##lift fuer level2 zum exit, geht nur aufwarts
REGION  liftgraben {
 FLOOR_TEX  gerustb;
 FLOOR_HGT  -16;
 CEIL_TEX   gerustb;
 CEIL_HGT   55;
 CLIP_DIST      5000;       
 IF_ENTER lift_up;
};

# SOUND a5, <a5.wav>;

ACTION lift_up {
PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_up;  
ADD        liftgraben.FLOOR_HGT,0.5;   
IF_ABOVE   liftgraben.FLOOR_HGT,25; 
DO ende;
};

ACTION ende{
SET        EACH_TICK.6, NULL;
#PLAY_SOUND  a5,1;

#DO ende2;    
};
###########



####
#ACTION ende2{
#SET EACH_TICK.15,ende2;
#SET     LAYERS.7,fortsetzung;
#SET EACH_TICK.15,NULL;  
#SET MOVE_MODE,-1; 
};

# Lift fÅr level2innenpodest, geht nur abwÑrts
REGION  liftglashs {
 FLOOR_TEX  gerustb;
 FLOOR_HGT  26;
 CEIL_TEX   gerustb;
 CEIL_HGT   500;
 CLIP_DIST      1000;       
 IF_LEAVE lift_up2;
 IF_ENTER lift_down2;   
};



ACTION lift_up2 {
PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_up2;  
PLAY_SOUND lifte,0.1;
ADD        liftglashs.FLOOR_HGT,1;   
IF_ABOVE   liftglashs.FLOOR_HGT,26; 
SET        EACH_TICK.6, NULL;
};

ACTION lift_down2 {
PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_down2;  
ADD        liftglashs.FLOOR_HGT,-1;   
IF_BELOW   liftglashs.FLOOR_HGT,-15; 
SET        EACH_TICK.6, NULL;
};
########




REGION  liftglashs2 {
 FLOOR_TEX  gerustb;
 FLOOR_HGT  -29;
 CEIL_TEX   gerustb;
 CEIL_HGT   500;
 CLIP_DIST      1000;       
 IF_ENTER lift_up22;
 IF_LEAVE lift_down22;   
};



ACTION lift_up22 {
PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_up22;  
PLAY_SOUND lifte,0.1;
ADD        liftglashs2.FLOOR_HGT,1;   
IF_ABOVE   liftglashs2.FLOOR_HGT,60; 
SET        EACH_TICK.6, NULL;
};

ACTION lift_down22 {
PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_down22;  
ADD        liftglashs2.FLOOR_HGT,-1;   
IF_BELOW   liftglashs2.FLOOR_HGT,-29; 
SET        EACH_TICK.6, NULL;
};


REGION  liftglashs23 {
 FLOOR_TEX  gerustb;
 FLOOR_HGT  -29;
 CEIL_TEX   gerustb;
 CEIL_HGT   500;
 CLIP_DIST      5000;       
 IF_ENTER lift_up23;
 IF_LEAVE lift_down23;   
};



ACTION lift_up23 {
PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_up23;  
#PLAY_SOUND lifte,0.03;
ADD        liftglashs23.FLOOR_HGT,1;   
IF_ABOVE   liftglashs23.FLOOR_HGT,40; 
SET        EACH_TICK.6, NULL;
};

ACTION lift_down23 {
#PLAY_SOUND lifte,0.03;         
SET        EACH_TICK.6, lift_down23;  
ADD        liftglashs23.FLOOR_HGT,-1;   
IF_BELOW   liftglashs23.FLOOR_HGT,-29; 
SET        EACH_TICK.6, NULL;
};

REGION  liftglashs24 {
 FLOOR_TEX  gerustb;
 FLOOR_HGT  -29;
 CEIL_TEX   gerustb;
 CEIL_HGT   500;
 CLIP_DIST      1000;       
 IF_ENTER lift_up24;
 IF_LEAVE lift_down24;   
};



ACTION lift_up24 {
PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_up24;  
PLAY_SOUND lifte,0.1;
ADD        liftglashs24.FLOOR_HGT,1;   
IF_ABOVE   liftglashs24.FLOOR_HGT,100; 
SET        EACH_TICK.6, NULL;
};

ACTION lift_down24 {
PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_down24;  
ADD        liftglashs24.FLOOR_HGT,-1;   
IF_BELOW   liftglashs24.FLOOR_HGT,-29; 
SET        EACH_TICK.6, NULL;
};







#SOUND rechzentr, <hvdamg.wav>;




#SOUND doorsclosed, <l3.wav>;    

#REGION  eingangrechenzentrum {
# FLOOR_TEX  neonb;
# FLOOR_HGT  2;
# CEIL_TEX   neonb;
# CEIL_HGT   2.2;
# CLIP_DIST      5000;       
# IF_LEAVE, sdoorsclosed;


 
#};

#ACTION sdoorsclosed{
#PLAY_SOUND doorsclosed,0.9; 
#DO eingangrunter;
#};


#REGION  voreingangrech {
# FLOOR_TEX  neonb;
# FLOOR_HGT  2;
# CEIL_TEX   neonb;
# CEIL_HGT   500;
# CLIP_DIST      5000;       
# IF_ENTER, insrechcenter;
# IF_LEAVE,eingangrunter;
 
 
 
#};

#ACTION insrechcenter  {

# DO lift_up4;
#};

#ACTION lift_up4 {
#PLAY_SOUND rechzentr,0.2; 
#SET        EACH_TICK.6, lift_up4;  
#ADD        eingangrechenzentrum.CEIL_HGT,0.5;   
#IF_ABOVE   eingangrechenzentrum.CEIL_HGT,15; 
#SET        EACH_TICK.6, NULL;
#};

#ACTION eingangrunter {
#PLAY_SOUND rechzentr,0.3; 
#SET        EACH_TICK.6, eingangrunter;  
#ADD        eingangrechenzentrum.CEIL_HGT,-0.5;   
#IF_BELOW   eingangrechenzentrum.CEIL_HGT,2; 
#SET        EACH_TICK.6, NULL;
#};








REGION  rampelow3 {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  -3;
 CEIL_TEX   deckeb;
 CEIL_HGT   500;
 CLIP_DIST      10000;       
};

REGION  rampelow {
 FLOOR_TEX  roadb;
 FLOOR_HGT  1;
 CEIL_TEX   metallboden;
 CEIL_HGT   500;
 CLIP_DIST      2000;       
};
REGION  rampelow2 {
 FLOOR_TEX  bodenbx;
 FLOOR_HGT  1;
 CEIL_TEX   deckeb;
 CEIL_HGT   80;
 CLIP_DIST      4000;       
};

REGION  bahnsockel {
 FLOOR_TEX  terrakottab;
 FLOOR_HGT  20;
 CEIL_TEX   deckeb;
 CEIL_HGT   500;
 CLIP_DIST      5000;       
};
REGION  bruckeanfang {
 FLOOR_TEX  terrakottab;
 FLOOR_HGT  8;
 CEIL_TEX   deckeb;
 CEIL_HGT   500;
 CLIP_DIST      1000;       
};
REGION  bruckemitte {
 FLOOR_TEX  terrakottab;
 FLOOR_HGT  8;
 CEIL_TEX   deckeb;
 CEIL_HGT   500;
 CLIP_DIST      1000;       
};
REGION  bruckeende {
 FLOOR_TEX  terrakottab;
 FLOOR_HGT  8;
 CEIL_TEX   deckeb;
 CEIL_HGT   500;
 CLIP_DIST      1000;       
};

REGION  bahn {
 FLOOR_TEX  terrakottab;
 FLOOR_HGT  28;
 CEIL_TEX   deckeb;
 CEIL_HGT   500;
 CLIP_DIST      10000;       
};


REGION  kachelboden {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  1;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   500;
 CLIP_DIST      11000;       
};

REGION  stockeins {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  8;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   500;
 CLIP_DIST      5000;       
};
REGION  boxring {
 FLOOR_TEX  holzb;
 FLOOR_HGT  0;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   16;
 CLIP_DIST      5000;       
};




REGION  Gsockeleinstock {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  8;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   20;
 CLIP_DIST      5000;       
};
REGION  Gstufeeins {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  2;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   25;
 CLIP_DIST      5000;       
};
REGION  Gstufezwei {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  4;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   25;
 CLIP_DIST      5000;       
};
REGION  Gstufedrei {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  6;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   25;
 CLIP_DIST      5000;       
};

REGION  Gstufevier {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  8;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   25;
 CLIP_DIST      5000;       
};
REGION  Gstufefunf {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  10;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   25;
 CLIP_DIST      5000;       
};
REGION  Istufeeins {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  -4.1;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   20;
 CLIP_DIST      500;       
};
REGION  Istufezwei {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  -3.2;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   20;
 CLIP_DIST      500;       
};
REGION  Istufedrei {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  -2.3;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   20;
 CLIP_DIST      500;       
};
REGION  Istufevier {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  -1.4;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   20;
CLIP_DIST      500;       
};

REGION  Istufefunf {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  0.4;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   20;
 CLIP_DIST      5000;       
};

REGION  Istufesechs {
 FLOOR_TEX  Gitterb;
 FLOOR_HGT  0.4;
 CEIL_TEX   Gitterb;
 CEIL_HGT   20;
 #CLIP_DIST      5000;       
};

REGION  Istufesieben {
 FLOOR_TEX  Gitterb;
 FLOOR_HGT  0.7;
 CEIL_TEX   Gitterb;
 CEIL_HGT   20;
 CLIP_DIST      5000;       
};




REGION  Astufeeins {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  2;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   500;
 CLIP_DIST      5000;       
};
REGION  Astufezwei {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  3;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   500;
 CLIP_DIST      5000;       
};
REGION  Astufedrei {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  4;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   500;
 CLIP_DIST      5000;       
};


REGION  Astufevier {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  5;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   500;
 CLIP_DIST      5000;       
};
REGION  Astufefunf {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  6;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   500;
 CLIP_DIST      5000;       
};



REGION  regioninnen {
 FLOOR_TEX  rosttex;
 FLOOR_HGT 20;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   80;
 CLIP_DIST      1500;       
#AMBIENT 0;
# BELOW mauerbrucke;

};


#sÑulen






REGION  regioninnenA {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT 25;     
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   55;
 CLIP_DIST      500;       
#AMBIENT 0;
};
REGION  regioninnenfensterA {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  48;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   55;
 CLIP_DIST      100;       
};

REGION  regioninnenwand {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  100;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   100;
 CLIP_DIST      100;       
};
REGION  regioninnensaule {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  100;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   100;
 CLIP_DIST      100;       
};


# im levelstartgebÑude
REGION  innenrampe {
 FLOOR_TEX  terrakottab;
 FLOOR_HGT  33;
 CEIL_TEX   terrakottab;
 CEIL_HGT   100;
 CLIP_DIST      500;
 FLAGS LIFTED;
};
REGION  computerbank {
 FLOOR_TEX  comwandb;
 FLOOR_HGT  33;
 CEIL_TEX   terrakottab;
 CEIL_HGT   100;
 CLIP_DIST      500;
 FLAGS LIFTED;
};

REGION  vitrinenpodest {
 FLOOR_TEX  terrakottab;
 FLOOR_HGT  33;
 CEIL_TEX   terrakottab;
 CEIL_HGT   100;
 CLIP_DIST      300;
# FLAGS LIFTED;
};



#platform
REGION  regioninnenB1 {
 FLOOR_TEX  rosttex;
 FLOOR_HGT 20; #boden ganz unten
 CEIL_TEX   rosttex;
 CEIL_HGT   31;
 CLIP_DIST      500;       
#AMBIENT 0;
#FLAGS Lifted;
};

REGION  regioninnenB2 {
 FLOOR_TEX  rosttex;
 FLOOR_HGT 33;   #fussboden (wenn man drauf geht) der 1. gangway  von unten
 CEIL_TEX   rosttex;
 CEIL_HGT   49;      #decke (von unten gesehen) der 2. gangway 
 CLIP_DIST      500;       
AMBIENT 0;
#FLAGS Lifted;
BELOW regioninnenB1;
};



REGION  regioninnenB {
 FLOOR_TEX  rosttex;
 FLOOR_HGT 55;
 CEIL_TEX   rosttex;
 CEIL_HGT   100;
 CLIP_DIST      500;       
#AMBIENT 0;
#FLAGS Lifted;
BELOW regioninnenB2;
};


REGION  regioninnentor {
 FLOOR_TEX  holzb;
 FLOOR_HGT  35;
 CEIL_TEX   holzb;
 CEIL_HGT   50;
 CLIP_DIST      5000;
 IF_ENTER,plane1doattack;
};
REGION  regioninnenfenster {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  14;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   25;
 CLIP_DIST      1000;       
};


REGION  mauer {
 FLOOR_TEX  rosttex;
 FLOOR_HGT  15;
 CEIL_TEX   rosttex;
 CEIL_HGT   1000;
 CLIP_DIST      5000;       
 FLAGS LIFTED;
};

REGION  regionkante {
 FLOOR_TEX  bodenbx;
 FLOOR_HGT 15 ;
 CEIL_TEX   metallboden;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT  50 ;
  CLIP_DIST      1500;       
};



	   
#galerien  im startgebÑude/////////////////////////////////////////////////////////////
REGION  mauerbrucke {
 FLOOR_TEX  bodenbx;
 FLOOR_HGT  0;
 CEIL_TEX   deckebx;
 CEIL_HGT  16 ;
 CLIP_DIST      1500;       
# FLAGS LIFTED;
};




REGION  mauer1 {
 FLOOR_TEX  bodenbx;
 FLOOR_HGT  20;
 CEIL_TEX   deckeb;
 CEIL_HGT   900;
 CLIP_DIST      1500;
 FLAGS FLOOR_LIFTED;
 BELOW mauerbrucke;
};




#EINGANG bereich
REGION  buroboden {
 FLOOR_TEX  fliessen1b;
 FLOOR_HGT  33;
 CEIL_TEX   metallboden;
 CEIL_HGT  50 ;
 CLIP_DIST      200;       
# FLAGS LIFTED;
};


REGION  burowandzurhalle {
 FLOOR_TEX  sandsteina;
 FLOOR_HGT  100;
 CEIL_TEX   fliessen1b;
 CEIL_HGT  100 ;
 CLIP_DIST      200;       
# FLAGS LIFTED;
};

REGION  burofenster {
 FLOOR_TEX  fliessen1b;
 FLOOR_HGT  37;
 CEIL_TEX   metallboden;
 CEIL_HGT  48 ;
 CLIP_DIST      200;       
# FLAGS LIFTED;
};

REGION  laborboden {
 FLOOR_TEX  fliessen1b;
 FLOOR_HGT  33;
 CEIL_TEX   metallboden;
 CEIL_HGT  80 ;
 CLIP_DIST      200;       
# FLAGS LIFTED;
};
REGION  laborrampe {
 FLOOR_TEX  fliessen1b;
 FLOOR_HGT  33;
 CEIL_TEX   metallboden;
 CEIL_HGT  80 ;
 CLIP_DIST      200;       
 FLAGS LIFTED;
};

REGION  laborempore {
 FLOOR_TEX  fliessen1b;
 FLOOR_HGT  39;
 CEIL_TEX   metallboden;
 CEIL_HGT  80 ;
 CLIP_DIST      200;       
# FLAGS LIFTED;
};




  #####Region levelstart












REGION  vorhofmauer {
 FLOOR_TEX  sandsteina;
 FLOOR_HGT  1.5;
 CEIL_TEX   sandsteina;
 CEIL_HGT  30 ;
 CLIP_DIST      1500;       
# FLAGS LIFTED;
};

REGION  vorhof {
 FLOOR_TEX  sandsteina;
 FLOOR_HGT  35;
 CEIL_TEX   sandsteina;
 CEIL_HGT   500;
 CLIP_DIST      500;
# FLAGS FLOOR_LIFTED;
 BELOW vorhofmauer;


};


























#######################wachturme/ festungsvorhof
REGION  festboden {
 FLOOR_TEX  felsbodent;
 FLOOR_HGT -16;
 CEIL_TEX   deckeunsichtbar;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   1000;
 CLIP_DIST      1000;       
#AMBIENT 0.5;
}; 
REGION  festbodenrand {
 FLOOR_TEX  felsbodent;
 FLOOR_HGT -16;
 CEIL_TEX   deckeunsichtbar;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   1000;
 CLIP_DIST      1000;       
#AMBIENT 0.5;

FLAGS LIFTED;
}; 
REGION  festbruckedrunter {
 FLOOR_TEX  felsbodent;
 FLOOR_HGT -16;
 CEIL_TEX   deckeunsichtbar;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   0;
 CLIP_DIST      1000;

# BELOW festbodenrand;
#AMBIENT 0.5;
}; 


REGION  festbrucke {
 FLOOR_TEX  metallboden;
 FLOOR_HGT 1.5;
 CEIL_TEX   deckeunsichtbar;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   1000;
 CLIP_DIST      1000;

 BELOW festbruckedrunter;
#AMBIENT 0.5;
}; 
REGION  festbruckgelander {
 FLOOR_TEX  felsbodent;
 FLOOR_HGT 6;
 CEIL_TEX   deckeunsichtbar;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   1000;
 CLIP_DIST      1000;
# BELOW festbruckedrunter;
#AMBIENT 0.5;
}; 



REGION  building1 {
 FLOOR_TEX  felsbodent;
 FLOOR_HGT  18;
 CEIL_TEX   deckebx;
 CEIL_HGT   1000;
 CLIP_DIST      1000;       
};

REGION  bulding1balk {
 FLOOR_TEX  bodenbx;
 FLOOR_HGT  0;
 CEIL_TEX   deckeb;
 CEIL_HGT   1000;
 CLIP_DIST      1000;
 FLAGS LIFTED;
};






REGION  festmauer1 {
 FLOOR_TEX  bodenbx;
 FLOOR_HGT  20;
 CEIL_TEX   deckeb;
 CEIL_HGT   1000;
 CLIP_DIST      500;
 FLAGS FLOOR_LIFTED;
# BELOW mauerbrucke;
};


REGION  festungshaupthof {
 FLOOR_TEX  felsbodent;
 FLOOR_HGT  18;
 CEIL_TEX   deckeb;
 CEIL_HGT   1000;
 CLIP_DIST      1400;       
};

REGION  festungsrampe {
 FLOOR_TEX  stoneb;
 FLOOR_HGT  18;
 CEIL_TEX   deckeb;
 CEIL_HGT   1000;
 CLIP_DIST  1000;       
FLAGS LIFTED;
 IF_ENTER,alientransstart;
};



REGION  festungsmauer {
 FLOOR_TEX  bodenbx;
 FLOOR_HGT  34;
 CEIL_TEX   deckeb;
 CEIL_HGT   1000;
 CLIP_DIST      1500;       
};
REGION  festungszentrum {
 FLOOR_TEX  bodenbx;
 FLOOR_HGT  44;
 CEIL_TEX   deckeb;
 CEIL_HGT   1000;
 CLIP_DIST      500;       
};




REGION  mauer2 {
 FLOOR_TEX  bodenbx;
 FLOOR_HGT  20;
 CEIL_TEX   deckeb;
 CEIL_HGT   1000;
 CLIP_DIST      1000;       
};
########################################################
REGION  wallmauer1 {
 FLOOR_TEX  bodenbx;
 FLOOR_HGT  41;
 CEIL_TEX   deckeb;
 CEIL_HGT   1000;
 CLIP_DIST      1500;       
};

########MECH###########
REGION  footspitze {
 FLOOR_TEX  signalb;
 FLOOR_HGT  4;
 CEIL_TEX   signalb;
 CEIL_HGT   1000;
 CLIP_DIST  1000;       
FLAGS LIFTED;

};

REGION  footmitte {
 FLOOR_TEX  nieteb;
 FLOOR_HGT  4;
 CEIL_TEX   nieteb;
 CEIL_HGT   1000;
 CLIP_DIST  1000;       
#FLAGS LIFTED;

};
REGION  beinschrage {
 FLOOR_TEX  stoneb;
 FLOOR_HGT  40;
 CEIL_TEX   stoneb;
 CEIL_HGT   1000;
 CLIP_DIST  1000;       
FLAGS LIFTED;

};
REGION  bein {
 FLOOR_TEX  bodenbx;
 FLOOR_HGT  40;
 CEIL_TEX   deckeb;
 CEIL_HGT   1000;
 CLIP_DIST  1000;       
#FLAGS LIFTED;

};

REGION  beinhochteil {
 FLOOR_TEX  bodenbx;
 FLOOR_HGT  50;
 CEIL_TEX   deckeb;
 CEIL_HGT   1000;
 CLIP_DIST  1000;       
#FLAGS LIFTED;

};


REGION  bkabinenbelow {
 FLOOR_TEX  stoneb;
 FLOOR_HGT  1;
 CEIL_TEX   stoneb;
 CEIL_HGT   40;
 CLIP_DIST  1000;       
#FLAGS LIFTED;

};

REGION  bkabinenmitte {
 FLOOR_TEX  signalb;
 FLOOR_HGT  50;
 CEIL_TEX   signalb;
 CEIL_HGT   1000;
 CLIP_DIST  1500;       
FLAGS LIFTED;
BELOW bkabinenbelow;

};


#/////////////////////////////////////////////////////////////
REGION  villaeingang {
 FLOOR_TEX  Fliessen1b;
 FLOOR_HGT 61;
 CEIL_TEX   metallboden;
 CEIL_HGT   73;
 CLIP_DIST      1000;       
#AMBIENT 0;
};
REGION  villainnen {
 FLOOR_TEX  Fliessen1b;
 FLOOR_HGT  61;
 CEIL_TEX   metallboden;
 CEIL_HGT   74;
 CLIP_DIST      500;       
};




REGION  liftvilla2eb0 {
 FLOOR_TEX  gerustb;
 FLOOR_HGT  61;
 CEIL_TEX   gerustb;
 CEIL_HGT   114;
 CLIP_DIST      200;       
 IF_ENTER lift_up11;
 IF_LEAVE lift_down11;   
};



ACTION lift_up11 {
PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_up11;  
PLAY_SOUND lifte,0.1;
ADD        liftvilla2eb0.FLOOR_HGT,1;   
IF_ABOVE   liftvilla2eb0.FLOOR_HGT,80; 
SET        EACH_TICK.6, NULL;
};

ACTION lift_down11 {
#PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_down11;  
ADD        liftvilla2eb0.FLOOR_HGT,-1;   
IF_BELOW   liftvilla2eb0.FLOOR_HGT,1; 
SET        EACH_TICK.6, NULL;
};


REGION  liftvilla2ebk {
 FLOOR_TEX  gerustb;
 FLOOR_HGT  1;
 CEIL_TEX   metallboden;
 CEIL_HGT   114;
 CLIP_DIST      200;       
 IF_ENTER lift_up12;
 IF_LEAVE lift_down12;   
};



ACTION lift_up12 {
PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_up12;  
PLAY_SOUND lifte,0.1;
ADD        liftvilla2ebk.FLOOR_OFFS_y,1;   
#ADD        speakerb.y2,-0.2;       

#ADD        speakerb.y1,-0.3;   
#ADD        speakerb.y2,-0.3;       
#ADD        speaker.x1,-1;       
#ADD        speaker.x2,-1;       
#ADD PLAYER_Y,-.5 ;
ADD        liftvilla2ebk.FLOOR_HGT,1;    
IF_ABOVE   liftvilla2ebk.FLOOR_HGT,105; 
SET        EACH_TICK.6, NULL;
};

ACTION lift_down12 {
#PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_down12;  
#ADD        speakerb.y1,0.2;   
#ADD        speakerb.y2,0.2;       

ADD        liftvilla2ebk.FLOOR_HGT,-1;   
IF_BELOW   liftvilla2ebk.FLOOR_HGT,1; 
SET        EACH_TICK.6, NULL;
};







REGION  mauer3 {
 FLOOR_TEX  bodenbx;
 FLOOR_HGT  101;
 CEIL_TEX   deckebx;
 CEIL_HGT   500;
 CLIP_DIST      2000;       
};
REGION  zaunmauer3 {
 FLOOR_TEX  zaunb;
 FLOOR_HGT 105;
 CEIL_TEX   gitterb;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   500;
 CLIP_DIST      2000;       
#AMBIENT 0.5;
}; 




REGION  ammotische {
 FLOOR_TEX  metallboden;
 FLOOR_HGT  -2;
 CEIL_TEX   metallboden;
 CEIL_HGT   4;
 CLIP_DIST      100;       
};



#REGION  ausgangrechenzentrum {
# FLOOR_TEX  neonb;
# FLOOR_HGT  -5;
# CEIL_TEX   neonb;
# CEIL_HGT   5;
# CLIP_DIST      1000;       
#};


#REGION  torrechenzentrumtunnel {
# FLOOR_TEX  neonb;
# FLOOR_HGT  -30;
# CEIL_TEX   neonb;
# CEIL_HGT   500;
# CLIP_DIST      1000;       
#};

REGION  regioninnentorbisboden {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  -5;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   500;
 CLIP_DIST      1000;       
};

REGION  boden2 {
 FLOOR_TEX  bodenglas;
 FLOOR_HGT  20;
 CEIL_TEX   deckeunsichtbar;
 CEIL_HGT   500;
 CLIP_DIST      1000;       
};

REGION  decke {
 FLOOR_TEX  bodenbx;
 FLOOR_HGT  1;
 CEIL_TEX   wand2b;
 CEIL_HGT   10;
 CLIP_DIST      1000;       
};

REGION  border {
 FLOOR_TEX  wand2b;
 FLOOR_HGT  1;
 CEIL_TEX   wand2b;
 CEIL_HGT   1;
 CLIP_DIST  1000;
 
 };

REGION  switch1 {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  3;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   20;
 CLIP_DIST      500;       
};
REGION  switch2 {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  3;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   20;
 CLIP_DIST      500;       
};
REGION  switch3 {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  3;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   20;
 CLIP_DIST      500;       
};
REGION  switch4 {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  3;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   20;
 CLIP_DIST      500;       
};
REGION  switch5 {
 FLOOR_TEX  kachelbodenb;
 FLOOR_HGT  3;
 CEIL_TEX   kachelbodenb;
 CEIL_HGT   20;
 CLIP_DIST      500;       
};

#REGION  liftaussen {
# FLOOR_TEX  kachelbodenb;
# FLOOR_HGT  15;
# CEIL_TEX   kachelbodenb;
# CEIL_HGT   500;
# CLIP_DIST      5000;       
#};




ACTION smallscreen   {
 SET EACH_TICK.1,smallscreen;


#SET SCREEN_Y,6;

#SET SCREEN_X,26;

#SET SCREEN_HGT,316;            
#SET SCREEN_WIDTH,272;  
#SET  MAP_EDGE_X1,80;   
#SET  MAP_EDGE_X2,390;                       
#SET   MAP_EDGE_Y1,80;                        
#S#ET   MAP_EDGE_Y2,400;                        


#SET  PANELS.1, NULL;      #2-12
#WAIT 2;
#SET  PANELS.1, maskeb;    #2-12

 SET EACH_TICK.1,NULL;    
# BRANCH main_menu;
 DO set_walk;    

};
#//////////////////////////////////////////////////
#//////////////////////////////////////////////////////////////////
#////////////////////////////////////////////////////////////////////////////

ACTION welcheguna {
#SET EACH_TICK.14,welcheguna;

IF_EQUAL welchegun,1 ;
#  SET gunstrength,15;   
 DO  gunfire;

IF_EQUAL welchegun,2 ;
# SET gunstrength,30; 
 DO  mpfire;
IF_EQUAL welchegun,3 ;
# SET gunstrength,50;
 DO  harpunefire;
IF_EQUAL welchegun,4 ;
 DO  88firea;

IF_EQUAL welchegun,5 ;
 DO  882firea;

IF_EQUAL welchegun,6 ;
 DO  botfire;

IF_EQUAL welchegun,7 ;
 DO  fahnefire;
#SET EACH_TICK.16,NULL; 
};


INCLUDE <gunsv.wdl>;      
			    
     

       
#####biomedic

#INCLUDE <biomedic.wdl>;


#///////////////////////////////////////
INCLUDE <pdie.wdl>;



#////////////////////////////////////////////////////////////////
TEXTURE  trashb {
	SIDES 1;
	SCALE_XY        80,80;
	  BMAPS           trasha;
	 
	
       
};
THING trash {

 #WAY denkmal; 
 
 TEXTURE trashb ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 #IF_NEAR manclose ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS BERKELY;
};
#TEXTURE  drehstuhlb {
#        SIDES 1;
#        SCALE_XY        50,50;
#          BMAPS           drehstuhla;
	 
	
       
#};
#THING drehstuhl {

# #WAY denkmal; 
# HEIGHT -3;
# TEXTURE drehstuhlb ;
# #SPEED 1   ;
##DIST 5
# #IF_FAR manfar;
# #IF_NEAR manclose ;
# #IF_HIT  medattack;
# MAP_COLOR 1;
## FLAGS BERKELY;
#};
TEXTURE  ammob {
	SIDES 1;
	SCALE_XY        60,60;
	  BMAPS           ammoa;
	 
	
       
};
THING ammo {

 #WAY denkmal; 
 
 TEXTURE ammob ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 IF_NEAR ammopickup1 ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS BERKELY;
};


ACTION noammo {
PLAY_SOUND  gunload ,0.2;  
SET EACH_TICK.1,NULL; # setzt die gunfireaktionen auf null wenn keine ammo!!!   
SET ammocntr,0;
SET ammo.IF_NEAR, ammopickup1;
SET ammoblt.IF_NEAR, ammopickup1; # eine if_near aktion fÅr alle!!!;  
SET hrpammo.IF_NEAR, ammopickup1;    
DO setfahne;
};



ACTION ammopickupstop{
SET ammocntr,500;
SET ammo.IF_NEAR,NULL;
SET ammoblt.IF_NEAR,NULL;  # habe eine aufhebefunktion fÅr allle "ammopickup1"; 
SET hrpammo.IF_NEAR,NULL;    
};
ACTION ammopickupmore{
#SET ammocntr,500;
SET ammo.IF_NEAR,ammopickup1;
SET ammoblt.IF_NEAR,ammopickup1;  # habe eine aufhebefunktion fÅr allle "ammopickup1"; 
SET hrpammo.IF_NEAR,ammopickup1;    
};

ACTION ammopickup1 {       # diese aufhebefunktion gilt fÅr alle munitionstypen

SET MY.INVISIBLE,1 ; 
PLAY_SOUND intro,0.3;
ADD ammocntr,100;
DO setgun;

#SET IF_4,setblaster;
#DO setblaster;
};

TEXTURE  ammobltb {
	SIDES 1;
	SCALE_XY        50,50;
	  BMAPS           ammoblta;
	 
	
       
};
THING ammoblt {

 #WAY denkmal; 
 
 TEXTURE ammobltb ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 IF_NEAR, ammopickup1 ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS BERKELY;
};
ACTION ammopickup2 {
IF_ABOVE ammocntr,500;
  DO ammopickupstop;
 # END;
SET MY.INVISIBLE,1 ; 
#PLAY_SOUND intro,0.3;
ADD ammocntr,75;

#SET IF_4,setblaster;
#DO setblaster;
};



TEXTURE  hrpammob {
	SIDES 1;
	SCALE_XY        50,50;
	  BMAPS          hrpammoa;
	 
	
       
};
THING hrpammo {

 #WAY denkmal; 
 
 TEXTURE hrpammob ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 IF_NEAR, ammopickup1 ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS BERKELY;
};


ACTION ammopickup3 {
IF_ABOVE ammocntr,500;
  DO ammopickupstop;
  #END;
SET MY.INVISIBLE,1 ; 
#PLAY_SOUND intro,0.3;
ADD ammocntr,200;

#SET IF_4,setblaster;
#DO setblaster;
};




TEXTURE  chefdeadb {
	SIDES 1;
	SCALE_XY        50,50;
	  BMAPS           chefdeada;
	 
	
       
};
THING chefdead {

 #WAY denkmal; 
 
 TEXTURE chefdeadb ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 #IF_NEAR manclose ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS BERKELY;
};

TEXTURE  cheftotb {
	SIDES 1;
	SCALE_XY        40,40;
	  BMAPS           cheftota;
	 
	
       
};
THING cheftot {

 #WAY denkmal; 
 
 TEXTURE cheftotb ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 #IF_NEAR manclose ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS BERKELY;
};

TEXTURE  deadsec2b {
	SIDES 1;
	SCALE_XY        30,30;
	  BMAPS           deadsec2a;
	 
	
       
};
THING deadsec2 {

 #WAY denkmal; 
 
 TEXTURE deadsec2b ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 #IF_NEAR manclose ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS BERKELY;
};


TEXTURE  bankb {
	SIDES 1;
	SCALE_XY        50,50;
	  BMAPS           banka;
	 
	
       
};
THING bank {

 #WAY denkmal; 
 
 TEXTURE bankb ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 #IF_NEAR manclose ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS BERKELY;
};





TEXTURE  stuhlb {
	SIDES 1;
	SCALE_XY        50,50;
	  BMAPS           stuhla;
	   
       
};

THING stuhl {

 #WAY denkmal; 
 
 TEXTURE stuhlb ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 #IF_NEAR manclose ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS BERKELY;
};


#TEXTURE  schildrechb {
#        SIDES 1;
#        SCALE_XY        40,40;
#          BMAPS           schildrecha;
	 
	
       
#};
#THING schildrech {

 #WAY denkmal; 
 
# TEXTURE schildrechb ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 #IF_NEAR manclose ;
 #IF_HIT  medattack;
# MAP_COLOR 1;
# FLAGS BERKELY;
#};

TEXTURE  schildammob {
	SIDES 1;
	SCALE_XY        40,40;
	  BMAPS           schildammoa;
	 
	
       
};
THING schildammo {

 #WAY denkmal; 
 
 TEXTURE schildammob ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 #IF_NEAR manclose ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS BERKELY;
};

#TEXTURE  schilddanteb {
#        SIDES 1;
#        SCALE_XY        40,40;
#          BMAPS           schilddantea;
	 
	
       
#};
#THING schilddante {

 #WAY denkmal; 
 
# TEXTURE schilddanteb ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 #IF_NEAR manclose ;
 #IF_HIT  medattack;
## MAP_COLOR 1;
# FLAGS BERKELY;
#};





##########freds



INCLUDE <freds.wdl>;

####








#TEXTURE  laterneb {
#        SIDES 1;
#        SCALE_XY        30,30;
#          BMAPS           laternea;
	   
       
};


#THING laterne {

# WAY Laterne; 
 
## TEXTURE laterneb ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 #IF_NEAR manclose ;
 #IF_HIT  medattack;
## MAP_COLOR 1;
## FLAGS GROUND;
#};


TEXTURE  brunnenb {
       # CYCLES 2;
	SCALE_XY        25,25;
	  BMAPS           brunn1a;#,brunn2a;
	 # DELAY 2,2;
	 #AMBIENT -1;   
       
};
THING brunnen {

# WAY brunnen; 
 
 TEXTURE brunnenb ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 #IF_NEAR manclose ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS CAREFULLY,BERKELEY;
};
#TEXTURE  zeppelinb {
#       # CYCLES 2;
       # SCALE_XY        25,25;
#          BMAPS           zeppelina;
#          DELAY 2,2;
#         #AMBIENT -1;   
       
#};




#THING zeppelin {

# WAY brunnen; 
#  HEIGHT 28;
# TEXTURE zeppelinb ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 #IF_NEAR manclose ;
 #IF_HIT  medattack;
# MAP_COLOR 1;
# FLAGS CAREFULLY,BERKELEY;
#};

#THING zeppelinbahn {

# WAY brunnen; 
  #HEIGHT 28;
# TEXTURE zeppelinb ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 #IF_NEAR manclose ;
 #IF_HIT  medattack;
# MAP_COLOR 1;
# FLAGS CAREFULLY,BERKELEY;
#};




#TEXTURE  blasterdiscob {
       # CYCLES 2;
#        SCALE_XY        25,25;
#          BMAPS blasterdiscoa;
	#  DELAY 2,2;
	 #AMBIENT -1;   
       
#};



##THING blasterdisco {

# WAY brunnen; 
 
## TEXTURE blasterdiscob ;
 #SPEED 1   ;
## DIST 10;
 #IF_FAR manfar;
# IF_NEAR,blasterclose;
 #IF_HIT  medattack;
# MAP_COLOR 1;
# FLAGS CAREFULLY,BERKELEY;
#};




#TEXTURE  biglaterneb {
#        SIDES 1;
#        SCALE_XY        20,20;
#          BMAPS           biglaternea;
	    
       
#};
#THING biglaterne {

# #WAY biglateren; 
 
# TEXTURE biglaterneb ;
# #SPEED 1   ;
##DIST 5
# #IF_FAR manfar;
# #IF_NEAR manclose ;
# #IF_HIT  medattack;
# MAP_COLOR 1;
# HEIGHT -1;
## FLAGS CAREFULLY,BERKELEY;
#};




TEXTURE schreibtischb {
	SIDES 1;
	SCALE_XY        40,40;
	BMAPS          schreibtischa;
};

THING schreibtisch {

 #WAY litfass; 
 
 TEXTURE schreibtischb ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 #IF_NEAR manclose ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS CAREFULLY,BERKELEY;
};
TEXTURE schreibtisch2b {
	SIDES 1;
	SCALE_XY        40,40;
	BMAPS          schreibtischa;
};
#SOUND gic, <a2.wav>;
THING schreibtisch2 {

 #WAY litfass; 
 
 TEXTURE schreibtisch2b ;
 #SPEED 1   ;
DIST 5 ;
 #IF_FAR manfar;
 IF_NEAR, gicmessage ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS CAREFULLY,BERKELEY;
};
ACTION gicmessage {
SET EACH_TICK.11,gicmessage;
#PLAY_SOUND gic,0.7;
SET EACH_TICK.11,NULL;

};

#TEXTURE  litfassb {
#        SIDES 1;
#        SCALE_XY        30,30;
#          BMAPS           litfassa;
	    
       
#};
#THING litfass {

# #WAY litfass; 
 
# TEXTURE litfassb ;
# #SPEED 1   ;
##DIST 5
# #IF_FAR manfar;
# #IF_NEAR manclose ;
# #IF_HIT  medattack;
# MAP_COLOR 1;
## FLAGS CAREFULLY,BERKELEY;
#};

#///////autos

TEXTURE  deadsec1b {
	SIDES 1;
	SCALE_XY        30,30;
	  BMAPS           deadsec1a;
	    
       
};


THING deadsec1 {

 #WAY denkmal; 
 
 TEXTURE deadsec1b ;
 #SPEED 1   ;
#DIST 5
 #IF_FAR manfar;
 #IF_NEAR manclose ;
 #IF_HIT  medattack;
 #MAP_COLOR 2;
# FLAGS CAREFULLY,BERKELEY;
};



#SOUND monstshoot, <monst.wav>;   


###alien1

INCLUDE <alien1x.wdl>;

####biolizard


INCLUDE<bioliz.wdl>;


#########mech

INCLUDE <mech1.wdl>;


#######horse

INCLUDE <horse.wdl>;

#########scorp

INCLUDE <scorp.wdl>;
#################

###     new  22.11
INCLUDE <slug.wdl>;
##     new  22.11
INCLUDE <botkitv.wdl>;
####
INCLUDE <biomedic.wdl>;
####
INCLUDE <killbots.wdl>; ##brauchen textur von biomedic;
######
TEXTURE  biomedicdenkmal {
	SIDES 8;
	SCALE_XY   20,20     ;
	BMAPS           biofront,bio45,bioside,bio45h,bioh,bio45h,bioside,bio45;
	MIRROR 0,0,0,0,0,1,1,1;   

	#SOUND tank;
	#FLAGS        SLOOP;
	#SVOL 0.4;
	#SDIST 60;
};




THING denkmal {

 #WAY denkmal; 
 
 TEXTURE biomedicdenkmal ;
 #SPEED 1   ;
#DIST 5            
 #IF_FAR manfar;
 #IF_NEAR manclose ;
 #IF_HIT  medattack;
 MAP_COLOR 1;
# FLAGS CAREFULLY,BERKELEY;
};

#############



#########kugel

INCLUDE <kugel.wdl>;





INCLUDE <terminal.wdl>;
###
INCLUDE <level2.wdl>;
############
########### level1 ##########


############
############
INCLUDE <level4.wdl>;
INCLUDE <cars.wdl>;
INCLUDE <planes.wdl>;
############

INCLUDE <level1.wdl>; ###level4 s. oben, braucht die
# hier definierten teufeltexturen

#######
INCLUDE <level5.wdl>;
############


INCLUDE <level6.wdl>;
############
INCLUDE <viewx.wdl>;
###

###    new  22.11
INCLUDE <cd.wdl>;

###

INCLUDE <Things.wdl>;
####











