//////////////////////////////////////////////////////////
// Menu fuer MGI 18.09.1996
// modified (JC) 20.09.
//////////////////////////////////////////////////////////


PANEL menu {
#

FLAGS REFRESH;
PAN_MAP titelxx;
POS_X 122;
POS_Y 6;

#BUTTON 10,10, butup,butdn,option1,option2;

#MSPRITE mausz;

} ;
#PANELS maskeb,NULL; 








SKILL difficulty        { TYPE GLOBAL; VAL 0; }
SKILL gun_skill { TYPE GLOBAL; VAL 0; } // dummy        yet

SKILL old_diff  { VAL 0; }      // mirror skills (for all skills which
SKILL old_gun   { VAL 0; }      // have to be taken from a saved level)
//////////////////////////////////////////////////////////

SKILL menu_pos { VAL 0; MIN 0; MAX 7; }
SKILL slot              { VAL 0; }      // number of last score
//////////////////////////////////////////////////////////
STRING empty," ";
STRING exit_str,"Exit";

SOUND   klick, <gunswtch.wav>;

FONT menu_font,<fontsv.pcx>,10,20;

DEFINE menu_xpos,320;

TEXT menu1_txt {
      POS_X   menu_xpos;    
	POS_Y   180;
	FONT            menu_font;
	STRING  empty;
	FLAGS CENTER_X;
}
TEXT menu2_txt {
	POS_X        menu_xpos;
	POS_Y   200;
	FONT            menu_font;
	STRING  empty;
	FLAGS CENTER_X;
}
TEXT menu3_txt {
	POS_X        menu_xpos;
	POS_Y   220;
	FONT            menu_font;
	STRING  empty;
       FLAGS CENTER_X;

}
TEXT menu4_txt {
	POS_X   menu_xpos;
	POS_Y   240;
	FONT            menu_font;
	STRING  empty;
       FLAGS CENTER_X;
}
TEXT menu5_txt {
	POS_X   menu_xpos;  #was 48
	POS_Y   260;
	FONT            menu_font;
	STRING  empty;
	FLAGS CENTER_X;
}
TEXT menu6_txt {
	POS_X   menu_xpos;
	POS_Y   280;
	FONT            menu_font;
	STRING  empty;
	FLAGS CENTER_X;
}
#quit
TEXT menuexit_txt {
	POS_X   menu_xpos;
	POS_Y   300;
	FONT            menu_font;
	STRING  exit_str;
	FLAGS CENTER_X;
}

ACTION tunix { END; }


SYNONYM menu1_str { TYPE STRING; DEFAULT empty; }
SYNONYM menu2_str { TYPE STRING; DEFAULT empty; }
SYNONYM menu3_str { TYPE STRING; DEFAULT empty; }
SYNONYM menu4_str { TYPE STRING; DEFAULT empty; }
SYNONYM menu5_str { TYPE STRING; DEFAULT empty; }
SYNONYM menu6_str { TYPE STRING; DEFAULT empty; }

SYNONYM menu1_act { TYPE ACTION; DEFAULT tunix; }
SYNONYM menu2_act { TYPE ACTION; DEFAULT tunix; }
SYNONYM menu3_act { TYPE ACTION; DEFAULT tunix; }
SYNONYM menu4_act { TYPE ACTION; DEFAULT tunix; }
SYNONYM menu5_act { TYPE ACTION; DEFAULT tunix; }
SYNONYM menu6_act { TYPE ACTION; DEFAULT tunix; }

ACTION set_menu {
	SET     menu1_txt.STRING,menu1_str;
	SET     menu2_txt.STRING,menu2_str;
	SET     menu3_txt.STRING,menu3_str;
	SET     menu4_txt.STRING,menu4_str;
	SET     menu5_txt.STRING,menu5_str;
	SET     menu6_txt.STRING,menu6_str;
	SET     menuexit_txt.STRING,exit_str;
}

