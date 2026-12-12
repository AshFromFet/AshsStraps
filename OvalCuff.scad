include <core.scad>

X = 50; // Females 43-60   Males 49-69


$fn = $preview ? 10 : 20;

module cuffInnerds(X, Y, cd, thick=10, h=30)
{
  render() scale([1, Y / X, 1]) difference()
  {
    cylinder(d = X + 5 + thick, h = h, center = true, $fn = $preview ? 20 : 80);
    cylinder(d = X + 5 + cd, h = h + 1, center = true, $fn = $preview ? 20 : 80);
    translate([0, -500, 0]) cube([1000, 1000, 1000], center = true);
  }
}

module cuff(X)
{

    Y = X / 51 * 36; // Females 29-43   Males 34..49
   
    cd = 2; // curve diameter for champhoring

    subtractDrillHole = 1;

    difference()
    {
      union()
      {
          minkowski(convexity=10)
          {
            union()
            {
              cuffInnerds(X, Y, cd);
              

              difference()
              {
                union()
                {
                  translate([0, -Y / 4, 0,]) cube([X + 15, Y / 2, 30], center = true);
                  translate([0, -Y / 2 + 1, 0,]) cube([X + 55, 2, 30], center = true);
                }
                translate([0, -Y / 4, 0,]) cube([X + 7, Y / 2, 31], center = true);
              }
            }
            sphere(r = cd);
          }
          hull()
          {
              translate([0,Y/2+8,0]) cube([30,10,33.8],center=true);
              translate([0,Y/2+2,0]) cube([40,1,33.8],center=true);
          }
      }
      
              difference()
              {
                cuffInnerds(X, Y, cd,thick=6,h=25);
                translate([0,Y/2+2,0]) cube([30,20,33.8], center=true);
              }
                
      
      translate([0, Y / 2 + 2.5 + 5, -12]) rotate([90, 0, 180]) female(false);
      translate([0, Y / 2 + 2.5 + 5, 12]) rotate([-90, 0, 0]) female(false);

      if(subtractDrillHole) for(x = [-X / 2 -20, X / 2 + 20])
        translate([x, -Y / 2 + 5, 0]) rotate([-90, 0, 0])
      {
        cylinder(d = 6.5, h = 15, center = true);
        translate([0, 0, 5]) cylinder(d = 16.5, h = 15, center = true);
      }

      translate([12, Y / 2 + 10, 0]) rotate([-90, 90, 0]) linear_extrude(3)
        text("KinkyCastle.XXX", halign = "center", valign = "center", size = 3);

      translate([-12.5, Y / 2 + 10, 0]) rotate([-90, 90, 0]) linear_extrude(3)
        text(str(X, "mm"), halign = "center", valign = "center", size = 5);

      translate([-7, Y / 2 + 10, 0]) rotate([-90, 90, 0]) linear_extrude(3)
        text(str(round(Y), "mm"), halign = "center", valign = "center", size = 5);
        
    }

}

cuff(X);


//cuffInnerds(X, Y, cd);