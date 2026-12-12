use <OvalCuff.scad>;

module cuffSet(seed, inc, end)
{
  for (x = [seed:inc:end])
  {
    translate([0,x-seed + 40,0]) cuff(x);
  }

}


cuffSet(100,20,200);
translate([80,70,0]) mirror([0,1,0]) cuffSet(110,20,200);

    
translate([-15,40,-17]) rotate([0,0,50]) scale([1,0.3,1]) cylinder(d=70,h=0.3);

    
translate([-105,40,-16.8]) rotate([0,0,-50]) scale([1.5,0.3,1.5]) cylinder(d=70,h=0.3);