ACTION show_menu {
	SET     IF_ENTER,menu_exec;
	SET     IF_ESC,clear_menu;
	SET     IF_CUU,menu_up;
	SET     IF_CUD,menu_down;
	SET     MOVE_MODE,0;

	SET     menu_pos.MIN,1;
	IF_EQUAL        menu_pos,0;
		SET     menu_pos,1;
       # RULE    menuexit_txt.POS_Y = menu1_txt.POS_Y+menu_pos.MAX*16-8;
	 RULE    menuexit_txt.POS_Y = 300;
	SET     messages.10,menu1_txt;
	SET     messages.11,menu2_txt;
	SET     messages.12,menu3_txt;
	SET     messages.13,menu4_txt;
	SET     messages.14,menu5_txt;
	SET     messages.15,menu6_txt;
	SET     messages.16,menuexit_txt;

blink:
	CALL    set_menu;
	WAITT   3;

	IF_MAX  menu_pos;
		SET     menuexit_txt.STRING,empty;
	IF_EQUAL        menu_pos,1;
		SET     menu1_txt.STRING,empty;
	IF_EQUAL        menu_pos,2;
		SET     menu2_txt.STRING,empty;
	IF_EQUAL        menu_pos,3;
		SET     menu3_txt.STRING,empty;
	IF_EQUAL        menu_pos,4;
		SET     menu4_txt.STRING,empty;
	IF_EQUAL        menu_pos,5;
		SET     menu5_txt.STRING,empty;
	IF_EQUAL        menu_pos,6;
		SET     menu6_txt.STRING,empty;
	IF_EQUAL        menu_pos,0;
		END;
	WAITT   3;
	GOTO    blink;
}

ACTION clear_menu {
       # SET PANELS.2,NULL;   
	SET     menu1_str,empty;
	SET     menu2_str,empty;
	SET     menu3_str,empty;
	SET     menu4_str,empty;
	SET     menu5_str,empty;
	SET     menu6_str,empty;
	SET     menu1_txt.STRING,empty;
	SET     menu2_txt.STRING,empty;
	SET     menu3_txt.STRING,empty;
	SET     menu4_txt.STRING,empty;
	SET     menu5_txt.STRING,empty;
	SET     menu6_txt.STRING,empty;
	SET     messages.10,NULL;
	SET     messages.11,NULL;
	SET     messages.12,NULL;
	SET     messages.13,NULL;
	SET     messages.14,NULL;
	SET     messages.15,NULL;
	SET     messages.16,NULL;
	SET     menu_pos.MIN,0;
	SET     menu_pos,0;     // signal to end the show_menu action
	SET     IF_ESC,main_menu;
	SET     IF_CUU,NULL;
	SET     IF_CUD,NULL;
	SET     IF_ENTER,NULL;
	SET     MOVE_MODE,1;
	SET PANELS.2,NULL;   
}

ACTION menu_up {
	PLAY_SOUND      klick,0.5;
	CALL    set_menu;
	ADD     menu_pos,-1;
}
ACTION menu_down {
	PLAY_SOUND      klick,0.5;
	CALL    set_menu;
	ADD     menu_pos,1;
}
ACTION menu_exec {
#       BEEP;
	PLAY_SOUND      klick,0.5;
	IF_MAX          menu_pos;
		BRANCH  clear_menu;
	IF_EQUAL                menu_pos,1;
		BRANCH  menu1_act;
	IF_EQUAL                menu_pos,2;
		BRANCH  menu2_act;
	IF_EQUAL                menu_pos,3;
		BRANCH  menu3_act;
	IF_EQUAL                menu_pos,4;
		BRANCH  menu4_act;
	IF_EQUAL                menu_pos,5;
		BRANCH  menu5_act;
	IF_EQUAL                menu_pos,6;
		BRANCH  menu6_act;
}

///////////////////////////////////////////////////////

#quit
TEXT screen_txt {                                       // TEXT to display a message
	POS_X   menu_xpos;
	POS_Y   160;
	FONT            menu_font;                      // s.o.
	STRING  empty;
	FLAGS CENTER_X;

}

ACTION show_message {                           // Meldung anzeigen
	SET PANELS.2,menu;
	#SET PANELS.1,maskeb;
	SET     MESSAGES.14,screen_txt;
	WAITT   48;                                                     // 3 Sekunden warten
	SET     MESSAGES.14,NULL;
	SET PANELS.2,null; 
} 

ACTION wait_yesno {                     // Auf J/N-Tastenbetaetigung warten
	
	SET PANELS.2,menu;   SET     MESSAGES.14,screen_txt; // Frage anzeigen
	SET     MOVE_MODE,0;                            // Player einfrieren
	SET     IF_N, clear_yesno;              // Tasten belegen
	SET     IF_ESC, clear_yesno;
}
#panelweg
ACTION clear_yesno {                    // J/N-Abfrage beenden

	SET PANELS.2,NULL; 
	SET     MESSAGES.14,NULL;       // Text weg
	SET     MOVE_MODE,1;            // Player wieder auftauen
	SET     IF_J, NULL;                     // Tasten ent-belegen
	SET     IF_Y, NULL;
	SET     IF_Z, NULL;
	SET     IF_N, NULL;
	SET     IF_ESC,main_menu;
}

//////////////////////////////////////////////////
// Save & load actions
//////////////////////////////////////////////////
SAVEDIR "C:\\angst";

