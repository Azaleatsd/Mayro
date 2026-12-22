x = x+xspd
y = y+yspd
prev_y = yspd
ground = [grassfloorOBJ, yellowfloorOBJ]

if MayroOBJ.x < x dir = 0
else if MayroOBJ.x > x dir = 1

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

if !place_meeting(x,y+1,ground) inair = true
else 
{
	inair = false 
	hasjumped = false
}
if inair == true and abouttostomp == false yspd += grv

var checktangle = collision_rectangle((x-(xrange * 32)), (y-(yrange * 32)), (x+(xrange * 32)), (y+(yrange * 32)), MayroOBJ, false, true)
if checktangle != noone and hasjumped == false and inair == false and abouttostomp == false and hasstomped = false
{
	yspd -= jumpheight
	hasjumped = true
}

if hasjumped == true and inair == true and prev_y < 0 and yspd >= 0 and abouttostomp == false
{
	abouttostomp = true
	abouttostomptime = 0
	yspd = 0
}

if abouttostomp == true
{
	yspd = 0
	abouttostomptime += delta_time / 1000000
	if abouttostomptime >= abouttostompduration
	{
		abouttostomp = false
		stomping = true
		yspd -= stompstrength
	}
}

if place_meeting(x,y+1,ground) and stomping == true
{
	stomping = false
	hasstomped = true
}

if hasstomped == true
{
	stompreloadtime += delta_time / 1000000
}

if stompreloadtime >= stompreloadmax
{
	stompreloadtime = 0
	hasstomped = false
}

if place_meeting(x, y, spikeOBJ) instance_destroy()

if place_meeting(x,y+yspd,ground)
{
	yspd = 0
}

if hasjumped == true and abouttostomp == false
{
	yspd += grv	
}