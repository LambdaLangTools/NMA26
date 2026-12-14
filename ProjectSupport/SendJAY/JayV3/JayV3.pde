PImage[] imgs;


boolean switchView = false;
int offsetX, offsetY;

void setup() {
  loadImages();
  size(800, 700, P3D);
  pixelDensity(1);
  background(0);
  smooth();
  offsetX = width/2;
  offsetY = height/2;
}


//Function to load all images and store into array!
void loadImages() {
  int f = 3;
  imgs = new PImage[3];
  for (int i=0; i<imgs.length; i++) {
    imgs[i] = loadImage("img/ruff_"+i+".jpg");
    imgs[i].resize(imgs[i].width/f, imgs[i].height/f);
  }
}




void draw() {
  background(0);
  pushMatrix();

  if (switchView) {
    translate(offsetX, offsetY);
    camControl(0.1); // Set up your rotation;
    grid(50, 10); // Set up your gird;
    //LET US WORK BETWEEN THIS LINE...
  } else {
    translate(offsetX, offsetY,400);
    camFront();
  }


  for (int i=0; i<3; i++) {
    renderImage(imgs[i], (i+1)*5);
  }



  //... AND THIS LINE
  popMatrix();
}


void renderImage(PImage thisImg, float f) {

  strokeWeight(2);
  pushMatrix();
  translate(-thisImg.width/2, -thisImg.height/2);

  for (int i=0; i<thisImg.width; i++) {
    for (int j=0; j<thisImg.height; j++) {


      color thisColor = thisImg.get(i, j);

      float bright = map(brightness(thisColor), 0, 255, 1, mouseX);
      float xwave = map(sin(radians(i+(frameCount*f))), -1, 1, 0, 1);
      float ywave = map(sin(radians(j+(frameCount*-f))), -1, 1, 0, 1);

      float k = bright*xwave*ywave;

      stroke(thisColor);
      point(i, j, k);
    }
  }
  popMatrix();
}


void keyPressed() {
  if (key=='s')switchView=!switchView;
}

void camFront() {
  rotateX(0);
  rotateZ(0);
}


void camControl(float speed) {
  rotateX(radians(65));
  rotateZ(radians(frameCount*speed));
}


void grid(int sz, int res) {
  int len = sz*res;
  int offset = -len/2;


  stroke(255, 0, 0);
  line(0, 0, 0, len/2., 0, 0); // X axis
  stroke(0, 255, 0);
  line(0, 0, 0, 0, len/2., 0); // Y axis
  stroke(0, 0, 255);
  line(0, 0, 0, 0, 0, len/2.); // Z axis

  stroke(255, 64);
  noFill();
  pushMatrix();
  translate(offset, offset);
  for (int i=0; i<sz; i++) {
    beginShape(QUAD_STRIP);
    for (int j=0; j<sz+1; j++) {
      vertex(i*res, j*res);
      vertex((i+1)*res, (j)*res);
    }
    endShape();
  }
  popMatrix();
}
