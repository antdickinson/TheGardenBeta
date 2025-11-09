void gui(){
  
   cp5.addSlider("vinesAmnt")
    .setPosition(1*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 150)
    .setValue(150)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
  
   cp5.addSlider("vineHeight")
    .setPosition(2*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(1, 500)
    .setValue(500)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;

  cp5.addSlider("vineThick")
    .setPosition(3*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0.1, 8)
    .setValue(0.64)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;



  cp5.addSlider("vineTaper")
    .setPosition(4*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 0.02)
    .setValue(0.003)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
    
      cp5.addSlider("vineFade")
    .setPosition(5*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0.01, 2)
    .setValue(0.56)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
    
  cp5.addSlider("vineWiggle")
    .setPosition(6*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 10)
    .setValue(3.53) //2.21
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)

    ;
    
  cp5.addSlider("wiggle_coarse")
    .setPosition(7*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 0.15)
    .setValue(0.03)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
    
  cp5.addSlider("vine_wiggle_fine")
    .setPosition(8*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 10)
    .setValue(0)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
    
    
  cp5.addSlider("leaf_amnt")
    .setPosition(9*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 40)
    .setValue(26)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;

  cp5.addSlider("leafSizeMax")
    .setPosition(10*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 100)
    .setValue(26)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ; 
    
  cp5.addSlider("flower_amnt")
    .setPosition(11*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 20)
    .setValue(16)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
    
    cp5.addSlider("flowerSizeMax")
    .setPosition(12*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 200)
    .setValue(20)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
    
    cp5.addSlider("walker_amnt")
    .setPosition(13*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 1)
    .setValue(0)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
    
   cp5.addSlider("split_amnt")
    .setPosition(14*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 800)
    .setValue(16)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;

  cp5.addSlider("vineSway")
    .setPosition(15*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 0.5)
    .setValue(0.09)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
 
    
  cp5.addSlider("vineSwayWL")
    .setPosition(16*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 2)
    .setValue(0.5)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
 
    cp5.addSlider("audio_sway")
    .setPosition(17*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 30)
    .setValue(0)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
    
    cp5.addSlider("audio_growth")
    .setPosition(18*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 1)
    .setValue(1)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
    
   cp5.addSlider("audio_leaf")
    .setPosition(19*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 1)
    .setValue(0)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
    
   cp5.addSlider("audio_flower")
    .setPosition(20*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 1)
    .setValue(0)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
    
    
    cp5.addSlider("wiggle_fine_audio")
    .setPosition(21*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 10)
    .setValue(0)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
    
   cp5.addSlider("vineColor")
    .setPosition(22*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 100)
    .setValue(60)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
    
  cp5.addSlider("vineSat")
    .setPosition(23*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 100)
    .setValue(50)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
    
  cp5.addSlider("vineLight")
    .setPosition(24*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 100)
    .setValue(100)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;

  cp5.addSlider("vineColorVar")
    .setPosition(25*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 2)
    .setValue(1)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;   
    
    
  cp5.addSlider("flowerHue")
    .setPosition(30*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 100)
    .setValue(0)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ; 
    cp5.addSlider("flowerSat")
    .setPosition(31*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 255)
    .setValue(100)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ; 
    
  cp5.addSlider("flowerColRand")
    .setPosition(32*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 255)
    .setValue(20)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ; 
    
    
    
    
    
    
    
    
    
    
  
  //cp5.addSlider("taperRand")
  //  .setPosition(4*faderSpace, 40)
  //  .setSize(faderWidth, 150)
  //  .setRange(0, 200)
  //  .setValue(128)
  //  .setColorActive(sliderHoverColor)
  //  .setColorForeground(sliderForegroundColor)
  //  .setColorBackground(sliderBackgroundColor)
  //  ;

  cp5.addSlider("vineSpeed")
    .setPosition(26*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0.1, 5)
    .setValue(1.08)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;

  cp5.addSlider("instantFade")
    .setPosition(27*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 3)
    .setValue(0)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
    
  cp5.addSlider("vineDie")
    .setPosition(28*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 150)
    .setValue(16)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
   
   cp5.addSlider("trails")
    .setPosition(29*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(4, 100)
    .setValue(100)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
    
   cp5.addSlider("innerGlow")
    .setPosition(30*faderSpace, 40)
    .setSize(faderWidth, 150)
    .setRange(0, 1)
    .setValue(0)
    .setColorActive(sliderHoverColor)
    .setColorForeground(sliderForegroundColor)
    .setColorBackground(sliderBackgroundColor)
    ;
    

    

        

  
  
}




void keyReleased() {     
                                                                      // Colour presets
         if((key == '1')) {
  cp5.getController("vineColor").setValue(40); 
   }
     if((key == '2')) {
  cp5.getController("vineColor").setValue(50); 
   }
     if((key == '3')) {
  cp5.getController("vineColor").setValue(60); 
   }
     if((key == '4')) {
  cp5.getController("vineColor").setValue(70); 
   }
      if((key == '5')) {
  cp5.getController("vineColor").setValue(80); 
   }
      if((key == '6')) {
  cp5.getController("vineColor").setValue(90); 
   }     
  
  

                                                                       //hiding and showing of GUI
  if (key == 'g' || key == 'G') {

    GuiToggle = !GuiToggle;                                           // This line flips the boolean value
  }

  hideGui = GuiToggle;

  if (hideGui == true)

  {
    cp5.getController("vinesAmnt").hide();
    cp5.getController("vineHeight").hide();
    cp5.getController("vineThick").hide();
   
    cp5.getController("vineSpeed").hide();
    cp5.getController("vineFade").hide(); 
    cp5.getController("vineDie").hide();
    
    cp5.getController("vineWiggle").hide();
    cp5.getController("wiggle_coarse").hide();
    
    cp5.getController("vineColor").hide();
    cp5.getController("vineSat").hide();
    cp5.getController("vineLight").hide(); 
    cp5.getController("vineColorVar").hide();

    cp5.getController("leaf_amnt").hide();
    cp5.getController("leafSizeMax").hide();
    cp5.getController("flower_amnt").hide();
                           cp5.getController("flowerSizeMax").hide();

    cp5.getController("vineSway").hide();
    cp5.getController("vineSwayWL").hide();
    
    cp5.getController("audio_sway").hide();
    cp5.getController("audio_growth").hide();
    cp5.getController("audio_flower").hide();
    cp5.getController("audio_leaf").hide();
    
    cp5.getController("split_amnt").hide();
    cp5.getController("walker_amnt").hide();
    
    cp5.getController("vineTaper").hide();
    
     cp5.getController("instantFade").hide();
     cp5.getController("trails").hide();
     cp5.getController("vine_wiggle_fine").hide();
     cp5.getController("wiggle_fine_audio").hide();
     
     cp5.getController("flowerHue").hide();
     cp5.getController("flowerSat").hide();
     cp5.getController("flowerColRand").hide();
     
     cp5.getController("innerGlow").hide();





    
    
  } else
  {
    cp5.getController("vinesAmnt").show();
    cp5.getController("vineHeight").show();
    cp5.getController("vineThick").show();

    cp5.getController("vineSpeed").show();
    cp5.getController("vineFade").show();
    cp5.getController("vineDie").show();
    
    cp5.getController("vineWiggle").show();
    cp5.getController("wiggle_coarse").show();    
    
    cp5.getController("vineColor").show();
    cp5.getController("vineSat").show();
    cp5.getController("vineLight").show();
    cp5.getController("vineColorVar").show();

    cp5.getController("leaf_amnt").show();
    cp5.getController("leafSizeMax").show();
    cp5.getController("flower_amnt").show();
    cp5.getController("flowerSizeMax").show();
                              
    cp5.getController("vineSway").show();
    cp5.getController("vineSwayWL").show();
    
 
    cp5.getController("audio_sway").show();
    cp5.getController("audio_growth").show();
    cp5.getController("audio_flower").show();
    cp5.getController("audio_leaf").show();
    
    cp5.getController("split_amnt").show();
    cp5.getController("walker_amnt").show();
    
    cp5.getController("vineTaper").show();
    
     cp5.getController("instantFade").show();
     cp5.getController("trails").show();
     cp5.getController("vine_wiggle_fine").show();
     cp5.getController("wiggle_fine_audio").show();
     
     cp5.getController("flowerHue").show();
     cp5.getController("flowerSat").show();
     cp5.getController("flowerColRand").show();
     
     cp5.getController("innerGlow").show();



  }
}

void noteOn(int channel, int pitch, int velocity) {
  // Receive a noteOn
  println();
  println("Note On:");
  println("--------");
  println("Channel:"+channel);
  println("Pitch:"+pitch);
  println("Velocity:"+velocity);
  
  
if(pitch == 1){
  cp5.getController("vineColor").setValue(0); 
}  
//if(pitch == 4){
//  cp5.getController("vineColor").setValue(20); 
//}  
//if(pitch == 7){
//  cp5.getController("vineColor").setValue(30); 
//}  
//if(pitch == 10){
//  cp5.getController("vineColor").setValue(40); 
//}  
if(pitch == 13){
  cp5.getController("vineColor").setValue(50); 
}  
if(pitch == 16){
  cp5.getController("vineColor").setValue(60); 
}  
if(pitch == 19){
  cp5.getController("vineColor").setValue(70); 
}  
if(pitch == 22){
  cp5.getController("vineColor").setValue(80); 
}  


if(pitch == 3){
  cp5.getController("flowerSat").setValue(0); 
}  
if(pitch == 6){
  cp5.getController("flowerSat").setValue(60); 
}  
if(pitch == 9){
  cp5.getController("flowerSat").setValue(100); 
}  
if(pitch == 12){
  cp5.getController("flowerHue").setValue(100); 
}  
if(pitch == 15){
  cp5.getController("flowerHue").setValue(86); 
}  
if(pitch == 18){
  cp5.getController("flowerHue").setValue(80); 
}  
if(pitch == 21){
  cp5.getController("flowerHue").setValue(70); 
}  
if(pitch == 24){
  cp5.getController("flowerHue").setValue(60); 
}  



  
}



void controllerChange(int channel, int number, int value) {

  println();
  println("Controller Change:");
  println("--------");
  println("Channel:"+channel);
  println("Number:"+number);
  println("Value:"+value);



  if(number == 16){
  cp5.getController("vinesAmnt").setValue((value/127.0)*(cp5.getController("vinesAmnt").getMax())); 
  }
  if(number == 20){
  cp5.getController("vineHeight").setValue((value/127.0)*(cp5.getController("vineHeight").getMax())); 
  }
  if(number == 24){
  cp5.getController("vineThick").setValue((value/127.0)*(cp5.getController("vineThick").getMax())); 
  }
  if(number == 28){
  cp5.getController("vineTaper").setValue((value/127.0)*(cp5.getController("vineTaper").getMax())); 
  }
  //if(number == 19){
  //cp5.getController("taperRand").setValue((value/127.0)*(cp5.getController("taperRand").getMax())); 
  //}
  if(number == 46){
  cp5.getController("vineFade").setValue((value/127.0)*(cp5.getController("vineFade").getMax())); 
  }
  
  if(number == 50){
  cp5.getController("vineWiggle").setValue((value/127.0)*(cp5.getController("vineWiggle").getMax())); 
  }
  
  if(number == 54){
  cp5.getController("wiggle_coarse").setValue((value/127.0)*(cp5.getController("wiggle_coarse").getMax())); 
  }
  
  if(number == 58){
  cp5.getController("vine_wiggle_fine").setValue((value/127.0)*(cp5.getController("vine_wiggle_fine").getMax())); 
  }
  
  if(number == 17){
  cp5.getController("leaf_amnt").setValue((value/127.0)*(cp5.getController("leaf_amnt").getMax())); 
  }
  
  if(number == 21){
  cp5.getController("leafSizeMax").setValue((value/127.0)*(cp5.getController("leafSizeMax").getMax())); 
  }

  if(number == 29){
  cp5.getController("flower_amnt").setValue((value/127.0)*(cp5.getController("flower_amnt").getMax())); 
  }
  
  if(number == 47){
  cp5.getController("flowerSizeMax").setValue((value/127.0)*(cp5.getController("flowerSizeMax").getMax())); 
  }

  if(number == 18){
  cp5.getController("vineSway").setValue((value/127.0)*(cp5.getController("vineSway").getMax())); 
  }
  if(number == 22){
  cp5.getController("vineSwayWL").setValue((value/127.0)*(cp5.getController("vineSwayWL").getMax())); 
  }
  
  if(number == 26){
  cp5.getController("audio_sway").setValue((value/127.0)*(cp5.getController("audio_sway").getMax())); 
  }  
  if(number == 30){
  cp5.getController("audio_growth").setValue((value/127.0)*(cp5.getController("audio_growth").getMax())); 
  }  
  if(number == 48){
  cp5.getController("audio_leaf").setValue((value/127.0)*(cp5.getController("audio_leaf").getMax())); 
  }  
  if(number == 52){
  cp5.getController("audio_flower").setValue((value/127.0)*(cp5.getController("audio_flower").getMax())); 
  }  
  

  
  
  
  
  if(number == 19){
  cp5.getController("vineColor").setValue((value/127.0)*(cp5.getController("vineColor").getMax())); 
  }
  if(number == 23){
  cp5.getController("vineSat").setValue((value/127.0)*(cp5.getController("vineSat").getMax())); 
  }
  if(number == 27){
  cp5.getController("vineLight").setValue((value/127.0)*(cp5.getController("vineLight").getMax())); 
  }
  if(number == 31){
  cp5.getController("vineColorVar").setValue((value/127.0)*(cp5.getController("vineColorVar").getMax())); 
  }
  
      if(number == 53){;
  cp5.getController("vineSpeed").setValue((value/127.0)*(cp5.getController("vineSpeed").getMax())); 
  }
        if(number == 57){;
  cp5.getController("instantFade").setValue((value/127.0)*(cp5.getController("instantFade").getMax())); 
  }
  if(number == 61){
  cp5.getController("vineDie").setValue((value/127.0)*(cp5.getController("vineDie").getMax())); 
  }
  if(number == 62){
  cp5.getController("trails").setValue((value/127.0)*(cp5.getController("trails").getMax())); 
  }
  
  
  if(number == 60){
  cp5.getController("innerGlow").setValue((value/127.0)*(cp5.getController("innerGlow").getMax())); 
  }
  
  
  //if(number == 23){
  //cp5.getController("vineWiggle").setValue((value/127.0)*(cp5.getController("vineWiggle").getMax())); 
  //}
 
  



  


  



}
