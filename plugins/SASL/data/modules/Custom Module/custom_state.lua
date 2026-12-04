dr_i("nav_1", "sim/cockpit/radios/nav1_freq_hz")
dr_i("nav_2", "sim/cockpit/radios/nav2_freq_hz")

course_nav1_set_up = findCommand("SCS/t134/commands/course_nav1_set_up")
course_nav1_set_dwn = findCommand("SCS/t134/commands/course_nav1_set_dwn")
course_nav2_set_up = findCommand("SCS/t134/commands/course_nav2_set_up")
course_nav2_set_dwn = findCommand("SCS/t134/commands/course_nav2_set_dwn")

function onAirportLoaded()

-- set(ra_bug_pilot, 100) 
-- set(ra_bug_copilot, 600) 
-- set(rsbn_channel_selector_1, 30)
-- set(rsbn_channel_selector_2, 8)

-- set(adf1_left_hundred, 5) 
-- set(adf1_left_tens, 2) 
-- set(adf1_left_int, 5) 

-- set(adf2_left_hundred, 2) 
-- set(adf2_left_tens, 5) 
-- set(adf2_left_int, 5) 

-- set(nav_1, 11040) 
-- set(nav_2, 11040) 

-- set(nav1_course, 264) 
-- set(nav2_course, 264) 
-- commandBegin(course_nav1_set_up)
-- commandEnd(course_nav1_set_up)
-- commandBegin(course_nav1_set_dwn)
-- commandEnd(course_nav1_set_dwn)

-- commandBegin(course_nav2_set_up)
-- commandEnd(course_nav2_set_up)
-- commandBegin(course_nav2_set_dwn)
-- commandEnd(course_nav2_set_dwn)

-- set(trspr_1000, 2) 

-- set(nkp_needle, 264) 
-- set(nkp_needle_copilot, 264) 

end