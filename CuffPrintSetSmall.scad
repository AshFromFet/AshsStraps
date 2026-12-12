use <OvalCuff.scad>;

module cuffSet(seed, inc, end)
{
  for (x = [seed:inc:end])
  {
    translate([0,x-seed + 20,0]) cuff(x);
  }

}

translate([-80,0,0])
{
    cuffSet(40,16,100);
    rotate([0,0,180]) cuffSet(44,16,100);
}
translate([80,0,0])
{
    cuffSet(48,16,100);
    rotate([0,0,180]) cuffSet(52,16,100);
}

translate([0,0,-16.8]) scale([1,1.1,1]) cylinder(d=70,h=0.3);