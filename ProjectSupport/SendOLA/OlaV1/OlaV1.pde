//~-------------------------------------------------
int tileSide = 80; // Length of Tile Side;
int colTiles = 12; // Number of Tiles in Width;
int rowTiles = 7; //Number of Tiles in Height;
//~-------------------------------------------------

void settings() {
  size(colTiles*tileSide+1, rowTiles*tileSide+1); //Give an extra pixel (+1) to look gooooood…
  smooth();
  pixelDensity(1);
}

void setup() {
  background(255);
}


void draw() {
  background(255);
  tileGrid();
}


void tileGrid() {
  for (int i=0; i<width; i+=tileSide) { // Run across width using tileSide as step;
    for (int j=0; j<height; j+=tileSide) { // Run across height using tileSide as step;
      tile(i, j); //Render a tile at (i,j);
    }
  }
}


void tile(int x, int y) {
  noFill();
  stroke(0, 16);
  rect(x, y, tileSide, tileSide);
  tileDesignA(x, y);
}


void tileDesignA(int x, int y) {
  pushMatrix();
  translate(x+tileSide/2, y+tileSide/2);
  int steps = mouseX;
  stroke(0,0,255);
  noFill();
  float a = (TWO_PI/float(steps)); // the angle
  for (int i=0; i<steps; i++) {
    
    
    
    
    
    float this_px = cos(i*a)*(tileSide/2);
    float this_py = sin(i*a)*(tileSide/2);
    
    float next_px = cos((i+1)*a)*(tileSide/2);
    float next_py = sin((i+1)*a)*(tileSide/2);
    
    float prev_px = cos((i-1)*a)*(tileSide/2);
    float prev_py = sin((i-1)*a)*(tileSide/2);
    
    
    
    //line(0, 0, px, py);

    bezier(
      0, 0,
      prev_px, prev_py,
      this_px, this_py,
      next_px, next_py
      );
  }



  popMatrix();
}
