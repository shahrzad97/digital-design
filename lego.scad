two_by_two(1,2);

module two_by_two(w,l){
  
  DETAIL_SCALE=0.1;
  WALL_THICKNESS=100;
  SQUARE_WIDTH=15.8;
  SQUARE_HEIGHT=31.8;
  PLATE_HEIGHT=9.6;
  PEG_RADIUS=4.1;
  PEG_HEIGHT=1.8;
  ANTI_PEG_RADIUS=6;

  my_height = PLATE_HEIGHT; 

  scale(DETAIL_SCALE){
    difference(){
      cube([w*(SQUARE_WIDTH*2),l*(SQUARE_WIDTH*2),my_height]);
      translate([WALL_THICKNESS,WALL_THICKNESS,-WALL_THICKNESS]){
        cube([w*(2*SQUARE_WIDTH) - (2*WALL_THICKNESS), l*(2*SQUARE_WIDTH) - (2*WALL_THICKNESS), my_height]);
      }
    }

    for(i=[0:w-1]){
      for(j=[0:l-1]){
        for(x=[SQUARE_WIDTH*0.5,SQUARE_WIDTH*1.5]) {
          for(y=[SQUARE_WIDTH*0.5, SQUARE_WIDTH*1.5]) {
            translate([(i * SQUARE_WIDTH * 2) + x, (j * SQUARE_WIDTH * 2) + y,my_height]){
              difference(){
                cylinder(h=PEG_HEIGHT, r=PEG_RADIUS);
				 cylinder(h=PEG_HEIGHT+0.1, r=(PEG_RADIUS - WALL_THICKNESS/2));
              }
            }
          }
        }
      }
    }

    for(i=[0:(w-1)*2]){
      for(j=[0:(l-1)*2]){
        translate([SQUARE_WIDTH + (SQUARE_WIDTH * i), SQUARE_WIDTH + (SQUARE_WIDTH * j), 0]){
          difference(){
            cylinder(r=ANTI_PEG_RADIUS, h=my_height);
            translate([0,0,-1]){
              cylinder(r=(ANTI_PEG_RADIUS - (WALL_THICKNESS/2)), h=my_height+0.5);
            }
          }
        }
      }
    }
  }
}