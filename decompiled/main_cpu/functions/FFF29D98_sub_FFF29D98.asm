; ============================================================================
; Function: sub_FFF29D98
; Address:  0xFFF29D98 - 0xFFF2A5A1 (size=2057 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF29D0E (sub_FFF29C9F) [Code_Near_Call]
;   <- 0xFFF29D6E (sub_FFF29D18) [Code_Near_Call]
; ============================================================================

sub_FFF29D98:
  ; XREF IN: 0xFFF29D0E(Code_Near_Call), 0xFFF29D6E(Code_Near_Call)
  FFF29D98  6E6D              pushm   r6-r13
  FFF29D9A  710094            add     #-6Ch, sp, sp
  FFF29D9D  A81F              mov.l   4[r1], r7
  FFF29D9F  A896              mov.l   8[r1], r6
  FFF29DA1  ED1F03            mov.l   0Ch[r1], r15
  FFF29DA4  FC3B75            not     r7, r5
  FFF29DA7  EC23              mov.l   [r2], r3
  FFF29DA9  FF4476            and     r7, r6, r4
  FFF29DAC  53F5              and     r15, r5
  FFF29DAE  5754              or      r5, r4
  FFF29DB0  4B34              add     r3, r4
  FFF29DB2  068814            add     [r1].l, r4
  FFF29DB5  704478A46AD7      add     #-28955B88h, r4, r4
  FFF29DBB  A083              mov.l   r3, 6Ch+var_64[sp]
  FFF29DBD  FDC743            shll    #7, r4, r3
  FFF29DC0  6994              shlr    #19h, r4
  FFF29DC2  EF29              mov.l   r2, r9
  FFF29DC4  A00A              mov.l   r2, 6Ch+var_68[sp]
  FFF29DC6  FF5234            or      r3, r4, r2
  FFF29DC9  4B72              add     r7, r2
  FFF29DCB  FF4427            and     r2, r7, r4
  FFF29DCE  ED9301            mov.l   4[r9], r3
  FFF29DD1  FC3B25            not     r2, r5
  FFF29DD4  A08B              mov.l   r3, 6Ch+var_60[sp]
  FFF29DD6  E301              mov.l   r1, 6Ch+var_6C[sp]
  FFF29DD8  5365              and     r6, r5
  FFF29DDA  5754              or      r5, r4
  FFF29DDC  4B34              add     r3, r4
  FFF29DDE  4BF4              add     r15, r4
  FFF29DE0  704456B7C7E8      add     #-173848AAh, r4, r4
  FFF29DE6  FDCC43            shll    #0Ch, r4, r3
  FFF29DE9  6944              shlr    #14h, r4
  FFF29DEB  FF5F34            or      r3, r4, r15
  FFF29DEE  4B2F              add     r2, r15
  FFF29DF0  FC3BF5            not     r15, r5
  FFF29DF3  ED9302            mov.l   8[r9], r3
  FFF29DF6  FF44F2            and     r15, r2, r4
  FFF29DF9  5375              and     r7, r5
  FFF29DFB  5754              or      r5, r4
  FFF29DFD  4B34              add     r3, r4
  FFF29DFF  4B64              add     r6, r4
  FFF29E01  7044DB702024      add     #242070DBh, r4, r4
  FFF29E07  FDD145            shll    #11h, r4, r5
  FFF29E0A  68F4              shlr    #0Fh, r4
  FFF29E0C  FF5654            or      r5, r4, r6
  FFF29E0F  4BF6              add     r15, r6
  FFF29E11  FC3B65            not     r6, r5
  FFF29E14  A103              mov.l   r3, 6Ch+var_5C[sp]
  FFF29E16  ED9303            mov.l   0Ch[r9], r3
  FFF29E19  FF446F            and     r6, r15, r4
  FFF29E1C  5325              and     r2, r5
  FFF29E1E  5754              or      r5, r4
  FFF29E20  4B34              add     r3, r4
  FFF29E22  4B74              add     r7, r4
  FFF29E24  7044EECEBDC1      add     #-3E423112h, r4, r4
  FFF29E2A  A10B              mov.l   r3, 6Ch+var_58[sp]
  FFF29E2C  FDD643            shll    #16h, r4, r3
  FFF29E2F  68A4              shlr    #0Ah, r4
  FFF29E31  FF5134            or      r3, r4, r1
  FFF29E34  4B61              add     r6, r1
  FFF29E36  FC3B15            not     r1, r5
  FFF29E39  ED9304            mov.l   10h[r9], r3
  FFF29E3C  FF4416            and     r1, r6, r4
  FFF29E3F  53F5              and     r15, r5
  FFF29E41  5754              or      r5, r4
  FFF29E43  4B34              add     r3, r4
  FFF29E45  4B24              add     r2, r4
  FFF29E47  7042AF0F7CF5      add     #-0A83F051h, r4, r2
  FFF29E4D  FDC725            shll    #7, r2, r5
  FFF29E50  6992              shlr    #19h, r2
  FFF29E52  A183              mov.l   r3, 6Ch+var_54[sp]
  FFF29E54  FF5352            or      r5, r2, r3
  FFF29E57  4B13              add     r1, r3
  FFF29E59  FC3B35            not     r3, r5
  FFF29E5C  ED9205            mov.l   14h[r9], r2
  FFF29E5F  FF4431            and     r3, r1, r4
  FFF29E62  5365              and     r6, r5
  FFF29E64  5754              or      r5, r4
  FFF29E66  4B24              add     r2, r4
  FFF29E68  4BF4              add     r15, r4
  FFF29E6A  704F2AC68747      add     #4787C62Ah, r4, r15
  FFF29E70  FDCCF4            shll    #0Ch, r15, r4
  FFF29E73  694F              shlr    #14h, r15
  FFF29E75  574F              or      r4, r15
  FFF29E77  4B3F              add     r3, r15
  FFF29E79  FC3BF5            not     r15, r5
  FFF29E7C  A18A              mov.l   r2, 6Ch+var_50[sp]
  FFF29E7E  ED9206            mov.l   18h[r9], r2
  FFF29E81  FF44F3            and     r15, r3, r4
  FFF29E84  5315              and     r1, r5
  FFF29E86  5754              or      r5, r4
  FFF29E88  4B24              add     r2, r4
  FFF29E8A  4B64              add     r6, r4
  FFF29E8C  7046134630A8      add     #-57CFB9EDh, r4, r6
  FFF29E92  FDD164            shll    #11h, r6, r4
  FFF29E95  68F6              shlr    #0Fh, r6
  FFF29E97  A202              mov.l   r2, 6Ch+var_4C[sp]
  FFF29E99  FF5246            or      r4, r6, r2
  FFF29E9C  4BF2              add     r15, r2
  FFF29E9E  FC3B25            not     r2, r5
  FFF29EA1  ED9E07            mov.l   1Ch[r9], r14
  FFF29EA4  FF442F            and     r2, r15, r4
  FFF29EA7  5335              and     r3, r5
  FFF29EA9  5754              or      r5, r4
  FFF29EAB  4BE4              add     r14, r4
  FFF29EAD  4B14              add     r1, r4
  FFF29EAF  7041019546FD      add     #-2B96AFFh, r4, r1
  FFF29EB5  FDD615            shll    #16h, r1, r5
  FFF29EB8  68A1              shlr    #0Ah, r1
  FFF29EBA  5751              or      r5, r1
  FFF29EBC  4B21              add     r2, r1
  FFF29EBE  FC3B15            not     r1, r5
  FFF29EC1  ED9608            mov.l   20h[r9], r6
  FFF29EC4  FF4412            and     r1, r2, r4
  FFF29EC7  53F5              and     r15, r5
  FFF29EC9  5754              or      r5, r4
  FFF29ECB  4B64              add     r6, r4
  FFF29ECD  4B34              add     r3, r4
  FFF29ECF  7043D8988069      add     #698098D8h, r4, r3
  FFF29ED5  FDC735            shll    #7, r3, r5
  FFF29ED8  6993              shlr    #19h, r3
  FFF29EDA  5753              or      r5, r3
  FFF29EDC  4B13              add     r1, r3
  FFF29EDE  FC3B35            not     r3, r5
  FFF29EE1  A286              mov.l   r6, 6Ch+var_44[sp]
  FFF29EE3  ED9609            mov.l   24h[r9], r6
  FFF29EE6  FF4431            and     r3, r1, r4
  FFF29EE9  5325              and     r2, r5
  FFF29EEB  5754              or      r5, r4
  FFF29EED  4B64              add     r6, r4
  FFF29EEF  4BF4              add     r15, r4
  FFF29EF1  704FAFF7448B      add     #-74BB0851h, r4, r15
  FFF29EF7  FDCCF4            shll    #0Ch, r15, r4
  FFF29EFA  694F              shlr    #14h, r15
  FFF29EFC  574F              or      r4, r15
  FFF29EFE  4B3F              add     r3, r15
  FFF29F00  FC3BF5            not     r15, r5
  FFF29F03  ED9D0A            mov.l   28h[r9], r13
  FFF29F06  FF44F3            and     r15, r3, r4
  FFF29F09  5315              and     r1, r5
  FFF29F0B  5754              or      r5, r4
  FFF29F0D  4BD4              add     r13, r4
  FFF29F0F  4B24              add     r2, r4
  FFF29F11  7342B15BFF        add     #-0A44Fh, r4, r2
  FFF29F16  FDD125            shll    #11h, r2, r5
  FFF29F19  68F2              shlr    #0Fh, r2
  FFF29F1B  5752              or      r5, r2
  FFF29F1D  4BF2              add     r15, r2
  FFF29F1F  FC3B25            not     r2, r5
  FFF29F22  ED9B0B            mov.l   2Ch[r9], r11
  FFF29F25  FF442F            and     r2, r15, r4
  FFF29F28  5335              and     r3, r5
  FFF29F2A  5754              or      r5, r4
  FFF29F2C  4BB4              add     r11, r4
  FFF29F2E  4B14              add     r1, r4
  FFF29F30  7041BED75C89      add     #-76A32842h, r4, r1
  FFF29F36  FDD615            shll    #16h, r1, r5
  FFF29F39  68A1              shlr    #0Ah, r1
  FFF29F3B  A28E              mov.l   r6, 6Ch+var_40[sp]
  FFF29F3D  FF5651            or      r5, r1, r6
  FFF29F40  4B26              add     r2, r6
  FFF29F42  FC3B65            not     r6, r5
  FFF29F45  ED910C            mov.l   30h[r9], r1
  FFF29F48  FF4462            and     r6, r2, r4
  FFF29F4B  53F5              and     r15, r5
  FFF29F4D  5754              or      r5, r4
  FFF29F4F  4B14              add     r1, r4
  FFF29F51  4B34              add     r3, r4
  FFF29F53  70432211906B      add     #6B901122h, r4, r3
  FFF29F59  FDC734            shll    #7, r3, r4
  FFF29F5C  6993              shlr    #19h, r3
  FFF29F5E  A301              mov.l   r1, 6Ch+var_3C[sp]
  FFF29F60  FF5143            or      r4, r3, r1
  FFF29F63  4B61              add     r6, r1
  FFF29F65  FC3B15            not     r1, r5
  FFF29F68  ED930D            mov.l   34h[r9], r3
  FFF29F6B  FF4416            and     r1, r6, r4
  FFF29F6E  5325              and     r2, r5
  FFF29F70  5754              or      r5, r4
  FFF29F72  4B34              add     r3, r4
  FFF29F74  4BF4              add     r15, r4
  FFF29F76  704F937198FD      add     #-2678E6Dh, r4, r15
  FFF29F7C  FDCCF5            shll    #0Ch, r15, r5
  FFF29F7F  694F              shlr    #14h, r15
  FFF29F81  575F              or      r5, r15
  FFF29F83  4B1F              add     r1, r15
  FFF29F85  FC3BF8            not     r15, r8
  FFF29F88  ED9C0E            mov.l   38h[r9], r12
  FFF29F8B  FF45F1            and     r15, r1, r5
  FFF29F8E  FF4486            and     r8, r6, r4
  FFF29F91  5745              or      r4, r5
  FFF29F93  4BC5              add     r12, r5
  FFF29F95  4B25              add     r2, r5
  FFF29F97  70528E4379A6      add     #-5986BC72h, r5, r2
  FFF29F9D  FDD124            shll    #11h, r2, r4
  FFF29FA0  68F2              shlr    #0Fh, r2
  FFF29FA2  5742              or      r4, r2
  FFF29FA4  4BF2              add     r15, r2
  FFF29FA6  FC3B27            not     r2, r7
  FFF29FA9  ED9A0F            mov.l   3Ch[r9], r10
  FFF29FAC  FF452F            and     r2, r15, r5
  FFF29FAF  FF4471            and     r7, r1, r4
  FFF29FB2  5745              or      r4, r5
  FFF29FB4  4BA5              add     r10, r5
  FFF29FB6  4B65              add     r6, r5
  FFF29FB8  70562108B449      add     #49B40821h, r5, r6
  FFF29FBE  FDD665            shll    #16h, r6, r5
  FFF29FC1  68A6              shlr    #0Ah, r6
  FFF29FC3  A30B              mov.l   r3, 6Ch+var_38[sp]
  FFF29FC5  FF5356            or      r5, r6, r3
  FFF29FC8  4B23              add     r2, r3
  FFF29FCA  FF453F            and     r3, r15, r5
  FFF29FCD  5328              and     r2, r8
  FFF29FCF  5785              or      r8, r5
  FFF29FD1  06890503          add     6Ch+var_60[sp].l, r5
  FFF29FD5  4B15              add     r1, r5
  FFF29FD7  705162251EF6      add     #-9E1DA9Eh, r5, r1
  FFF29FDD  FDC515            shll    #5, r1, r5
  FFF29FE0  69B1              shlr    #1Bh, r1
  FFF29FE2  5751              or      r5, r1
  FFF29FE4  4B31              add     r3, r1
  FFF29FE6  FF4512            and     r1, r2, r5
  FFF29FE9  5337              and     r3, r7
  FFF29FEB  5775              or      r7, r5
  FFF29FED  06890508          add     6Ch+var_4C[sp].l, r5
  FFF29FF1  4BF5              add     r15, r5
  FFF29FF3  705F40B340C0      add     #-3FBF4CC0h, r5, r15
  FFF29FF9  FDC9F5            shll    #9, r15, r5
  FFF29FFC  697F              shlr    #17h, r15
  FFF29FFE  FF565F            or      r5, r15, r6
  FFF2A001  4B16              add     r1, r6
  FFF2A003  FC3B35            not     r3, r5
  FFF2A006  FF4463            and     r6, r3, r4
  FFF2A009  5315              and     r1, r5
  FFF2A00B  5754              or      r5, r4
  FFF2A00D  4BB4              add     r11, r4
  FFF2A00F  4B24              add     r2, r4
  FFF2A011  7042515A5E26      add     #265E5A51h, r4, r2
  FFF2A017  FDCE25            shll    #0Eh, r2, r5
  FFF2A01A  6922              shlr    #12h, r2
  FFF2A01C  FF5F52            or      r5, r2, r15
  FFF2A01F  4B6F              add     r6, r15
  FFF2A021  FC3B15            not     r1, r5
  FFF2A024  FF44F1            and     r15, r1, r4
  FFF2A027  5365              and     r6, r5
  FFF2A029  5754              or      r5, r4
  FFF2A02B  06890402          add     6Ch+var_64[sp].l, r4
  FFF2A02F  4B34              add     r3, r4
  FFF2A031  7043AAC7B6E9      add     #-16493856h, r4, r3
  FFF2A037  FDD435            shll    #14h, r3, r5
  FFF2A03A  68C3              shlr    #0Ch, r3
  FFF2A03C  5753              or      r5, r3
  FFF2A03E  4BF3              add     r15, r3
  FFF2A040  FC3B65            not     r6, r5
  FFF2A043  FF4436            and     r3, r6, r4
  FFF2A046  53F5              and     r15, r5
  FFF2A048  5754              or      r5, r4
  FFF2A04A  06890407          add     6Ch+var_50[sp].l, r4
  FFF2A04E  4B14              add     r1, r4
  FFF2A050  70415D102FD6      add     #-29D0EFA3h, r4, r1
  FFF2A056  FDC514            shll    #5, r1, r4
  FFF2A059  69B1              shlr    #1Bh, r1
  FFF2A05B  FF5241            or      r4, r1, r2
  FFF2A05E  4B32              add     r3, r2
  FFF2A060  FC3BF5            not     r15, r5
  FFF2A063  FF442F            and     r2, r15, r4
  FFF2A066  5335              and     r3, r5
  FFF2A068  5754              or      r5, r4
  FFF2A06A  4BD4              add     r13, r4
  FFF2A06C  4B64              add     r6, r4
  FFF2A06E  704653144402      add     #2441453h, r4, r6
  FFF2A074  FDC964            shll    #9, r6, r4
  FFF2A077  6976              shlr    #17h, r6
  FFF2A079  5746              or      r4, r6
  FFF2A07B  4B26              add     r2, r6
  FFF2A07D  FC3B35            not     r3, r5
  FFF2A080  FF4463            and     r6, r3, r4
  FFF2A083  5325              and     r2, r5
  FFF2A085  5754              or      r5, r4
  FFF2A087  4BA4              add     r10, r4
  FFF2A089  4BF4              add     r15, r4
  FFF2A08B  704F81E6A1D8      add     #-275E197Fh, r4, r15
  FFF2A091  FDCEF5            shll    #0Eh, r15, r5
  FFF2A094  692F              shlr    #12h, r15
  FFF2A096  575F              or      r5, r15
  FFF2A098  4B6F              add     r6, r15
  FFF2A09A  FC3B25            not     r2, r5
  FFF2A09D  FF44F2            and     r15, r2, r4
  FFF2A0A0  5365              and     r6, r5
  FFF2A0A2  5754              or      r5, r4
  FFF2A0A4  06890406          add     6Ch+var_54[sp].l, r4
  FFF2A0A8  4B34              add     r3, r4
  FFF2A0AA  7043C8FBD3E7      add     #-182C0438h, r4, r3
  FFF2A0B0  FDD435            shll    #14h, r3, r5
  FFF2A0B3  68C3              shlr    #0Ch, r3
  FFF2A0B5  FF5153            or      r5, r3, r1
  FFF2A0B8  4BF1              add     r15, r1
  FFF2A0BA  FC3B65            not     r6, r5
  FFF2A0BD  FF4416            and     r1, r6, r4
  FFF2A0C0  53F5              and     r15, r5
  FFF2A0C2  5754              or      r5, r4
  FFF2A0C4  0689040B          add     6Ch+var_40[sp].l, r4
  FFF2A0C8  4B24              add     r2, r4
  FFF2A0CA  7042E6CDE121      add     #21E1CDE6h, r4, r2
  FFF2A0D0  FDC524            shll    #5, r2, r4
  FFF2A0D3  69B2              shlr    #1Bh, r2
  FFF2A0D5  FF5342            or      r4, r2, r3
  FFF2A0D8  4B13              add     r1, r3
  FFF2A0DA  FC3BF5            not     r15, r5
  FFF2A0DD  FF443F            and     r3, r15, r4
  FFF2A0E0  5315              and     r1, r5
  FFF2A0E2  5754              or      r5, r4
  FFF2A0E4  4BC4              add     r12, r4
  FFF2A0E6  4B64              add     r6, r4
  FFF2A0E8  7046D60737C3      add     #-3CC8F82Ah, r4, r6
  FFF2A0EE  FDC964            shll    #9, r6, r4
  FFF2A0F1  6976              shlr    #17h, r6
  FFF2A0F3  FF5246            or      r4, r6, r2
  FFF2A0F6  4B32              add     r3, r2
  FFF2A0F8  FC3B15            not     r1, r5
  FFF2A0FB  FF4421            and     r2, r1, r4
  FFF2A0FE  5335              and     r3, r5
  FFF2A100  5754              or      r5, r4
  FFF2A102  06890405          add     6Ch+var_58[sp].l, r4
  FFF2A106  4BF4              add     r15, r4
  FFF2A108  704F870DD5F4      add     #-0B2AF279h, r4, r15
  FFF2A10E  FDCEF4            shll    #0Eh, r15, r4
  FFF2A111  692F              shlr    #12h, r15
  FFF2A113  574F              or      r4, r15
  FFF2A115  4B2F              add     r2, r15
  FFF2A117  FC3B35            not     r3, r5
  FFF2A11A  FF44F3            and     r15, r3, r4
  FFF2A11D  5325              and     r2, r5
  FFF2A11F  5754              or      r5, r4
  FFF2A121  0689040A          add     6Ch+var_44[sp].l, r4
  FFF2A125  4B14              add     r1, r4
  FFF2A127  7041ED145A45      add     #455A14EDh, r4, r1
  FFF2A12D  FDD415            shll    #14h, r1, r5
  FFF2A130  68C1              shlr    #0Ch, r1
  FFF2A132  5751              or      r5, r1
  FFF2A134  4BF1              add     r15, r1
  FFF2A136  FC3B25            not     r2, r5
  FFF2A139  FF4412            and     r1, r2, r4
  FFF2A13C  53F5              and     r15, r5
  FFF2A13E  5754              or      r5, r4
  FFF2A140  0689040D          add     6Ch+var_38[sp].l, r4
  FFF2A144  4B34              add     r3, r4
  FFF2A146  704305E9E3A9      add     #-561C16FBh, r4, r3
  FFF2A14C  FDC534            shll    #5, r3, r4
  FFF2A14F  69B3              shlr    #1Bh, r3
  FFF2A151  5743              or      r4, r3
  FFF2A153  4B13              add     r1, r3
  FFF2A155  FC3BF5            not     r15, r5
  FFF2A158  FF443F            and     r3, r15, r4
  FFF2A15B  5315              and     r1, r5
  FFF2A15D  5754              or      r5, r4
  FFF2A15F  06890404          add     6Ch+var_5C[sp].l, r4
  FFF2A163  4B24              add     r2, r4
  FFF2A165  7042F8A3EFFC      add     #-3105C08h, r4, r2
  FFF2A16B  FDC924            shll    #9, r2, r4
  FFF2A16E  6972              shlr    #17h, r2
  FFF2A170  FF5642            or      r4, r2, r6
  FFF2A173  4B36              add     r3, r6
  FFF2A175  FC3B15            not     r1, r5
  FFF2A178  FF4461            and     r6, r1, r4
  FFF2A17B  5335              and     r3, r5
  FFF2A17D  E70E09            mov.l   r14, 6Ch+var_48[sp]
  FFF2A180  5754              or      r5, r4
  FFF2A182  06890409          add     6Ch+var_48[sp].l, r4
  FFF2A186  4BF4              add     r15, r4
  FFF2A188  704FD9026F67      add     #676F02D9h, r4, r15
  FFF2A18E  FDCEF4            shll    #0Eh, r15, r4
  FFF2A191  692F              shlr    #12h, r15
  FFF2A193  FF524F            or      r4, r15, r2
  FFF2A196  4B62              add     r6, r2
  FFF2A198  FC3B35            not     r3, r5
  FFF2A19B  FF4423            and     r2, r3, r4
  FFF2A19E  5365              and     r6, r5
  FFF2A1A0  5754              or      r5, r4
  FFF2A1A2  0689040C          add     6Ch+var_3C[sp].l, r4
  FFF2A1A6  4B14              add     r1, r4
  FFF2A1A8  70418A4C2A8D      add     #-72D5B376h, r4, r1
  FFF2A1AE  FDD415            shll    #14h, r1, r5
  FFF2A1B1  68C1              shlr    #0Ch, r1
  FFF2A1B3  5715              or      r1, r5
  FFF2A1B5  4B25              add     r2, r5
  FFF2A1B7  A40D              mov.l   r5, 6Ch+var_28[sp]
  FFF2A1B9  FC3725            xor     r2, r5
  FFF2A1BC  FC3765            xor     r6, r5
  FFF2A1BF  06890507          add     6Ch+var_50[sp].l, r5
  FFF2A1C3  4B35              add     r3, r5
  FFF2A1C5  73534239FA        add     #-5C6BEh, r5, r3
  FFF2A1CA  A38E              mov.l   r6, 6Ch+var_30[sp]
  FFF2A1CC  A402              mov.l   r2, 6Ch+var_2C[sp]
  FFF2A1CE  A383              mov.l   r3, 6Ch+var_34[sp]
  FFF2A1D0  AB83              mov.l   6Ch+var_34[sp], r3
  FFF2A1D2  ED0F11            mov.l   6Ch+var_28[sp], r15
  FFF2A1D5  FDC431            shll    #4, r3, r1
  FFF2A1D8  FD9C35            shlr    #1Ch, r3, r5
  FFF2A1DB  5751              or      r5, r1
  FFF2A1DD  4BF1              add     r15, r1
  FFF2A1DF  A80F              mov.l   6Ch+var_68[sp], r7
  FFF2A1E1  EF15              mov.l   r1, r5
  FFF2A1E3  AC02              mov.l   6Ch+var_2C[sp], r2
  FFF2A1E5  AA74              mov.l   20h[r7], r4
  FFF2A1E7  FC37F5            xor     r15, r5
  FFF2A1EA  FC3725            xor     r2, r5
  FFF2A1ED  4B45              add     r4, r5
  FFF2A1EF  0689050F          add     6Ch+var_30[sp].l, r5
  FFF2A1F3  705381F67187      add     #-788E097Fh, r5, r3
  FFF2A1F9  A484              mov.l   r4, 6Ch+var_24[sp]
  FFF2A1FB  FDCB36            shll    #0Bh, r3, r6
  FFF2A1FE  FD9534            shlr    #15h, r3, r4
  FFF2A201  5746              or      r4, r6
  FFF2A203  4B16              add     r1, r6
  FFF2A205  EF65              mov.l   r6, r5
  FFF2A207  AAFC              mov.l   2Ch[r7], r4
  FFF2A209  FC3715            xor     r1, r5
  FFF2A20C  FC37F5            xor     r15, r5
  FFF2A20F  4B45              add     r4, r5
  FFF2A211  4B25              add     r2, r5
  FFF2A213  705222619D6D      add     #6D9D6122h, r5, r2
  FFF2A219  FDD025            shll    #10h, r2, r5
  FFF2A21C  6902              shlr    #10h, r2
  FFF2A21E  5752              or      r5, r2
  FFF2A220  4B62              add     r6, r2
  FFF2A222  EF25              mov.l   r2, r5
  FFF2A224  A48C              mov.l   r4, 6Ch+var_20[sp]
  FFF2A226  ABF4              mov.l   38h[r7], r4
  FFF2A228  FC3765            xor     r6, r5
  FFF2A22B  FC3715            xor     r1, r5
  FFF2A22E  4B45              add     r4, r5
  FFF2A230  4BF5              add     r15, r5
  FFF2A232  705F0C38E5FD      add     #-21AC7F4h, r5, r15
  FFF2A238  A504              mov.l   r4, 6Ch+var_1C[sp]
  FFF2A23A  FDD7F4            shll    #17h, r15, r4
  FFF2A23D  689F              shlr    #9, r15
  FFF2A23F  574F              or      r4, r15
  FFF2A241  4B2F              add     r2, r15
  FFF2A243  EFF5              mov.l   r15, r5
  FFF2A245  A87C              mov.l   4[r7], r4
  FFF2A247  FC3725            xor     r2, r5
  FFF2A24A  FC3765            xor     r6, r5
  FFF2A24D  4B45              add     r4, r5
  FFF2A24F  4B15              add     r1, r5
  FFF2A251  705144EABEA4      add     #-5B4115BCh, r5, r1
  FFF2A257  A50C              mov.l   r4, 6Ch+var_18[sp]
  FFF2A259  FDC413            shll    #4, r1, r3
  FFF2A25C  FD9C14            shlr    #1Ch, r1, r4
  FFF2A25F  5743              or      r4, r3
  FFF2A261  4BF3              add     r15, r3
  FFF2A263  EF35              mov.l   r3, r5
  FFF2A265  A974              mov.l   10h[r7], r4
  FFF2A267  FC37F5            xor     r15, r5
  FFF2A26A  FC3725            xor     r2, r5
  FFF2A26D  4B45              add     r4, r5
  FFF2A26F  4B65              add     r6, r5
  FFF2A271  7056A9CFDE4B      add     #4BDECFA9h, r5, r6
  FFF2A277  A584              mov.l   r4, 6Ch+var_14[sp]
  FFF2A279  FDCB61            shll    #0Bh, r6, r1
  FFF2A27C  FD9564            shlr    #15h, r6, r4
  FFF2A27F  5741              or      r4, r1
  FFF2A281  4B31              add     r3, r1
  FFF2A283  EF15              mov.l   r1, r5
  FFF2A285  ED7C07            mov.l   1Ch[r7], r12
  FFF2A288  FC3735            xor     r3, r5
  FFF2A28B  FC37F5            xor     r15, r5
  FFF2A28E  4BC5              add     r12, r5
  FFF2A290  4B25              add     r2, r5
  FFF2A292  7052604BBBF6      add     #-944B4A0h, r5, r2
  FFF2A298  FDD024            shll    #10h, r2, r4
  FFF2A29B  6902              shlr    #10h, r2
  FFF2A29D  5742              or      r4, r2
  FFF2A29F  4B12              add     r1, r2
  FFF2A2A1  EF25              mov.l   r2, r5
  FFF2A2A3  AAF4              mov.l   28h[r7], r4
  FFF2A2A5  FC3715            xor     r1, r5
  FFF2A2A8  FC3735            xor     r3, r5
  FFF2A2AB  4B45              add     r4, r5
  FFF2A2AD  4BF5              add     r15, r5
  FFF2A2AF  705F70BCBFBE      add     #-41404390h, r5, r15
  FFF2A2B5  FDD7F6            shll    #17h, r15, r6
  FFF2A2B8  FD89F5            shlr    #9, r15, r5
  FFF2A2BB  5756              or      r5, r6
  FFF2A2BD  4B26              add     r2, r6
  FFF2A2BF  EF65              mov.l   r6, r5
  FFF2A2C1  A58C              mov.l   r4, 6Ch+var_10[sp]
  FFF2A2C3  AB7C              mov.l   34h[r7], r4
  FFF2A2C5  FC3725            xor     r2, r5
  FFF2A2C8  FC3715            xor     r1, r5
  FFF2A2CB  4B45              add     r4, r5
  FFF2A2CD  4B35              add     r3, r5
  FFF2A2CF  7053C67E9B28      add     #289B7EC6h, r5, r3
  FFF2A2D5  A604              mov.l   r4, 6Ch+var_C[sp]
  FFF2A2D7  FDC43F            shll    #4, r3, r15
  FFF2A2DA  FD9C34            shlr    #1Ch, r3, r4
  FFF2A2DD  574F              or      r4, r15
  FFF2A2DF  4B6F              add     r6, r15
  FFF2A2E1  EFF5              mov.l   r15, r5
  FFF2A2E3  EC78              mov.l   [r7], r8
  FFF2A2E5  FC3765            xor     r6, r5
  FFF2A2E8  FC3725            xor     r2, r5
  FFF2A2EB  4B85              add     r8, r5
  FFF2A2ED  4B15              add     r1, r5
  FFF2A2EF  7051FA27A1EA      add     #-155ED806h, r5, r1
  FFF2A2F5  FDCB15            shll    #0Bh, r1, r5
  FFF2A2F8  6951              shlr    #15h, r1
  FFF2A2FA  5751              or      r5, r1
  FFF2A2FC  4BF1              add     r15, r1
  FFF2A2FE  EF15              mov.l   r1, r5
  FFF2A300  ED7A03            mov.l   0Ch[r7], r10
  FFF2A303  FC37F5            xor     r15, r5
  FFF2A306  FC3765            xor     r6, r5
  FFF2A309  4BA5              add     r10, r5
  FFF2A30B  4B25              add     r2, r5
  FFF2A30D  70528530EFD4      add     #-2B10CF7Bh, r5, r2
  FFF2A313  FDD025            shll    #10h, r2, r5
  FFF2A316  6902              shlr    #10h, r2
  FFF2A318  5752              or      r5, r2
  FFF2A31A  4B12              add     r1, r2
  FFF2A31C  EF25              mov.l   r2, r5
  FFF2A31E  ED7D06            mov.l   18h[r7], r13
  FFF2A321  FC3715            xor     r1, r5
  FFF2A324  FC37F5            xor     r15, r5
  FFF2A327  4BD5              add     r13, r5
  FFF2A329  4B65              add     r6, r5
  FFF2A32B  7056051D8804      add     #4881D05h, r5, r6
  FFF2A331  FDD763            shll    #17h, r6, r3
  FFF2A334  FD8964            shlr    #9, r6, r4
  FFF2A337  5743              or      r4, r3
  FFF2A339  4B23              add     r2, r3
  FFF2A33B  EF35              mov.l   r3, r5
  FFF2A33D  AA7C              mov.l   24h[r7], r4
  FFF2A33F  FC3725            xor     r2, r5
  FFF2A342  FC3715            xor     r1, r5
  FFF2A345  4B45              add     r4, r5
  FFF2A347  4BF5              add     r15, r5
  FFF2A349  705F39D0D4D9      add     #-262B2FC7h, r5, r15
  FFF2A34F  A60C              mov.l   r4, 6Ch+var_8[sp]
  FFF2A351  FDC4F6            shll    #4, r15, r6
  FFF2A354  FD9CF4            shlr    #1Ch, r15, r4
  FFF2A357  5746              or      r4, r6
  FFF2A359  4B36              add     r3, r6
  FFF2A35B  EF65              mov.l   r6, r5
  FFF2A35D  ED790C            mov.l   30h[r7], r9
  FFF2A360  FC3735            xor     r3, r5
  FFF2A363  FC3725            xor     r2, r5
  FFF2A366  4B95              add     r9, r5
  FFF2A368  4B15              add     r1, r5
  FFF2A36A  7051E599DBE6      add     #-1924661Bh, r5, r1
  FFF2A370  FDCB1F            shll    #0Bh, r1, r15
  FFF2A373  FD9515            shlr    #15h, r1, r5
  FFF2A376  575F              or      r5, r15
  FFF2A378  4B6F              add     r6, r15
  FFF2A37A  EFF5              mov.l   r15, r5
  FFF2A37C  ED7B0F            mov.l   3Ch[r7], r11
  FFF2A37F  FC3765            xor     r6, r5
  FFF2A382  FC3735            xor     r3, r5
  FFF2A385  4BB5              add     r11, r5
  FFF2A387  4B25              add     r2, r5
  FFF2A389  7052F87CA21F      add     #1FA27CF8h, r5, r2
  FFF2A38F  FDD024            shll    #10h, r2, r4
  FFF2A392  6902              shlr    #10h, r2
  FFF2A394  5742              or      r4, r2
  FFF2A396  4BF2              add     r15, r2
  FFF2A398  EF25              mov.l   r2, r5
  FFF2A39A  A8F4              mov.l   8[r7], r4
  FFF2A39C  FC37F5            xor     r15, r5
  FFF2A39F  FC3765            xor     r6, r5
  FFF2A3A2  4B45              add     r4, r5
  FFF2A3A4  4B35              add     r3, r5
  FFF2A3A6  70536556ACC4      add     #-3B53A99Bh, r5, r3
  FFF2A3AC  FDD735            shll    #17h, r3, r5
  FFF2A3AF  6893              shlr    #9, r3
  FFF2A3B1  5753              or      r5, r3
  FFF2A3B3  4B23              add     r2, r3
  FFF2A3B5  FC3BF5            not     r15, r5
  FFF2A3B8  5735              or      r3, r5
  FFF2A3BA  FC3725            xor     r2, r5
  FFF2A3BD  4B85              add     r8, r5
  FFF2A3BF  4B65              add     r6, r5
  FFF2A3C1  7056442229F4      add     #-0BD6DDBCh, r5, r6
  FFF2A3C7  FDC661            shll    #6, r6, r1
  FFF2A3CA  FD9A65            shlr    #1Ah, r6, r5
  FFF2A3CD  5751              or      r5, r1
  FFF2A3CF  4B31              add     r3, r1
  FFF2A3D1  FC3B25            not     r2, r5
  FFF2A3D4  5715              or      r1, r5
  FFF2A3D6  FC3735            xor     r3, r5
  FFF2A3D9  4BC5              add     r12, r5
  FFF2A3DB  4BF5              add     r15, r5
  FFF2A3DD  705F97FF2A43      add     #432AFF97h, r5, r15
  FFF2A3E3  FDCAF5            shll    #0Ah, r15, r5
  FFF2A3E6  696F              shlr    #16h, r15
  FFF2A3E8  575F              or      r5, r15
  FFF2A3EA  4B1F              add     r1, r15
  FFF2A3EC  FC3B35            not     r3, r5
  FFF2A3EF  57F5              or      r15, r5
  FFF2A3F1  FC3715            xor     r1, r5
  FFF2A3F4  06890514          add     6Ch+var_1C[sp].l, r5
  FFF2A3F8  4B25              add     r2, r5
  FFF2A3FA  7052A72394AB      add     #-546BDC59h, r5, r2
  FFF2A400  FDCF25            shll    #0Fh, r2, r5
  FFF2A403  6912              shlr    #11h, r2
  FFF2A405  5752              or      r5, r2
  FFF2A407  4BF2              add     r15, r2
  FFF2A409  FC3B15            not     r1, r5
  FFF2A40C  5725              or      r2, r5
  FFF2A40E  FC37F5            xor     r15, r5
  FFF2A411  06897505          add     14h[r7].l, r5
  FFF2A415  4B35              add     r3, r5
  FFF2A417  705339A093FC      add     #-36C5FC7h, r5, r3
  FFF2A41D  A684              mov.l   r4, 6Ch+var_4[sp]
  FFF2A41F  FDD534            shll    #15h, r3, r4
  FFF2A422  68B3              shlr    #0Bh, r3
  FFF2A424  5743              or      r4, r3
  FFF2A426  4B23              add     r2, r3
  FFF2A428  FC3BF5            not     r15, r5
  FFF2A42B  5735              or      r3, r5
  FFF2A42D  FC3725            xor     r2, r5
  FFF2A430  4B95              add     r9, r5
  FFF2A432  4B15              add     r1, r5
  FFF2A434  7051C3595B65      add     #655B59C3h, r5, r1
  FFF2A43A  FDC615            shll    #6, r1, r5
  FFF2A43D  69A1              shlr    #1Ah, r1
  FFF2A43F  5751              or      r5, r1
  FFF2A441  4B31              add     r3, r1
  FFF2A443  FC3B25            not     r2, r5
  FFF2A446  5715              or      r1, r5
  FFF2A448  FC3735            xor     r3, r5
  FFF2A44B  4BA5              add     r10, r5
  FFF2A44D  4BF5              add     r15, r5
  FFF2A44F  705F92CC0C8F      add     #-70F3336Eh, r5, r15
  FFF2A455  FDCAF5            shll    #0Ah, r15, r5
  FFF2A458  696F              shlr    #16h, r15
  FFF2A45A  575F              or      r5, r15
  FFF2A45C  4B1F              add     r1, r15
  FFF2A45E  FC3B35            not     r3, r5
  FFF2A461  57F5              or      r15, r5
  FFF2A463  FC3715            xor     r1, r5
  FFF2A466  06890517          add     6Ch+var_10[sp].l, r5
  FFF2A46A  4B25              add     r2, r5
  FFF2A46C  73527DF4EF        add     #-100B83h, r5, r2
  FFF2A471  FDCF26            shll    #0Fh, r2, r6
  FFF2A474  FD9124            shlr    #11h, r2, r4
  FFF2A477  5746              or      r4, r6
  FFF2A479  4BF6              add     r15, r6
  FFF2A47B  FC3B15            not     r1, r5
  FFF2A47E  5765              or      r6, r5
  FFF2A480  FC37F5            xor     r15, r5
  FFF2A483  06890515          add     6Ch+var_18[sp].l, r5
  FFF2A487  4B35              add     r3, r5
  FFF2A489  7053D15D8485      add     #-7A7BA22Fh, r5, r3
  FFF2A48F  FDD535            shll    #15h, r3, r5
  FFF2A492  68B3              shlr    #0Bh, r3
  FFF2A494  5753              or      r5, r3
  FFF2A496  4B63              add     r6, r3
  FFF2A498  FC3BF5            not     r15, r5
  FFF2A49B  5735              or      r3, r5
  FFF2A49D  FC3765            xor     r6, r5
  FFF2A4A0  06890512          add     6Ch+var_24[sp].l, r5
  FFF2A4A4  4B15              add     r1, r5
  FFF2A4A6  70514F7EA86F      add     #6FA87E4Fh, r5, r1
  FFF2A4AC  FDC612            shll    #6, r1, r2
  FFF2A4AF  FD9A15            shlr    #1Ah, r1, r5
  FFF2A4B2  5752              or      r5, r2
  FFF2A4B4  4B32              add     r3, r2
  FFF2A4B6  FC3B65            not     r6, r5
  FFF2A4B9  5725              or      r2, r5
  FFF2A4BB  FC3735            xor     r3, r5
  FFF2A4BE  4BB5              add     r11, r5
  FFF2A4C0  4BF5              add     r15, r5
  FFF2A4C2  705FE0E62CFE      add     #-1D31920h, r5, r15
  FFF2A4C8  FDCAF1            shll    #0Ah, r15, r1
  FFF2A4CB  FD96F4            shlr    #16h, r15, r4
  FFF2A4CE  5741              or      r4, r1
  FFF2A4D0  4B21              add     r2, r1
  FFF2A4D2  FC3B35            not     r3, r5
  FFF2A4D5  5715              or      r1, r5
  FFF2A4D7  FC3725            xor     r2, r5
  FFF2A4DA  4BD5              add     r13, r5
  FFF2A4DC  4B65              add     r6, r5
  FFF2A4DE  7056144301A3      add     #-5CFEBCECh, r5, r6
  FFF2A4E4  FDCF6F            shll    #0Fh, r6, r15
  FFF2A4E7  FD9165            shlr    #11h, r6, r5
  FFF2A4EA  575F              or      r5, r15
  FFF2A4EC  4B1F              add     r1, r15
  FFF2A4EE  FC3B25            not     r2, r5
  FFF2A4F1  57F5              or      r15, r5
  FFF2A4F3  FC3715            xor     r1, r5
  FFF2A4F6  06890518          add     6Ch+var_C[sp].l, r5
  FFF2A4FA  4B35              add     r3, r5
  FFF2A4FC  7053A111084E      add     #4E0811A1h, r5, r3
  FFF2A502  FDD536            shll    #15h, r3, r6
  FFF2A505  FD8B34            shlr    #0Bh, r3, r4
  FFF2A508  5746              or      r4, r6
  FFF2A50A  4BF6              add     r15, r6
  FFF2A50C  FC3B15            not     r1, r5
  FFF2A50F  5765              or      r6, r5
  FFF2A511  FC37F5            xor     r15, r5
  FFF2A514  06890516          add     6Ch+var_14[sp].l, r5
  FFF2A518  4B25              add     r2, r5
  FFF2A51A  7052827E53F7      add     #-8AC817Eh, r5, r2
  FFF2A520  FDC623            shll    #6, r2, r3
  FFF2A523  FD9A24            shlr    #1Ah, r2, r4
  FFF2A526  5743              or      r4, r3
  FFF2A528  4B63              add     r6, r3
  FFF2A52A  FC3BF5            not     r15, r5
  FFF2A52D  5735              or      r3, r5
  FFF2A52F  FC3765            xor     r6, r5
  FFF2A532  06890513          add     6Ch+var_20[sp].l, r5
  FFF2A536  4B15              add     r1, r5
  FFF2A538  705135F23ABD      add     #-42C50DCBh, r5, r1
  FFF2A53E  FDCA17            shll    #0Ah, r1, r7
  FFF2A541  FD9614            shlr    #16h, r1, r4
  FFF2A544  5747              or      r4, r7
  FFF2A546  4B37              add     r3, r7
  FFF2A548  FC3B65            not     r6, r5
  FFF2A54B  5775              or      r7, r5
  FFF2A54D  FC3735            xor     r3, r5
  FFF2A550  0689051A          add     6Ch+var_4[sp].l, r5
  FFF2A554  4BF5              add     r15, r5
  FFF2A556  705FBBD2D72A      add     #2AD7D2BBh, r5, r15
  FFF2A55C  FDCFF1            shll    #0Fh, r15, r1
  FFF2A55F  FD91F4            shlr    #11h, r15, r4
  FFF2A562  5741              or      r4, r1
  FFF2A564  4B71              add     r7, r1
  FFF2A566  FC3B35            not     r3, r5
  FFF2A569  5715              or      r1, r5
  FFF2A56B  FC3775            xor     r7, r5
  FFF2A56E  06890519          add     6Ch+var_8[sp].l, r5
  FFF2A572  EC02              mov.l   6Ch+var_6C[sp], r2
  FFF2A574  4B65              add     r6, r5
  FFF2A576  705691D386EB      add     #-14792C6Fh, r5, r6
  FFF2A57C  EC25              mov.l   [r2], r5
  FFF2A57E  FD8B64            shlr    #0Bh, r6, r4
  FFF2A581  4B35              add     r3, r5
  FFF2A583  E325              mov.l   r5, [r2]
  FFF2A585  FDD565            shll    #15h, r6, r5
  FFF2A588  A82B              mov.l   4[r2], r3
  FFF2A58A  5745              or      r4, r5
  FFF2A58C  4B15              add     r1, r5
  FFF2A58E  4B53              add     r5, r3
  FFF2A590  A02B              mov.l   r3, 4[r2]
  FFF2A592  A8A5              mov.l   8[r2], r5
  FFF2A594  4B15              add     r1, r5
  FFF2A596  A0A5              mov.l   r5, 8[r2]
  FFF2A598  A8AD              mov.l   0Ch[r2], r5
  FFF2A59A  4B75              add     r7, r5
  FFF2A59C  A0AD              mov.l   r5, 0Ch[r2]
  FFF2A59E  3F6D23            rtsd    #8Ch, r6-r13
