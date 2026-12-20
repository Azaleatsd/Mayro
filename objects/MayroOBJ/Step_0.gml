left_key = keyboard_check(ord("A"))
right_key = keyboard_check(ord("D"))
jump_key = keyboard_check(vk_space)

x = x+xspd

show_debug_message(jumpduration)

if coyote_time > 0
{
	coyote_time -= delta_time/1000000
}

if jumpduration > 0
{
	jumpduration -= delta_time/1000000	
}

if left_key
{
	xspd -= spdadd
}
else if right_key
{
	xspd += spdadd
}

else if  xspd > 0
{
	xspd -= spdrem
	if  xspd <  0
	{
		xspd = 0
	}
}

else if  xspd < 0
{
	xspd += spdrem
	if  xspd >  0
	{
		xspd = 0
	}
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


if !place_meeting(x,y-1,floorOBJ)
{
	yspd += grv 
}

if !jump_key
{
	yspd += grv 
}

if place_meeting(x,y+1,floorOBJ) or coyote_time > 0
{	
	
	if jump_key
	{
		if jumpduration > 0
		{
				coyote_time = 0
				yspd = 0
				yspd += -jumpheight
				show_debug_message("AAAAAAA")
		}
	}
	
	else if coyote_time > 0
	{ 
		hasjumped = false
		yspd += grv
	}
	
	else if jumpduration > 0
	{
		jumpduration = maxjumpduration
	}
	
	 if place_meeting(x,y+1,floorOBJ)
	{
		hasjumped = false
		yspd += grv
		jumpduration = maxjumpduration
		coyote_time = max_coyote_time
	}
	
}

//my half assed attempt at falling on a guy
//mmm asss yummyyy :drooling_face:
var lander = instance_place(x, y+1, EvildudeOBJ)
if lander != noone
	if yspd > 0
		{
			instance_destroy(lander)
			coyote_time = 0
			yspd = 0
			yspd += -jumpheight
			hasjumped = true
		}
	else room_restart()

if place_meeting(x+xspd,y,floorOBJ)
{
	xspd = 0
}

if place_meeting(x,y+yspd,floorOBJ)
{
	yspd = 0
}

if place_meeting(x+xspd,y+yspd,floorOBJ)
{
	yspd = 0
	xspd = 0
}


if place_meeting(x, y, DOREOBJ)
{
	room_goto_next()
}

if keyboard_check(ord("R")) room_restart()