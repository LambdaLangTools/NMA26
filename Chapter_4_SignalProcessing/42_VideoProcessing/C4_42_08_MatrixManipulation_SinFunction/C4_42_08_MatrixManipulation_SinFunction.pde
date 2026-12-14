import processing.video.*;
Movie movie;
color mainColor = color(255);
float movRatio;
int widthLim, heightLim;
int margin = 20;
color[][] input;
PImage output;
int posX, posY;



void setup() {
  fullScreen();
  background(mainColor);
  pixelDensity(1);
  loader();
  posX = margin;
  posY = height/2-(heightLim/2);
}


void loader() {
  movie = new Movie(this, "horses.mp4");
  movie.loop();
  print("Loading video file ");
  while (movie.width==0) {
    print(".");
  }
  println(" DONE");
  movRatio = movie.height/float(movie.width);
  input = new color[movie.width][movie.height];
  widthLim = int((width/2)-1.5*margin);
  heightLim = int(widthLim*movRatio);
  output = createImage(widthLim, heightLim, RGB);
  for (int i=0; i<widthLim; i++) {
    for (int j=0; j<heightLim; j++) {
      input[i][j] = mainColor;
      output.set(i, j, mainColor);
    }
  }
  fill(0);
}

void draw() {
  background(mainColor);
  image(movie, posX, posY, widthLim, heightLim);
  image(output, width/2+(margin*0.5), posY, widthLim, heightLim);
  for (int i=0; i<widthLim; i++) {
    for (int j=0; j<heightLim; j++) {
      int sampleX = posX+i; 
      int sampleY = posY+j;
      input[i][j] = get(sampleX, sampleY);
      float sinR = map(sin(radians(red(input[i][j])*10)+frameCount*0.5), -1, 1, 0, red(input[i][j]));
      float sinG = map(sin(radians(green(input[i][j])*20)+frameCount*0.5+HALF_PI), -1, 1, 0, green(input[i][j]));
      float sinB = map(sin(radians(blue(input[i][j])*40)+frameCount*0.5+PI), -1, 1, 0, blue(input[i][j]));
      output.set(i, j, color(sinR, sinG, sinB));
    }
  }
}

void movieEvent(Movie m) {
  m.read();
}
