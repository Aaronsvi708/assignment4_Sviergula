  boolean left = false;     //helps with the movement of the player
  boolean right = false;
  
  float playerX;            //players positioning
  float playerY;
 
  PImage player0;          //the image of the player 0 alive
  PImage player1;          // 1 defeated player

class Player{
  
  Player(){                       //constructor with loaded image
  playerX = 200;                  //starting points for the player
  playerY = 340;
  
 
  player0 = loadImage("player0.png");   //getting image for player
  player1 = loadImage("player1.png");
  }
  
  void display(){
  if(triggerY > 290){
                                          // decides the stat of the player
  image(player1,playerX,playerY,150,140); //trigger that is in line with zombie
  }else{                                  //is at a point player loses
  image(player0,playerX,playerY,90,110);  //if not player is alive
  }
    
  playerX = constrain(playerX,80,280);    //keeps player on roof and on canvas
  
  
    
  }
  

    
  }
  
