PImage Zombie0;
PImage Zombie1;

class Zombie{
  
  Zombie(){//Construcytor with loadimage inside
  Zombie0 = loadImage("Zombie0.png");
  Zombie1 = loadImage("Zombie1.png"); 
  }
  
  void display(){
    image(Zombie0,200,50);
    //image(Zombie1,200,50);
    
  }
  
}
