left_key = keyboard_check(ord("A"))
right_key = keyboard_check(ord("D"))
jump_key = keyboard_check(vk_space)

x = x+xspd

if left_key
{
	xspd -= spdadd
}
else if right_key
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
	if jump_key && hasjumped == false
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

if place_meeting(x, y, DOREOBJ)
{
	room_goto_next()
}