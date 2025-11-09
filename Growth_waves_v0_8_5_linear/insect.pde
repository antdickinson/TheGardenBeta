class Insect {
  PVector pos, prevPos;
  float bodyLength, bodyWidth;
  float angleFacing, t;

  // Leg parameters inside class
  float stepSpeed = 0.5;
  float legBendBase = 35;
  float legBendVar  = 15;
  float legSwingAmplitude = 1.2;
  float legLength1 = 5;
  float legLength2 = 7;
  float upperLegStroke = 3;
  float lowerLegStroke = 1;
  float[] leftLegAnglesDeg  = { 210, 180, 110 };
  float[] rightLegAnglesDeg = { -30, 0, 70 };
  float[] swingLeft  = { 20, 15, 25 };
  float[] swingRight = { 20, 15, 25 };

  // Color parameters
  float hueValue;
  float saturationValue;
  float brightnessValue;
  float alphaValue;
  int    insect_id = int(random(7));

  // Constructor
  Insect(float x, float y, float bLength, float bWidth, float h, float s, float b, float a) {
    pos = new PVector(x, y);
    prevPos = pos.copy();
    bodyLength = bLength;
    bodyWidth  = bWidth;
    t = random(TWO_PI);

    // Initial facing upward
    angleFacing = -HALF_PI;

    // Initial color
    hueValue = h;
    saturationValue = s;
    brightnessValue = b;
    alphaValue = a;
  }

  // External position + rotation control
  void setPosition(float x, float y) {
    prevPos.set(pos);
    pos.set(x, y);
  }

  void setFacingAngle(float a) {
    angleFacing = a;
  }

  // Dynamic color setter
  void setColor(float h, float s, float b, float a) {
    hueValue = h;
    saturationValue = s;
    brightnessValue = b;
    alphaValue = a;

  }

  void update() {
    float distMoved = PVector.dist(pos, prevPos);

    if (distMoved > 0.3) {
      float targetAngle = atan2(pos.y - prevPos.y, pos.x - prevPos.x);
      angleFacing = lerpAngle(angleFacing, targetAngle, 0.2);
      t += stepSpeed;
    }
  }

  void display() {
    pushMatrix();
    translate(pos.x, pos.y);
    rotate(angleFacing - HALF_PI);
    
        // Draw legs
    float[] attachY = { -bodyLength / 4, 0, bodyLength / 4 };
    for (int i = 0; i < 3; i++) {
      drawLegPair(attachY[i], i);
    }

    // Draw body with HSB
    //colorMode(HSB, 360, 100, 100, 255);
    //fill(hueValue, saturationValue, brightnessValue, alphaValue);
    noStroke();
    //ellipse(0, 0, bodyWidth, bodyLength);                      // body
    pushMatrix();
    rotate(radians(180));
    
    tint(0, 0, 255,alphaValue);
    
        switch(insect_id){
      case 0:
        image(insect1, -bodyWidth/2,-bodyLength/2,bodyWidth,bodyLength);
         break;
      case 1:
        image(insect2,-bodyWidth/2,-bodyLength/2,bodyWidth,bodyLength);
        break;
          case 2:
        image(insect3, -bodyWidth/2,-bodyLength/2,bodyWidth,bodyLength);
        break;
          case 3:
        image(insect4, -bodyWidth/2,-bodyLength/2,bodyWidth,bodyLength);
        break;
          case 4:
        image(insect5, -bodyWidth/2,-bodyLength/2,bodyWidth,bodyLength);
        break;
          case 5:
        image(insect6, -bodyWidth/2,-bodyLength/2,bodyWidth,bodyLength); 
        break;
          case 6:
        image(insect7, -bodyWidth/2,-bodyLength/2,bodyWidth,bodyLength); 
        break;
          case 7:
        image(insect8, -bodyWidth/2,-bodyLength/2,bodyWidth,bodyLength); 
        break;
        }
        popMatrix();



    popMatrix();
  }

  void drawLegPair(float yOff, int index) {
    float phaseLeft  = (index == 0 || index == 2) ? 0 : PI;
    float phaseRight = phaseLeft + PI;

    float stepLeft  = sin(t + phaseLeft);
    float stepRight = sin(t + phaseRight);

    float baseAngleLeft  = radians(leftLegAnglesDeg[index]);
    float baseAngleRight = radians(rightLegAnglesDeg[index]);

    float angleLeft1  = baseAngleLeft  + radians(swingLeft[index])  * stepLeft  * legSwingAmplitude;
    float angleRight1 = baseAngleRight - radians(swingRight[index]) * stepRight * legSwingAmplitude;

    float attachXLeft  = -bodyWidth / 4;
    float attachXRight =  bodyWidth / 4;

    drawLeg(attachXLeft,  yOff, angleLeft1,  stepLeft,  true);
    drawLeg(attachXRight, yOff, angleRight1, stepRight, false);
  }

  void drawLeg(float x0, float y0, float upperAngle, float phase, boolean leftSide) {
    float bendBaseRad = radians(legBendBase);
    float bendVarRad  = radians(legBendVar);
    float bend = bendBaseRad + bendVarRad * (-phase);
    if (!leftSide) bend *= -1;

    stroke(hueValue, saturationValue, 0, alphaValue);
    strokeWeight(upperLegStroke);
    float x1 = x0 + cos(upperAngle) * legLength1;
    float y1 = y0 + sin(upperAngle) * legLength1;
    line(x0, y0, x1, y1);

    strokeWeight(lowerLegStroke);
    float lowerAngle = upperAngle + bend;
    float x2 = x1 + cos(lowerAngle) * legLength2;
    float y2 = y1 + sin(lowerAngle) * legLength2;
    line(x1, y1, x2, y2);
  }

  float lerpAngle(float a, float b, float amt) {
    float diff = (b - a + PI) % TWO_PI - PI;
    return a + diff * amt;
  }
}
