//~-------------------------------------------------
int tileSide = 80; // Length of Tile Side;
int colTiles = 30; // Number of Tiles in Width;
int rowTiles = 15; //Number of Tiles in Height;
//~-------------------------------------------------
int[] pickTileDesign;
int[] pickTileParam;

void settings() {
  size(colTiles*tileSide, rowTiles*tileSide); //Give an extra pixel (+1) to look gooooood…
  smooth();
  pixelDensity(1);
}

void setup() {
  background(255);
  setTileDesign();
}

void setTileDesign() {
  pickTileDesign = new int[colTiles*rowTiles];
  pickTileParam = new int[colTiles*rowTiles];
  for (int i=0; i<pickTileDesign.length; i++) {
    pickTileDesign[i] = (int)round(random(-0.5, 2.4));
    pickTileParam[i] = (int)round(random(3, 24));
    println("Tile #"+i+" will be of type "+pickTileDesign[i]+" with "+pickTileParam[i]+" as parameter;");
  }
}



void draw() {
  background(255);
  tileGrid();
}


void tileGrid() {
  int t = 0;
  for (int i=0; i<width; i+=tileSide) { // Run across width using tileSide as step;
    for (int j=0; j<height; j+=tileSide) { // Run across height using tileSide as step;
      tile(i, j, pickTileDesign[t], pickTileParam[t]); //Render a tile at (i,j) with the stored type and param;
      t++;
    }
  }
}


void tile(int x, int y, int type, int param) {
  noFill();
  strokeWeight(1);
  stroke(0, 16);
  rect(x, y, tileSide, tileSide);
  strokeWeight(tileSide*0.03);
  if (type==0)tileDesignA(x, y, param);
  if (type==1)tileDesignB(x, y, param);
  if (type==2)tileDesignC(x, y, param);
}


//HERE ARE OUR TILE DESIGNS

void tileDesignA(int x, int y, int param) {
  pushMatrix();
  translate(x+tileSide/2, y+tileSide/2);
  int steps = param;
  stroke(0, 0, 255);
  noFill();
  float a = (TWO_PI/float(steps)); // the angle
  for (int i=0; i<steps; i++) {
    float this_px = cos(i*a)*(tileSide/2);
    float this_py = sin(i*a)*(tileSide/2);
    float next_px = cos((i+1)*a)*(tileSide/2);
    float next_py = sin((i+1)*a)*(tileSide/2);
    float prev_px = cos((i-1)*a)*(tileSide/2);
    float prev_py = sin((i-1)*a)*(tileSide/2);
    bezier(
      prev_px/2, prev_py/2,
      this_px, this_py,
      this_px/2, this_py/2,
      next_px, next_py
      );
  }
  popMatrix();
}

void tileDesignB(int x, int y, int param) {
  pushMatrix();
  translate(x+tileSide/2, y+tileSide/2);
  int steps = param;
  stroke(0, 0, 255);
  noFill();
  float a = (TWO_PI/float(steps)); // the angle
  for (int i=0; i<steps; i++) {
    float this_px = cos(i*a)*(tileSide/2);
    float this_py = sin(i*a)*(tileSide/2);
    float next_px = cos((i+1)*a)*(tileSide/2);
    float next_py = sin((i+1)*a)*(tileSide/2);
    float prev_px = cos((i-1)*a)*(tileSide/2);
    float prev_py = sin((i-1)*a)*(tileSide/2);
    bezier(
      0, 0,
      prev_px, prev_py,
      this_px, this_py,
      next_px, next_py
      );
  }
  popMatrix();
}


void tileDesignC(int x, int y, int param) {
  pushMatrix();
  translate(x+tileSide/2, y+tileSide/2);
  int steps = param;
  stroke(0, 0, 255);
  noFill();
  float a = (TWO_PI/float(steps)); // the angle
  for (int i=0; i<steps; i++) {
    float this_px = cos(i*a)*(tileSide/2);
    float this_py = sin(i*a)*(tileSide/2);
    float next_px = cos((i+1)*a)*(tileSide/2);
    float next_py = sin((i+1)*a)*(tileSide/2);
    float prev_px = cos((i-1)*a)*(tileSide/2);
    float prev_py = sin((i-1)*a)*(tileSide/2);
    bezier(
      prev_px, prev_py,
      this_px/2, this_py/2,
      this_px, this_py,
      next_px/2, next_py/2
      );
  }
  popMatrix();
}
