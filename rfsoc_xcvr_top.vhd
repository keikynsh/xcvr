library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity rfsoc_xcvr_top is
    port (
        refclk0_n_i : in std_logic;
        refclk0_p_i : in std_logic;

        sfp_txn_o : out std_logic;
        sfp_txp_o : out std_logic;
        sfp_rxn_i : in std_logic;
        sfp_rxp_i : in std_logic;

        sfp_tx_fault_i : in std_logic;
        sfp_tx_disable_o : out std_logic;
        sfp_mod_abs_i : in std_logic;
        sfp_sda_b : inout std_logic;
        sfp_scl_b : inout std_logic;
    );
end;

architecture top of rfsoc_xcvr_top is
    component gthe4_sdm
        port (
            gtwiz_userclk_tx_reset_in : in std_logic_vector(0 downto 0);
            gtwiz_userclk_tx_srcclk_out : out std_logic_vector(0 downto 0);
            gtwiz_userclk_tx_usrclk_out : out std_logic_vector(0 downto 0);
            gtwiz_userclk_tx_usrclk2_out : out std_logic_vector(0 downto 0);
            gtwiz_userclk_tx_active_out : out std_logic_vector(0 downto 0);
            gtwiz_userclk_rx_reset_in : in std_logic_vector(0 downto 0);
            gtwiz_userclk_rx_srcclk_out : out std_logic_vector(0 downto 0);
            gtwiz_userclk_rx_usrclk_out : out std_logic_vector(0 downto 0);
            gtwiz_userclk_rx_usrclk2_out : out std_logic_vector(0 downto 0);
            gtwiz_userclk_rx_active_out : out std_logic_vector(0 downto 0);
            gtwiz_buffbypass_tx_reset_in : in std_logic_vector(0 downto 0);
            gtwiz_buffbypass_tx_start_user_in : in std_logic_vector(0 downto 0);
            gtwiz_buffbypass_tx_done_out : out std_logic_vector(0 downto 0);
            gtwiz_buffbypass_tx_error_out : out std_logic_vector(0 downto 0);
            gtwiz_buffbypass_rx_reset_in : in std_logic_vector(0 downto 0);
            gtwiz_buffbypass_rx_start_user_in : in std_logic_vector(0 downto 0);
            gtwiz_buffbypass_rx_done_out : out std_logic_vector(0 downto 0);
            gtwiz_buffbypass_rx_error_out : out std_logic_vector(0 downto 0);
            gtwiz_reset_clk_freerun_in : in std_logic_vector(0 downto 0);
            gtwiz_reset_all_in : in std_logic_vector(0 downto 0);
            gtwiz_reset_tx_pll_and_datapath_in : in std_logic_vector(0 downto 0);
            gtwiz_reset_tx_datapath_in : in std_logic_vector(0 downto 0);
            gtwiz_reset_rx_pll_and_datapath_in : in std_logic_vector(0 downto 0);
            gtwiz_reset_rx_datapath_in : in std_logic_vector(0 downto 0);
            gtwiz_reset_qpll0lock_in : in std_logic_vector(0 downto 0);
            gtwiz_reset_rx_cdr_stable_out : out std_logic_vector(0 downto 0);
            gtwiz_reset_tx_done_out : out std_logic_vector(0 downto 0);
            gtwiz_reset_rx_done_out : out std_logic_vector(0 downto 0);
            gtwiz_reset_qpll0reset_out : out std_logic_vector(0 downto 0);
            gtwiz_userdata_tx_in : in std_logic_vector(15 downto 0);
            gtwiz_userdata_rx_out : out std_logic_vector(15 downto 0);
            drpaddr_in : in std_logic_vector(9 downto 0);
            drpclk_in : in std_logic_vector(0 downto 0);
            drpdi_in : in std_logic_vector(15 downto 0);
            drpen_in : in std_logic_vector(0 downto 0);
            drpwe_in : in std_logic_vector(0 downto 0);
            gthrxn_in : in std_logic_vector(0 downto 0);
            gthrxp_in : in std_logic_vector(0 downto 0);
            qpll0clk_in : in std_logic_vector(0 downto 0);
            qpll0refclk_in : in std_logic_vector(0 downto 0);
            qpll1clk_in : in std_logic_vector(0 downto 0);
            qpll1refclk_in : in std_logic_vector(0 downto 0);
            rx8b10ben_in : in std_logic_vector(0 downto 0);
            rxcommadeten_in : in std_logic_vector(0 downto 0);
            rxmcommaalignen_in : in std_logic_vector(0 downto 0);
            rxpcommaalignen_in : in std_logic_vector(0 downto 0);
            rxslide_in : in std_logic_vector(0 downto 0);
            tx8b10ben_in : in std_logic_vector(0 downto 0);
            txctrl0_in : in std_logic_vector(15 downto 0);
            txctrl1_in : in std_logic_vector(15 downto 0);
            txctrl2_in : in std_logic_vector(7 downto 0);
            txpippmen_in : in std_logic_vector(0 downto 0);
            txpippmovrden_in : in std_logic_vector(0 downto 0);
            txpippmpd_in : in std_logic_vector(0 downto 0);
            txpippmsel_in : in std_logic_vector(0 downto 0);
            txpippmstepsize_in : in std_logic_vector(4 downto 0);
            txpllclksel_in : in std_logic_vector(1 downto 0);
            drpdo_out : out std_logic_vector(15 downto 0);
            drprdy_out : out std_logic_vector(0 downto 0);
            gthtxn_out : out std_logic_vector(0 downto 0);
            gthtxp_out : out std_logic_vector(0 downto 0);
            gtpowergood_out : out std_logic_vector(0 downto 0);
            rxbyteisaligned_out : out std_logic_vector(0 downto 0);
            rxbyterealign_out : out std_logic_vector(0 downto 0);
            rxcommadet_out : out std_logic_vector(0 downto 0);
            rxctrl0_out : out std_logic_vector(15 downto 0);
            rxctrl1_out : out std_logic_vector(15 downto 0);
            rxctrl2_out : out std_logic_vector(7 downto 0);
            rxctrl3_out : out std_logic_vector(7 downto 0);
            rxpmaresetdone_out : out std_logic_vector(0 downto 0);
            txpmaresetdone_out : out std_logic_vector(0 downto 0);
            rxpcsreset_in : in std_logic_vector(0 downto 0);
            txprgdivresetdone_out : out std_logic_vector(0 downto 0)
        );
    end component;

    signal refclk_156m25, refclk_156m25_int : std_logic;
    signal clk_156m25 : std_logic;

