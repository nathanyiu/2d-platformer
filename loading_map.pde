import fisica.*;
PImage map;
PImage brick, lava, ladder, ice, spike;
PImage trampDown, trampMid, trampUp;
PImage bridgeWest, bridgeMiddle, bridgeEast;
PImage treeEast, treeNormal, treeWest, tree_Trunk, treeIntersect;
PImage goomba0,goomba1;
int gridSize = 35;
float zoom = 1;
color black, grey, red, green, blue, orange, yellow, trampGreen, spikeGrey;
color treeE, tree, treeMid, treeW, treeTrunk, treeInter;
color bridgeE, bridgeMid, bridgeW;
boolean wKey, aKey, sKey, dKey, iKey, jKey, kKey, lKey;
ArrayList <trampoline> tramps;
ArrayList <lava> lavas;
ArrayList <bridge> bridges;
ArrayList <hitBox> hitBoxes;
ArrayList <goomba> goombas;
goomba goomba;
hitBox playBottom, sideHB;
FWorld world;
FBox spikes;
trampoline tramp;
lava lav;
bridge br;
FPlayer player1;
void setup() {
  Fisica.init(this);
  world = new FWorld(-25000, -25000, 25000, 25000);
  world.setGravity(0, 900);
  size(800, 800);
  map = loadImage("map 1.png");
  tramps = new ArrayList();
  lavas = new ArrayList();
  bridges = new ArrayList();
  hitBoxes = new ArrayList();
  goombas = new ArrayList();
  png();
  colors();
  worldGenerate();
  makePlayer();
  makeEnemies();
}

void makeEnemies() {
  goomba = new goomba(200, 700);
  world.add(goomba);
  goombas.add(goomba);
}

void makePlayer() {
  player1 = new FPlayer();
  playBottom = new hitBox(player1.getX(), player1.getY()+12.5);
  world.add(player1);
  world.add(playBottom);
  hitBoxes.add(playBottom);
}

void draw() {

  background(255);
  drawWorld();
  player1.act();
  for (int i = 0; i < goombas.size(); i++) {
    goombas.get(i).act();
  }
  for ( int i = 0; i < hitBoxes.size(); i++) {
    hitBoxes.get(i).act();
  }
  for (int i = 0; i < tramps.size(); i++) {
    tramps.get(i).act();
  }
  for (int i = 0; i < lavas.size(); i++) {
    lavas.get(i).act();
  }
  for (int i = 0; i < bridges.size(); i++) {
    bridges.get(i).act();
  }
}
void drawWorld() {
  pushMatrix();
  translate(-player1.getX()*zoom+width/2, -player1.getY()*zoom+height/2);
  scale(zoom);
  world.step();
  world.draw();
  popMatrix();
}






void keyPressed() {

  if (key == 'a' || key == 'A') {
    aKey = true;
    player1.current = player1.runLeft;
  }
  if (key == 's' || key == 'S') sKey = true;
  if (key == 'd' || key == 'D') {
    dKey = true;
    player1.current = player1.runRight;
  }
  if (key == 'w' || key == 'W') {
    wKey = true;
  }
  if (key == 'i' || key == 'I') iKey = true;
  if (key == 'j' || key == 'J') jKey = true;
  if (key == 'k' || key == 'K') kKey = true;
  if (key == 'l' || key == 'L') lKey = true;
}

void keyReleased() {

  if (key == 'a' || key == 'A') {
    aKey = false;
    player1.current = player1.idl;
  }
  if (key == 's' || key == 'S') sKey = false;
  if (key == 'd' || key == 'D') {
    dKey = false;
    player1.current = player1.idl;
  }
  if (key == 'w' || key == 'W') {
    player1.current = player1.idl;
    wKey = false;
  }
  if (key == 'i' || key == 'I') iKey = false;
  if (key == 'j' || key == 'J') jKey = false;
  if (key == 'k' || key == 'K') kKey = false;
  if (key == 'l' || key == 'L') lKey = false;
}
