THING alientransleerthing {

TEXTURE atransleer;
HEIGHT 0.5;
FLAGS GROUND;
};





TEXTURE mecht {

SIDES 1;

SCALE_XY 30,30;
BMAPS me1;
AMBIENT 0;
};



THING mechthing {

TEXTURE mecht;
HEIGHT 0.5;
FLAGS GROUND;
};
TEXTURE deadsecthingt {

SIDES 1;

SCALE_XY 30,30;
BMAPS deadsec1a;
AMBIENT 0;
};



THING deadsecthingground {

TEXTURE deadsecthingt;
HEIGHT 1;
FLAGS GROUND;
};



THING alien1thing {

TEXTURE teufelt;
FLAGS GROUND;
HEIGHT 1;
#FLAGS INVISIBLE;
};


THING fredthing {

TEXTURE fredt;
FLAGS GROUND;
HEIGHT 1;
#FLAGS INVISIBLE;
};


THING kugelthing {

TEXTURE kugelb;
HEIGHT 1;

FLAGS GROUND;

};


THING biolizthing {

TEXTURE biolizt;
FLAGS GROUND;
#FLAGS INVISIBLE;
};


TEXTURE scorpthingt {

SIDES 1;

SCALE_XY 25,25;
BMAPS scorpatk1;
AMBIENT 0;
};




THING scorpthing {

TEXTURE scorpthingt;
HEIGHT 1;
FLAGS ground;
};









#REGION  level1raumschiffboden {
# FLOOR_TEX  graumetlt;
# FLOOR_HGT 1;
# CEIL_TEX   deckeb;
# CEIL_HGT  900;
# CLIP_DIST      2500;       
# AMBIENT -0.2;
## BELOW mauerbrucke;



#};




#########transporter ins vom lift ins raumschiff
THING Transporter {

TEXTURE graumetlt;

FLAGS INVISIBLE;
};
############
REGION  level1raumschiffboden {
 FLOOR_TEX  graumetlt;
 FLOOR_HGT 1;
 CEIL_TEX   deckeb;
 CEIL_HGT  900;
 CLIP_DIST      2500;       
 AMBIENT -0.2;
# BELOW mauerbrucke;



};

########
REGION  level1raumschiffwand {      # im Raumschiff
 FLOOR_TEX  armiertt;
 FLOOR_HGT 1;
 CEIL_TEX   armiertt;
 CEIL_HGT  16;
 CLIP_DIST      500;       
 AMBIENT -0.0;
# BELOW mauerbrucke;
 IF_ENTER,fadeupcockpit;
 
FLAGS LIFTED;

};



########lift ins raumschiff,player wenn oben wird ins
## raumschiff gebeamt-- siehe transporter weiter oben;

REGION  liftspace {
 FLOOR_TEX  gerustb;
 FLOOR_HGT  0;
 CEIL_TEX   gerustb;
 CEIL_HGT   700;
 CLIP_DIST      2000;       
 IF_ENTER lift_upspace;
};


# SOUND a5, <a5.wav>;

ACTION lift_upspace {
#PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_upspace;  
ADD        liftspace.FLOOR_HGT,0.5;   
IF_ABOVE   liftspace.FLOOR_HGT,42; 
DO endespace;
};
ACTION endespace{
SET        EACH_TICK.6, NULL;
SET PLAYER_X,transporter.x;
SET PLAYER_Y,transporter.Y;
SET PLAYER_ANGLE,transporter.ANGLE;
SET HERE,level1raumschiffwand;
SET PLAYER_Z,level1raumschiffwand.FLOOR_HGT;
RULE PLAYER_Z=PLAYER_Z+PLAYER_SIZE;
SET PLAYER_HGT,0;

};
###########



REGION  level1raumschiffwandup {      # im Raumschiff   , geneigete Wande in den Gangen
 FLOOR_TEX  armiertt;
 FLOOR_HGT 1;
 CEIL_TEX   armiertt;
 CEIL_HGT  16;
 CLIP_DIST      500;       
 AMBIENT 0.3;
# BELOW mauerbrucke;

FLAGS CEIL_LIFTED;
FLAGS FLOOR_LIFTED;

};

