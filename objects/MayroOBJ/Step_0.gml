left_key = keyboard_check(ord("A"))
right_key = keyboard_check(ord("D"))
jump_key = keyboard_check(vk_space)

ground = [grassfloorOBJ, yellowfloorOBJ]
enemy = [EvildudeOBJ, FlyingdudeOBJ, FDFloaterOBJ, StompdudeOBJ, StompdudeOBJ2]

//DEBUG CODE
if keyboard_check_pressed(vk_left)
{
	room_goto_previous()
}

if keyboard_check_pressed(vk_right)
{
	room_goto_next()
}

x += xspd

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

if !place_meeting(x,y-1,ground)
{
	yspd += grv 
	isgrounded = false
}

if !jump_key && frac(y) != 0 && yspd != 0
{
	yspd += grv 
}

else if frac(y) = 0 && place_meeting(x,y+0.1,ground) 
{
	yspd = 0
}

if place_meeting(x,y+1,ground) or coyote_time > 0
{	
	isgrounded = true
	
	if jump_key
	{
		if jumpduration > 0
		{
				coyote_time = 0
				yspd = 0
				yspd += -jumpheight
		}
	}
	
	else if coyote_time > 0 &&  place_meeting(x,y+1,ground)
	{ 
		hasjumped = false
		yspd += grv
	}
	
	else if jumpduration > 0
	{
		jumpduration = maxjumpduration
	}
	
	 if place_meeting(x,y+1,ground)
	{
		hasjumped = false
		jumpduration = maxjumpduration
		coyote_time = max_coyote_time
	}
	
}

//show_debug_message(yspd)
//my half assed attempt at falling on a guy
//mmm asss yummyyy :drooling_face:
var lander = instance_place(x, y+1, enemy)
//fuck this fucking shit i fucking hate everything i wanna die kill me shoot a bullet through my fucking head
// its okay bb *licks ur pussy*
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

var invinciland = instance_place(x, y+1, InvincidudeOBJ)
//yes we need a seperate variable for invincidude, hes a very special boy
if invinciland != noone
	if yspd > 0
		{
			if jump_key
				{
					coyote_time = 0
					yspd = 0
					yspd += -(jumpheight * 1.3)
					hasjumped = true
				}
			else
				{
					coyote_time = 0
					yspd = 0
					yspd += -(jumpheight * 1.1)
					hasjumped = true
				}
		}
	else room_restart()

if place_meeting(x+xspd,y,ground)
{
	if xspd < 0 //heading left
	{
		var placex = instance_place(x+xspd,y,ground)
		if placex != noone
		{
			x = placex.bbox_right + (x - bbox_left)
			xspd = 0
		}
	}
	
	if xspd > 0 //heading right
	{
		var placex = instance_place(x+xspd,y,ground)
		if placex != noone
		{
			x = placex.bbox_left + (x - bbox_right)
			xspd = 0
		}
	}
}

if place_meeting(x,y+yspd,ground)
{
	if yspd < 0 //heading up
	{
		var placey = instance_place(x,y+yspd,ground)
		if placey != noone
		{
			y = placey.bbox_bottom + (y - bbox_top) + 1
			yspd = 0
		}
	}
	
	if yspd > 0 //heading down
	{
		var placey = instance_place(x,y+yspd,ground)
		if placey != noone
		{
			y = placey.bbox_top + (y - bbox_bottom)
			yspd = 0
		}
	}
}

if place_meeting(x+xspd,y+yspd,ground)  // corner clip code
{
	if yspd < 0 && xspd < 0 //heading upleft
	{
		var placey = instance_place(x,y+yspd,ground)
		if placey != noone
		{
			y = placey.bbox_bottom + (y - bbox_top) + 1
			yspd = 0
			x = placey.bbox_right + (x - bbox_left) + 1
			
		}
	}
	
	if yspd < 0 && xspd > 0 //heading upright
	{
		var placey = instance_place(x,y+yspd,ground)
		if placey != noone
		{
			y = placey.bbox_bottom + (y - bbox_top) + 1
			yspd = 0
			x = placey.bbox_left + (x - bbox_right) + 1
		}
	}
}


if place_meeting(x, y, DOREOBJ)
{
	room_goto_next()
}

if place_meeting(x, y, spikeOBJ) room_restart()

if keyboard_check(ord("R")) room_restart()