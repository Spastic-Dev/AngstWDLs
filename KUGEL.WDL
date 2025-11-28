SOUND shark, <shark.wav>;        
BMAP kugeldiex <kugelx.pcx>;    



TEXTURE kugelb {
       SCALE_XY        60,60;
        CYCLES  2;
        #SIDES   2;
        BMAPS   kugela,kugeloff;
               
        DELAY           15,5;
        SCYCLES 1,0;
      #  AMBIENT 1;
        SOUND  shark;
        SDIST  30;
       SVOL 0.3 ;
       #SLOOP;
        
};
TEXTURE kugeldiet {
       SCALE_XY        20,20;
        CYCLES  2;
        #SIDES   2;
        BMAPS   kugela,kugeldiex;
               
        DELAY           8,5;
        SCYCLES 1,0;
      #  AMBIENT 1;
        SOUND  medhita;
        SDIST  80;
       SVOL 0.7 ;
       #SLOOP;
        FLAGS ONESHOT;
};
TEXTURE kugeldeadt {
       SCALE_XY        20,20;
        CYCLES  1;
        #SIDES   2;
        BMAPS   kugeldiex;
               
        DELAY           8;
        #SCYCLES 1,0;
      #  AMBIENT 1;
        #SOUND  medhita;
        #SDIST  80;
       #SVOL 0.7 ;
       #SLOOP;
        FLAGS ONESHOT;
};

SOUND shark2, <shkdam.wav>;        



TEXTURE kugelattackb {
       SCALE_XY        60,60;
        CYCLES  2;
        #SIDES   2;
        BMAPS   kugelblitz1,kugeloff;
               
        DELAY           10,8;
        SCYCLES 1,0;
      #  AMBIENT 1;
        SOUND  shark2;
        SDIST  50;
       SVOL 0.8 ;
      FLAGS ONESHOT;
        
};

ACTOR   kugel1 {
        Way kugel1a;
        TEXTURE kugelb;
        HEIGHT  3.5;
        SPEED           0.2;
        DIST           10;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET fred1.SKILL1,100;
       FLAGS BERKELEY;
      #  SKILL5  2;                              // Schwierigkeitslevel
        EACH_TICK kugelinit;
}

ACTOR   kugel2 {
        WAY kugel2a;
        TEXTURE kugelb;
        HEIGHT  3.5;
        SPEED           0.2;
        DIST           10;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY;      
      #  SKILL5  2;                              // Schwierigkeitslevel
        EACH_TICK kugelinit;
}

ACTOR   kugel2aa {
        WAY kugel2ac;
        TEXTURE kugelb;
        HEIGHT  3.5;
        SPEED           0.2;
        DIST           10;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY,PASSABLE;      
      #  SKILL5  2;                              // Schwierigkeitslevel
        EACH_TICK kugelinit;
};

ACTOR   kugel3 {
        WAY kugel3a;
        TEXTURE kugelb;
        HEIGHT  3.5;
        SPEED           0.1;
        DIST           10;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY;      
      #  SKILL5  2;                              // Schwierigkeitslevel
        EACH_TICK kugelinit;
}
ACTOR   kugel4 {
        WAY kugel4a;
        TEXTURE kugelb;
        HEIGHT  3.5;
        SPEED           0.3;
        DIST           10;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY;      
      #  SKILL5  2;                              // Schwierigkeitslevel
        EACH_TICK kugelinit;
}
ACTOR   kugel5 {
        WAY kugel5a;
        TEXTURE kugelb;
        HEIGHT  2.5;
        SPEED           0.3;
        DIST           10;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY;      
      #  SKILL5  2;                              // Schwierigkeitslevel
        EACH_TICK kugelinit;
}
ACTOR   kugel6 {
        WAY kugel6a;
        TEXTURE kugelb;
        HEIGHT  2.5;
        SPEED           0.5;
        DIST           10;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY;      
      #  SKILL5  2;                              // Schwierigkeitslevel
        EACH_TICK kugelinit;
}
ACTOR   kugel7 {
        WAY kugel7a;
        TEXTURE kugelb;
        HEIGHT  2.5;
        SPEED           0.5;
        DIST           10;                     // Anfangs-Reaktionsradius
      #  IF_NEAR,medclose;
      #  IF_FAR,medfar;    
      #  IF_HIT,medhit;
       # SET MY.SKILL1,100;
       FLAGS BERKELEY;      
      #  SKILL5  2;                              // Schwierigkeitslevel
        EACH_TICK kugelinit;
}


//////////////////////////////////////////////////////////////
// 
ACTION kugelinit {
        SET     MY.SKILL1,20;          // Panzerung
       # SET     MY.SKILL2,200;          // Treffer-Reichweite
       # SET     MY.SKILL3,-40;          // Treffer-Wirkung
       # SET     MY.SKILL4,10;           // Points pro Abschuss
        SET     MY.IF_NEAR,kugelattack;
        SET     MY.IF_FAR,kugelbiep;
        SET     MY.IF_HIT,kugelhit;    
       # DO              virus_init;
        SET MY.EACH_TICK,NULL;
};

ACTION kugelattack {
###
IF_ABOVE alienmaskeda,1;
  END;
##



#SET MY.EACH_TICK,kugelattack;
SET MY.TEXTURE,kugelattackb;
SET MY.PLAY,1;
SET MY.EACH_CYCLE,pointswegkugel;  
#SET MY.EACH_TICK,NULL;      
};

ACTION pointswegkugel {

  ADD PLAYER_HEALTH,-30;   
  DO playerhit;
};


ACTION kugelbiep {
   
#SET MY.EACH_TICK,kugelbiep;
SET MY.TEXTURE,kugelb;        
SET MY.EACH_CYCLE,NULL;  
#SET MY.EACH_TICK,NULL;      
};



#ACTION kugelbackup {
#SET kugel1.TARGET REPEL;   
#};
#ACTION kugelcomeon {
#SET kugel1.TARGET FOLLOW;   

#};

ACTION kugeldead {
   SET MY.TARGET,REPEL;
   WAIT 1;
   SET MY.HEIGHT,0;
   SET MY.TEXTURE,kugeldiet;
   SET MY.PLAY,1;
   WAIT 5;
   SET MY.TEXTURE,kugeldeadt;
   SET MY.PLAY,1;

   SET MY.TARGET,NULL;
   SET MY.CAREFULLY,0;
   SET MY.SPEED, 0;
   SET MY.EACH_TICK,NULL;
   SET MY.EACH_CYCLE,NULL;
   SET MY.IF_FAR,NULL;
   SET MY.IF_NEAR,NULL ;

   SET MY.IF_HIT,NULL;
   SET MY.PASSABLE,1;

};

ACTION kugelhit {
   SET MY.TARGET, FOLLOW;
   SET MY.CAREFULLY,1;
   SET MY.SPEED, 3;

        
  ADD MY.SKILL1,-5;   
  IF_BELOW MY.SKILL1,5;
  DO kugeldead;

};

