x = x+xspd
y = y+yspd

floattimer += floatspeed
//floattype 0 is horizontal, 1 is vertical
if floattype = 0 
{
	x = xstart + sin(floattimer) * floatheight
	y = ystart + sin(floattimer * 3) * (floatheight / 35)
}
if floattype = 1 y = ystart + sin(floattimer) * floatheight