ground = [grassfloorOBJ, yellowfloorOBJ]

y += yspd
prev_y = y

if self.x > MayroOBJ.x
{
	dir = 0
}

if self.x < MayroOBJ.x
{
	dir = 1
}

if place_meeting(x,y-1,ground)
{
	isinair = false
}
else
{
	isinair = true
}

var checktangle = collision_rectangle((x-(activerangex * 32)), (y-(activerangey * 32)), (x+(activerangex * 32)), (y+(activerangey * 32)), MayroOBJ, false, true)

if isinair == true yspd += grv 
else yspd = 0

if hasjumped == false && isinair == false && checktangle != noone
{
	yspd -= jumpheight
	hasjumped = true
	jumping = true
}

if jumping == true and prev_y < 0 and yspd >= 0 prepared = true //this checks if she's mid-direction-change

if prepared == true
{
	yspd = 0
	preparedtime += delta_time / 1000000
}

if preparedtime >= preparedmax and isinair == true and prepared == true
{
	prepared = false
	preparedtime = 0
	stomping = true
}

if stomping == true yspd += stompforce
if stomping == true and isinair == false
{
	stomping = false
	stomped = true
}

if checktangle != noone and stomped = true
{	
	MayroOBJ.coyote_time = 0
	MayroOBJ.isjumping = true
	MayroOBJ.isgrounded = false
	MayroOBJ.hasjumped = true
	MayroOBJ.beingpushed = true
	stompcooldown = true
}

if stompcooldown == true 
{
	stompcooldowntime += delta_time / 1000000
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
	
}

if stompcooldowntime >= stompcooldownmax 
{
	stompcooldowntime = 0
	stompcooldown = false
}

if place_meeting(x, y, spikeOBJ) instance_destroy()