STRING ok,"OK";
STRING wait_txt,"Bitte warten...";
STRING save_nix,"Nichts gespeichert!";
STRING load_nix,"Sorry - kein Spielstand gefunden!";

STRING mblur_off,"Motion blur aus";
STRING mblur_on,"Motion blur ein";

STRING vol_plus,"Volume +";
STRING vol_minus,"Volume -";

STRING quit_yesno,"Quit? J/N";
STRING qsav_yesno,"Quicksave? J/N";
STRING qload_yesno,"Quickload? J/N";

ACTION save_game {                      // Spielstand direkt speichern
	SAVE_INFO       "INFO",0;       // save changed strings
	SET             EACH_TICK.10,load_status;       // to automatically reload the strings
													// after reloading a game
	SET             RESULT,0;               // Um Fehler zu erkennen
	SET             screen_txt.STRING,ok;
	CALL            show_message;
	SAVE            "GAME",slot;    // Game abspeichern

	SET             EACH_TICK.10,NULL;
	IF_BELOW        RESULT,0;               // Fehler beim Speichern?
		SET     screen_txt.STRING,save_nix;
}

ACTION load_game {
	SET             screen_txt.STRING,wait_txt;
	SET             MESSAGES.14,screen_txt;
	WAIT            1;                              // to display wait message before loading
	LOAD            "GAME",slot;
	SET             screen_txt.STRING,load_nix;     // schiefgegangen!
	BRANCH  show_message;           // Fehlermeldung
}

// Saves to the last saved slot
ACTION save_quick {
	IF_EQUAL        slot,0; // not yet saved?
		BRANCH  save_menu;
	CALL    clear_menu;
	SET     screen_txt.STRING,qsav_yesno;
	SET     IF_J, save_game;
	SET     IF_Y, save_game;
	SET     IF_Z, save_game;
	CALL    wait_yesno;
}

// Loads from the last selected slot
ACTION load_quick {
	IF_EQUAL        slot,0;
		BRANCH  load_menu;
	CALL    clear_menu;
	SET     screen_txt.STRING,qload_yesno;
	SET     IF_J, load_game;
	SET     IF_Y, load_game;
	SET     IF_Z, load_game;
	CALL    wait_yesno;
}

// after re-loading a game, reload all global parameters but gun & difficulty
ACTION load_status {
	WAIT    1;
	SET     old_diff,difficulty;
	SET     old_gun,gun_skill;
	LOAD_INFO       "INFO",0;       // save changed strings
	SET     difficulty,old_diff;
	SET     gun_skill,old_gun;
	SET     EACH_TICK.10,NULL;
	SET     MOVE_MODE,1;            // Player was freezed before
}

////////////////////////////////////////////////////
ACTION exit_yesno {
	CALL    clear_menu;
	SET     screen_txt.STRING,quit_yesno;
	SET     IF_J, exit_game;
	SET     IF_Y, exit_game;
	SET     IF_Z, exit_game;
	CALL    wait_yesno;
}

ACTION exit_game {
	EXIT    "(c) MGI 1996\n";
}

// skills boundary redefinition
SKILL MAP_SCALE { MIN 0.1; MAX 10; }
SKILL SOUND_VOL { MIN 0; VAL 1; MAX 1; }
SKILL MUSIC_VOL { MIN 0; VAL 1; MAX 1; }

ACTION toggle_map {
	ADD     MAP_MODE,0.5;
	IF_ABOVE        MAP_MODE,0.5;
		SET     MAP_MODE,0;
}
ACTION mscale_plus {
	IF_EQUAL        MAP_MODE,0;
		END;
	RULE            MAP_SCALE = MAP_SCALE * 1.1;
}
ACTION mscale_minus {
	IF_EQUAL        MAP_MODE,0;
		END;
	RULE            MAP_SCALE = MAP_SCALE * 0.9;
}

ACTION toggle_mblur {
	ADD     MOTION_BLUR,0.5;
	IF_ABOVE        MOTION_BLUR,0.5;
		SET     MOTION_BLUR,0;

	SET             screen_txt.STRING,mblur_on;
	IF_EQUAL        MOTION_BLUR,0;
		SET     screen_txt.STRING,mblur_off;
	BRANCH  show_message;
}

ACTION increase_vol {
	ADD     SOUND_VOL,0.2;
	ADD     MUSIC_VOL,0.2;
	SET     screen_txt.STRING,vol_plus;
	BRANCH  show_message;
}
ACTION decrease_vol {
	ADD     SOUND_VOL,-0.2;
	ADD     MUSIC_VOL,-0.2;
	SET     screen_txt.STRING,vol_minus;
	BRANCH  show_message;
}