#########



REGION  level1raumschifftraversebalken {      # im Raumschiff
 FLOOR_TEX  armiertt;
 FLOOR_HGT 1;
 CEIL_TEX   armiertt;
 CEIL_HGT  11;
 CLIP_DIST      500;       
 AMBIENT .5;
# BELOW mauerbrucke;

#FLAGS LIFTED;

};


REGION  level1raumschifftraverse {      # im Raumschiff
 FLOOR_TEX  armiertt;
 FLOOR_HGT 1;
 CEIL_TEX   signalb;
 CEIL_HGT  14;
 CLIP_DIST      500;       
 AMBIENT .5;
# BELOW level1raumschifftraversebalken;

  FLAGS LIFTED;
 IF_ENTER,armiertambientup;
};


ACTION armiertambientup {  SET armiertt.ambient,0.5;  } ;

REGION  level1raumschiffcockpit {      # im Raumschiff
 FLOOR_TEX  graumetlt;
 FLOOR_HGT -10;
 CEIL_TEX   graumetlt;
 CEIL_HGT  12;
 CLIP_DIST      500;       
 AMBIENT -.1;
# BELOW level1raumschifftraversebalken;

FLAGS LIFTED;
 IF_ENTER,fadeupship;
};


REGION  level1raumschiffcockpitrampe {   # lift im Cockpit-Raumschiff
 FLOOR_TEX  graumetlt;
 FLOOR_HGT -9;
 CEIL_TEX   graumetlt;
 CEIL_HGT  12;
 CLIP_DIST      200;       
 AMBIENT -.1;
 IF_ENTER,lift_up22;
 IF_LEAVE,lift_down22;
};







ACTION lift_up22 {
PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_up22;  
PLAY_SOUND lifte,0.1;
ADD        level1raumschiffcockpitrampe.FLOOR_HGT,1;   
IF_ABOVE   level1raumschiffcockpitrampe.FLOOR_HGT,0; 
SET        EACH_TICK.6, NULL;
};

ACTION lift_down22 {
PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_down22;  
ADD        level1raumschiffcockpitrampe.FLOOR_HGT,-1;   
IF_BELOW   level1raumschiffcockpitrampe.FLOOR_HGT,-8; 
SET        EACH_TICK.6, NULL;
};





########
ACTION fadeupcockpit {
SET  EACH_TICK.11,fadeupcockpit;
ADD level1raumschiffcockpit.ambient,0.05;

IF_ABOVE  level1raumschiffcockpit.ambient,0.3;
  DO  fadedowncockpit;

};
ACTION fadedowncockpit {
SET  EACH_TICK.11,fadedowncockpit;
ADD level1raumschiffcockpit.ambient,-0.05;
IF_BELOW  level1raumschiffcockpit.ambient,-0.3;
  DO fadeupcockpit;

};

ACTION fadeupship {
SET  EACH_TICK.8,NULL;
SET  EACH_TICK.10,fadeupship;
ADD level1raumschiffwand.ambient,0.04;
ADD level1raumschiffwandup.ambient,0.04;
ADD armiertt.ambient,0.05;
IF_ABOVE  level1raumschiffwand.ambient,0.5;
  DO  fadedownship;

};
ACTION fadedownship {
SET  EACH_TICK.10,NULL;
SET  EACH_TICK.8,fadedownship;
ADD level1raumschiffwand.ambient,-0.01;
ADD level1raumschiffwandup.ambient,-0.01;
ADD armiertt.ambient,-0.05;
IF_BELOW  level1raumschiffwand.ambient,-0.2;
  DO fadeupship;

};

