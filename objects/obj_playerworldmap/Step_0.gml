var new_x = x + hspeed;
var new_y = y + vspeed;

if (!place_meeting(new_x, y, obj_solid))
    x = new_x;
else
    hspeed = 0;

if (!place_meeting(x, new_y, obj_solid))
    y = new_y;
else
    vspeed = 0;
