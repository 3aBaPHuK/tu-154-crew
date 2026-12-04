-- datarefs for switches



-- front side

kkp_switch_1 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_1")
kkp_switch_2 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_2")
kkp_switch_3 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_3")
kkp_switch_4 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_4")
kkp_switch_5 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_5")
kkp_switch_6 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_6")
kkp_switch_7 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_7")
kkp_switch_8 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_8")
kkp_switch_9 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_9")
kkp_switch_10 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_10")
kkp_switch_11 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_11")
kkp_switch_12 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_12")
kkp_switch_13 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_13")
kkp_switch_14 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_14")
kkp_switch_15 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_15")
kkp_switch_16 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_16")
kkp_switch_17 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_17")
kkp_switch_18 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_18")
kkp_switch_19 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_19")
kkp_switch_20 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_20")
kkp_switch_21 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_21")
kkp_switch_22 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_22")
kkp_switch_23 = createGlobalPropertyi ("cust/t134/kkp/kkp_switch_23")

-- back side
kkp_back_switch_1 = createGlobalPropertyi ("cust/t134/kkp/kkp_back_switch_1")
kkp_back_switch_2 = createGlobalPropertyi ("cust/t134/kkp/kkp_back_switch_2")
kkp_back_switch_3 = createGlobalPropertyi ("cust/t134/kkp/kkp_back_switch_3")
kkp_back_switch_4 = createGlobalPropertyi ("cust/t134/kkp/kkp_back_switch_4")
kkp_back_switch_5 = createGlobalPropertyi ("cust/t134/kkp/kkp_back_switch_5")
kkp_back_switch_6 = createGlobalPropertyi ("cust/t134/kkp/kkp_back_switch_6")
kkp_back_switch_7 = createGlobalPropertyi ("cust/t134/kkp/kkp_back_switch_7")
kkp_back_switch_8 = createGlobalPropertyi ("cust/t134/kkp/kkp_back_switch_8")
kkp_back_switch_9 = createGlobalPropertyi ("cust/t134/kkp/kkp_back_switch_9")
kkp_back_switch_10 = createGlobalPropertyi ("cust/t134/kkp/kkp_back_switch_10")
kkp_back_switch_11 = createGlobalPropertyi ("cust/t134/kkp/kkp_back_switch_11")
kkp_back_switch_12 = createGlobalPropertyi ("cust/t134/kkp/kkp_back_switch_12")
kkp_back_switch_13 = createGlobalPropertyi ("cust/t134/kkp/kkp_back_switch_13")

-- move

kkp_move = createGlobalPropertyf ("cust/t134/kkp/kkp_move", 0)
kkp_flip = createGlobalPropertyi ("cust/t134/kkp/kkp_flip", 0)

function update ()

if get(kkp_flip) > 1 then
	set(kkp_flip, 1)
end


if get(kkp_move) > 4 then
	set(kkp_move, 4)
end

if get(kkp_switch_1) > 1 then
	set (kkp_switch_1, 1)
end


if get(kkp_switch_2) > 1 then
	set (kkp_switch_2, 1)
end

if get(kkp_switch_3) > 1 then
	set (kkp_switch_3, 1)
end

if get(kkp_switch_4) > 1 then
	set (kkp_switch_4, 1)
end

if get(kkp_switch_5) > 1 then
	set (kkp_switch_5, 1)
end

if get(kkp_switch_6) > 1 then
	set (kkp_switch_6, 1)
end

if get(kkp_switch_7) > 1 then
	set (kkp_switch_7, 1)
end

if get(kkp_switch_8) > 1 then
	set (kkp_switch_8, 1)
end

if get(kkp_switch_9) > 1 then
	set (kkp_switch_9, 1)
end

if get(kkp_switch_10) > 1 then
	set (kkp_switch_10, 1)
end

if get(kkp_switch_11) > 1 then
	set (kkp_switch_11, 1)
end

if get(kkp_switch_12) > 1 then
	set (kkp_switch_12, 1)
end

if get(kkp_switch_13) > 1 then
	set (kkp_switch_13, 1)
end

if get(kkp_switch_14) > 1 then
	set (kkp_switch_14, 1)
end

if get(kkp_switch_15) > 1 then
	set (kkp_switch_15, 1)
end

if get(kkp_switch_16) > 1 then
	set (kkp_switch_16, 1)
end

if get(kkp_switch_17) > 1 then
	set (kkp_switch_17, 1)
end

if get(kkp_switch_18) > 1 then
	set (kkp_switch_18, 1)
end

if get(kkp_switch_19) > 1 then
	set (kkp_switch_19, 1)
end

if get(kkp_switch_20) > 1 then
	set (kkp_switch_20, 1)
end

if get(kkp_switch_21) > 1 then
	set (kkp_switch_21, 1)
end

if get(kkp_switch_22) > 1 then
	set (kkp_switch_22, 1)
end

if get(kkp_switch_23) > 1 then
	set (kkp_switch_23, 1)
end

if get(kkp_back_switch_1) > 1 then
	set (kkp_back_switch_1, 1)
end
if get(kkp_back_switch_2) > 1 then
	set (kkp_back_switch_2, 1)
end
if get(kkp_back_switch_3) > 1 then
	set (kkp_back_switch_3, 1)
end
if get(kkp_back_switch_4) > 1 then
	set (kkp_back_switch_4, 1)
end
if get(kkp_back_switch_5) > 1 then
	set (kkp_back_switch_5, 1)
end
if get(kkp_back_switch_6) > 1 then
	set (kkp_back_switch_6, 1)
end
if get(kkp_back_switch_7) > 1 then
	set (kkp_back_switch_7, 1)
end
if get(kkp_back_switch_8) > 1 then
	set (kkp_back_switch_8, 1)
end
if get(kkp_back_switch_9) > 1 then
	set (kkp_back_switch_9, 1)
end
if get(kkp_back_switch_10) > 1 then
	set (kkp_back_switch_10, 1)
end
if get(kkp_back_switch_11) > 1 then
	set (kkp_back_switch_11, 1)
end
if get(kkp_back_switch_12) > 1 then
	set (kkp_back_switch_12, 1)
end
if get(kkp_back_switch_13) > 1 then
	set (kkp_back_switch_13, 1)
end

end