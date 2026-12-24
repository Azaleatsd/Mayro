ground = [grassfloorOBJ, yellowfloorOBJ]
prev_y = y

if x > MayroOBJ.x dir = 0
if x < MayroOBJ.x dir = 1

if place_meeting(x,y+1,ground) isinair = false
else isinair = true

var checktangle = collision_rectangle((x-(activerangex * 32)), (y-(activerangey) * 32 + 32), (x+(activerangex * 32)), (y+(activerangey) * 32 + 32), MayroOBJ, false, true)

if isinair == true and prepared == false
{
	yspd += grv
}

else if isinair == false and jumping == false
{
	yspd = 0 
	hasjumped = false
	stomped = false
}

if hasjumped == false && isinair == false && checktangle != noone && stompcooldown == false
{
	yspd -= jumpheight
	hasjumped = true
	jumping = true
}

if jumping == true and yspd >= 0 //this checks if she's mid-direction-change
{
	prepared = true 
	jumping = false
}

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

if place_meeting(x, y+yspd, ground)
{
    while !place_meeting(x, y+sign(yspd), ground)
	{
        y += sign(yspd)
    }
    yspd = 0
	
    if stomping == true
	{
        stomping = false
        stomped = true
    }
}

if place_meeting(x+xspd, y, ground) 
{
    while !place_meeting(x+sign(xspd), y, ground)
	{
        x += sign(xspd)
    }
    xspd = 0
}

x += xspd
y += yspd

if checktangle != noone and stomped == true and stompcooldown == false
{	
	MayroOBJ.coyote_time = 0
	MayroOBJ.isjumping = true
	MayroOBJ.isgrounded = false
	MayroOBJ.hasjumped = true
	MayroOBJ.beingpushed = true
	if dir = 0
	{
		MayroOBJ.yspd = 0
		MayroOBJ.xspd -= stomppowerx
		MayroOBJ.yspd -= stomppowery
	}
	
	if dir = 1
	{
		MayroOBJ.yspd = 0
		MayroOBJ.xspd += stomppowerx
		MayroOBJ.yspd -= stomppowery
	}
	stomped = false
	stompcooldown = true
}
else if checktangle == noone and stomped == true and stompcooldown == false stompcooldown = true
if stompcooldown == true 
{
	stomped = false
	stompcooldowntime += delta_time / 1000000
}

if stompcooldowntime >= stompcooldownmax 
{
	stompcooldowntime = 0
	stompcooldown = false
}

if place_meeting(x, y, spikeOBJ) or hp <= 0 instance_destroy()