REGION  level1raumschiffcockpitcomputer {      # im Raumschiff
 FLOOR_TEX  armiertt;
 FLOOR_HGT 5;
 CEIL_TEX   signalb;
 CEIL_HGT  12;
 CLIP_DIST      500;       
 AMBIENT -.1;
# BELOW level1raumschifftraversebalken;

FLAGS LIFTED;

};
REGION  level1raumschiffcockpitsaule {      # im Raumschiff
 FLOOR_TEX  armiertt;
 FLOOR_HGT 5;
 CEIL_TEX   signalb;
 CEIL_HGT  12;
 CLIP_DIST      500;       
 AMBIENT -.1;
# BELOW level1raumschifftraversebalken;

FLAGS LIFTED;

};


########
REGION  level1raumschiffendgegner {      # im Raumschiff
 FLOOR_TEX  rautet;
 FLOOR_HGT -15;
 CEIL_TEX   snakert;
 CEIL_HGT  25;
 CLIP_DIST      500;       
 AMBIENT -0.1;
# BELOW mauerbrucke;

FLAGS LIFTED;

IF_ENTER, setslugtot;

};

#IF_k,setslugganztot;
SKILL slugset{ DEFAULT 0;};

ACTION SETSLUGTOT {
IF_ABOVE slugset,0;
END;
SET slugset,1;
SET SLUGTOT,1000;
};

#ACTION SETSLUGganzTOT {
#SET SLUGTOT,0;
#SET endepic,1;
#};

REGION  level1raumschiffendgegnerpod {      # im Raumschiff
 FLOOR_TEX  rautet;
 FLOOR_HGT 0;
 CEIL_TEX   roadb;
 CEIL_HGT  20;
 CLIP_DIST      500;       
 AMBIENT 0.2;
# BELOW mauerbrucke;

FLAGS LIFTED;

};





REGION  level1innen {
 FLOOR_TEX  grauquadert;
 FLOOR_HGT 25;
 CEIL_TEX   erdet;
 CEIL_HGT   40;
 CLIP_DIST      1500;       
#AMBIENT 0;
 FLOOR_ANGLE, 2.0;

# FLAGS CEIL_LIFTED;

};


REGION  level1innenwasser {
 FLOOR_TEX  wassert;
 FLOOR_HGT 4;
 CEIL_TEX   erdet;
 CEIL_HGT   40;
 CLIP_DIST      1500;       
#AMBIENT 0;
 #FLOOR_ANGLE, 2.0;

# FLAGS CEIL_LIFTED;

IF_ENTER,set_swim;
IF_LEAVE,set_walk;

};
REGION  level1wasser {
 FLOOR_TEX  wassert;
 FLOOR_HGT 0.5;
 CEIL_TEX   landb;
 CEIL_HGT   900;
 CLIP_DIST      2500;       
AMBIENT -0.3;
 #FLOOR_ANGLE, 2.0;

# FLAGS CEIL_LIFTED;

IF_ENTER,set_swim;
IF_LEAVE,set_walk;

};



REGION  level1innentiefer {
 FLOOR_TEX  graumetlt;
 FLOOR_HGT 23;
 CEIL_TEX   erdet;
 CEIL_HGT   40;
 CLIP_DIST      1500;       
#AMBIENT 0;
 FLOOR_ANGLE, 2.0;

# FLAGS CEIL_LIFTED;


};


REGION  level1innenrampe {
 FLOOR_TEX  graumetlt;
 FLOOR_HGT 33;
 CEIL_TEX   rosttex;
 CEIL_HGT   55;
 CLIP_DIST      1000;       
 AMBIENT 0.5;
# BELOW mauerbrucke;

FLAGS LIFTED;

};


REGION  level1bruckedrunter {
 FLOOR_TEX  wassert;
 FLOOR_HGT 4;
 CEIL_TEX   deckeunsichtbar;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   31;
 CLIP_DIST      1000;

# BELOW festbodenrand;
#AMBIENT 0.5;
}; 


REGION  level1brucke {
 FLOOR_TEX  graumetlt;
 FLOOR_HGT 33;
 CEIL_TEX   deckeunsichtbar;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   55;
 CLIP_DIST      1000;

 BELOW level1bruckedrunter;
#AMBIENT 0.5;
}; 





