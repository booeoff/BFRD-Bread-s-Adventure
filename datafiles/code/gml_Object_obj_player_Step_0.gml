vsp_fall = 5;
key_right = keyboard_check(vk_right);
key_left = keyboard_check(vk_left);
key_up = keyboard_check(vk_up);
key_down = keyboard_check(vk_down);
key_jump = keyboard_check(vk_space);
key_shift = keyboard_check(vk_shift);

if (key_shift)
    hsp_walk = 5;
else
    hsp_walk = 3;

hsp = (key_right - key_left) * hsp_walk;

if (!place_meeting(x, y + 1, obj_solid))
{
    if (key_jump)
    {
        if (hsp > 0)
            sprite_index = spr_breadjump;
        else if (hsp < 0)
            sprite_index = spr_breadjumpleft;
    }
}
else if (hsp > 0)
{
    sprite_index = spr_breadwalk;
}
else if (hsp < 0)
{
    sprite_index = spr_breadwalkleft;
}
else if (sprite_index == spr_breadwalk)
{
    sprite_index = spr_breadidle;
}
else if (sprite_index == spr_breadwalkleft)
{
    sprite_index = spr_breadidleleft;
}

vsp += grv;

if ((place_meeting(x, y + 1, obj_solid) || (key_up && key_jump)) && key_jump)
{
    if (key_up && key_jump)
        vsp = vsp_jump * 1.5;
    else
        vsp = vsp_jump;
}

if (!place_meeting(x, y + 1, obj_solid) && key_down)
{
    vsp = vsp_fall;
    sprite_index = spr_breadfreefall;
}

var onepixel = sign(hsp);

if (place_meeting(x + hsp, y, obj_solid))
{
    while (!place_meeting(x + onepixel, y, obj_solid))
        x += onepixel;
    
    hsp = 0;
}

x += hsp;
onepixel = sign(vsp);

if (place_meeting(x, y + vsp, obj_solid))
{
    while (!place_meeting(x, y + onepixel, obj_solid))
        y += onepixel;
    
    vsp = 0;
}

y += vsp;
