x = x+xspd
y = y+yspd

if !place_meeting(x,y+1,floorOBJ)
{
	yspd += grv
}
else if place_meeting(x,y+1,floorOBJ)
{
	yspd = 0
}

 if place_meeting(x, y, spikeOBJ) instance_destroy()

if place_meeting(x+xspd,y,floorOBJ)
{
	xspd = 0;
}

if place_meeting(x,y+yspd,floorOBJ)
{
	yspd = 0;
}

floattimer += floatspeed
y = ystart + sin(floattimer) * floatheight