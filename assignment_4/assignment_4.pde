// assignment 4

Player myPlayer;
Zombie myZombie;


void setup(){
  size(400,400);
  
  myPlayer = new Player();
  myZombie = new Zombie();
  
}

void draw(){
  background(98,84,155);
  
  Building();
  BuildingL();
  BuildingR();
  
  fill(140);
  rect(0,280,400,120);
  
  fill(180); // rooftop ledge
  rect(0,280,400,10);
  
  imageMode(CENTER);
   
  myPlayer.display();
  myZombie.display();
  
  myZombie.move();
 
  if(left == true){        //this is the movment of the player left and right
  playerX = playerX - 1;
}
  if(right == true){
    playerX = playerX + 1;  
  }
 
}

void Building(){
  fill(150);
  stroke(5);
  strokeWeight(2);
  beginShape();
  vertex(0,280);
  vertex(100,0);
  vertex(300,0);
  vertex(400,280);
  vertex(0,280);
  endShape();
}

void BuildingL(){
  fill(120);
  strokeWeight(2);
  beginShape();
  vertex(40,280);
  vertex(140,0);
  vertex(160,0);
  vertex(60,280);
  vertex(40,280);
  endShape();
}

void BuildingR(){
  fill(120);
  strokeWeight(2);
  beginShape();
  vertex(240,0);
  vertex(260,0);
  vertex(360,280);
  vertex(340,280);
  vertex(240,0);
  endShape();
}

void keyPressed(){   //this is the command for the player


  if(key == 'a'){
    left = true;
  }
  if(key == 'd'){
    right = true;
  }
  
}

void keyReleased(){
  if(key == 'a'){
    left = false;
  }
  if(key == 'd'){
    right = false;
  }
  
}
 