begin

    inst_ibufds_gt : IBUFDS_GTE4
    generic map(
        REFCLK_EN_TX_PATH => '0',
        REFCLK_HROW_CK_SEL => "00",
        REFCLK_ICNTL_RX => "00")
    port map(
        O => refclk_156m25,
        ODIV2 => refclk_156m25_int,
        CEB => '0',
        I => refclk0_p_i,
        IB => refclk0_n_i);

    inst_buf_gt : BUFG_GT
    port map(
        O => clk_156m25,
        CE => '1',
        CEMASK => '0',
        CLR => '0',
        CLRMASK => '0',
        DIV => "000",
        I => refclk_156m25_int);
    --  The common part of the gthe4.
    --  The values can be found in the top-level module generated when the common
    --  part is included.
    inst_common : gthe4_common
    generic map(
        AEN_QPLL0_FBDIV => '1',
        AEN_QPLL1_FBDIV => '1',
        AEN_SDM0TOGGLE => '0',
        AEN_SDM1TOGGLE => '0',
        A_SDM0TOGGLE => '0',
        A_SDM1DATA_HIGH => "000000000",
        A_SDM1DATA_LOW => "0000000000000000",
        A_SDM1TOGGLE => '0',
        BIAS_CFG0 => "0000000000000000",
        BIAS_CFG1 => "0000000000000000",
        BIAS_CFG2 => "0000000100100100",
        BIAS_CFG3 => "0000000001000001",
        BIAS_CFG4 => "0000000000010000",
        BIAS_CFG_RSVD => "0000000000000000",
        COMMON_CFG0 => "0000000000000000",
        COMMON_CFG1 => "0000000000000000",
        POR_CFG => "0000000000000000",
        PPF0_CFG => "0000011000000000",
        PPF1_CFG => "0000011000000000",
        QPLL0CLKOUT_RATE => "HALF",
        QPLL0_CFG0 => "0011001100011100",
        QPLL0_CFG1 => "1101000000111000",
        QPLL0_CFG1_G3 => "1101000000111000",
        QPLL0_CFG2 => "0000111111000000",
        QPLL0_CFG2_G3 => "0000111111000000",
        QPLL0_CFG3 => "0000000100100000",
        QPLL0_CFG4 => "0000000000000011",
        QPLL0_CP => "0011111111",
        QPLL0_CP_G3 => "0000001111",
        QPLL0_FBDIV => 64,
        QPLL0_FBDIV_G3 => 160,
        QPLL0_INIT_CFG0 => "0000001010110010",
        QPLL0_INIT_CFG1 => "00000000",
        QPLL0_LOCK_CFG => "0010010111101000",
        QPLL0_LOCK_CFG_G3 => "0010010111101000",
        QPLL0_LPF => "1000111111",
        QPLL0_LPF_G3 => "0111010101",
        QPLL0_PCI_EN => '0',
        QPLL0_RATE_SW_USE_DRP => '1',
        QPLL0_REFCLK_DIV => 1,
        QPLL0_SDM_CFG0 => "0000000000000000",
        QPLL0_SDM_CFG1 => "0000000000000000",
        QPLL0_SDM_CFG2 => "0000000000000000",
        QPLL1CLKOUT_RATE => "HALF",
        QPLL1_CFG0 => "0011001100011100",
        QPLL1_CFG1 => "1101000000111000",
        QPLL1_CFG1_G3 => "1101000000111000",
        QPLL1_CFG2 => "0000111111000011",
        QPLL1_CFG2_G3 => "0000111111000011",
        QPLL1_CFG3 => "0000000100100000",
        QPLL1_CFG4 => "0000000000000011",
        QPLL1_CP => "0011111111",
        QPLL1_CP_G3 => "0001111111",
        QPLL1_FBDIV => 63,
        QPLL1_FBDIV_G3 => 80,
        QPLL1_INIT_CFG0 => "0000001010110010",
        QPLL1_INIT_CFG1 => "00000000",
        QPLL1_LOCK_CFG => "0010010111101000",
        QPLL1_LOCK_CFG_G3 => "0010010111101000",
        QPLL1_LPF => "1000011111",
        QPLL1_LPF_G3 => "0111010100",
        QPLL1_PCI_EN => '0',
        QPLL1_RATE_SW_USE_DRP => '1',
        QPLL1_REFCLK_DIV => 1,
        QPLL1_SDM_CFG0 => "0000000000000000",
        QPLL1_SDM_CFG1 => "0000000000000000",
        QPLL1_SDM_CFG2 => "0000000000000000",
        RSVD_ATTR0 => "0000000000000000",
        RSVD_ATTR1 => "0000000000000000",
        RSVD_ATTR2 => "0000000000000000",
        RSVD_ATTR3 => "0000000000000000",
        RXRECCLKOUT0_SEL => "00",
        RXRECCLKOUT1_SEL => "00",
        SARC_ENB => '0',
        SARC_SEL => '0',
        SDM0INITSEED0_0 => "0000000100010001",
        SDM0INITSEED0_1 => "000010001",
        SIM_DEVICE => "ULTRASCALE_PLUS",
        SIM_MODE => "FAST",
        SIM_RESET_SPEEDUP => "TRUE"
    )
    port map(
        BGBYPASSB => '1',
        BGMONITORENB => '1',
        BGPDB => '1',
        BGRCALOVRD => "11111",
        BGRCALOVRDENB => '1',

        DRPADDR => (others => '0'),
        DRPCLK => clk_62m5,
        DRPDI => (others => '0'),
        DRPEN => '0',
        DRPWE => '0',
        DRPDO => open,
        DRPRDY => open,

        GTGREFCLK0 => '0',
        GTGREFCLK1 => '0',
        GTNORTHREFCLK00 => '0',
        GTNORTHREFCLK01 => '0',
        GTNORTHREFCLK10 => '0',
        GTNORTHREFCLK11 => '0',
        GTREFCLK00 => refclk_156m25,
        GTREFCLK01 => refclk_156m25,
        GTREFCLK10 => '0',
        GTREFCLK11 => '0',
        GTSOUTHREFCLK00 => '0',
        GTSOUTHREFCLK01 => '0',
        GTSOUTHREFCLK10 => '0',
        GTSOUTHREFCLK11 => '0',

        PCIERATEQPLL0 => "000",
        PCIERATEQPLL1 => "000",
        PMARSVD0 => x"00",
        PMARSVD1 => x"00",

        QPLL0CLKRSVD0 => '0',
        QPLL0CLKRSVD1 => '0',
        QPLL0FBDIV => x"40",
        QPLL0LOCKDETCLK => '0',
        QPLL0LOCKEN => '1',
        QPLL0PD => '0',
        QPLL0REFCLKSEL => "001", -- gtrefclk0
        QPLL0RESET => qpll_reset,
        QPLL1CLKRSVD0 => '0',
        QPLL1CLKRSVD1 => '0',
        QPLL1FBDIV => x"40",
        QPLL1LOCKDETCLK => '0',
        QPLL1LOCKEN => '1',
        QPLL1PD => '0',
        QPLL1REFCLKSEL => "001",
        QPLL1RESET => qpll_reset,
        QPLLRSVD1 => x"00",
        QPLLRSVD2 => "00000",
        QPLLRSVD3 => "00000",
        QPLLRSVD4 => x"00",
        RCALENB => '1',
        SDM0DATA => mpll_data,
        SDM0RESET => '0',
        SDM0TOGGLE => mpll_toggle,
        SDM0WIDTH => "00", -- 00:24b
        SDM1DATA => hpll_data,
        SDM1RESET => '0',
        SDM1TOGGLE => hpll_toggle,
        SDM1WIDTH => "00", -- 00:24b
        TCONGPI => b"00_0000_0000",
        TCONPOWERUP => '0',
        TCONRESET => "00",
        TCONRSVDIN1 => "00",
        PMARSVDOUT0 => open,
        PMARSVDOUT1 => open,
        QPLL0FBCLKLOST => open,
        QPLL0LOCK => qpll0_lock,
        QPLL0OUTCLK => qpll0_outclk,
        QPLL0OUTREFCLK => qpll0_outrefclk,
        QPLL0REFCLKLOST => open,
        QPLL1FBCLKLOST => open,
        QPLL1LOCK => qpll1_lock,
        QPLL1OUTCLK => qpll1_outclk,
        QPLL1OUTREFCLK => qpll1_outrefclk,
        QPLL1REFCLKLOST => open,
        QPLLDMONITOR0 => open,
        QPLLDMONITOR1 => open,
        REFCLKOUTMONITOR0 => open,
        REFCLKOUTMONITOR1 => open,
        RXRECCLK0SEL => open,
        RXRECCLK1SEL => open,
        SDM0FINALOUT => open,
        SDM0TESTDATA => open,
        SDM1FINALOUT => open,
        SDM1TESTDATA => open,
        TCONGPO => open,
        TCONRSVDOUT0 => open
    );

    qpll_lock <= qpll0_lock; --  and qpll0_lock;

    inst_gth : gthe4_sdm
    port map(
        gthrxn_in(0) => sfp_rxn_i,
        gthrxp_in(0) => sfp_rxp_i,
        gthtxn_out(0) => sfp_txn_o,
        gthtxp_out(0) => sfp_txp_o,

        gtwiz_userclk_tx_reset_in(0) => gtwiz_userclk_tx_reset_out,
        gtwiz_userclk_tx_srcclk_out => open,
        gtwiz_userclk_tx_usrclk_out => open,
        gtwiz_userclk_tx_usrclk2_out(0) => phy16_in.ref_clk,
        gtwiz_userclk_tx_active_out(0) => gtwiz_userclk_tx_active_in,
        gtwiz_userclk_rx_reset_in(0) => gtwiz_userclk_rx_reset_out,
        gtwiz_userclk_rx_srcclk_out => open,
        gtwiz_userclk_rx_usrclk_out => open,
        gtwiz_userclk_rx_usrclk2_out(0) => phy16_in.rx_clk,
        gtwiz_userclk_rx_active_out(0) => gtwiz_userclk_rx_active_in,
        gtwiz_buffbypass_tx_reset_in(0) => gtwiz_buffbypass_tx_reset_out,
        gtwiz_buffbypass_tx_start_user_in(0) => '0',
        gtwiz_buffbypass_tx_done_out(0) => gtwiz_buffbypass_tx_done_in,
        gtwiz_buffbypass_tx_error_out(0) => gtwiz_buffbypass_tx_error_in,
        gtwiz_buffbypass_rx_reset_in(0) => gtwiz_buffbypass_rx_reset_out,
        gtwiz_buffbypass_rx_start_user_in(0) => gtwiz_buffbypass_rx_start_user_out,
        gtwiz_buffbypass_rx_done_out(0) => gtwiz_buffbypass_rx_done_in,
        gtwiz_buffbypass_rx_error_out(0) => gtwiz_buffbypass_rx_error_in,

        gtwiz_reset_qpll0reset_out(0) => qpll_reset,
        gtwiz_reset_qpll0lock_in(0) => qpll_lock,
        gtwiz_reset_clk_freerun_in(0) => clk_62m5,
        gtwiz_reset_all_in(0) => gtwiz_reset_all_out,
        gtwiz_reset_tx_pll_and_datapath_in(0) => '0',
        gtwiz_reset_tx_datapath_in(0) => '0',
        gtwiz_reset_rx_pll_and_datapath_in(0) => '0',
        gtwiz_reset_rx_datapath_in(0) => '0',
        gtwiz_reset_rx_cdr_stable_out(0) => gtwiz_reset_rx_cdr_stable_out, --gth_status_a(2),
        gtwiz_reset_tx_done_out(0) => gtwiz_reset_tx_done_in, --gth_status_a(3),
        gtwiz_reset_rx_done_out(0) => gtwiz_reset_rx_done_in, -- gth_status_a(4),
        gtwiz_userdata_tx_in => gth_tx_data_out,
        gtwiz_userdata_rx_out => gth_rx_data_in,

        qpll0clk_in(0) => qpll0_outclk,
        qpll0refclk_in(0) => qpll0_outrefclk,
        qpll1clk_in(0) => qpll1_outclk,
        qpll1refclk_in(0) => qpll1_outrefclk,

        txpllclksel_in => "11", --  11: QPLL0
        rx8b10ben_in(0) => '1',
        rxcommadeten_in(0) => '1',
        rxmcommaalignen_in(0) => '0',
        rxpcommaalignen_in(0) => '0',
        rxslide_in(0) => gth_rx_slide_out,
        tx8b10ben_in(0) => '1',
        txctrl0_in => x"0000",
        txctrl1_in => x"0000",
        txctrl2_in => gth_tx_k_out,
        gtpowergood_out(0) => gth_powergood,
        rxbyteisaligned_out(0) => gth_rx_byte_aligned_in,
        rxbyterealign_out => open,
        rxcommadet_out(0) => gth_rx_comma_det_in,
        rxctrl0_out => gth_rx_k_in,
        rxctrl1_out => gth_rx_disp_err_in,
        rxctrl2_out => open,
        rxctrl3_out => gth_rx_dec_err_in,
        rxpmaresetdone_out(0) => gth_rx_pma_reset_done_in,
        txpmaresetdone_out(0) => gth_tx_pma_reset_done_in,
        txprgdivresetdone_out(0) => gth_tx_prg_div_reset_done,
        rxpcsreset_in(0) => rx_bitslide_pcs_reset,

        txpippmen_in(0) => '1',
        txpippmovrden_in(0) => '0',
        txpippmsel_in(0) => '1',
        txpippmpd_in(0) => '0',
        txpippmstepsize_in => b"1_0001", -- txpippmstepsize, -- b"1_0000",

        drpaddr_in => (others => '0'),
        drpclk_in(0) => clk_62m5,
        drpdi_in => (others => '0'),
        drpdo_out => open,
        drpen_in(0) => '0',
        drpwe_in(0) => '0',
        drprdy_out => open
    );
end top;