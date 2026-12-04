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
  
  //for(int i = 0; i < 2; i++){
  player0 = loadImage("player0.png");
  player1 = loadImage("player1.png");
  }
  
  void display(){
  if(triggerY > 290){
  //image(player0,playerX,playerY,90,110);
  image(player1,playerX,playerY,150,140);
  }else{
  image(player0,playerX,playerY,90,110);
  }
    
  playerX = constrain(playerX,80,280);
  
  
    
  }
  

    
  }
  
