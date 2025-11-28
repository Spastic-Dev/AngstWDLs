#BMAP maskea <maskesv1.pcx>;

BMAP maskea <msksmsv2.pcx>;  # mit copxright,samll



#FONT    debug_font,<numtest2.pcx>,18,20; #alter grosser font

#FONT    red_font,<numbers.pcx>,9,10;
#FONT    red_font,<numsvpy.pcx>,18,20;   #bigfont

FONT    red_font,<numtest.pcx>,18,20;    #alter gorsser font


PANEL maskeb {
PAN_MAP maskea;
POS_X 0;
#POS_X 1; # big panel
POS_Y 398; 

FLAGS REFRESH;
#FLAGS TRANSPARENT;


#DIGITS  130,450,4,red_font,1,PLAYER_HEALTH;        #big pan;
DIGITS  130,38,4,red_font,1,PLAYER_HEALTH;

#DIGITS  100,2,3,debug_font,1,MY.SKILL1;            #debug stuff
###DIGITS  240,366,4,debug_font,1,ammocntr;


#DIGITS  440,450,4,debug_font,1,ammocntr;          # big pan
DIGITS  440,38,4,red_font,1,ammocntr;

} ;

