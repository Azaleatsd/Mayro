grv = 0.75
yspd = 0
spdadd = 0.5
spdrem = spdadd * 1.25
maxspd = 6
jumpheight = 14
hasjumped = false

activerangex = 5 //how far in X she'll detect (sides of the rectangle are this *2 * 32)
activerangey = 3 //how far in X she'll detect (sides of the rectangle are this *2 * 32)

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

stomppowerx = 25
stomppowery = 10
stompcooldowntime = 0
stompcooldownmax = 0.5
//affecting Mayro
stompimpusletimemax = 0.2
stompimpusletime = 0

prev_y = 1

dir = 0