x = x+xspd

if smart = true
{
if place_meeting(x, y, [Smartdude_leftOBJ]) dir = 0
else if place_meeting(x, y, [Smartdude_rightOBJ]) dir = 1
else if place_meeting(x, y, [Smartdude_dumbOBJ]) smart = false

if dir = 0
{
	xspd -= spdadd
}
else if dir = 1
{
	xspd += spdadd
}
else if xspd != 0 && xspd > 0
{
	xspd -= spdrem
}

else if xspd != 0 && xspd < 0
{
	xspd += spdrem
}

if xspd > maxspd
{
	xspd = maxspd
}
else if xspd < -maxspd
{
	xspd = -maxspd
}

y = y+yspd

if !place_meeting(x,y+1,[grassfloorOBJ, yellowfloorOBJ])
{
	yspd += grv
}
else if place_meeting(x,y+1,[grassfloorOBJ, yellowfloorOBJ])
{
	if place_meeting(x, y, [Smartdude_upOBJ]) && hasjumped == false
	{
		yspd += -jumpheight
		hasjumped = true
	}
	else
	{
		hasjumped = false
		yspd = 0
	}
}
}

if smart = false
{
if MayroOBJ.x < x dir = 0
else if MayroOBJ.x > x dir = 1

if dir = 0
{
	xspd -= spdadd
}
else if dir = 1
{
	xspd += spdadd
}
else if xspd != 0 && xspd > 0
{
	xspd -= spdrem
}

else if xspd != 0 && xspd < 0
{
	xspd += spdrem
}

if xspd > maxspd
{
	xspd = maxspd
}
else if xspd < -maxspd
{
	xspd = -maxspd
}

y = y+yspd

if !place_meeting(x,y+1,[grassfloorOBJ, yellowfloorOBJ])
{
	yspd += grv
}
else if place_meeting(x,y+1,[grassfloorOBJ, yellowfloorOBJ])
{
	
		draw_circle(x-2, y-2, 2, false)
	if dir = 0 && !place_meeting(x-16, y+33, [grassfloorOBJ, yellowfloorOBJ]) && hasjumped == false
	{
		yspd += -jumpheight
		hasjumped = true
	}
	else if dir = 1 && !place_meeting(x+16, y+33, [grassfloorOBJ, yellowfloorOBJ]) && hasjumped == false
	{
		yspd += -jumpheight
		hasjumped = true
	}
	else if dir = 0 && (place_meeting(x-16, y, [grassfloorOBJ, yellowfloorOBJ]) or place_meeting(x-16, y, spikeOBJ)) && hasjumped == false
	{
		yspd += -jumpheight
		hasjumped = true
	}
	else if dir = 1 && (place_meeting(x+16, y, [grassfloorOBJ, yellowfloorOBJ]) or place_meeting(x+16, y, spikeOBJ)) && hasjumped == false
	{
		yspd += -jumpheight
		hasjumped = true
	}
	else
	{
		hasjumped = false
		yspd = 0
	}
}
}

 if place_meeting(x, y, spikeOBJ) instance_destroy()

if place_meeting(x+xspd,y,[grassfloorOBJ, yellowfloorOBJ])
{
	xspd = 0;
}

if place_meeting(x,y+yspd,[grassfloorOBJ, yellowfloorOBJ])
{
	yspd = 0;
}