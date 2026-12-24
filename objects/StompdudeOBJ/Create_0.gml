grv = 0.75
xspd = 0
yspd = 0
spdadd = 0.5
spdrem = spdadd * 1.25
maxspd = 6
jumpheight = 14
hasjumped = false

activerangex = 5 //how far in X she'll detect (sides of the rectangle are this *2 * 32)
activerangey = 1 //how far in Y she'll detect (sides of the rectangle are this *2 * 32)

isinair = false
stoppedinair = false
jumping = false
stomping = false
stomped = false
stompcooldown = false
prepared = false //if she's stopped midair
preparedtime = 0
preparedmax = 0.2
stompforce = grv * 3 //how fast she'll stomp

stomppowerx = 40
stomppowery = 15
stompcooldowntime = 0
stompcooldownmax = 0.5
//affecting Mayro
stompimpusletimemax = 0.1

prev_y = 1

dir = 0
hp = 2