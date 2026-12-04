import processing.sound.*;
PImage puzzleArt;
PImage [] pieces = new PImage[65];
PuzzlePiece [] puzzlePieces = new PuzzlePiece[65];
float[] pieceX = new float[65];
float[] pieceY = new float[65];
float[] correctX = new float[65];
float[] correctY = new float[65];
boolean moving = false;
int pieceSelected = -1;
boolean[] snapped = new boolean[65];
boolean puzzleComplete = false;
SoundFile music;
boolean musicStarted = false;

void setup()
{
  size(750, 750);
  puzzleArt = loadImage("artworkfinal.png");
  music = new SoundFile(this, "puzzle instrumental.mp3");
  int pieceNum = 0;
  for (int i = 0; i < 65; i++) {
    puzzlePieces[i] = new PuzzlePiece();
    puzzlePieces[i].x = pieceX[i];
    puzzlePieces[i].y = pieceY[i];
    puzzlePieces[i].snapped = false;
  }
  for (int row = 0; row < 5; row++)
  {
    for (int column = 0; column < 13; column++)
    {
      pieces[pieceNum] = puzzleArt.get(column * 83, row * 216, 83, 216);
      correctX[pieceNum] = 20 + (column * 55);
      correctY[pieceNum] = 20 + (row * 140);
      puzzlePieces[pieceNum].correctX = correctX[pieceNum];
      puzzlePieces[pieceNum].correctY = correctY[pieceNum];
      pieceNum++;
    }
  }
  for (int i = 0; i < 65; i++)
  {
    pieceX[i] = random(width - 55);
    pieceY[i] = random(height - 140);
  }
}
void draw()
{
  background(200);
  int pieceNum = 0;

  for (int row = 0; row < 5; row++)
  {
    for (int column = 0; column < 13; column++)
    {
      image(
        pieces[pieceNum],
        pieceX[pieceNum], pieceY[pieceNum],
        55,
        140
        );

      pieceNum++;
    }
  }
  if (moving && pieceSelected !=-1) {
    pieceX[pieceSelected] = mouseX;
    pieceY[pieceSelected] = mouseY;
  }
  if (puzzleComplete) {
    fill(0);
    textSize(45);
    textAlign(CENTER);
    text("PUZZLE HAS BEEN COMPLETED!", width/2, height/2);
  }
}
void mousePressed() {
  pieceSelected = -1;
  for (int i = 0; i < 65; i++)
  {
    if (mouseX > pieceX[i] && mouseX < pieceX[i] + 55 && mouseY > pieceY[i] && mouseY < pieceY[i] + 140 && puzzlePieces[i].snapped == false)
    {
      pieceSelected = i;
      moving = true;
      if (musicStarted == false) {
        music.play();
        musicStarted = true;
      }
      break;
    }
  }
}
void mouseReleased() {
  println(pieceSelected);
  if (pieceSelected == -1) {
    return;
  }
  moving = false;

  if (pieceSelected !=1)
  {
    float d = dist(pieceX[pieceSelected],
      pieceY[pieceSelected],
      correctX[pieceSelected],
      correctY[pieceSelected]);
    if (d<150) {
      println("SNAPPED");
      pieceX[pieceSelected] = correctX[pieceSelected];
      pieceY[pieceSelected] = correctY[pieceSelected];
      puzzlePieces[pieceSelected].snapped = true;
      puzzleComplete = true;
      for (int i = 0; i <65; i++) {
        if (puzzlePieces[i].snapped == false) {
          puzzleComplete = false;
          break;
        }
      }
    }
  }
  pieceSelected = -1;
}

class PuzzlePiece {
  PImage image;
  float x;
  float y;
  float correctX;
  float correctY;
  boolean snapped;
}
