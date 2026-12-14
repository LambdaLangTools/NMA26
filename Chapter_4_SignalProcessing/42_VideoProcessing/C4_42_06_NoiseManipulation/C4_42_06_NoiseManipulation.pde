import processing.video.*;
Movie movie;
color mainColor = color(255);
float movRatio;
int widthLim, heightLim;
int margin = 20;
color[][] input;
PImage output;
int posX, posY;
float ampX, ampY;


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
  while (!movie.available()) {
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

      int nx = round(noise(i*0.01, frameCount*0.1)*ampX);
      int sampleX = posX+((posX+i+nx)%(widthLim));
      int ny = round(noise(j*0.01, frameCount*0.1)*ampY);
      int sampleY = posY+((j+ny)%(heightLim));

      input[i][j] = get(sampleX, sampleY);
      output.set(i, j, input[i][j]);
    }
  }
  ampX = noise(frameCount*0.1)*widthLim;
  ampY = noise(frameCount*0.1)*heightLim;
}



void movieEvent(Movie m) {
  m.read();
}
