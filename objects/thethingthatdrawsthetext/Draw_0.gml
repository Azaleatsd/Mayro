//Room texts
draw_self()
draw_set_color(c_white)
if room == Room1 draw_text_transformed(32, 608, "1. Begigining", 2, 2, 0)
else if room == Room2 draw_text_transformed(32, 608, "2. Strange man wants to kill you", 2, 2, 0)
else if room == Room3 draw_text_transformed(32, 608, "3. Too dumb to fa(i)ll", 2, 2, 0)
else if room == Room4 draw_text_transformed(32, 608, "4. They are coming", 2, 2, 0)