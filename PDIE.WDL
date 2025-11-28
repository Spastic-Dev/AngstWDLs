SKILL diexx { DEFAULT 0;};

ACTION playerhit {
	  SET diexx,0.03;     #!!!    Variable fÅr rotation zum boden
	IF_BELOW PLAYER_HEALTH,5;               
	   SET rueck,.8;;           # war playerdie


	IF_BELOW PLAYER_HEALTH,10;
	   DO dieloop;           # war playerdie

	IF_EQUAL PLAYER_HEALTH,50;               
	   BRANCH playerhurt;      # war playerdie

	IF_EQUAL PLAYER_HEALTH,100;               
	   BRANCH playerhurt;      # war playerdie

	IF_EQUAL PLAYER_HEALTH,200;               
	   BRANCH playerhurt;      # war playerdie

       
	
};



#SOUND mensch1,<mensch4.wav>;
SOUND diex,<end.wav>;  
ACTION playerhurt {

       PLAY_SOUND diex,0.4;
};




ACTION playerdie {
    

     SET EACH_TICK.15,choice;

      SET EACH_TICK.14,endsound;
      SET MOVE_MODE,0;   

    



     
 
     
       

};

ACTION dieloop {
     SET EACH_TICK.11,NULL;
     SET EACH_TICK.8,dieloop;



RULE diexx=diexx +0.1;

RULE PLAYER_TILT     = PLAYER_TILT + diexx; #*(PLAYER_HGT+0.3);
IF_ABOVE PLAYER_TILT,2;
 BRANCH playerdie; #SET EACH_TICK.15,choice;



};


       

ACTION endsound{

	PLAY_SOUND diex,0.8;
	WAITT 60;

};


ACTION choice{


	SET     LAYERS.3,NOCHMALxx;      

	IF_EQUAL KEY_J,1;
	DO quitx;
	IF_EQUAL KEY_Z,1;
	DO quitx;
	IF_EQUAL KEY_Y,1;
	DO quitx;

	 IF_EQUAL KEY_N,1;          
	DO restart;

};



ACTION quitx{
MAP;

SET MOVE_MODE,1;
SET PLAYER_HEALTH,3000;
#BRANCH main_menu;
#EXIT "(c) 1996 manMachine Game, Andreas Vahsen, All rights reserved."  ;
};





ACTION restart {

SET PLAYER_HEALTH,500;   
SET     LAYERS.3,NULL;    


SET MOVE_MODE,1;     

 


PLAY_SOUND  intro,0.5;



 
  

SET EACH_TICK.15,NULL;  #choice   auf null setzen!!
SET EACH_TICK.14,NULL;  #endsound   auf null setzen!! 
SET EACH_TICK.8,NULL;   #drehung zum boden auf null setzen..
#SET DIE,0;

SET rueck,.7;
};













