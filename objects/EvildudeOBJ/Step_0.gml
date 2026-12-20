x = x+xspd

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

if !place_meeting(x,y+1,floorOBJ)
{
	yspd += grv
}
else if place_meeting(x,y+1,floorOBJ)
{
	
		draw_circle(x-2, y-2, 2, false)
<<<<<<< Updated upstream
	if dir = 0 && !place_meeting(x-16, y+33, floorOBJ ) && hasjumped == false
=======
	if dir = 0 && !place_meeting(x-20, y+33, floorOBJ ) && hasjumped == false
>>>>>>> Stashed changes
	{
		yspd += -jumpheight
		hasjumped = true
	}
<<<<<<< Updated upstream
	else if dir = 1 && !place_meeting(x+16, y+33, floorOBJ) && hasjumped == false
=======
	else if dir = 1 && !place_meeting(x+20, y+33, floorOBJ) && hasjumped == false
>>>>>>> Stashed changes
	{
		yspd += -jumpheight
		hasjumped = true
	}
<<<<<<< Updated upstream
	else if dir = 0 && place_meeting(x-16, y, floorOBJ ) && hasjumped == false
=======
	else if dir = 0 && place_meeting(x-20, y, floorOBJ ) && hasjumped == false
>>>>>>> Stashed changes
	{
		yspd += -jumpheight
		hasjumped = true
	}
<<<<<<< Updated upstream
	else if dir = 1 && place_meeting(x+16, y, floorOBJ) && hasjumped == false
=======
	else if dir = 1 && place_meeting(x+20, y, floorOBJ) && hasjumped == false
>>>>>>> Stashed changes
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

if place_meeting(x+xspd,y,floorOBJ)
{
	xspd = 0;
}

if place_meeting(x,y+yspd,floorOBJ)
{
	yspd = 0;
}