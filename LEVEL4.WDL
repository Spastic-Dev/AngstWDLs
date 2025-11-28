####### mauer um die lifte
REGION  level4liftmauer {   #

 FLOOR_TEX  bodenbx;
 FLOOR_HGT  20;
 CEIL_TEX   deckeb;
 CEIL_HGT   500;
 CLIP_DIST      1500;
 FLAGS FLOOR_LIFTED;
# BELOW mauerbrucke;
};

#####






TEXTURE teufelt {

BMAPS   mohit6;
SIDES 1;
SCALE_XY      20,20;
}

WALL  teufelw {

TEXTURE  teufelt; 

FLAGS FENCE;
FLAGS TRANSPARENT;

};

TEXTURE teufeldeadt {

BMAPS   mofall5;
SIDES 1;
SCALE_XY      20,20;
}

WALL  teufeldeadw {

TEXTURE  teufeldeadt; 

FLAGS FENCE;
FLAGS TRANSPARENT;

};

TEXTURE teufelshoott {

BMAPS   aliensht1;
SIDES 1;
SCALE_XY      20,20;
}

WALL  teufelshootw {

TEXTURE  teufelshoott; 

FLAGS FENCE;
FLAGS TRANSPARENT;

};





REGION  level4teufelpodest {
 FLOOR_TEX  rosttex;
 FLOOR_HGT 36;
 CEIL_TEX   rosttex;
 CEIL_HGT   100;
 CLIP_DIST      500;       
#AMBIENT 0;
#FLAGS Lifted;
#BELOW regioninnenB2;
};
REGION  level4teufelpodestleiche {
 FLOOR_TEX  rosttex;
 FLOOR_HGT 39;
 CEIL_TEX   rosttex;
 CEIL_HGT   100;
 CLIP_DIST      500;       
#AMBIENT 0;
#FLAGS Lifted;
#BELOW regioninnenB2;
};
############ bioliztex

TEXTURE biolizt {

BMAPS   bhit01;
SIDES 1;
SCALE_XY      20,20;
}

WALL  biolizw {

TEXTURE  biolizt; 

FLAGS FENCE;
FLAGS TRANSPARENT;

};
TEXTURE biolizdeadt {

BMAPS   bdie06;
SIDES 1;
SCALE_XY      20,20;
}

WALL  biolizdeadw {

TEXTURE  biolizdeadt; 

FLAGS FENCE;
FLAGS TRANSPARENT;

};
TEXTURE biolizshoott {

BMAPS   bsht04;
SIDES 1;
SCALE_XY      20,20;
}

WALL  biolizshootw {

TEXTURE  biolizshoott; 

FLAGS FENCE;
FLAGS TRANSPARENT;

};

#####freds

TEXTURE fredt {

BMAPS   monswafv1;
SIDES 1;
SCALE_XY      20,20;
}

WALL  fredw {

TEXTURE  fredt; 

FLAGS FENCE;
FLAGS TRANSPARENT;

};
TEXTURE freddeadt2 {

BMAPS   freddie7;
SIDES 1;
SCALE_XY      20,20;
}

WALL  freddeadw {

TEXTURE  freddeadt2; 

FLAGS FENCE;
FLAGS TRANSPARENT;

};
TEXTURE fredshoott {

BMAPS   monshot1;
SIDES 1;
SCALE_XY      20,20;
}

WALL  fredshootw {

TEXTURE  fredshoott; 

FLAGS FENCE;
FLAGS TRANSPARENT;

};


