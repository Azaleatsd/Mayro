ground = [grassfloorOBJ, yellowfloorOBJ]

y += yspd

if stompimpusletime > 0
{		
	MayroOBJ.coyote_time = 0
	MayroOBJ.isjumping = true
	MayroOBJ.isgrounded = false
	MayroOBJ.hasjumped = true
	if self.x > MayroOBJ. x
	{
		mayroleft = true
		mayroright = false
	}
	
	if self.x < MayroOBJ. x
	{
		mayroright = true
		mayroleft = false
	}
	
	MayroOBJ.xspd = 0
	MayroOBJ .yspd = 0
	
	if mayroleft 
	{
		MayroOBJ.xspd -= stomppowerx
		MayroOBJ.yspd -= stomppowery
	}
	
	if mayroright
	{
		MayroOBJ.xspd += stomppowerx
		MayroOBJ.yspd -= stomppowery
	}
	
	stompimpusletime -= delta_time / 1000000
}

if stompimpusletime <= 0
{
}

if isinair = true && place_meeting(x,y+1,ground)
{
	if self.x > MayroOBJ. x && self.x - MayroOBJ.x < stomprange && MayroOBJ.isgrounded = true
		{
				stompimpusletime += stompimpusletimemax
				MayroOBJ.xspd = 0
				MayroOBJ .yspd = 0
		}
		
	if self.x < MayroOBJ. x && self.x - MayroOBJ.x > -stomprange && MayroOBJ.isgrounded = true
		{
				stompimpusletime += stompimpusletimemax
				MayroOBJ.xspd = 0
				MayroOBJ .yspd = 0
		}
}

if place_meeting(x,y+1,ground)
{
		yspd += grv
		hasjumped = false
		yspd = 0
		isinair = false
}

if hasjumped == false && place_meeting(x,y+1,ground)  && self.x - MayroOBJ.x < activaterange   && self.x - MayroOBJ.x > -activaterange 
{
	yspd -= jumpheight
	hasjumped = true
	isinair = true
}

if place_meeting(x, y, spikeOBJ) instance_destroy()

if place_meeting(x,y+yspd,ground)
{
	yspd = 0
}

if hasjumped = true
{
	yspd += grv	
}
