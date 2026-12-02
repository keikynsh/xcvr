
##################
# I/O constraints
##################

# 156.25 MHz reference clock input
set_property PACKAGE_PIN Y6 [get_ports {refclk0_p_i}]
set_property PACKAGE_PIN Y5 [get_ports {refclk0_n_i}]

set_property PACKAGE_PIN T2 [get_ports {sfp_rxp_i}]
set_property PACKAGE_PIN T1 [get_ports {sfp_rxn_i}]
set_property PACKAGE_PIN R4 [get_ports {sfp_txp_o}]
set_property PACKAGE_PIN R3 [get_ports {sfp_txn_o}]


set_property PACKAGE_PIN A10 [get_ports sfp_tx_fault_i]
set_property IOSTANDARD LVCMOS33 [get_ports sfp_tx_fault_i]

set_property PACKAGE_PIN Y10 [get_ports sfp_tx_disable_o]
set_property IOSTANDARD LVCMOS33 [get_ports sfp_tx_disable_o]

set_property PACKAGE_PIN W10 [get_ports sfp_mod_abs_i]
set_property IOSTANDARD LVCMOS33 [get_ports sfp_mod_abs_i]

set_property PACKAGE_PIN AC11 [get_ports sfp_sda_b]
set_property IOSTANDARD LVCMOS33 [get_ports sfp_sda_b]

set_property PACKAGE_PIN AB11 [get_ports sfp_scl_b]
set_property IOSTANDARD LVCMOS33 [get_ports sfp_scl_b]


# Very important: use POSTPI
set_property TX_PROGCLK_SEL POSTPI [get_cells {inst_gth/inst/gen_gtwizard_gthe4_top.gthe4_sdm_gtwizard_gthe4_inst/gen_gtwizard_gthe4.gen_channel_container[1].gen_enabled_channel.gthe4_channel_wrapper_inst/channel_inst/gthe4_channel_gen.gen_gthe4_channel_inst[0].GTHE4_CHANNEL_PRIM_INST} ]
set_property TXPI_SYNFREQ_PPM "110" [get_cells {inst_gth/inst/gen_gtwizard_gthe4_top.gthe4_sdm_gtwizard_gthe4_inst/gen_gtwizard_gthe4.gen_channel_container[1].gen_enabled_channel.gthe4_channel_wrapper_inst/channel_inst/gthe4_channel_gen.gen_gthe4_channel_inst[0].GTHE4_CHANNEL_PRIM_INST} ]
