

#neue screenversion hat 'x plus 50 zur waffenzentrierung

## fahne
OVLY   fahne1a, <flag1vga.pcx>;
  
OVERLAY fahne1 { POS_X 215 ; POS_Y 240; OVLYS fahne1a; }  

OVLY   fahne2a, <flag3vga.pcx>;
OVERLAY fahne2 { POS_X 215 ; POS_Y 240; OVLYS fahne2a; }  


#####flinte
OVLY   gun1a, <shoot1sv.pcx>;

#OVERLAY gun1x { POS_X 85 ; POS_Y 252; OVLYS gun1a; }  
OVERLAY gun1x { POS_X 270 ; POS_Y 227; OVLYS gun1a; }      #x war 220



OVLY  gun2a, <shoot2sv.pcx>;
#OVERLAY gun2x { POS_X 85 ; POS_Y 220; OVLYS gun2a; }  
OVERLAY gun2x { POS_X 270 ; POS_Y 227; OVLYS gun2a; }  



     

OVLY   mp1a, <mp1sv.pcx>;
#OVERLAY gun1x { POS_X 120 ; POS_Y 343; OVLYS mp1; }    
OVERLAY mp1 { POS_X 250 ; POS_Y 232; OVLYS mp1a; }  

OVLY   mp2a, <mp2sv.pcx>;
#OVERLAY gun1x { POS_X 120 ; POS_Y 343; OVLYS mp2; }    
OVERLAY mp2 { POS_X 250 ; POS_Y 232; OVLYS mp2a; }  


OVLY   harpune1a, <hrpun1vp.pcx>;
#OVERLAY gun1x { POS_X 120 ; POS_Y 336; OVLYS mp1; }    
OVERLAY harpune1 { POS_X 232 ; POS_Y 218; OVLYS harpune1a; }  

OVLY   harpunexa, <hrpuexvp.pcx>;
#OVERLAY gun1x { POS_X 120 ; POS_Y 336; OVLYS mp2; }    
OVERLAY harpunex { POS_X 232 ; POS_Y 218; OVLYS harpunexa; }  

OVLY   harpune2a, <hrpun2vp.pcx>;
#OVERLAY gun1x { POS_X 120 ; POS_Y 336; OVLYS mp2; }    
OVERLAY harpune2 { POS_X 232 ; POS_Y 218; OVLYS harpune2a; }  



#OVLY   88out, <88outsv.pcx>;
OVLY   88out, <n881in.pcx>;
OVERLAY 88outx { POS_X 200 ; POS_Y 144; OVLYS 88out; }  

#OVLY   88spigl, <88splv.pcx>;
OVLY   88spigl, <n8812spg.pcx>;
OVERLAY 88spiglx { POS_X 200 ; POS_Y 144; OVLYS 88spigl; }  


#OVLY   88fire, <88firesv.pcx>;
OVLY   88fire, <n881fire.pcx>;
OVERLAY 88firex { POS_X 200 ; POS_Y 144; OVLYS 88fire; }


#882### #######

OVLY   882out, <s882out.pcx>;
OVERLAY 882outx { POS_X 200 ; POS_Y 239; OVLYS 882out; }  


OVLY   882fire, <s882fire.pcx>;
OVERLAY 882firex { POS_X 200 ; POS_Y 246; OVLYS 882fire; }  



#kleine waffe der 882  oben
OVLY   882oben, <s882oben.pcx>;
OVERLAY 882obenx { POS_X 200 ; POS_Y 246; OVLYS 882oben; }  

#kleine waffe der 882  feuert
OVLY   n882firesmall, <s882fir.pcx>;
OVERLAY 882firesmallx { POS_X 200 ; POS_Y 238; OVLYS n882firesmall; }  
#######

OVLY   killbota, <killbot.pcx>;
OVERLAY killbotss { POS_X 260 ; POS_Y 360; OVLYS killbota; }  