//////////////////////////////////////////////////
// MGI specific stuff
//////////////////////////////////////////////////
STRING new_game_str,"Neues Spiel";
STRING load_game_str,"Spiel laden";
STRING save_game_str,"Spiel speichern";
STRING quit_game_str,"Spiel beenden";
STRING show_option_str,"Optionen";

STRING difficult1_str,"Geht so...";
STRING difficult2_str,"Kr{ftig, kr{ftig";
STRING difficult3_str,"Eher krass";
STRING difficult4_str,"Und Tsch}ss!";

STRING level1_str,"GIC";
STRING level2_str,"GLAS + Concrete";
STRING level3_str,"The Cave";
STRING level4_str,"Fortress I";
STRING level5_str,"Fortress II";
STRING level6_str,"Rahz Insula";

STRING name1_str,"** empty slot 1 **";
STRING name2_str,"** empty slot 2 **";
STRING name3_str,"** empty slot 3 **";
STRING name4_str,"** empty slot 4 **";
STRING name5_str,"** empty slot 5 **";

STRING option_str,"
Quicksave   - F1
Quickload   - F2
Karte ein/aus - TAB
Karte Zoom   - ? / '
Sound lauter - F3
Sound leiser - F4
Motion Blur  - F9
Quit         - F10";

ACTION show_options {
	CALL    clear_menu;
	SET     screen_txt.STRING,option_str;
	CALL    wait_yesno;
}

ACTION main_menu {
	
	CALL    clear_menu;
	SET PANELS.2,menu;  
	SET     menu1_str,new_game_str;
	SET     menu2_str,load_game_str;
	SET     menu3_str,save_game_str;
	SET     menu4_str,quit_game_str;
	SET     menu5_str,show_option_str;
	SET     menu1_act,diff_menu;
	SET     menu2_act,load_menu;
	SET     menu3_act,save_menu;
	SET     menu4_act,exit_yesno;
	SET     menu5_act,show_options;
	SET     menu_pos.MAX,6;
	BRANCH  show_menu;
}

ACTION diff_menu {
	CALL    clear_menu;
	SET PANELS.2,menu;
	SET     menu1_str,difficult1_str;
	SET     menu2_str,difficult2_str;
	SET     menu3_str,difficult3_str;
	SET     menu4_str,difficult4_str;
	SET     menu1_act,set_diff1;
	SET     menu2_act,set_diff2;
	SET     menu3_act,set_diff3;
	SET     menu4_act,set_diff4;
	SET     menu_pos.MAX,5;
	BRANCH  show_menu;
}

ACTION level_menu {
	CALL    clear_menu;
	SET PANELS.2,menu;
	SET     menu1_str,level1_str;
	SET     menu2_str,level2_str;
	SET     menu3_str,level3_str;
	SET     menu4_str,level4_str;
	SET     menu5_str,level5_str;
	SET     menu6_str,level6_str;
	SET     menu1_act,start_level1;
	SET     menu2_act,start_level2;
	SET     menu3_act,start_level3;
	SET     menu4_act,start_level4;
	SET     menu5_act,start_level5;
	SET     menu6_act,start_level6;
	SET     menu_pos.MAX,7;
	BRANCH  show_menu;
}

ACTION save_menu {
	
	LOAD_INFO       "INFO",0;       // load score names
	CALL    clear_menu;
	SET PANELS.2,menu;
	SET     menu1_str,name1_str;
	SET     menu2_str,name2_str;
	SET     menu3_str,name3_str;
	SET     menu4_str,name4_str;
	SET     menu5_str,name5_str;
	SET     menu1_act,save_name1;
	SET     menu2_act,save_name2;
	SET     menu3_act,save_name3;
	SET     menu4_act,save_name4;
	SET     menu5_act,save_name5;
	SET     menu_pos.MAX,6;
	BRANCH  show_menu;
}

ACTION load_menu {
	
	LOAD_INFO       "INFO",0;       // load score names
	CALL    clear_menu;
	SET PANELS.2,menu;
	SET     menu1_str,name1_str;
	SET     menu2_str,name2_str;
	SET     menu3_str,name3_str;
	SET     menu4_str,name4_str;
	SET     menu5_str,name5_str;
	SET     menu1_act,load_name1;
	SET     menu2_act,load_name2;
	SET     menu3_act,load_name3;
	SET     menu4_act,load_name4;
	SET     menu5_act,load_name5;
	SET     menu_pos.MAX,6;
	BRANCH  show_menu;
}

