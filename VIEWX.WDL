#IF_T,startviewchange1;
#IF_R,viewback;

THING viewtarget1 {

TEXTURE graumetlt;
#ANGLE 2.6;
FLAGS INVISIBLE;
HEIGHT 5;
};

THING viewtrigger1 {

TEXTURE schlanget;
#ANGLE 2.6;
FLAGS PASSABLE;
HEIGHT 0;
DIST 5;
IF_NEAR,startviewchange1;
};
#ACTION test1 {
#BEEP;
#};

SKILL p1 { };
SKILL p2 { };
SKILL p3 { };
SKILL p4 { };

SKILL viewwait { DEFAULT 0.1;}
ACTION startviewchange1 {
SET p1,PLAYER_ANGLE;
SET p2,PLAYER_X;                  
SET p3,PLAYER_Y;                  
SET p4,PLAYER_Z;
DO VIEWCHANGE1;

};



ACTION viewchange1 {
SET EACH_TICK.16,NULL;
SET EACH_TICK.9,viewchange1;

ADD viewwait,0.1;
IF_ABOVE VIEWWAIT,5;
DO VIEWBACK;

SET PLAYER_ANGLE,viewtarget1.ANGLE;
SET PLAYER_X,viewtarget1.X;                  
SET PLAYER_Y,viewtarget1.Y;                  
SET PLAYER_Z,viewtarget1.HEIGHT;

};
ACTION viewback {
SET EACH_TICK.9,NULL;
SET EACH_TICK.16,set_walk;
SET PLAYER_ANGLE,p1;
SET PLAYER_X,p2;                  
SET PLAYER_Y,p3;                  
SET PLAYER_Z,p4;                  
#SET HERE,PLAYER_Z;
};
