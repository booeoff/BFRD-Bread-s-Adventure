var randomWoodSound = choose(wood1, wood2, wood3, wood4);
var instanceX = x;
var distanceFromCenter = abs(instanceX - (display_get_width() / 2));
var panning = clamp(distanceFromCenter / (display_get_width() / 2), 0, 1);
audio_play_sound(randomWoodSound, panning, false);
instance_destroy();
