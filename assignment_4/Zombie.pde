//thinking concept: if health = o trigger restarts
PImage Zombie0;
PImage Zombie1;


class Zombie{
  
  PVector location;
  PVector velocity;
  PVector acceleration;  
  
  Zombie(){                      //Construcytor with loadimage inside
  
  //array of the zombie images if
  // this happens imahe =  deadzombie
  // this happens alive zombie
  
  location = new PVector(200,-90);           
  velocity = new PVector(0,.5);
  acceleration = new PVector(0,0.01);
  
  
  Zombie0 = loadImage("Zombie0.png");     //loading the Zombie image
  Zombie1 = loadImage("Zombie1.png");     //loading the zombie image
  
  }
  
  void display(){                          
   // for(int i = 0;                            
  if(health < 2){
    image(Zombie1,location.x,location.y);    //image(Zombie1,200,50); old location                                          
    println("YOU WIN!!");                    //Winning condition if the health is at zero
  }else{
    image(Zombie0,location.x,location.y);    //default zombielook
  }    
      
  }
  
  void move(){
    velocity.add(acceleration);   
    location.add(velocity);
    
    acceleration.limit(.8);            //zombie moves faster up building to player
    //acceleration = constrain(playerX,80,280);
    
    
    if(location.y > 215){              //lose condition for the player zombie at roof
      location = new PVector(200,-90);
      println("GAME OVER!!");
    }
    
  }
}
