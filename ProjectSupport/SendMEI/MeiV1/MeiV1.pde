import ddf.minim.*;
Minim minim;
AudioPlayer player;
float sndParam;

//~-------------------------------------------------
int typeWidth = 60; // Width of Type Module;
int typeHeight = (int)(typeWidth*1.5); // Height of Type Module;
int colType = 25; // Number of Types in Width;
int rowType = 10; //Number of Types in Height;
//~-------------------------------------------------

int[] pickTypeDesign;

void settings() {
  size(typeWidth*colType, typeHeight*rowType);
  smooth();
  pixelDensity(1);
}

void setup() {
  minim = new Minim(this);
  player = minim.loadFile("elle.mp3");
  background(0);
  setTypeDesign();
  player.loop();
}

void setTypeDesign() {
  pickTypeDesign = new int[colType*rowType];
  for (int i=0; i<pickTypeDesign.length; i++) {
    pickTypeDesign[i] = (int)round(random(-0.5, 3.4));
    println("Type #"+i+" will be of type "+pickTypeDesign[i]+";");
  }
}


void draw() {
  sndParam = map(player.mix.level(), 0, 0.6, 0, 1);
  background(0);
  typeGrid();
  noStroke();
  fill(0, 255-(sndParam*255));
  //rect(0, 0, width, height);
}


void typeGrid() {
  int t = 0;
  for (int i=0; i<width; i+=typeWidth) { // Run across width using typeWidth as step;
    for (int j=0; j<height; j+=typeHeight) { // Run across height using typeHeight as step;
      type(i, j, pickTypeDesign[t]); //Render a type at (i,j);
      t++;
    }
  }
}


void type(int x, int y, int t) {
  stroke(255, map(sin(radians(frameCount*sndParam)), -1, 1, 0, 255));
  if (t==0)typeA(x, y);
  if (t==1)typeB(x, y);
  if (t==2)typeC(x, y);
  if (t==3)typeD(x, y);
}


void typeA(int x, int y) {
  pushMatrix();
  translate(x+typeWidth/2, y+typeHeight/2);
  strokeWeight(8);
  strokeCap(ROUND);

  line(
    -typeWidth/2, -typeHeight/2,
    -typeWidth/2, -typeHeight/2+(sndParam*typeHeight)
    );



  bezier(
    -typeWidth/2, -typeHeight/2,
    (typeWidth/2)*sndParam, -(typeHeight/2)*sndParam,
    -(typeWidth/2)*sndParam, (typeHeight/2)*sndParam,
    (typeWidth/2), (typeHeight/2)

    );


  popMatrix();
}


void typeB(int x, int y) {
  pushMatrix();
  translate(x+typeWidth/2, y+typeHeight/2);
  strokeWeight(8);
  strokeCap(ROUND);

  arc(
    0, -typeHeight/4,
    typeHeight/2, typeHeight/2,
    -HALF_PI, -HALF_PI+(sndParam*PI)
    );

  arc(
    0, typeHeight/4,
    typeHeight/2, typeHeight/2,
    0, HALF_PI+(sndParam*PI)
    );

  popMatrix();
}


void typeC(int x, int y) {
  pushMatrix();
  translate(x+typeWidth/2, y+typeHeight/2);
  strokeWeight(8);
  strokeCap(ROUND);

  line(
    typeHeight/4, typeHeight/4,
    typeHeight/4, typeHeight/4-(sndParam*typeHeight/2)
    );


  line(
    typeHeight/4, typeHeight/4-(sndParam*typeHeight/2),
    typeHeight/4-(sndParam*typeHeight/2), typeHeight/4-(sndParam*typeHeight/2)
    );

  arc(
    0, typeHeight/4,
    typeHeight/2, typeHeight/2,
    0, -HALF_PI+(sndParam*TWO_PI)
    );

  popMatrix();
}


void typeD(int x, int y) {
  pushMatrix();
  translate(x+typeWidth/2, y+typeHeight/2);
  strokeWeight(8);
  strokeCap(ROUND);

  line(
    -typeWidth/2, -typeHeight/2,
    -typeWidth/2, -typeHeight/2+(sndParam*typeHeight)
    );


  popMatrix();
}
