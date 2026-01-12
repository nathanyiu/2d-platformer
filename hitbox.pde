class hitBox extends FBox{
  
  hitBox(float x, float y) {
    super(25,2);
    setFillColor(blue);
    setPosition(x,y);
    setSensor(false);
    setRotatable(false);
  }
  
  void act() {
    setPosition(player1.getX(),player1.getY()+15); 
  }
}
  
  
