x = x+xspd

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
yspd += grv