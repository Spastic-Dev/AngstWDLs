SKILL  CD_TRACK  {DEFAULT 1;   MIN 1; MAX 20;};  


IF_C, playcd;
ACTION playcd {

PLAY_CD,2,20;
};
IF_S, pausecd;
ACTION pausecd {

PLAY_CD,0,20;
};
