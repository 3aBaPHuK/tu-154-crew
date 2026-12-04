-- this is TCAS root
size = {2048, 2048}


components = {
	
	tcas_panel {
		position = {0, 0, size[1], size[2]},
	},

--	so72_panel {
--		position = {23, 1046, 440, 167},
--	},
	
	tcas_logic {
		position = {0, 0, size[1], size[2]},
	},
	
	tcas_gau {
		position = {11, 11, 482, 530},
	},

	tcas_gau {
		position = {518, 11, 482, 530},
--		var_on = globalPropertyi("cust/t134/tcas/tcas_2_sw")
--		bus115_volt = globalPropertyf("cust/t134/electro/pt_1500c_volt")
--		vsi_brt = globalPropertyi("cust/t134/tcas/vsi_brt")
--		vvi_int = globalPropertyf("cust/t134/tcas/vvi_int")
--		vvi_fail = globalPropertyi("sim/operation/failures/rel_cop_vvi")
	},
}