REGION  level1inmauer {
 FLOOR_TEX  rosttex;
 FLOOR_HGT 13;
 CEIL_TEX   deckeb;
 CEIL_HGT  900 ;
 CLIP_DIST      1500;

 FLAGS LIFTED;
  
#AMBIENT 0;
# BELOW mauerbrucke;
};





REGION  level1rechner {
 FLOOR_TEX  graumetlt;
 FLOOR_HGT 6;
 CEIL_TEX   graumetlt;
 CEIL_HGT  900 ;
 CLIP_DIST      500;

 FLAGS LIFTED;
  
AMBIENT 0.3;
# BELOW mauerbrucke;
};

REGION  level1mauer {
 FLOOR_TEX  rosttex;
 FLOOR_HGT 18;
 CEIL_TEX   deckeb;
 CEIL_HGT  900 ;
 CLIP_DIST      1500;

 FLAGS LIFTED;
  
#AMBIENT 0;
# BELOW mauerbrucke;
};
REGION  level1mauerhoch {
 FLOOR_TEX  rosttex;
 FLOOR_HGT 28;
 CEIL_TEX   deckeb;
 CEIL_HGT  900 ;
 CLIP_DIST      1500;

 FLAGS LIFTED;
  
#AMBIENT 0;
# BELOW mauerbrucke;
};
REGION  level1mauerturm {
 FLOOR_TEX  rosttex;
 FLOOR_HGT 32;
 CEIL_TEX   deckeb;
 CEIL_HGT  900 ;
 CLIP_DIST      1500;

 FLAGS LIFTED;
  
#AMBIENT 0;
# BELOW mauerbrucke;
};


REGION  level1bau1dach {
 FLOOR_TEX  graumetlt;
 FLOOR_HGT 1;
 CEIL_TEX   graumetlt;
 CEIL_HGT  13;
 CLIP_DIST      1500;       
 AMBIENT -0.2; #war 0.1
# BELOW mauerbrucke;



};


REGION  level1bau1 {
 FLOOR_TEX  graumetlt;
 FLOOR_HGT 18;
 CEIL_TEX   graumetlt;
 CEIL_HGT  900;
 CLIP_DIST      1500;       
 AMBIENT -.1;
 BELOW level1bau1dach;

 FLAGS LIFTED;

};

REGION  level1bau1steige {
 FLOOR_TEX  graumetlt;
 FLOOR_HGT 1;
 CEIL_TEX   deckeb;
 CEIL_HGT  900;
 CLIP_DIST      2500;       
 AMBIENT -0.2;
# BELOW mauerbrucke;



};


REGION  level1bau1dachkante {
 FLOOR_TEX  mosaikt;
 FLOOR_HGT 7;
 CEIL_TEX   deckeb;
 CEIL_HGT  900;
 CLIP_DIST      1500;       
 AMBIENT 0.3;
# BELOW mauerbrucke;



};

REGION  level1raumschiffliftrahz {    #lift in der rahz halle
 FLOOR_TEX  graumetlt;
 FLOOR_HGT -14;
 CEIL_TEX   snakert;
 CEIL_HGT  20;
 CLIP_DIST      400;       
 AMBIENT -.1;
 IF_ENTER,lift_up2x;
 IF_LEAVE,lift_down2x;
};







ACTION lift_up2x {
PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_up2x;  
PLAY_SOUND lifte,0.1;
ADD        level1raumschiffliftrahz.FLOOR_HGT,1;   
IF_ABOVE   level1raumschiffliftrahz.FLOOR_HGT,0; 
SET        EACH_TICK.6, NULL;
};

ACTION lift_down2x {
PLAY_SOUND lifte,0.1;         
SET        EACH_TICK.6, lift_down2x;  
ADD        level1raumschiffliftrahz.FLOOR_HGT,-1;   
IF_BELOW   level1raumschiffliftrahz.FLOOR_HGT,-13; 
SET        EACH_TICK.6, NULL;
};


#####
