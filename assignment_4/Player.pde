  boolean left = false;
  boolean right = false;
  
  float playerX;
  float playerY;
 
  PImage player0;
  PImage player1;

class Player{
  
  Player(){                       //constructor with loaded image
  playerX = 200;
  playerY = 340;
  
  //for(int i = 0; i < players.length; i++){
  //players[i] = loadImage("player"+i+"png");
  player0 = loadImage("player0.png");
  player1 = loadImage("player1.png");
  }
  
  void display(){
    
  image(player0,playerX,playerY,90,110);
  //image(player1,205,350,150,140);
  
  playerX = constrain(playerX,80,280);
  
  
    
  }
  

    
  }
  
