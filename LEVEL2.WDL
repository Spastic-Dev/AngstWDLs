REGION  level2innen {
 FLOOR_TEX  grauquadert;
 FLOOR_HGT 25;
 CEIL_TEX   erdet;
 CEIL_HGT   40;
 CLIP_DIST      1500;       
#AMBIENT 0;
 FLOOR_ANGLE, 2.0;

# FLAGS CEIL_LIFTED;

};


REGION  level2innenwasser {
 FLOOR_TEX  wassert;
 FLOOR_HGT 4;
 CEIL_TEX   erdet;
 CEIL_HGT   40;
 CLIP_DIST      1500;       
#AMBIENT 0;
 FLOOR_ANGLE, 2.0;

# FLAGS CEIL_LIFTED;

IF_ENTER,set_swim;
IF_LEAVE,set_walk;

};



REGION  level2innentiefer {
 FLOOR_TEX  graumetlt;
 FLOOR_HGT 23;
 CEIL_TEX   erdet;
 CEIL_HGT   40;
 CLIP_DIST      1500;       
#AMBIENT 0;
 FLOOR_ANGLE, 2.0;

# FLAGS CEIL_LIFTED;


};


REGION  level2innenrampe {
 FLOOR_TEX  graumetlt;
 FLOOR_HGT 33;
 CEIL_TEX   rosttex;
 CEIL_HGT   55;
 CLIP_DIST      1000;       
 AMBIENT 0.5;
# BELOW mauerbrucke;

FLAGS LIFTED;

};


REGION  level2bruckedrunter {
 FLOOR_TEX  wassert;
 FLOOR_HGT 4;
 CEIL_TEX   deckeunsichtbar;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   31;
 CLIP_DIST      1000;

# BELOW festbodenrand;
#AMBIENT 0.5;
}; 


REGION  level2brucke {
 FLOOR_TEX  graumetlt;
 FLOOR_HGT 33;
 CEIL_TEX   deckeunsichtbar;#soll; @DECKE@ nur vorlaufig , muss dann wieder weg f.himmel
 CEIL_HGT   55;
 CLIP_DIST      1000;

 BELOW level2bruckedrunter;
#AMBIENT 0.5;
}; 





REGION  level2inmauer {
 FLOOR_TEX  rosttex;
 FLOOR_HGT 55;
 CEIL_TEX   rosttex;
 CEIL_HGT   55;
 CLIP_DIST      1500;       
#AMBIENT 0;
# BELOW mauerbrucke;
};

REGION  level2innenpod {
 FLOOR_TEX  erdet;
 FLOOR_HGT -15;
 CEIL_TEX   landb;
 CEIL_HGT   55;
 CLIP_DIST      1500;       
 AMBIENT 0.3;
# BELOW mauerbrucke;



};
REGION  level2arenamauer {        # vertikalbalken
 FLOOR_TEX  graumetlt;
 FLOOR_HGT 7;
 CEIL_TEX   landb;
 CEIL_HGT   55;
 CLIP_DIST      1500;       
 AMBIENT 0.3;
 FLAGS LIFTED;
# BELOW mauerbrucke;



};
REGION  level2arenahochbalken1 {        # vertikalbalken
 FLOOR_TEX  graumetlt;
 FLOOR_HGT 15;
 CEIL_TEX   landb;
 CEIL_HGT   55;
 CLIP_DIST      1500;       
 AMBIENT 0.3;
 FLAGS LIFTED;
# BELOW mauerbrucke;



};

REGION  level2arenabalkbelow {
 FLOOR_TEX  erdet;
 FLOOR_HGT -15;
 CEIL_TEX   graumetlt;
 CEIL_HGT   7;
 CLIP_DIST      1500;       
 AMBIENT 0.3;
# BELOW level2arenabalkbelow;



};

REGION  level2arenabalken {
 FLOOR_TEX  graumetlt;
 FLOOR_HGT 10;
 CEIL_TEX   landb;
 CEIL_HGT   55;
 CLIP_DIST      1500;       
 AMBIENT 0.3;
# FLAGS LIFTED;
 BELOW level2arenabalkbelow;



};



REGION  level2arenahof {
 FLOOR_TEX  metallboden;
 FLOOR_HGT -10;
 CEIL_TEX   landb;
 CEIL_HGT   55;
 CLIP_DIST      1500;       
 AMBIENT 0.3;
# BELOW mauerbrucke;



};
REGION  level2arenarampe {
 FLOOR_TEX  graumetlt;
 FLOOR_HGT -15;
 CEIL_TEX   rosttex;
 CEIL_HGT   -10;
 CLIP_DIST      1000;       
 AMBIENT 0.5;
# BELOW mauerbrucke;

FLAGS LIFTED;

};

