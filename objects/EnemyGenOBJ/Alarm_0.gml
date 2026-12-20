if spawntype = 0 instance_create_layer(x, y, "Instances", EvildudeOBJ)
if spawntype = 1 instance_create_layer(x, y, "Instances", FlyingdudeOBJ)
if spawntype = 2 instance_create_layer(x, y, "Instances", InvincidudeOBJ)

alarm[0] = spawnloop