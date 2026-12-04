PImage Zombie0;
PImage Zombie1;


class Zombie{
  
  PVector location;
  PVector velocity;
  PVector acceleration;  
  
  Zombie(){                      //Construcytor with loadimage inside
  
  location = new PVector(200,-90);
  velocity = new PVector(0,.5);
  acceleration = new PVector(0,0);
  
  Zombie0 = loadImage("Zombie0.png");
  Zombie1 = loadImage("Zombie1.png");
  
  }
  
  void display(){
    image(Zombie0,location.x,location.y);
    //image(Zombie1,200,50);
    
  }
  
  void move(){
    velocity.add(acceleration);
    location.add(velocity);
    
    if(location.y > 299){
      location = new PVector(200,-90);
    }
    
  }
  
}
