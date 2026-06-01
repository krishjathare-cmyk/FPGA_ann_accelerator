library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

package weights_pkg is

    type weight_of_Layer_0 is array (0 to 10) of signed(15 downto 0);
    type weight_of_Layer_2 is array (0 to 31) of signed(15 downto 0);
    type weight_of_Layer_4 is array (0 to 7) of signed(15 downto 0);
    type weight_of_Layer_6 is array (0 to 3) of signed(15 downto 0);

    constant L0_N0: weight_of_Layer_0 := (
    to_signed(17, 16),
    to_signed(84, 16),
    to_signed(2, 16),
    to_signed(-10, 16),
    to_signed(-24, 16),
    to_signed(17, 16),
    to_signed(-58, 16),
    to_signed(38, 16),
    to_signed(-35, 16),
    to_signed(39, 16),
    to_signed(-84, 16)
    );
    constant L0_N1: weight_of_Layer_0 := (
        to_signed(96, 16),
        to_signed(55, 16),
        to_signed(-12, 16),
        to_signed(-5, 16),
        to_signed(30, 16),
        to_signed(-96, 16),
        to_signed(70, 16),
        to_signed(-22, 16),
        to_signed(-83, 16),
        to_signed(-38, 16),
        to_signed(10, 16)
    );
    constant L0_N2: weight_of_Layer_0 := (
        to_signed(118, 16),
        to_signed(137, 16),
        to_signed(-55, 16),
        to_signed(1, 16),
        to_signed(37, 16),
        to_signed(67, 16),
        to_signed(-52, 16),
        to_signed(56, 16),
        to_signed(-23, 16),
        to_signed(-27, 16),
        to_signed(-29, 16)
    );
    constant L0_N3: weight_of_Layer_0 := (
        to_signed(-4, 16),
        to_signed(-49, 16),
        to_signed(-29, 16),
        to_signed(-11, 16),
        to_signed(5, 16),
        to_signed(29, 16),
        to_signed(-102, 16),
        to_signed(-139, 16),
        to_signed(-70, 16),
        to_signed(-27, 16),
        to_signed(30, 16)
    );
    constant L0_N4: weight_of_Layer_0 := (
        to_signed(102, 16),
        to_signed(-155, 16),
        to_signed(-5, 16),
        to_signed(139, 16),
        to_signed(1, 16),
        to_signed(3, 16),
        to_signed(-68, 16),
        to_signed(-19, 16),
        to_signed(76, 16),
        to_signed(-48, 16),
        to_signed(21, 16)
    );
    constant L0_N5: weight_of_Layer_0 := (
        to_signed(124, 16),
        to_signed(149, 16),
        to_signed(46, 16),
        to_signed(-24, 16),
        to_signed(-30, 16),
        to_signed(-8, 16),
        to_signed(15, 16),
        to_signed(47, 16),
        to_signed(-18, 16),
        to_signed(-55, 16),
        to_signed(33, 16)
    );
    constant L0_N6: weight_of_Layer_0 := (
        to_signed(147, 16),
        to_signed(-150, 16),
        to_signed(9, 16),
        to_signed(-3, 16),
        to_signed(-26, 16),
        to_signed(40, 16),
        to_signed(-11, 16),
        to_signed(-24, 16),
        to_signed(-13, 16),
        to_signed(-54, 16),
        to_signed(-46, 16)
    );
    constant L0_N7: weight_of_Layer_0 := (
        to_signed(100, 16),
        to_signed(178, 16),
        to_signed(-3, 16),
        to_signed(47, 16),
        to_signed(-65, 16),
        to_signed(73, 16),
        to_signed(-27, 16),
        to_signed(-9, 16),
        to_signed(37, 16),
        to_signed(-50, 16),
        to_signed(-6, 16)
    );
    constant L0_N8: weight_of_Layer_0 := (
        to_signed(-51, 16),
        to_signed(-38, 16),
        to_signed(1, 16),
        to_signed(-36, 16),
        to_signed(-61, 16),
        to_signed(-21, 16),
        to_signed(-103, 16),
        to_signed(-13, 16),
        to_signed(-46, 16),
        to_signed(71, 16),
        to_signed(53, 16)
    );
    constant L0_N9: weight_of_Layer_0 := (
        to_signed(-347, 16),
        to_signed(6, 16),
        to_signed(-1, 16),
        to_signed(-18, 16),
        to_signed(39, 16),
        to_signed(28, 16),
        to_signed(12, 16),
        to_signed(-45, 16),
        to_signed(2, 16),
        to_signed(42, 16),
        to_signed(-35, 16)
    );
    constant L0_N10: weight_of_Layer_0 := (
        to_signed(115, 16),
        to_signed(189, 16),
        to_signed(-36, 16),
        to_signed(17, 16),
        to_signed(-61, 16),
        to_signed(-36, 16),
        to_signed(45, 16),
        to_signed(-12, 16),
        to_signed(43, 16),
        to_signed(-25, 16),
        to_signed(22, 16)
    );
    constant L0_N11: weight_of_Layer_0 := (
        to_signed(-417, 16),
        to_signed(35, 16),
        to_signed(-11, 16),
        to_signed(-26, 16),
        to_signed(6, 16),
        to_signed(28, 16),
        to_signed(9, 16),
        to_signed(15, 16),
        to_signed(-39, 16),
        to_signed(7, 16),
        to_signed(-29, 16)
    );
    constant L0_N12: weight_of_Layer_0 := (
        to_signed(118, 16),
        to_signed(162, 16),
        to_signed(-29, 16),
        to_signed(-28, 16),
        to_signed(70, 16),
        to_signed(15, 16),
        to_signed(-34, 16),
        to_signed(-32, 16),
        to_signed(55, 16),
        to_signed(36, 16),
        to_signed(68, 16)
    );
    constant L0_N13: weight_of_Layer_0 := (
        to_signed(-18, 16),
        to_signed(-128, 16),
        to_signed(50, 16),
        to_signed(30, 16),
        to_signed(12, 16),
        to_signed(-17, 16),
        to_signed(91, 16),
        to_signed(-17, 16),
        to_signed(14, 16),
        to_signed(-42, 16),
        to_signed(11, 16)
    );
    constant L0_N14: weight_of_Layer_0 := (
        to_signed(97, 16),
        to_signed(141, 16),
        to_signed(-67, 16),
        to_signed(65, 16),
        to_signed(44, 16),
        to_signed(-106, 16),
        to_signed(26, 16),
        to_signed(31, 16),
        to_signed(79, 16),
        to_signed(-24, 16),
        to_signed(73, 16)
    );
    constant L0_N15: weight_of_Layer_0 := (
        to_signed(-31, 16),
        to_signed(41, 16),
        to_signed(-42, 16),
        to_signed(26, 16),
        to_signed(45, 16),
        to_signed(97, 16),
        to_signed(40, 16),
        to_signed(41, 16),
        to_signed(11, 16),
        to_signed(21, 16),
        to_signed(-31, 16)
    );
    constant L0_N16: weight_of_Layer_0 := (
        to_signed(67, 16),
        to_signed(-85, 16),
        to_signed(-63, 16),
        to_signed(49, 16),
        to_signed(-53, 16),
        to_signed(-56, 16),
        to_signed(52, 16),
        to_signed(69, 16),
        to_signed(-32, 16),
        to_signed(52, 16),
        to_signed(-6, 16)
    );
    constant L0_N17: weight_of_Layer_0 := (
        to_signed(-68, 16),
        to_signed(-110, 16),
        to_signed(95, 16),
        to_signed(-67, 16),
        to_signed(62, 16),
        to_signed(96, 16),
        to_signed(-10, 16),
        to_signed(64, 16),
        to_signed(26, 16),
        to_signed(60, 16),
        to_signed(37, 16)
    );
    constant L0_N18: weight_of_Layer_0 := (
        to_signed(-126, 16),
        to_signed(-51, 16),
        to_signed(-52, 16),
        to_signed(6, 16),
        to_signed(-26, 16),
        to_signed(8, 16),
        to_signed(-71, 16),
        to_signed(94, 16),
        to_signed(-53, 16),
        to_signed(19, 16),
        to_signed(55, 16)
    );
    constant L0_N19: weight_of_Layer_0 := (
        to_signed(88, 16),
        to_signed(-157, 16),
        to_signed(-83, 16),
        to_signed(6, 16),
        to_signed(-21, 16),
        to_signed(-11, 16),
        to_signed(15, 16),
        to_signed(-64, 16),
        to_signed(59, 16),
        to_signed(14, 16),
        to_signed(-37, 16)
    );
    constant L0_N20: weight_of_Layer_0 := (
        to_signed(-105, 16),
        to_signed(-50, 16),
        to_signed(75, 16),
        to_signed(19, 16),
        to_signed(19, 16),
        to_signed(-64, 16),
        to_signed(12, 16),
        to_signed(79, 16),
        to_signed(-116, 16),
        to_signed(-94, 16),
        to_signed(-34, 16)
    );
    constant L0_N21: weight_of_Layer_0 := (
        to_signed(96, 16),
        to_signed(153, 16),
        to_signed(-36, 16),
        to_signed(24, 16),
        to_signed(-13, 16),
        to_signed(43, 16),
        to_signed(-6, 16),
        to_signed(-14, 16),
        to_signed(0, 16),
        to_signed(36, 16),
        to_signed(-45, 16)
    );
    constant L0_N22: weight_of_Layer_0 := (
        to_signed(81, 16),
        to_signed(22, 16),
        to_signed(-18, 16),
        to_signed(25, 16),
        to_signed(23, 16),
        to_signed(-63, 16),
        to_signed(0, 16),
        to_signed(2, 16),
        to_signed(-48, 16),
        to_signed(62, 16),
        to_signed(-20, 16)
    );
    constant L0_N23: weight_of_Layer_0 := (
        to_signed(88, 16),
        to_signed(-122, 16),
        to_signed(-9, 16),
        to_signed(-94, 16),
        to_signed(-45, 16),
        to_signed(-30, 16),
        to_signed(-24, 16),
        to_signed(40, 16),
        to_signed(-7, 16),
        to_signed(5, 16),
        to_signed(24, 16)
    );
    constant L0_N24: weight_of_Layer_0 := (
        to_signed(37, 16),
        to_signed(-81, 16),
        to_signed(84, 16),
        to_signed(0, 16),
        to_signed(12, 16),
        to_signed(18, 16),
        to_signed(-18, 16),
        to_signed(-85, 16),
        to_signed(42, 16),
        to_signed(92, 16),
        to_signed(55, 16)
    );
    constant L0_N25: weight_of_Layer_0 := (
        to_signed(-55, 16),
        to_signed(-39, 16),
        to_signed(47, 16),
        to_signed(-105, 16),
        to_signed(-18, 16),
        to_signed(-25, 16),
        to_signed(-75, 16),
        to_signed(-77, 16),
        to_signed(-29, 16),
        to_signed(-2, 16),
        to_signed(17, 16)
    );
    constant L0_N26: weight_of_Layer_0 := (
        to_signed(66, 16),
        to_signed(-58, 16),
        to_signed(70, 16),
        to_signed(54, 16),
        to_signed(-7, 16),
        to_signed(63, 16),
        to_signed(38, 16),
        to_signed(136, 16),
        to_signed(8, 16),
        to_signed(38, 16),
        to_signed(53, 16)
    );
    constant L0_N27: weight_of_Layer_0 := (
        to_signed(168, 16),
        to_signed(-178, 16),
        to_signed(-66, 16),
        to_signed(20, 16),
        to_signed(-12, 16),
        to_signed(33, 16),
        to_signed(-14, 16),
        to_signed(72, 16),
        to_signed(-70, 16),
        to_signed(-50, 16),
        to_signed(59, 16)
    );
    constant L0_N28: weight_of_Layer_0 := (
        to_signed(-55, 16),
        to_signed(-69, 16),
        to_signed(-99, 16),
        to_signed(41, 16),
        to_signed(-1, 16),
        to_signed(-24, 16),
        to_signed(25, 16),
        to_signed(75, 16),
        to_signed(22, 16),
        to_signed(39, 16),
        to_signed(67, 16)
    );
    constant L0_N29: weight_of_Layer_0 := (
        to_signed(41, 16),
        to_signed(147, 16),
        to_signed(-22, 16),
        to_signed(1, 16),
        to_signed(-47, 16),
        to_signed(-27, 16),
        to_signed(12, 16),
        to_signed(70, 16),
        to_signed(-23, 16),
        to_signed(-54, 16),
        to_signed(23, 16)
    );
    constant L0_N30: weight_of_Layer_0 := (
        to_signed(38, 16),
        to_signed(-116, 16),
        to_signed(-59, 16),
        to_signed(6, 16),
        to_signed(-67, 16),
        to_signed(-122, 16),
        to_signed(37, 16),
        to_signed(-83, 16),
        to_signed(3, 16),
        to_signed(-36, 16),
        to_signed(-47, 16)
    );
    constant L0_N31: weight_of_Layer_0 := (
        to_signed(-7, 16),
        to_signed(-7, 16),
        to_signed(-27, 16),
        to_signed(-75, 16),
        to_signed(126, 16),
        to_signed(-52, 16),
        to_signed(-66, 16),
        to_signed(-8, 16),
        to_signed(-68, 16),
        to_signed(118, 16),
        to_signed(-56, 16)
    );
    constant L0_B0 : signed(15 downto 0) := to_signed(35, 16);
    constant L0_B1 : signed(15 downto 0) := to_signed(29, 16);
    constant L0_B2 : signed(15 downto 0) := to_signed(-25, 16);
    constant L0_B3 : signed(15 downto 0) := to_signed(79, 16);
    constant L0_B4 : signed(15 downto 0) := to_signed(2, 16);
    constant L0_B5 : signed(15 downto 0) := to_signed(30, 16);
    constant L0_B6 : signed(15 downto 0) := to_signed(32, 16);
    constant L0_B7 : signed(15 downto 0) := to_signed(40, 16);
    constant L0_B8 : signed(15 downto 0) := to_signed(-86, 16);
    constant L0_B9 : signed(15 downto 0) := to_signed(88, 16);
    constant L0_B10 : signed(15 downto 0) := to_signed(-6, 16);
    constant L0_B11 : signed(15 downto 0) := to_signed(23, 16);
    constant L0_B12 : signed(15 downto 0) := to_signed(-23, 16);
    constant L0_B13 : signed(15 downto 0) := to_signed(55, 16);
    constant L0_B14 : signed(15 downto 0) := to_signed(2, 16);
    constant L0_B15 : signed(15 downto 0) := to_signed(61, 16);
    constant L0_B16 : signed(15 downto 0) := to_signed(72, 16);
    constant L0_B17 : signed(15 downto 0) := to_signed(100, 16);
    constant L0_B18 : signed(15 downto 0) := to_signed(36, 16);
    constant L0_B19 : signed(15 downto 0) := to_signed(107, 16);
    constant L0_B20 : signed(15 downto 0) := to_signed(-37, 16);
    constant L0_B21 : signed(15 downto 0) := to_signed(1, 16);
    constant L0_B22 : signed(15 downto 0) := to_signed(-29, 16);
    constant L0_B23 : signed(15 downto 0) := to_signed(65, 16);
    constant L0_B24 : signed(15 downto 0) := to_signed(28, 16);
    constant L0_B25 : signed(15 downto 0) := to_signed(-61, 16);
    constant L0_B26 : signed(15 downto 0) := to_signed(59, 16);
    constant L0_B27 : signed(15 downto 0) := to_signed(35, 16);
    constant L0_B28 : signed(15 downto 0) := to_signed(59, 16);
    constant L0_B29 : signed(15 downto 0) := to_signed(62, 16);
    constant L0_B30 : signed(15 downto 0) := to_signed(48, 16);
    constant L0_B31 : signed(15 downto 0) := to_signed(-64, 16);
    constant L2_N0: weight_of_Layer_2 := (
        to_signed(22, 16),
        to_signed(35, 16),
        to_signed(-33, 16),
        to_signed(31, 16),
        to_signed(13, 16),
        to_signed(-44, 16),
        to_signed(26, 16),
        to_signed(15, 16),
        to_signed(39, 16),
        to_signed(-37, 16),
        to_signed(-34, 16),
        to_signed(-23, 16),
        to_signed(-25, 16),
        to_signed(-10, 16),
        to_signed(3, 16),
        to_signed(-45, 16),
        to_signed(6, 16),
        to_signed(-35, 16),
        to_signed(-24, 16),
        to_signed(-16, 16),
        to_signed(-17, 16),
        to_signed(-42, 16),
        to_signed(-40, 16),
        to_signed(-4, 16),
        to_signed(-29, 16),
        to_signed(-26, 16),
        to_signed(-43, 16),
        to_signed(-47, 16),
        to_signed(24, 16),
        to_signed(11, 16),
        to_signed(-3, 16),
        to_signed(-29, 16)
    );
    constant L2_N1: weight_of_Layer_2 := (
        to_signed(-31, 16),
        to_signed(-42, 16),
        to_signed(4, 16),
        to_signed(89, 16),
        to_signed(66, 16),
        to_signed(1, 16),
        to_signed(48, 16),
        to_signed(6, 16),
        to_signed(91, 16),
        to_signed(107, 16),
        to_signed(-37, 16),
        to_signed(140, 16),
        to_signed(50, 16),
        to_signed(59, 16),
        to_signed(-59, 16),
        to_signed(57, 16),
        to_signed(13, 16),
        to_signed(84, 16),
        to_signed(91, 16),
        to_signed(42, 16),
        to_signed(-35, 16),
        to_signed(-7, 16),
        to_signed(-48, 16),
        to_signed(-5, 16),
        to_signed(110, 16),
        to_signed(49, 16),
        to_signed(17, 16),
        to_signed(179, 16),
        to_signed(26, 16),
        to_signed(-18, 16),
        to_signed(92, 16),
        to_signed(-5, 16)
    );
    constant L2_N2: weight_of_Layer_2 := (
        to_signed(50, 16),
        to_signed(32, 16),
        to_signed(-50, 16),
        to_signed(90, 16),
        to_signed(104, 16),
        to_signed(-24, 16),
        to_signed(84, 16),
        to_signed(-49, 16),
        to_signed(9, 16),
        to_signed(166, 16),
        to_signed(-23, 16),
        to_signed(201, 16),
        to_signed(-60, 16),
        to_signed(26, 16),
        to_signed(3, 16),
        to_signed(14, 16),
        to_signed(46, 16),
        to_signed(109, 16),
        to_signed(70, 16),
        to_signed(88, 16),
        to_signed(79, 16),
        to_signed(-10, 16),
        to_signed(-3, 16),
        to_signed(55, 16),
        to_signed(49, 16),
        to_signed(12, 16),
        to_signed(70, 16),
        to_signed(176, 16),
        to_signed(48, 16),
        to_signed(-19, 16),
        to_signed(64, 16),
        to_signed(-5, 16)
    );
    constant L2_N3: weight_of_Layer_2 := (
        to_signed(50, 16),
        to_signed(39, 16),
        to_signed(96, 16),
        to_signed(-45, 16),
        to_signed(-119, 16),
        to_signed(72, 16),
        to_signed(-38, 16),
        to_signed(107, 16),
        to_signed(-6, 16),
        to_signed(-139, 16),
        to_signed(98, 16),
        to_signed(-120, 16),
        to_signed(64, 16),
        to_signed(-34, 16),
        to_signed(90, 16),
        to_signed(59, 16),
        to_signed(-19, 16),
        to_signed(-95, 16),
        to_signed(-26, 16),
        to_signed(-77, 16),
        to_signed(-36, 16),
        to_signed(61, 16),
        to_signed(22, 16),
        to_signed(11, 16),
        to_signed(-40, 16),
        to_signed(-24, 16),
        to_signed(29, 16),
        to_signed(-168, 16),
        to_signed(-6, 16),
        to_signed(53, 16),
        to_signed(-58, 16),
        to_signed(80, 16)
    );
    constant L2_N4: weight_of_Layer_2 := (
        to_signed(28, 16),
        to_signed(72, 16),
        to_signed(26, 16),
        to_signed(-47, 16),
        to_signed(-91, 16),
        to_signed(12, 16),
        to_signed(-3, 16),
        to_signed(83, 16),
        to_signed(-22, 16),
        to_signed(-86, 16),
        to_signed(86, 16),
        to_signed(-106, 16),
        to_signed(16, 16),
        to_signed(17, 16),
        to_signed(14, 16),
        to_signed(3, 16),
        to_signed(19, 16),
        to_signed(-74, 16),
        to_signed(-31, 16),
        to_signed(-95, 16),
        to_signed(-41, 16),
        to_signed(52, 16),
        to_signed(62, 16),
        to_signed(3, 16),
        to_signed(-48, 16),
        to_signed(9, 16),
        to_signed(-18, 16),
        to_signed(-89, 16),
        to_signed(8, 16),
        to_signed(32, 16),
        to_signed(-56, 16),
        to_signed(94, 16)
    );
    constant L2_N5: weight_of_Layer_2 := (
        to_signed(-25, 16),
        to_signed(30, 16),
        to_signed(13, 16),
        to_signed(55, 16),
        to_signed(80, 16),
        to_signed(-44, 16),
        to_signed(110, 16),
        to_signed(-78, 16),
        to_signed(51, 16),
        to_signed(109, 16),
        to_signed(3, 16),
        to_signed(115, 16),
        to_signed(-58, 16),
        to_signed(66, 16),
        to_signed(-53, 16),
        to_signed(25, 16),
        to_signed(71, 16),
        to_signed(87, 16),
        to_signed(42, 16),
        to_signed(114, 16),
        to_signed(37, 16),
        to_signed(-63, 16),
        to_signed(-13, 16),
        to_signed(53, 16),
        to_signed(53, 16),
        to_signed(22, 16),
        to_signed(71, 16),
        to_signed(142, 16),
        to_signed(49, 16),
        to_signed(22, 16),
        to_signed(98, 16),
        to_signed(-34, 16)
    );
    constant L2_N6: weight_of_Layer_2 := (
        to_signed(6, 16),
        to_signed(45, 16),
        to_signed(47, 16),
        to_signed(-54, 16),
        to_signed(-32, 16),
        to_signed(73, 16),
        to_signed(-28, 16),
        to_signed(41, 16),
        to_signed(18, 16),
        to_signed(-51, 16),
        to_signed(63, 16),
        to_signed(-101, 16),
        to_signed(78, 16),
        to_signed(33, 16),
        to_signed(87, 16),
        to_signed(35, 16),
        to_signed(-4, 16),
        to_signed(-42, 16),
        to_signed(-30, 16),
        to_signed(-33, 16),
        to_signed(-26, 16),
        to_signed(48, 16),
        to_signed(-37, 16),
        to_signed(-22, 16),
        to_signed(-11, 16),
        to_signed(18, 16),
        to_signed(-39, 16),
        to_signed(-155, 16),
        to_signed(60, 16),
        to_signed(31, 16),
        to_signed(-115, 16),
        to_signed(74, 16)
    );
    constant L2_N7: weight_of_Layer_2 := (
        to_signed(7, 16),
        to_signed(-44, 16),
        to_signed(-35, 16),
        to_signed(95, 16),
        to_signed(148, 16),
        to_signed(21, 16),
        to_signed(60, 16),
        to_signed(-47, 16),
        to_signed(66, 16),
        to_signed(159, 16),
        to_signed(-8, 16),
        to_signed(209, 16),
        to_signed(-4, 16),
        to_signed(117, 16),
        to_signed(-17, 16),
        to_signed(-5, 16),
        to_signed(68, 16),
        to_signed(101, 16),
        to_signed(76, 16),
        to_signed(117, 16),
        to_signed(51, 16),
        to_signed(-36, 16),
        to_signed(31, 16),
        to_signed(83, 16),
        to_signed(64, 16),
        to_signed(88, 16),
        to_signed(29, 16),
        to_signed(205, 16),
        to_signed(66, 16),
        to_signed(-15, 16),
        to_signed(146, 16),
        to_signed(-41, 16)
    );
    constant L2_B0 : signed(15 downto 0) := to_signed(-16, 16);
    constant L2_B1 : signed(15 downto 0) := to_signed(-27, 16);
    constant L2_B2 : signed(15 downto 0) := to_signed(69, 16);
    constant L2_B3 : signed(15 downto 0) := to_signed(29, 16);
    constant L2_B4 : signed(15 downto 0) := to_signed(-15, 16);
    constant L2_B5 : signed(15 downto 0) := to_signed(67, 16);
    constant L2_B6 : signed(15 downto 0) := to_signed(5, 16);
    constant L2_B7 : signed(15 downto 0) := to_signed(43, 16);
    constant L4_N0: weight_of_Layer_4 := (
        to_signed(-5, 16),
        to_signed(168, 16),
        to_signed(276, 16),
        to_signed(-86, 16),
        to_signed(-69, 16),
        to_signed(242, 16),
        to_signed(-49, 16),
        to_signed(236, 16)
    );
    constant L4_N1: weight_of_Layer_4 := (
        to_signed(62, 16),
        to_signed(3, 16),
        to_signed(-139, 16),
        to_signed(138, 16),
        to_signed(130, 16),
        to_signed(-115, 16),
        to_signed(-31, 16),
        to_signed(-103, 16)
    );
    constant L4_N2: weight_of_Layer_4 := (
        to_signed(35, 16),
        to_signed(-13, 16),
        to_signed(-139, 16),
        to_signed(165, 16),
        to_signed(143, 16),
        to_signed(-178, 16),
        to_signed(33, 16),
        to_signed(-153, 16)
    );
    constant L4_N3: weight_of_Layer_4 := (
        to_signed(28, 16),
        to_signed(-156, 16),
        to_signed(-70, 16),
        to_signed(186, 16),
        to_signed(139, 16),
        to_signed(-127, 16),
        to_signed(119, 16),
        to_signed(-85, 16)
    );
    constant L4_B0 : signed(15 downto 0) := to_signed(57, 16);
    constant L4_B1 : signed(15 downto 0) := to_signed(91, 16);
    constant L4_B2 : signed(15 downto 0) := to_signed(84, 16);
    constant L4_B3 : signed(15 downto 0) := to_signed(-52, 16);
    constant L6_N0: weight_of_Layer_6 := (
        to_signed(-325, 16),
        to_signed(199, 16),
        to_signed(142, 16),
        to_signed(215, 16)
    );
    constant L6_B0 : signed(15 downto 0) := to_signed(-442, 16);


end package weights_pkg;
