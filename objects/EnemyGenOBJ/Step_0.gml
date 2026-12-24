if spawnloop >= 0
{
    spawnloop -= delta_time / 1000000
}

if spawnloop < 0
{
    spawnloop = spawnfreq
    if spawntype = 0 instance_create_layer(x, y, "Instances", EvildudeOBJ)
    else if spawntype = 1 instance_create_layer(x, y, "Instances", FlyingdudeOBJ)
    else if spawntype = 2 instance_create_layer(x, y, "Instances", InvincidudeOBJ)
	else if spawntype = 3 instance_create_layer(x, y, "Instances", StompdudeOBJ)
}
