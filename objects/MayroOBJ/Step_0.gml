left_key = keyboard_check(ord("A"))
right_key = keyboard_check(ord("D"))
jump_key = keyboard_check(vk_space)

x = x+xspd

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

prev_y = y
y += yspd

if !place_meeting(x,y-1,floorOBJ)
{
	yspd += grv 
}

if !jump_key && frac(y) != 0 && yspd != 0
{
	yspd += grv 
}

else if frac(y) = 0 && place_meeting(x,y+0.1,floorOBJ) 
{
	yspd = 0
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
		}
	}
	
	else if coyote_time > 0 &&  place_meeting(x,y+1,floorOBJ)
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
		jumpduration = maxjumpduration
		coyote_time = max_coyote_time
	}
	
}

//show_debug_message(yspd)
//my half assed attempt at falling on a guy
//mmm asss yummyyy :drooling_face:
var lander = instance_place(x, y+1, [EvildudeOBJ, FlyingdudeOBJ, FDFloaterOBJ])
//fuck this fucking shit i fucking hate everything i wanna die kill me shoot a bullet through my fucking head
if lander != noone
	if prev_y < y
		{
			if jump_key
				{
					instance_destroy(lander)
					coyote_time = 0
					yspd = 0
					yspd += -(jumpheight * 1.3)
					hasjumped = true
				}
			else
				{
					instance_destroy(lander)
					coyote_time = 0
					yspd = 0
					yspd += -(jumpheight * 1.1)
					hasjumped = true
				}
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

if place_meeting(x, y, spikeOBJ) room_restart()

if keyboard_check(ord("R")) room_restart()