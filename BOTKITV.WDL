SKILL botkitda { default 0;};

BMAP  botkitbmap <botkit2.pcx>;

PANEL botkitpanel {
FLAGS REFRESH;
FLAGS TRANSPARENT;
PAN_MAP botkitbmap;
POS_X 240;
POS_Y 6;
} ;
BMAP  botkitupgrade <upgrade.pcx>;

PANEL upgrade {
FLAGS REFRESH;
FLAGS TRANSPARENT;
PAN_MAP botkitupgrade;
POS_X 40;
POS_Y 6;
} ;
BMAP  Hunterstart <robotup.pcx>;

PANEL robotup {
FLAGS REFRESH;
FLAGS TRANSPARENT;
PAN_MAP hunterstart;
POS_X 40;
POS_Y 6;
} ;


TEXTURE  botkitt {
	#CYCLES 1;
	SCALE_XY   10,10     ;
	SIDES 1 ;
	BMAPS          botkitbmap;
	AMBIENT 0;
	#MIRROR 0,0,1,1,0,0,0,0;
	#SOUND carx;
	#FLAGS        SLOOP;
	#SVOL 0.2;
	#SDIST 800;
};

THING  BOTKIT{

TEXTURE botkitt;

HEIGHT 0;

IF_NEAR,botkitpickup;

};


ACTION  botkitpickup {


SET botkit.invisible,1;
SET botkitda,1;
PLAY_SOUND intro,0.6;

SET PANELS.3,botkitpanel;
};

