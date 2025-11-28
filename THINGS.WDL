BMAP schlangespeer <speer.pcx>;


TEXTURE  schlangespeert {
        SIDES 1;
        SCALE_XY        20,20;
          BMAPS           schlangespeer;
         AMBIENT 0.5;
};

THING schlangespeerthing {
HEIGHT -0.25;

TEXTURE schlangespeert;

};


BMAP kopfab <kopfab.pcx>;


TEXTURE  kopfabt {
        SIDES 1;
        SCALE_XY        35,35;
          BMAPS           kopfab;
         AMBIENT 0.5;
};
THING schlangekopfab {
 HEIGHT -.25;
 TEXTURE kopfabt;
};
