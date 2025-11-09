import themidibus.*; 
import controlP5.*;
import codeanticode.syphon.*;
import processing.sound.*;

AudioIn input;
Amplitude loudness;
FFT fft;
SyphonServer server;
ControlP5 cp5;
MidiBus myBus; 
Slider abc;

PImage leaf1, leaf2,leaf3,leaf4,leaf5,leaf6,leaf7,leaf8,leaf9,leaf10,leaf11,leaf12,leaf13,leaf14,leaf15,leaf16,leaf17,leaf18, leaf19;
PImage flower1, flower2, flower3, flower4, flower5, flower6, flower7, flower8, flower9, flower10, flower11, flower12, flower13, flower14, flower15,  flower16, flower17;
PImage insect1,insect2,insect3,insect4,insect5,insect6,insect7,insect8;

int bands = 16;
float smoothingFactor = 0.1;
float[] sum = new float[bands];

int channel = 0;
int number = 0;
int value = 90;
int sliderForegroundColor = color(100, 100, 80, 100);
int sliderBackgroundColor = color(100, 100, 50, 100);
int sliderHoverColor = color(100, 100, 100, 100);
int sliderValue = 100;
int faderSpace = 50;
int faderWidth = 10;
boolean hideGui = false;
boolean GuiToggle = false;

//////////////////////// VARIABLE STORAGE FOR SLIDERS //////////////////////////////////////////////////////////////////////////////////


int swayFFTBand = 1;
int growFFTBand = 1;
int leafFFTBand = 1;
int flowerFFTBand = 1;
int wiggleFFTBand = 1;

int vineHeight = 500;          
float vineThick = 2;
float vineFade = 1.1;
float instantFade = 0;
float vineTaper = 0.03;
float vineSpeed = 0.3;
int vineColor = 60;
int vineSat = 50;
int vineLight = 100;
int vineColorVar = 0;
float vineWiggle = 2;
float wiggle_coarse = 0.01;
float vine_wiggle_fine = 2;
float wiggle_fine_audio = 0;
int vinesAmnt = 1;
float vineSway = 0;
float vineSwayWL = 0.1;
float audio_leaf = 0;
float audio_flower = 0;
float audio_sway = 0;
float audio_growth = 0;
float leafSizeMax = 200;
float flowerSizeMax = 200;
int flowerHue = 0;
int flowerSat = 0;
int walker_amnt = 0;

float innerGlow = 0;

//float podSizeMax = 100;
int leaf_amnt = 22;
int flower_amnt = 15;
//int flower_amnt = ;
int vineDie = 800;
int trails = 100;

float inputLevel = 30;
float volume;

myVine[] vines1 = new myVine[400];

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

void setup()
{
  //hint(DISABLE_DEPTH_TEST);
  frameRate(25);
  pixelDensity(1);
  //println(pixelDensity);
  size(1920, 1000,P2D);
  //fullScreen();
  colorMode(HSB, 100);
  blendMode(BLEND);
  //smooth();
  noSmooth();
  background(0, 0, 0);
  
  input = new AudioIn(this, 0);
  input.start();
  loudness = new Amplitude(this);
  loudness.input(input);
  
    fft = new FFT(this, bands);
  fft.input(input);
  
  cp5 = new ControlP5(this);
  gui();  
  MidiBus.list();                    
  myBus = new MidiBus(this, 1, -1); 
  leaf1 = loadImage("leaf1.png");
  leaf2 = loadImage("leaf2.png");
  leaf3 = loadImage("leaf3.png");
  leaf4 = loadImage("leaf4.png");
  leaf5 = loadImage("leaf5.png");
  leaf6 = loadImage("leaf6.png");
  leaf7 = loadImage("leaf7.png");
  leaf8 = loadImage("leaf8.png");
  leaf9 = loadImage("leaf9.png");
  leaf10 = loadImage("leaf10.png");
  leaf11 = loadImage("leaf11.png");
  leaf12 = loadImage("leaf12.png");
  leaf13 = loadImage("leaf13.png");
  leaf14 = loadImage("leaf14.png");
  leaf15 = loadImage("leaf15.png");
  leaf16 = loadImage("leaf16.png");
  leaf17 = loadImage("leaf17.png");
  leaf18 = loadImage("leaf18.png");
  leaf19 = loadImage("leaf19.png");
  
  flower1 = loadImage("flower1.png");
  flower2 = loadImage("flower2.png");
  flower3 = loadImage("flower3.png");
  flower4 = loadImage("flower4.png");
  flower5 = loadImage("flower5.png");
  flower6 = loadImage("flower6.png");
  flower7 = loadImage("flower7.png");
  flower8 = loadImage("flower8.png");
  flower9 = loadImage("flower9.png");
  flower10 = loadImage("flower10.png");
  flower11 = loadImage("flower11.png");
  flower12 = loadImage("flower12.png");
  flower13 = loadImage("flower13.png");
  flower14 = loadImage("flower14.png");
  flower15 = loadImage("flower15.png");
  flower16 = loadImage("flower16.png");
  flower17 = loadImage("flower17.png");
  
  insect1 = loadImage("insect1.png");
  insect2 = loadImage("insect2.png");
  insect3 = loadImage("insect3.png");
  insect4 = loadImage("insect4.png");
  insect5 = loadImage("insect5.png");
  insect6 = loadImage("insect6.png");
  insect7 = loadImage("insect7.png");
  insect8 = loadImage("insect8.png");
 


  for (int i = 0; i < vines1.length; i++)
  {
    vines1[i] = new myVine(vineHeight,i);                           //initiate/create vine objects
    vines1[i].plotpoints();                                         //plot points within objects
  }
  
  
    server = new SyphonServer(this, "Processing Syphon");   
    
}


////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

void draw()
{
  println(frameRate);
  //background(0, 0, 0);
  fill(0,0,0,trails);
  rect(-2,-2,width+3,height+3);

  input.amp(inputLevel);
  volume = loudness.analyze();
  
  fft.analyze();
  
    for (int i = 0; i < bands; i++) {
    // Smooth the FFT spectrum data by smoothing factor
    sum[i] += (fft.spectrum[i] - sum[i]) * smoothingFactor;
  }

  //pushMatrix();                                                        // PushMatrix - change origin position to center of display window
  //translate(width/2,height/2);

  for (int i = 0; i < vinesAmnt; i++)
  {
    vines1[i].update();
    vines1[i].sineWobble();
  }
  
  //popMatrix();
  
  //stroke(255);
 
  // color col;
  
  //if(get(mouseX* pixelDensity,mouseY* pixelDensity) != color(0,0,0))
  //{col = color(0,255,255);}
  //else
  //{col = color(100,0,255);}
  ////println(hex(get(mouseX* pixelDensity,mouseY* pixelDensity)));
  //fill(col);
  //rect(mouseX,mouseY,50,50);
  
  server.sendScreen();
  
}