ACTION save_name1 {
	SET             menu_pos.MIN,0;
	SET             menu_pos,0;     //stop blinking
	SET             slot,1;
	INKEY           name1_str;
	CALL            clear_menu;
	BRANCH  save_game;
}
ACTION save_name2 {
	SET             menu_pos.MIN,0;
	SET             menu_pos,0;
	SET             slot,2;
	INKEY           name2_str;
	CALL            clear_menu;
	BRANCH  save_game;
}
ACTION save_name3 {
	SET             menu_pos.MIN,0;
	SET             menu_pos,0;
	SET             slot,3;
	INKEY           name3_str;
	CALL            clear_menu;
	BRANCH  save_game;
}
ACTION save_name4 {
	SET             menu_pos.MIN,0;
	SET             menu_pos,0;
	SET             slot,4;
	INKEY           name4_str;
	CALL            clear_menu;
	BRANCH  save_game;
}
ACTION save_name5 {
	SET             menu_pos.MIN,0;
	SET             menu_pos,0;
	SET             slot,5;
	INKEY           name5_str;
	CALL            clear_menu;
	BRANCH  save_game;
}

ACTION load_name1 {
	SET             slot,1;
	CALL            clear_menu;
	BRANCH  load_game;
}
ACTION load_name2 {
	SET             slot,2;
	CALL            clear_menu;
	BRANCH  load_game;
}
ACTION load_name3 {
	SET             slot,3;
	CALL            clear_menu;
	BRANCH  load_game;
}
ACTION load_name4 {
	SET             slot,4;
	CALL            clear_menu;
	BRANCH  load_game;
}
ACTION load_name5 {
	SET             slot,5;
	CALL            clear_menu;
	BRANCH  load_game;
}

ACTION set_diff1 {
	SET             difficulty,1;
	SET             player_health,2000; 
	BRANCH  level_menu;
}
ACTION set_diff2 {
	SET             difficulty,2;
	SET             player_health,1000;  
	BRANCH  level_menu;
}
ACTION set_diff3 {
	SET             difficulty,3;
	SET             player_health,500;  
	BRANCH  level_menu;
}
ACTION set_diff4 {
	SET             difficulty,4;
	SET             player_health,200;    
	BRANCH  level_menu;
}

ACTION start_level1 {
	SAVE_INFO       "INFO",0;       // save current difficulty & gun_skill
       # LEVEL           "nl3incl.wdl","nl3incl.wrs";






       
     
      MAP <demol3.wmp>;
      SET MOVE_MODE,1;
      SET SLUGTOT,0;
}



ACTION start_level2 {
	SAVE_INFO       "INFO",0;
       # LEVEL          "nl4incl.wdl","nl4incl.wrs";
	MAP <demol4.wmp>;
	SET MOVE_MODE,1;
	SET SLUGTOT,0;
	SET AMBIENT 0.2;   
}
ACTION start_level3 {
	SAVE_INFO       "INFO",0;
       # LEVEL           hangar.wdl,"hangar.wrs";
	MAP <demol2.wmp>;
	SET MOVE_MODE,1;
	SET SLUGTOT,0;
	SET AMBIENT 0.2;   
}
ACTION start_level4 {
	SAVE_INFO       "INFO",0;
       # LEVEL           hallen.wdl,"hallen.wrs";
	MAP <demol5.wmp>;
	SET MOVE_MODE,1;
	SET SLUGTOT,0;
	 SET AMBIENT 0.3; 
}
ACTION start_level5 {
	SAVE_INFO       "INFO",0;
       # LEVEL           gic.wdl,"gic.wrs";
	MAP <demol6.wmp>;
	SET MOVE_MODE,1;
	SET SLUGTOT,0;
	SET AMBIENT 0.2;
}
ACTION start_level6 {
	SAVE_INFO       "INFO",0;
       # LEVEL           cave.wdl,"cave.wrs";
	MAP <demol1.wmp>;
	SET MOVE_MODE,1;
	SET SLUGTOT,10;
}

//////////////////////////////////////////////////////////////
ACTION init_globals {
	LOAD_INFO       "INFO",0;       // get changed strings
}

//////////////////////////////////////////////////////////////
IF_M            main_menu;
IF_H            main_menu;
IF_ESC  main_menu;
IF_F1           save_quick;
IF_F2           load_quick;
IF_F3           increase_vol;
IF_F4           decrease_vol;
IF_F9           toggle_mblur;
IF_F10  exit_yesno;
IF_TAB  toggle_map;
IF_SZ           mscale_plus;
IF_PLUS mscale_plus;
IF_APO  mscale_minus;
IF_MINUS        mscale_minus;

