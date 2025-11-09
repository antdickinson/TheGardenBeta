class myVine {                                           ////////////// MOVE Random VARIABLES IN TO CONSTRUCTOR and set up


///////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////FIELDS/VARIABLES///////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////

  Insect insect;

  int  splitLength = 100;
  float wiggle = random(200000);
  float wiggleFine = random(200000);
  int linebreaks = 550;                                 // Total length of vine
  //int step = 2 + int(random(1));                         // Length of each step
  float thickness ;                                      // Variable for storing dynamic thickness ...Actual thickness assigned within plotpoints method
  float dynamicthickness = 1;
  int leafamnt = 40;
  int floweramnt = 20;
  float[] strkwt = new float[linebreaks];
  float[] x = new float[linebreaks];
  float[] y = new float[linebreaks];
  float[] split1x = new float[splitLength];
  float[] split2x = new float[splitLength];
  float[] split3x = new float[splitLength];
  float[] split4x = new float[splitLength];
  float[] splity = new float[splitLength];
  int[] leafPosition = new int[leafamnt];
  int[] flowerPosition = new int[floweramnt];
  int setColor = 60;
  int setWalkerColor = 0;
  int setColorVar = 0;
  float colrand;
  float setSat = 50;
  float setLightness = 100;
  float taper = 0.03;
  float alph = 255;
  float fade = vineFade + random(2);                    //how long it takes for the line to fade out once it is drawn.... this is changed again within the method
  float counter = -1000 + int(random(1000));
  float _counter;
  float split1counter = 0;
  float split2counter = 0;
  float split3counter = 0;
  float split4counter = 0;
  
  int flowerHueSet = 0;
int flowerSatSet = 0;
int flowerColRand = 0;


  float angle = 0;
  float modAngle = random(100);
  int angleOffset = 0; // int(random(360));
  float angleIncrement = 0;
  float modAmt = 1;
  int sineHeight = int(random(900));
  float sineFreq = 4;                                    // the vertical movemenyt...put to zero for no movement
  int split1Pos = (linebreaks/4)*1;
  int split2Pos = (linebreaks/4)*2;
  int split3Pos = (linebreaks/4)*3;
  int split4Pos = (linebreaks/4)*4;
  float pod1Size = 0;
  float pod2Size = 0;
  float pod3Size = 0;
  float pod4Size = 0;
  int flowerHueVar = 0;
  int walkerOnOff = 0; 
  

  int leaf1Pos = int(random(100));
  float[] leafSize = new float[leafamnt];
  float[] flowerSize = new float[floweramnt];
  float[] leafGrowth = new float[leafamnt];
  float[] flowerGrowth = new float[leafamnt];
  float[] leafSizeModulated = new float[leafamnt]; 
  float[] leafAngle = new float[leafamnt];
  float[] flowerAngle = new float[floweramnt]; 
  int leafSizeRandom = -20+int(random(40));
  int flowerSizeRandom = -20+int(random(40));
  float leaf2Size = 0;
  float leaf3Size = 0;
  float leaf4Size = 0;
  int walkerCount = 0;
  int rotater = int(random(360));
  int _vineID;
  int flower_id;
  int leaf_id;





///////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////CONSTRUCTOR///////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////



  myVine(int myVineHeight,int vineID) {
    //linebreaks = myVineHeight;
    _vineID = vineID;//constructor  - pass in values from controllers here
  }
  
  

///////////////////////////////////////////////////////////////////////////////////////
/////////////////////////////METHODS///////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////

void plotpoints() {

    colrand = random(15);
    flower_id = int(random(16));
    leaf_id = int(random(17));

insect = new Insect(x[0], y[0], 30, 20, 120, 80, 80, alph);
 
    for (int i = 0; i < linebreaks; i++)
    {

      linebreaks = vineHeight;          
      dynamicthickness = vineThick;
      taper = vineTaper;



      fade = vineFade + random(2);                          // smaller number means longer fade time
      alph = 255;
      strkwt[i] = thickness -= taper;                    // line width tapering.  the smaller the number the more gradual the taper and therefor the longer the line


      if (strkwt[i] <= 0.01)              // fail safes to stop the stroke weight and alpha becoming negative
      {
        strkwt[i] =  0.01;
      }

      if (i == 0)
      {
        
        thickness = (dynamicthickness + random(2));
       x[i] = random(width);
        y[i] = height;
      } else
      {
        x[i] = x[i-1] + ( -vineWiggle + (noise(wiggle)*(vineWiggle*2))) + ( - vine_wiggle_fine +(noise(wiggleFine) * (vine_wiggle_fine*2))) ;
        y[i] = y[i-1] - 2;  // the minus number at the end of thios 
    
        wiggle += wiggle_coarse;
        wiggleFine += 0.1;
      }
    }
    
////////////////////////////////////////////////////////////////////////////// 
   
    for (int i = 0; i < splitLength; i++)
    {


      if (i == 0)
      {
        //thickness = (dynamicthickness + random(2));
        split1x[i] = 0; //random(width);
        split2x[i] = 0; //random(width);
        split3x[i] = 0; //random(width);
        split4x[i] = 0; //random(width);
        splity[i] = 0;
      } else
      {
        split1x[i] = split1x[i-1] + ( -vineWiggle + (noise(wiggle)*(vineWiggle*2)))+( - vine_wiggle_fine +(noise(wiggleFine) * (vine_wiggle_fine*2)));
        split2x[i] = split2x[i-1] + (-1*( -vineWiggle + (noise(wiggle)*(vineWiggle*2))))+( - vine_wiggle_fine +(noise(wiggleFine) * (vine_wiggle_fine*2)));
        split3x[i] = split3x[i-1] + ( -vineWiggle + (noise(wiggle)*(vineWiggle*2)))+( - vine_wiggle_fine +(noise(wiggleFine) * (vine_wiggle_fine*2)));
        split4x[i] = split4x[i-1] + (-1*( -vineWiggle + (noise(wiggle)*(vineWiggle*2))))+( - vine_wiggle_fine +(noise(wiggleFine) * (vine_wiggle_fine*2)));
        splity[i] = splity[i-1] - 2;//int(random(step));    // sort this out....slowing things down
        wiggle += 0.01;
        wiggleFine += 1;
      }
    }
    
//////////////////////////////////////////////////////////////////////////////   
    
      

    for (int i = 0; i < leafamnt; i ++) {

      leafPosition[i] = ((linebreaks/leafamnt+1)*i) + (int(random(linebreaks/leafamnt+1)));//leafPosition[i] = 20 + ((vineHeight/leafamnt)*i) + (-20+int(random(40)));
  
    }
    
        for (int i = 0; i < floweramnt; i ++) {

      flowerPosition[i] = ((linebreaks/floweramnt+1)*i) + (int(random(linebreaks/floweramnt+1)));// flowerPosition[i] = 20 + ((vineHeight/floweramnt)*i) + (-20+int(random(40)));
      flowerAngle[i] = radians(-67+random(135));
    }


    for (int i = 0; i < leafamnt; i ++) {

      leafAngle[i] = 270;
    }
    
  split1Pos = (linebreaks/4)*1;
  split2Pos = (linebreaks/4)*2;
  split3Pos = (linebreaks/4)*3;
  split4Pos = (linebreaks/4)*4;
    
    
    
  }
  
  
  


void update() {
  
    //fade = vineFade + random(2);


    if (alph > 0) {
      display();
    } else {

      if ((alph <= 0) && (_vineID < vineDie)) {
        this.plotpoints();
        fade = vineFade + random(2);
        counter = 0;
        pod1Size = 0;
        pod2Size = 0;
        pod3Size = 0;
        pod4Size = 0;
        walkerCount = 0;
        split1counter = 0;
        split2counter = 0;
        split3counter = 0;
        split4counter = 0;
        walkerOnOff = walker_amnt;
  split1Pos = (linebreaks/5)*1;
  split2Pos = (linebreaks/5)*2;
  split3Pos = (linebreaks/5)*3;
  split4Pos = (linebreaks/5)*4;
  
        leafamnt = leaf_amnt;
        floweramnt = flower_amnt;
        leafSizeRandom = -20+int(random(40));
        flowerHueVar = ((-flowerColRand/2) + int(random(flowerColRand)));
        flowerHueSet = flowerHue;
        flowerSatSet = flowerSat;
     
          //flowerSat = 50;

        for (int i =0; i < leafamnt; i++) {
          leafSize[i] = 0;
          leafGrowth[i] = 0;
          leafAngle[i] = 270;
        }
        
         for (int i =0; i < floweramnt; i++) {
          flowerSize[i] = 0;
          flowerGrowth[i] = 0;
          flowerAngle[i] = radians(-67+random(135));
        }
        
        setColor = vineColor;
        setSat = vineSat;
        setLightness = vineLight;
        setColorVar = vineColorVar;
      } else {
        if ((alph <= 0) && (_vineID > vineDie)) {
          alph = 0;
        }
      }
    }
  }











void display() {

    

    if (keyPressed) {
      if ((key == 'r') ||(key =='R')) {
        alph =0 ;
      }
    }


    counter += vineSpeed ;
    _counter = counter + (volume*audio_growth);
    



    for (int i = 0; i < _counter; i++) {

      if (i >=1)
      {
        if (_counter >= (linebreaks-1)) {

          _counter = (linebreaks -1);
        }
        
        //pushMatrix();
        
        //rotate(radians(rotater));
        
        stroke(setColor+(colrand*setColorVar), setSat, setLightness, alph);
        strokeWeight(strkwt[i]);
        line(x[i-1], y[i-1], x[i], y[i]);
        
        stroke(0,0,100, alph * innerGlow);
        //stroke(setColor+(colrand*setColorVar), setSat/1.5, setLightness, alph);
        line(x[i-1], y[i-1], x[i], y[i]);
        
        //popMatrix();
        
             
      }
    }
    
      

    
        pushMatrix();

        //rotate(radians(rotater));
  leaf1();
    if (counter >= split1Pos)
    {
      split1();
    }
    if (counter >= split2Pos)
    {
      split2();
    }

    if (counter >= split3Pos)
    {
      split3();
    }

    if (counter >= split4Pos)
    {
      split4();
    }
 flower2();
        popMatrix();
        
    

    //////////////////////////////////WALKER//////////////////////
    if(walkerOnOff ==1){
    if (counter >= split1Pos) {
      noStroke();
      fill(setWalkerColor, 0, 100, alph);
      //ellipse(x[walkerCount], y[walkerCount], 20, 20);
  insect.setPosition(x[walkerCount], y[walkerCount]);
  insect.setColor(setWalkerColor, 0, 100, alph);
  insect.update();
  insect.display();
        walkerCount ++;
   
      
     
    }
    }


    alph -= fade+instantFade;
    
    if (alph < 0){
      alph = 0;
    }
  }


void sineWobble() {

    angle = 0 + angleIncrement;

    for (int i = 0; i < linebreaks; i++)
    {
      modAmt = i/10;  //divided by here is the incremental movement

      float rad = radians(angle+angleOffset);
      float modulate = radians(modAngle);

      x[i]=x[i]+ (vineSway *(sin(rad)*(((modAmt + (volume*audio_sway))/10)*sin(modulate)))); //+ (volume*audio_sway)


      angle+= vineSwayWL;
      modAngle += 0.001;    //  speed of modulatiion....lower the number the lower the speed
    }

    angleIncrement += sineFreq;
}








void split1() {

  split1counter += vineSpeed /2;
    
            for (int i = 0; i < split1counter; i++) {

      if (i >=1)                                    // counter needs to tie in with splitpoint
      {
        if (split1counter >= (splitLength-1)) {

          split1counter = (splitLength-1);
        }
        

        
        
        pushMatrix();
        
        translate(x[split1Pos],y[split1Pos]);
        
        stroke(setColor+(colrand*setColorVar), setSat, setLightness, alph);
        strokeWeight(strkwt[i]);
        line(split1x[i-1], splity[i-1], split1x[i], splity[i]);

        popMatrix();
        
             
      }



  }
}

void split2() {
  
    split2counter += vineSpeed /2;
    
            for (int i = 0; i < split2counter; i++) {

      if (i >=1)                                    // counter needs to tie in with splitpoint
      {
        if (split2counter >= (splitLength-1)) {

          split2counter = (splitLength-1);
        }
        
        pushMatrix();
        
        translate(x[split2Pos],y[split2Pos]);
        
        stroke(setColor+(colrand*setColorVar), setSat, setLightness, alph);
        strokeWeight(strkwt[i]);
        line(split2x[i-1], splity[i-1], split2x[i], splity[i]);
        
        popMatrix();
        
             
      }
       }
  }

void split3() {
    
        split3counter += vineSpeed /2;
    
            for (int i = 0; i < split3counter; i++) {

      if (i >=1)                                    // counter needs to tie in with splitpoint
      {
        if (split3counter >= (splitLength-1)) {

          split3counter = (splitLength-1);
        }
        
        pushMatrix();
        
        translate(x[split3Pos],y[split3Pos]);
        
        stroke(setColor+(colrand*setColorVar), setSat, setLightness, alph);
        strokeWeight(strkwt[i]);
        line(split3x[i-1], splity[i-1], split3x[i], splity[i]);

        popMatrix();
        
             
      }
        }
  }

void split4() {

  split4counter += vineSpeed /2;
    
            for (int i = 0; i < split4counter; i++) {

      if (i >=1)                                    // counter needs to tie in with splitpoint
      {
        if (split4counter >= (splitLength-1)) {

          split4counter = (splitLength-1);
        }
        
        pushMatrix();
        
        translate(x[split4Pos],y[split4Pos]);
        
        stroke(setColor+(colrand*setColorVar), setSat, setLightness, alph);
        strokeWeight(strkwt[i]);
        line(split4x[i-1], splity[i-1], split4x[i], splity[i]);

        
        popMatrix();
        
             
      }
        }
}



void leaf1() {

    for (int i = 0; i < leafamnt; i++)
    {

      if (counter >= leafPosition[i])
      {
        if (leafSize[i] < (leafSizeMax+leafSizeRandom))
        {
          leafGrowth[i] += (vineSpeed/2);//0.2;
          
        }
        //sum[leafFFTBand] += (fft.spectrum[leafFFTBand] - sum[leafFFTBand]) * smoothingFactor;
        leafSize[i] = leafGrowth[i] + (volume*audio_leaf);               ////////////////////////////AUDIO LEAF SIZE

        pushMatrix();
        translate(x[leafPosition[i]], y[leafPosition[i]]);

        if (i % 2 == 0) {
           
          rotate(radians(leafAngle[i]));
          scale(1, 1);
          if (leafAngle[i] < 360) {
            leafAngle[i] += vineSpeed/3 ; //0.2
          }
        } else {
    
          rotate(radians(leafAngle[i]));
           scale(1, -1);
          if (leafAngle[i] > 180) {
            leafAngle[i] -= vineSpeed/3 ; //0.2 ;
          }
        }

        tint(setColor+(colrand*setColorVar), setSat, setLightness, alph);

    switch(leaf_id){
      case 0:
        image(leaf19, 0, 0 - (leafSize[i]/2), leafSize[i]*1.5, leafSize[i]);
        break;
      case 1:
        image(leaf2, 0, 0 - (leafSize[i]/2), leafSize[i]*1.5, leafSize[i]);    
        break;
      case 2:
          image(leaf3, 0, 0 - (leafSize[i]/2), leafSize[i]*1.5, leafSize[i]);   
        break;
      case 3:
          image(leaf4, 0, 0 - (leafSize[i]/2), leafSize[i]*1.5, leafSize[i]); 
        break;
      case 4:
          image(leaf5, 0, 0 - (leafSize[i]/2), leafSize[i]*1.5, leafSize[i]);   
        break;
      case 5:
         image(leaf6, 0, 0 - (leafSize[i]/2), leafSize[i]*1.5, leafSize[i]);    
        break;
      case 6:
         image(leaf7, 0, 0 - (leafSize[i]/2), leafSize[i]*1.5, leafSize[i]);    
        break;
       case 7:
         image(leaf8, 0, 0 - (leafSize[i]/2), leafSize[i]*1.5, leafSize[i]);    
        break;
       case 8:
         image(leaf9, 0, 0 - (leafSize[i]/2), leafSize[i]*1.5, leafSize[i]);    
        break;
       case 9:
         image(leaf10, 0, 0 - (leafSize[i]/2), leafSize[i]*1.5, leafSize[i]);    
        break;
       case 10:
         image(leaf11, 0, 0 - (leafSize[i]/2), leafSize[i]*1.5, leafSize[i]);    
        break;
       case 11:
         image(leaf12, 0, 0 - (leafSize[i]/2), leafSize[i]*1.5, leafSize[i]);    
        break;
       case 12:
         image(leaf13, 0, 0 - (leafSize[i]/2), leafSize[i]*1.5, leafSize[i]);    
        break;
       case 13:
         image(leaf14, 0, 0 - (leafSize[i]/2), leafSize[i]*1.5, leafSize[i]);    
        break;
       case 14:
         image(leaf15, 0, 0 - (leafSize[i]/2), leafSize[i]*1.5, leafSize[i]);    
        break;
       case 15:
         image(leaf16, 0, 0 - (leafSize[i]/2), leafSize[i]*1.5, leafSize[i]);    
        break;
        case 16:
         image(leaf17, 0, 0 - (leafSize[i]/2), leafSize[i]*1.5, leafSize[i]);    
        break;
        case 17:
         image(leaf18, 0, 0 - (leafSize[i]/2), leafSize[i]*1.5, leafSize[i]);    
        break;
   
    } 
        popMatrix();
      }
    }
}



  
void flower2() {

    for (int i = 0; i < floweramnt; i++)
    {

      if (counter >= flowerPosition[i])
      {
        if (flowerSize[i] < flowerSizeMax+flowerSizeRandom)
        {
          flowerGrowth[i] += (vineSpeed/2);//0.4;
          
        }
        flowerSize[i] = flowerGrowth[i] + (volume*audio_flower);

        pushMatrix();
      
        translate(x[flowerPosition[i]], y[flowerPosition[i]]);
          rotate(flowerAngle[i]);
          


    tint(flowerHueSet + flowerHueVar, flowerSatSet, 255, alph);

    switch(flower_id){
      case 0:
        image(flower1, 0 - (flowerSize[i]/2), 0 - (flowerSize[i]/2), flowerSize[i], flowerSize[i]);
         break;
      case 1:
        image(flower2, 0 - (flowerSize[i]/2), 0 - (flowerSize[i]/2), flowerSize[i], flowerSize[i]);      
        break;
      case 2:
          image(flower3, 0 - (flowerSize[i]/2), 0 - (flowerSize[i]/2), flowerSize[i], flowerSize[i]);    
        break;
      case 3:
          image(flower4, 0 - (flowerSize[i]/2), 0 - (flowerSize[i]/2), flowerSize[i], flowerSize[i]);    
        break;
      case 4:
          image(flower5, 0 - (flowerSize[i]/2), 0 - (flowerSize[i]/2), flowerSize[i], flowerSize[i]);    
        break;
      case 5:
         image(flower6, 0 - (flowerSize[i]/2), 0 - (flowerSize[i]/2), flowerSize[i], flowerSize[i]);     
        break;
      case 6:
         image(flower7, 0 - (flowerSize[i]/2), 0 - (flowerSize[i]/2), flowerSize[i], flowerSize[i]);     
        break;
      case 7:
         image(flower8, 0 - (flowerSize[i]/2), 0 - (flowerSize[i]/2), flowerSize[i], flowerSize[i]);     
        break;
      case 8:
            image(flower9, 0 - (flowerSize[i]/2), 0 - (flowerSize[i]/2), flowerSize[i], flowerSize[i]);  
        break;
      case 9:
           image(flower10, 0 - (flowerSize[i]/2), 0 - (flowerSize[i]/2), flowerSize[i], flowerSize[i]);   
        break;
      case 10:
           image(flower11, 0 - (flowerSize[i]/2), 0 - (flowerSize[i]/2), flowerSize[i], flowerSize[i]);   
        break;
      case 11:
            image(flower12, 0 - (flowerSize[i]/2), 0 - (flowerSize[i]/2), flowerSize[i], flowerSize[i]);  
        break;
      case 12:
            image(flower13, 0 - (flowerSize[i]/2), 0 - (flowerSize[i]/2), flowerSize[i], flowerSize[i]);  
        break;
      case 13:
          image(flower14, 0 - (flowerSize[i]/2), 0 - (flowerSize[i]/2), flowerSize[i], flowerSize[i]);    
        break;
      case 14:
          image(flower15, 0 - (flowerSize[i]/2), 0 - (flowerSize[i]/2), flowerSize[i], flowerSize[i]);    
        break;  
      case 15:
          image(flower16, 0 - (flowerSize[i]/2), 0 - (flowerSize[i]/2), flowerSize[i], flowerSize[i]);    
        break;  
      case 16:
          image(flower17, 0 - (flowerSize[i]/2), 0 - (flowerSize[i]/2), flowerSize[i], flowerSize[i]);    
        break;  
    } 
        popMatrix();
      }
    }
}  
  
  
  
  
}
