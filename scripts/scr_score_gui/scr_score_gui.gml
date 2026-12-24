if (!variable_global_exists("global.score"))
    global.score = 0;

if (!variable_global_exists("global.last_room"))
    global.last_room = room;

if (instance_exists(obj_coin))
{
    with (obj_coin)
    {
        if (place_meeting(x, y, obj_player))
        {
            global.score += 5;
            instance_destroy();
        }
    }
}

if (room != global.last_room)
{
    global.score = 0;
    global.last_room = room;
}

var view_x = view_xview[0];
var view_y = view_yview[0];
draw_sprite(spr_breadidle, 0, 64 + view_x, 287 + view_y);
draw_set_font(Font1);
draw_set_color(c_black);
draw_text(64 + view_x, 287 + view_y, "Score: " + string(global.score));
