ground = [grassfloorOBJ, yellowfloorOBJ]

y += yspd

if self.x > MayroOBJ. x
{
	dir = 0
}

if self.x < MayroOBJ. x
{
	dir = 1
}

if place_meeting(x,y+1,ground)
{
	isinair = false
}
else
{
	isinair = true
}

if isinair == true 
{
	yspd += grv 
	hasjumped = false
}

else yspd = 0

if stompimpusletime > 0
{		
	MayroOBJ.coyote_time = 0
	MayroOBJ.isjumping = true
	MayroOBJ.isgrounded = false
	MayroOBJ.hasjumped = true
	MayroOBJ.xspd = 0
	MayroOBJ.yspd = 0
	
	if dir = 0
	{
		MayroOBJ.xspd -= stomppowerx
		MayroOBJ.yspd -= stomppowery
	}
	
	if dir = 1
	{
		MayroOBJ.xspd += stomppowerx
		MayroOBJ.yspd -= stomppowery
	}
	
	stompimpusletime -= delta_time / 1000000
}

var checktangle = collision_rectangle((x-(activerangex * 32)), (y-(activerangey * 32)), (x+(activerangex * 32)), (y+(activerangey * 32)), MayroOBJ, false, true)
if isinair = true && checktangle != noone and 
{
}

if dir == 0 && checktangle != noone
{
	stompimpusletime += stompimpusletimemax
	MayroOBJ.xspd = 0
	MayroOBJ.yspd = 0
}
		
if dir = 1 && checktangle != noone
{
	stompimpusletime += stompimpusletimemax
	MayroOBJ.xspd = 0
	MayroOBJ.yspd = 0
}

if stompimpusletime <= 0 stompimpusletime = 0


if hasjumped == false && place_meeting(x,y+1,ground) && checktangle != noone
{
	yspd -= jumpheight
	hasjumped = true
	isinair = true
}

if place_meeting(x, y, spikeOBJ) instance_destroy()