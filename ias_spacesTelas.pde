import netP5.*;
import oscP5.*;

import traer.physics.*;
import processing.sound.*;
//import codeanticode.syphon.*;

OscP5 oscP5;
//SyphonServer syphonServer;

SoundFile song;
SoundFile sfxTela;

Bola bola;

Tela tela1, tela3, tela5;
TelaSmall tela2, tela4;

Corazon cora1, cora2, cora3, cora4, cora5;

ParticleSystem mundoVirtual;

PImage background;
PFont font;

color clrNegro;
color clrBlanco;

float squareSize;
float squareX;
float squareY;

float bx;
float by;

// normalized input (0–1)
float inputX = 0.5;
float inputY = 0.5;

// toggle
boolean useMouse = true;

// Hand marker from OptiTrack
PVector handMarker;

// -------------------
// Interaction box bounds (hardcoded)
// -------------------
float boxMinX = -1.10; // left edge (cm)-930, 1030, -300
float boxMaxX = 1.10; // right edge 1079, 1150, -300
float boxMinY =  0.00;   // bottom of wall -10, 10, -800
float boxMaxY =  2.15; // top of wall-30, 2130, -510
float boxMinZ = -2.00;  // closest to camera 20, 1350, -20
float boxMaxZ =  7.00;  // farthest from camera 120, 1450, -2050
// Adjust these numbers according to your actual wall location

int telaTimeout = 3000;

int t1Time = -1;
int t2Time = -1;
int t3Time = -1;
int t4Time = -1;
int t5Time = -1;

