// assignment 4

Player myPlayer;
Zombie myZombie;

float health = 10;     //starting health for the zombie
float triggerY;
Cloud[] clouds = new Cloud[3];

void setup(){
  size(400,400);
  
  myPlayer = new Player();
  myZombie = new Zombie();
  
  clouds[0] = new Cloud(); //clouds being added
  clouds[1] = new Cloud();
  clouds[2] = new Cloud();
}

void draw(){  //DRAW STARTING!!!!!!!!!!!!!!!!!!!!!!
fill(255);
ellipse(10,triggerY,20,20);
triggerY = triggerY +.5;
if(triggerY > 299){
  triggerY = 0;            //zombie at rooftop trigger is also reset
}                          //also reset in mousePressed for winning

  background(98,84,155);
  fill(170);
  stroke(170);
  strokeWeight(5);      //road on the ground not really impoerant
  rect(0,0,400,20);
  
  Building();
  BuildingL();   //calling the building and details for scene
  BuildingR();
  
  fill(140);            //rooftop details
  rect(0,280,400,120);
  
  fill(180);              // rooftop ledge
  rect(0,280,400,10);   //rooftop details
  
  imageMode(CENTER);
   
  myPlayer.display();   //calling the functions of characters
  myZombie.display();
  myZombie.move();
 
  if(left == true){        //this is the movment speed of the player left and right
  playerX = playerX - 2;  //number is speed more in keyPressed and released area
}
  if(right == true){
    playerX = playerX + 2;  //speed of the player 
  }
  
  //if(health <= 0){         //concept of the health bar if health is zero
    //println('0');          //
    


for(int i = 0; i < clouds.length; i++){  //displaying the clouds in random places
clouds[i].display();                     //to add more to every start up 
}
}
 
 //END OF DRAW!!!!!!!!!!!!!!!!!!!!!!!!!!!!

void Building(){   //building and details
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
  vertex(60,280);     //building and details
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
  endShape();       //building and details
}

void keyPressed(){   //this is the command for the players movement
                     //more on line 51 ish thats the boolean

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
    right = false;   //this is the end of the players movemnt end of code
  }                  //more on like 51 ish the boolean
  
}

void mousePressed(){
  stroke(250,241,58);
  strokeWeight(5);
  line(playerX+5,playerY-50,200,0);  //bullet concept on sketch
  health = health -1;                //makes the health go down by -1
  if(health <= 0){
  myZombie = new Zombie();          //trigger is in line with the zombie
  health = 10;                      //to make win or lose conditions
  triggerY = 0;                     //restting trigger when health is zero
  }                                 //also reset in draw for zombie at rooftop
}


 
