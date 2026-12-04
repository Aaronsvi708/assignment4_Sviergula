class Cloud{
  float cloudx;     //placements of the clouds
  float cloudy;
  Cloud(){
    cloudx = random(400);  //random start for the clouds arounf building
    cloudy = random(0,20);
    
  }
  
  void display(){
    fill(245,245,245,100);
    noStroke();
    ellipse(cloudx,cloudy,200,20);  //actual display of the clouds all unique
    ellipse(cloudx,cloudy,100,30);
    ellipse(cloudx,cloudy,150,20);
  }
  
}