void setup() {
  size(1920, 1080, P3D);
  smooth();
  ellipseMode(CENTER);
  noCursor();
  colorMode(HSB, 400);
  
  oscP5 = new OscP5(this, 10050);
  //syphonServer = new SyphonServer(this, "Telas Output");
  
  squareSize = min(width, height);
  squareX = (width - squareSize) / 2;
  squareY = (height - squareSize) / 2;
  
  mundoVirtual = new ParticleSystem(0.02, 0.001);
  
  bola = new Bola(mundoVirtual, squareX + squareSize / 2, squareY + squareSize / 2, squareSize / 64, color(#FFFFFF, 99));
  mouseX = width/2;
  mouseY = 2*height/3;  
  
  // Setup telas
  tela1 = new Tela(mundoVirtual, 70, squareX + squareSize * 1/6, squareY + squareSize * 1/16);
  tela2 = new TelaSmall(mundoVirtual, 40, squareX + squareSize * 2/6, squareY + squareSize * 2/16);
  tela3 = new Tela(mundoVirtual, 70, squareX + squareSize * 3/6, squareY + squareSize * 1/16);
  tela4 = new TelaSmall(mundoVirtual, 40, squareX + squareSize * 4/6, squareY + squareSize * 2/16);
  tela5 = new Tela(mundoVirtual, 70, squareX + squareSize * 5/6, squareY + squareSize * 1/16);
  
  // Setup corazones
  cora1 = new Corazon(squareX + squareSize*1/6, squareY + squareSize/10);
  cora2 = new Corazon(squareX + squareSize*2/6, squareY + squareSize/8);
  cora3 = new Corazon(squareX + squareSize*3/6, squareY + squareSize/10);
  cora4 = new Corazon(squareX + squareSize*4/6, squareY + squareSize/8);
  cora5 = new Corazon(squareX + squareSize*5/6, squareY + squareSize/10);
  
  // Repulsions
  tela1.repulsion(mundoVirtual, bola);
  tela2.repulsion(mundoVirtual, bola);
  tela3.repulsion(mundoVirtual, bola);
  tela4.repulsion(mundoVirtual, bola);
  tela5.repulsion(mundoVirtual, bola);
  
  background = loadImage("background.png");
  background.resize(width, height);
  
  font = createFont("AvenirLTStd-Light.otf", width/40);
  textFont(font);
  
  song = new SoundFile(this, "intothesea.mp3");
  song.loop(); 
  
  sfxTela = new SoundFile(this, "sfxTela.mp3");
  
  clrNegro = color(#222222);
  clrBlanco = color(#ffffff);
}

void draw() {
  mundoVirtual.tick();
  
  image(background, 0, 0);
  
  // Check if bola touches corazones
  if (bola.meToco(cora1.getX(), cora1.getY())) {tela1.setColor(#ffffff); sfxTela.play(); t1Time = millis();}
  if (bola.meToco(cora2.getX(), cora2.getY())) {tela2.setColor(#ffffff); sfxTela.play(); t2Time = millis();}
  if (bola.meToco(cora3.getX(), cora3.getY())) {tela3.setColor(#ffffff); sfxTela.play(); t3Time = millis();}
  if (bola.meToco(cora4.getX(), cora4.getY())) {tela4.setColor(#ffffff); sfxTela.play(); t4Time = millis();}
  if (bola.meToco(cora5.getX(), cora5.getY())) {tela5.setColor(#ffffff); sfxTela.play(); t5Time = millis();}
  
  int now = millis();
  
  if (t1Time > 0 && now - t1Time > telaTimeout) { tela1.setColor(clrNegro); t1Time = -1; }
  if (t2Time > 0 && now - t2Time > telaTimeout) { tela2.setColor(clrNegro); t2Time = -1; }
  if (t3Time > 0 && now - t3Time > telaTimeout) { tela3.setColor(clrNegro); t3Time = -1; }
  if (t4Time > 0 && now - t4Time > telaTimeout) { tela4.setColor(clrNegro); t4Time = -1; }
  if (t5Time > 0 && now - t5Time > telaTimeout) { tela5.setColor(clrNegro); t5Time = -1; }
  
  noFill();
  stroke(255, 180);
  strokeWeight(3);
  rect(squareX, squareY, squareSize, squareSize);
  
  // Draw telas
  tela1.dibujar();
  tela2.dibujar();
  tela3.dibujar();
  tela4.dibujar();
  tela5.dibujar();
  
  // Draw corazones
  cora1.dibujar();
  cora2.dibujar();
  cora3.dibujar();
  cora4.dibujar();
  cora5.dibujar();
  
  // -------- INPUT SOURCE --------
  if (useMouse) {
    inputX = constrain((mouseX - squareX) / squareSize, 0, 1);
    inputY = constrain((mouseY - squareY) / squareSize, 0, 1);
  } else if (handMarker != null) {
    updateInputFromHand(handMarker);
  }
  
  // MAP TO SCREEN
  bx = squareX + inputX * squareSize;
  by = squareY + inputY * squareSize;
  
  // APPLY TO BOLA
  bola.particle.position().set(bx, by, 0);
  bola.dibujar();
  
  noStroke();
  println("hand:", handMarker);
  
  // SYPHON OUTPUT
  //syphonServer.sendScreen();
}

// -------- OSC EVENT --------
void oscEvent(OscMessage msg) {

  if (msg.addrPattern().equals("/rigidbody/3/position")) {
    
    handMarker = new PVector(msg.get(0).floatValue(), msg.get(1).floatValue(), msg.get(2).floatValue());
  }
}

// -------- HAND INTERACTION --------
boolean isInsideBox(PVector hand) {
  return hand.x >= boxMinX && hand.x <= boxMaxX &&
         hand.y >= boxMinY && hand.y <= boxMaxY &&
         hand.z >= boxMinZ && hand.z <= boxMaxZ;
}

void updateInputFromHand(PVector hand) {
  if (!isInsideBox(hand)) return;
  
  inputX = map(hand.x, boxMinX, boxMaxX, 0, 1);
  inputY = map(hand.y, boxMinY, boxMaxY, 1, 0);
  
  inputX = constrain(inputX, 0, 1);
  inputY = constrain(inputY, 0, 1);
}

// -------- KEY EVENTS --------
void keyPressed(){    
  if (key == 'R') {
    // Optional reset logic
  }
  
  if (key == 'm' || key == 'M') {
    useMouse = !useMouse;
    println("Mouse input:", useMouse);
  }
}

void keyReleased() {
}
