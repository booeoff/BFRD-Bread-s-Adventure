draw_text(0, 249, string("Score: ") + string(score));
draw_set_alpha(1);
draw_text(0, 678, string("Total Score: ") + string(global.total_score));
draw_set_alpha(1);

if (room_get_name(room) == "RoomPurp")
    draw_sprite_ext(spr_breadguiconfused, 0, 0, 0, 2, 2, 0, c_white, 1);
else if (score >= 130)
    draw_sprite_ext(spr_breadguiscore130, floor(image_index) % sprite_get_number(spr_breadguiscore50), 0, 0, 2, 2, 0, c_white, 1);
else if (score >= 100)
    draw_sprite_ext(spr_breadguiscore100, floor(image_index) % sprite_get_number(spr_breadguiscore50), 0, 0, 2, 2, 0, c_white, 1);
else if (score >= 50)
    draw_sprite_ext(spr_breadguiscore50, floor(image_index) % sprite_get_number(spr_breadguiscore50), 0, 0, 2, 2, 0, c_white, 1);
else
    draw_sprite_ext(spr_breadgui, floor(image_index) % sprite_get_number(spr_breadgui), 0, 0, 2, 2, 0, c_white, 1);
