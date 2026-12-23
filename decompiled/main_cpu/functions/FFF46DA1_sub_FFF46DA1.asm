; ============================================================================
; Function: sub_FFF46DA1
; Address:  0xFFF46DA1 - 0xFFF47001 (size=1355 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF4709A (sub_FFF47001) [Code_Near_Call]
; Callees (14):
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF49014 (sub_FFF49014) [Code_Near_Call]
;   -> 0xFFF47FE7 (sub_FFF47FE7) [Code_Near_Call]
;   -> 0xFFF48E07 (sub_FFF48E07) [Code_Near_Call]
;   -> 0xFFF48E5B (sub_FFF48E5B) [Code_Near_Call]
;   -> 0xFFF4801B (sub_FFF4801B) [Code_Near_Call]
;   -> 0xFFF4804F (sub_FFF4804F) [Code_Near_Call]
;   -> 0xFFF48D34 (sub_FFF48D34) [Code_Near_Call]
;   -> 0xFFF487BF (sub_FFF487BF) [Code_Near_Call]
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF490CD (sub_FFF490CD) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Call]
;   -> 0xFFF5C64A (sub_FFF5C64A) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CCD7: 'GLL,GGA,RMC,GSA,VTG,ZDA,GSV,          '
; ============================================================================

; --- Chunk 0xFFF46DA1..0xFFF47001 ---
sub_FFF46DA1:
  ; XREF IN: 0xFFF4709A(Code_Near_Call)
  FFF46DA1  6E69              pushm   r6-r9
  FFF46DA3  0593E000          bsr.a   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF46DA7  6101              cmp     #0, r1
  FFF46DA9  3B4502            bne.w   loc_FFF46FEE  ; XREF OUT: 0xFFF46FEE:loc_FFF46FEE
  FFF46DAC  FBF20BE20000      mov.l   #byte_E20B, r15  ; XREF OUT: 0x0000E20B:byte_E20B
  FFF46DB2  58F5              movu.b  [r15], r5
  FFF46DB4  6105              cmp     #0, r5
  FFF46DB6  3A3C01            beq.w   loc_FFF46EF2  ; XREF OUT: 0xFFF46EF2:loc_FFF46EF2
  FFF46DB9  FB8244DD0000      mov.l   #byte_DD44, r8  ; XREF OUT: 0x0000DD44:byte_DD44
  FFF46DBF  FB22EFCCF9FF      mov.l   #(aGllGgaRmcGsaVt+18h), r2; "GSV,          "  ; XREF OUT: 0xFFF9CCEF
  FFF46DC5  718103            add     #3, r8, r1
  FFF46DC8  6633              mov.l   #3, r3
  FFF46DCA  05314803          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF46DCE  6101              cmp     #0, r1
  FFF46DD0  3B2201            bne.w   loc_FFF46EF2  ; XREF OUT: 0xFFF46EF2:loc_FFF46EF2
  FFF46DD3  FB4244DD0000      mov.l   #byte_DD44, r4  ; XREF OUT: 0x0000DD44:byte_DD44
  FFF46DD9  B1CD              movu.b  7[r4], r5
  FFF46DDB  FB920DE20000      mov.l   #byte_E20D, r9  ; XREF OUT: 0x0000E20D:byte_E20D
  FFF46DE1  7156D0            add     #-30h, r5, r6
  FFF46DE4  B24D              movu.b  9[r4], r5
  FFF46DE6  5B66              movu.b  r6, r6
  FFF46DE8  7155D0            add     #-30h, r5, r5
  FFF46DEB  5B57              movu.b  r5, r7
  FFF46DED  5895              movu.b  [r9], r5
  FFF46DEF  6137              cmp     #3, r7
  FFF46DF1  2B05              ble.b   loc_FFF46DF6  ; XREF OUT: 0xFFF46DF6:loc_FFF46DF6
  FFF46DF3  38EC00            bra.w   loc_FFF46EDF  ; XREF OUT: 0xFFF46EDF:loc_FFF46EDF
loc_FFF46DF6:
  ; XREF IN: 0xFFF46DF1(Code_Near_Jump)
  FFF46DF6  6105              cmp     #0, r5
  FFF46DF8  214E              bne.b   loc_FFF46E46  ; XREF OUT: 0xFFF46E46:loc_FFF46E46
  FFF46DFA  6117              cmp     #1, r7
  FFF46DFC  3BEA01            bne.w   loc_FFF46FE6  ; XREF OUT: 0xFFF46FE6:loc_FFF46FE6
  FFF46DFF  FB320CE20000      mov.l   #byte_E20C, r3  ; XREF OUT: 0x0000E20C:byte_E20C
  FFF46E05  6605              mov.l   #0, r5
  FFF46E07  FB4242DD0000      mov.l   #byte_DD42, r4  ; XREF OUT: 0x0000DD42:byte_DD42
  FFF46E0D  EF82              mov.l   r8, r2
  FFF46E0F  FB822DDD0000      mov.l   #byte_DD2D, r8  ; XREF OUT: 0x0000DD2D:byte_DD2D
  FFF46E15  C336              mov.b   r6, [r3]
  FFF46E17  FBF241DD0000      mov.l   #byte_DD41, r15  ; XREF OUT: 0x0000DD41:byte_DD41
  FFF46E1D  C345              mov.b   r5, [r4]
  FFF46E1F  FB4243DD0000      mov.l   #byte_DD43, r4  ; XREF OUT: 0x0000DD43:byte_DD43
  FFF46E25  5883              movu.b  [r8], r3
  FFF46E27  C3F5              mov.b   r5, [r15]
  FFF46E29  C345              mov.b   r5, [r4]
  FFF46E2B  FB129EDF0000      mov.l   #byte_DF9E, r1  ; XREF OUT: 0x0000DF9E:byte_DF9E
  FFF46E31  7F8F              smovf
  FFF46E33  FBF241DD0000      mov.l   #byte_DD41, r15  ; XREF OUT: 0x0000DD41:byte_DD41
  FFF46E39  C08F              mov.b   [r8], [r15]
  FFF46E3B  4767              cmp     r6, r7
  FFF46E3D  3AA700            beq.w   loc_FFF46EE4  ; XREF OUT: 0xFFF46EE4:loc_FFF46EE4
  FFF46E40  F89401            mov.b   #1, [r9]
  FFF46E43  38A301            bra.w   loc_FFF46FE6  ; XREF OUT: 0xFFF46FE6:loc_FFF46FE6
loc_FFF46E46:
  ; XREF IN: 0xFFF46DF8(Code_Near_Jump)
  FFF46E46  6115              cmp     #1, r5
  FFF46E48  3B9E01            bne.w   loc_FFF46FE6  ; XREF OUT: 0xFFF46FE6:loc_FFF46FE6
  FFF46E4B  6117              cmp     #1, r7
  FFF46E4D  2124              bne.b   loc_FFF46E71  ; XREF OUT: 0xFFF46E71:loc_FFF46E71
  FFF46E4F  6605              mov.l   #0, r5
  FFF46E51  FB4242DD0000      mov.l   #byte_DD42, r4  ; XREF OUT: 0x0000DD42:byte_DD42
  FFF46E57  FBF241DD0000      mov.l   #byte_DD41, r15  ; XREF OUT: 0x0000DD41:byte_DD41
  FFF46E5D  C345              mov.b   r5, [r4]
  FFF46E5F  FB4243DD0000      mov.l   #byte_DD43, r4  ; XREF OUT: 0x0000DD43:byte_DD43
  FFF46E65  FB320CE20000      mov.l   #byte_E20C, r3  ; XREF OUT: 0x0000E20C:byte_E20C
  FFF46E6B  C3F5              mov.b   r5, [r15]
  FFF46E6D  C345              mov.b   r5, [r4]
  FFF46E6F  C336              mov.b   r6, [r3]
loc_FFF46E71:
  ; XREF IN: 0xFFF46E4D(Code_Near_Jump)
  FFF46E71  FB320CE20000      mov.l   #byte_E20C, r3  ; XREF OUT: 0x0000E20C:byte_E20C
  FFF46E77  4436              cmp     [r3], r6
  FFF46E79  216B              bne.b   loc_FFF46EE4  ; XREF OUT: 0xFFF46EE4:loc_FFF46EE4
  FFF46E7B  6117              cmp     #1, r7
  FFF46E7D  211E              bne.b   loc_FFF46E9B  ; XREF OUT: 0xFFF46E9B:loc_FFF46E9B
  FFF46E7F  EF82              mov.l   r8, r2
  FFF46E81  FB822DDD0000      mov.l   #byte_DD2D, r8  ; XREF OUT: 0x0000DD2D:byte_DD2D
  FFF46E87  5883              movu.b  [r8], r3
  FFF46E89  FB129EDF0000      mov.l   #byte_DF9E, r1  ; XREF OUT: 0x0000DF9E:byte_DF9E
  FFF46E8F  7F8F              smovf
  FFF46E91  FBF241DD0000      mov.l   #byte_DD41, r15  ; XREF OUT: 0x0000DD41:byte_DD41
  FFF46E97  C08F              mov.b   [r8], [r15]
  FFF46E99  2E40              bra.b   loc_FFF46ED9  ; XREF OUT: 0xFFF46ED9:loc_FFF46ED9
loc_FFF46E9B:
  ; XREF IN: 0xFFF46E7D(Code_Near_Jump)
  FFF46E9B  6127              cmp     #2, r7
  FFF46E9D  211E              bne.b   loc_FFF46EBB  ; XREF OUT: 0xFFF46EBB:loc_FFF46EBB
  FFF46E9F  EF82              mov.l   r8, r2
  FFF46EA1  FB822DDD0000      mov.l   #byte_DD2D, r8  ; XREF OUT: 0x0000DD2D:byte_DD2D
  FFF46EA7  5883              movu.b  [r8], r3
  FFF46EA9  FB124AE00000      mov.l   #byte_E04A, r1  ; XREF OUT: 0x0000E04A:byte_E04A
  FFF46EAF  7F8F              smovf
  FFF46EB1  FB4242DD0000      mov.l   #byte_DD42, r4  ; XREF OUT: 0x0000DD42:byte_DD42
  FFF46EB7  C084              mov.b   [r8], [r4]
  FFF46EB9  2E20              bra.b   loc_FFF46ED9  ; XREF OUT: 0xFFF46ED9:loc_FFF46ED9
loc_FFF46EBB:
  ; XREF IN: 0xFFF46E9D(Code_Near_Jump)
  FFF46EBB  6137              cmp     #3, r7
  FFF46EBD  211C              bne.b   loc_FFF46ED9  ; XREF OUT: 0xFFF46ED9:loc_FFF46ED9
  FFF46EBF  EF82              mov.l   r8, r2
  FFF46EC1  FB822DDD0000      mov.l   #byte_DD2D, r8  ; XREF OUT: 0x0000DD2D:byte_DD2D
  FFF46EC7  5883              movu.b  [r8], r3
  FFF46EC9  FB12F6E00000      mov.l   #byte_E0F6, r1  ; XREF OUT: 0x0000E0F6:byte_E0F6
  FFF46ECF  7F8F              smovf
  FFF46ED1  FB4243DD0000      mov.l   #byte_DD43, r4  ; XREF OUT: 0x0000DD43:byte_DD43
  FFF46ED7  C084              mov.b   [r8], [r4]
loc_FFF46ED9:
  ; XREF IN: 0xFFF46E99(Code_Near_Jump), 0xFFF46EB9(Code_Near_Jump), 0xFFF46EBD(Code_Near_Jump)
  FFF46ED9  4767              cmp     r6, r7
  FFF46EDB  11                beq.s   loc_FFF46EE4  ; XREF OUT: 0xFFF46EE4:loc_FFF46EE4
  FFF46EDC  380A01            bra.w   loc_FFF46FE6  ; XREF OUT: 0xFFF46FE6:loc_FFF46FE6
loc_FFF46EDF:
  ; XREF IN: 0xFFF46DF3(Code_Near_Jump)
  FFF46EDF  6115              cmp     #1, r5
  FFF46EE1  3B0501            bne.w   loc_FFF46FE6  ; XREF OUT: 0xFFF46FE6:loc_FFF46FE6
loc_FFF46EE4:
  ; XREF IN: 0xFFF46E3D(Code_Near_Jump), 0xFFF46E79(Code_Near_Jump), 0xFFF46EDB(Code_Near_Jump)
  FFF46EE4  FB52A3E10000      mov.l   #byte_E1A3, r5  ; XREF OUT: 0x0000E1A3:byte_E1A3
  FFF46EEA  F054              bset    #4, [r5].b
  FFF46EEC  F89400            mov.b   #0, [r9]
  FFF46EEF  38F700            bra.w   loc_FFF46FE6  ; XREF OUT: 0xFFF46FE6:loc_FFF46FE6
loc_FFF46EF2:
  ; XREF IN: 0xFFF46DB6(Code_Near_Jump), 0xFFF46DD0(Code_Near_Jump)
  FFF46EF2  FB42780C0000      mov.l   #byte_C78, r4  ; XREF OUT: 0x00000C78:byte_C78
  FFF46EF8  FB7244DD0000      mov.l   #byte_DD44, r7  ; XREF OUT: 0x0000DD44:byte_DD44
  FFF46EFE  EC42              mov.l   [r4], r2
  FFF46F00  717603            add     #3, r7, r6
  FFF46F03  EF61              mov.l   r6, r1
  FFF46F05  6633              mov.l   #3, r3
  FFF46F07  05F44603          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF46F0B  6101              cmp     #0, r1
  FFF46F0D  2127              bne.b   loc_FFF46F34  ; XREF OUT: 0xFFF46F34:loc_FFF46F34
  FFF46F0F  FB822DDD0000      mov.l   #byte_DD2D, r8  ; XREF OUT: 0x0000DD2D:byte_DD2D
  FFF46F15  5883              movu.b  [r8], r3
  FFF46F17  FB129ADD0000      mov.l   #byte_DD9A, r1  ; XREF OUT: 0x0000DD9A:byte_DD9A
  FFF46F1D  EF72              mov.l   r7, r2
  FFF46F1F  7F8F              smovf
  FFF46F21  FB423EDD0000      mov.l   #byte_DD3E, r4  ; XREF OUT: 0x0000DD3E:byte_DD3E
  FFF46F27  C084              mov.b   [r8], [r4]
  FFF46F29  FB52A3E10000      mov.l   #byte_E1A3, r5  ; XREF OUT: 0x0000E1A3:byte_E1A3
  FFF46F2F  F051              bset    #1, [r5].b
  FFF46F31  38B500            bra.w   loc_FFF46FE6  ; XREF OUT: 0xFFF46FE6:loc_FFF46FE6
loc_FFF46F34:
  ; XREF IN: 0xFFF46F0D(Code_Near_Jump)
  FFF46F34  FB427C0C0000      mov.l   #byte_C7C, r4  ; XREF OUT: 0x00000C7C:byte_C7C
  FFF46F3A  EC42              mov.l   [r4], r2
  FFF46F3C  EF61              mov.l   r6, r1
  FFF46F3E  6633              mov.l   #3, r3
  FFF46F40  05BB4603          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF46F44  6101              cmp     #0, r1
  FFF46F46  2126              bne.b   loc_FFF46F6C  ; XREF OUT: 0xFFF46F6C:loc_FFF46F6C
  FFF46F48  FB822DDD0000      mov.l   #byte_DD2D, r8  ; XREF OUT: 0x0000DD2D:byte_DD2D
  FFF46F4E  5883              movu.b  [r8], r3
  FFF46F50  FB1246DE0000      mov.l   #byte_DE46, r1  ; XREF OUT: 0x0000DE46:byte_DE46
  FFF46F56  EF72              mov.l   r7, r2
  FFF46F58  7F8F              smovf
  FFF46F5A  FB423FDD0000      mov.l   #byte_DD3F, r4  ; XREF OUT: 0x0000DD3F:byte_DD3F
  FFF46F60  C084              mov.b   [r8], [r4]
  FFF46F62  FB52A3E10000      mov.l   #byte_E1A3, r5  ; XREF OUT: 0x0000E1A3:byte_E1A3
  FFF46F68  F052              bset    #2, [r5].b
  FFF46F6A  2E7C              bra.b   loc_FFF46FE6  ; XREF OUT: 0xFFF46FE6:loc_FFF46FE6
loc_FFF46F6C:
  ; XREF IN: 0xFFF46F46(Code_Near_Jump)
  FFF46F6C  FB42800C0000      mov.l   #byte_C80, r4  ; XREF OUT: 0x00000C80:byte_C80
  FFF46F72  EC42              mov.l   [r4], r2
  FFF46F74  EF61              mov.l   r6, r1
  FFF46F76  6633              mov.l   #3, r3
  FFF46F78  05834603          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF46F7C  6101              cmp     #0, r1
  FFF46F7E  2126              bne.b   loc_FFF46FA4  ; XREF OUT: 0xFFF46FA4:loc_FFF46FA4
  FFF46F80  FB822DDD0000      mov.l   #byte_DD2D, r8  ; XREF OUT: 0x0000DD2D:byte_DD2D
  FFF46F86  5883              movu.b  [r8], r3
  FFF46F88  FB12F2DE0000      mov.l   #byte_DEF2, r1  ; XREF OUT: 0x0000DEF2:byte_DEF2
  FFF46F8E  EF72              mov.l   r7, r2
  FFF46F90  7F8F              smovf
  FFF46F92  FB4240DD0000      mov.l   #byte_DD40, r4  ; XREF OUT: 0x0000DD40:byte_DD40
  FFF46F98  C084              mov.b   [r8], [r4]
  FFF46F9A  FB52A3E10000      mov.l   #byte_E1A3, r5  ; XREF OUT: 0x0000E1A3:byte_E1A3
  FFF46FA0  F053              bset    #3, [r5].b
  FFF46FA2  2E44              bra.b   loc_FFF46FE6  ; XREF OUT: 0xFFF46FE6:loc_FFF46FE6
loc_FFF46FA4:
  ; XREF IN: 0xFFF46F7E(Code_Near_Jump)
  FFF46FA4  FBF20BE20000      mov.l   #byte_E20B, r15  ; XREF OUT: 0x0000E20B:byte_E20B
  FFF46FAA  58F5              movu.b  [r15], r5
  FFF46FAC  6105              cmp     #0, r5
  FFF46FAE  2138              bne.b   loc_FFF46FE6  ; XREF OUT: 0xFFF46FE6:loc_FFF46FE6
  FFF46FB0  FB42840C0000      mov.l   #byte_C84, r4  ; XREF OUT: 0x00000C84:byte_C84
  FFF46FB6  EC42              mov.l   [r4], r2
  FFF46FB8  EF61              mov.l   r6, r1
  FFF46FBA  6633              mov.l   #3, r3
  FFF46FBC  053F4603          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF46FC0  6101              cmp     #0, r1
  FFF46FC2  2124              bne.b   loc_FFF46FE6  ; XREF OUT: 0xFFF46FE6:loc_FFF46FE6
  FFF46FC4  FB822DDD0000      mov.l   #byte_DD2D, r8  ; XREF OUT: 0x0000DD2D:byte_DD2D
  FFF46FCA  5883              movu.b  [r8], r3
  FFF46FCC  FB129EDF0000      mov.l   #byte_DF9E, r1  ; XREF OUT: 0x0000DF9E:byte_DF9E
  FFF46FD2  EF72              mov.l   r7, r2
  FFF46FD4  7F8F              smovf
  FFF46FD6  FBF241DD0000      mov.l   #byte_DD41, r15  ; XREF OUT: 0x0000DD41:byte_DD41
  FFF46FDC  C08F              mov.b   [r8], [r15]
  FFF46FDE  FB52A3E10000      mov.l   #byte_E1A3, r5  ; XREF OUT: 0x0000E1A3:byte_E1A3
  FFF46FE4  F054              bset    #4, [r5].b
loc_FFF46FE6:
  ; XREF IN: 0xFFF46DFC(Code_Near_Jump), 0xFFF46E43(Code_Near_Jump), 0xFFF46E48(Code_Near_Jump), 0xFFF46EDC(Code_Near_Jump), 0xFFF46EE1(Code_Near_Jump), 0xFFF46EEF(Code_Near_Jump), 0xFFF46F31(Code_Near_Jump), 0xFFF46F6A(Code_Near_Jump), ... (+3)
  FFF46FE6  FB5239E40000      mov.l   #byte_E439, r5  ; XREF OUT: 0x0000E439:byte_E439
  FFF46FEC  F057              bset    #7, [r5].b
loc_FFF46FEE:
  ; XREF IN: 0xFFF46DA9(Code_Near_Jump)
  FFF46FEE  FB822DDD0000      mov.l   #byte_DD2D, r8  ; XREF OUT: 0x0000DD2D:byte_DD2D
  FFF46FF4  5882              movu.b  [r8], r2
  FFF46FF6  FB1244DD0000      mov.l   #byte_DD44, r1  ; XREF OUT: 0x0000DD44:byte_DD44
  FFF46FFC  6F69              popm    r6-r9
  FFF46FFE  38ED20            bra.w   loc_FFF490EB  ; XREF OUT: 0xFFF490EB:loc_FFF490EB
; --- Chunk 0xFFF490EB..0xFFF493D6 ---
loc_FFF490EB:
  ; XREF IN: 0xFFF46FFE(Code_Near_Jump)
  FFF490EB  6E6A              pushm   r6-r10
  FFF490ED  6040              sub     #4, sp
  FFF490EF  6606              mov.l   #0, r6
  FFF490F1  711903            add     #3, r1, r9
  FFF490F4  EF17              mov.l   r1, r7
  FFF490F6  5B28              movu.b  r2, r8
  FFF490F8  C306              mov.b   r6, 8+var_8[sp]
  FFF490FA  FB22EBCCF9FF      mov.l   #(aGllGgaRmcGsaVt+14h), r2; "ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCEB
  FFF49100  6643              mov.l   #4, r3
  FFF49102  EF91              mov.l   r9, r1
  FFF49104  05F72403          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF49108  6101              cmp     #0, r1
  FFF4910A  2113              bne.b   loc_FFF4911D  ; XREF OUT: 0xFFF4911D:loc_FFF4911D
  FFF4910C  EF71              mov.l   r7, r1
  FFF4910E  EF82              mov.l   r8, r2
  FFF49110  3904FF            bsr.w   sub_FFF49014  ; XREF OUT: 0xFFF49014:sub_FFF49014
  FFF49113  6101              cmp     #0, r1
  FFF49115  3BD600            bne.w   loc_FFF491EB  ; XREF OUT: 0xFFF491EB:loc_FFF491EB
  FFF49118  6616              mov.l   #1, r6
  FFF4911A  38D100            bra.w   loc_FFF491EB  ; XREF OUT: 0xFFF491EB:loc_FFF491EB
loc_FFF4911D:
  ; XREF IN: 0xFFF4910A(Code_Near_Jump)
  FFF4911D  FB22D7CCF9FF      mov.l   #aGllGgaRmcGsaVt, r2; "GLL,GGA,RMC,GSA,VTG,ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCD7:aGllGgaRmcGsaVt
  FFF49123  6643              mov.l   #4, r3
  FFF49125  EF91              mov.l   r9, r1
  FFF49127  05D42403          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4912B  6101              cmp     #0, r1
  FFF4912D  2114              bne.b   loc_FFF49141  ; XREF OUT: 0xFFF49141:loc_FFF49141
  FFF4912F  EF04              mov.l   sp, r4
  FFF49131  FB3201DD0000      mov.l   #byte_DD01, r3  ; XREF OUT: 0x0000DD01:byte_DD01
  FFF49137  EF71              mov.l   r7, r1
  FFF49139  EF82              mov.l   r8, r2
  FFF4913B  39ACEE            bsr.w   sub_FFF47FE7  ; XREF OUT: 0xFFF47FE7:sub_FFF47FE7
  FFF4913E  388400            bra.w   loc_FFF491C2  ; XREF OUT: 0xFFF491C2:loc_FFF491C2
loc_FFF49141:
  ; XREF IN: 0xFFF4912D(Code_Near_Jump)
  FFF49141  FB22E3CCF9FF      mov.l   #(aGllGgaRmcGsaVt+0Ch), r2; "GSA,VTG,ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCE3
  FFF49147  6643              mov.l   #4, r3
  FFF49149  EF91              mov.l   r9, r1
  FFF4914B  05B02403          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4914F  6101              cmp     #0, r1
  FFF49151  2113              bne.b   loc_FFF49164  ; XREF OUT: 0xFFF49164:loc_FFF49164
  FFF49153  EF71              mov.l   r7, r1
  FFF49155  EF82              mov.l   r8, r2
  FFF49157  39B0FC            bsr.w   sub_FFF48E07  ; XREF OUT: 0xFFF48E07:sub_FFF48E07
  FFF4915A  6101              cmp     #0, r1
  FFF4915C  3B8F00            bne.w   loc_FFF491EB  ; XREF OUT: 0xFFF491EB:loc_FFF491EB
  FFF4915F  6616              mov.l   #1, r6
  FFF49161  388100            bra.w   loc_FFF491E2  ; XREF OUT: 0xFFF491E2:loc_FFF491E2
loc_FFF49164:
  ; XREF IN: 0xFFF49151(Code_Near_Jump)
  FFF49164  FB22E7CCF9FF      mov.l   #(aGllGgaRmcGsaVt+10h), r2; "VTG,ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCE7
  FFF4916A  6643              mov.l   #4, r3
  FFF4916C  EF91              mov.l   r9, r1
  FFF4916E  058D2403          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF49172  6101              cmp     #0, r1
  FFF49174  1A                bne.s   loc_FFF4917E  ; XREF OUT: 0xFFF4917E:loc_FFF4917E
  FFF49175  EF71              mov.l   r7, r1
  FFF49177  EF82              mov.l   r8, r2
  FFF49179  39E2FC            bsr.w   sub_FFF48E5B  ; XREF OUT: 0xFFF48E5B:sub_FFF48E5B
  FFF4917C  2E46              bra.b   loc_FFF491C2  ; XREF OUT: 0xFFF491C2:loc_FFF491C2
loc_FFF4917E:
  ; XREF IN: 0xFFF49174(Code_Near_Jump)
  FFF4917E  FB22DBCCF9FF      mov.l   #(aGllGgaRmcGsaVt+4), r2; "GGA,RMC,GSA,VTG,ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCDB
  FFF49184  6643              mov.l   #4, r3
  FFF49186  EF91              mov.l   r9, r1
  FFF49188  05732403          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4918C  6101              cmp     #0, r1
  FFF4918E  2113              bne.b   loc_FFF491A1  ; XREF OUT: 0xFFF491A1:loc_FFF491A1
  FFF49190  EF04              mov.l   sp, r4
  FFF49192  FB3201DD0000      mov.l   #byte_DD01, r3  ; XREF OUT: 0x0000DD01:byte_DD01
  FFF49198  EF71              mov.l   r7, r1
  FFF4919A  EF82              mov.l   r8, r2
  FFF4919C  397FEE            bsr.w   sub_FFF4801B  ; XREF OUT: 0xFFF4801B:sub_FFF4801B
  FFF4919F  2E23              bra.b   loc_FFF491C2  ; XREF OUT: 0xFFF491C2:loc_FFF491C2
loc_FFF491A1:
  ; XREF IN: 0xFFF4918E(Code_Near_Jump)
  FFF491A1  FB22DFCCF9FF      mov.l   #(aGllGgaRmcGsaVt+8), r2; "RMC,GSA,VTG,ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCDF
  FFF491A7  6643              mov.l   #4, r3
  FFF491A9  EF91              mov.l   r9, r1
  FFF491AB  05502403          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF491AF  6101              cmp     #0, r1
  FFF491B1  2115              bne.b   loc_FFF491C6  ; XREF OUT: 0xFFF491C6:loc_FFF491C6
  FFF491B3  EF04              mov.l   sp, r4
  FFF491B5  FB3201DD0000      mov.l   #byte_DD01, r3  ; XREF OUT: 0x0000DD01:byte_DD01
  FFF491BB  EF71              mov.l   r7, r1
  FFF491BD  EF82              mov.l   r8, r2
  FFF491BF  3990EE            bsr.w   sub_FFF4804F  ; XREF OUT: 0xFFF4804F:sub_FFF4804F
loc_FFF491C2:
  ; XREF IN: 0xFFF4913E(Code_Near_Jump), 0xFFF4917C(Code_Near_Jump), 0xFFF4919F(Code_Near_Jump)
  FFF491C2  EF16              mov.l   r1, r6
  FFF491C4  2E27              bra.b   loc_FFF491EB  ; XREF OUT: 0xFFF491EB:loc_FFF491EB
loc_FFF491C6:
  ; XREF IN: 0xFFF491B1(Code_Near_Jump)
  FFF491C6  FB22EFCCF9FF      mov.l   #(aGllGgaRmcGsaVt+18h), r2; "GSV,          "  ; XREF OUT: 0xFFF9CCEF
  FFF491CC  6643              mov.l   #4, r3
  FFF491CE  EF91              mov.l   r9, r1
  FFF491D0  052B2403          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF491D4  6101              cmp     #0, r1
  FFF491D6  211D              bne.b   loc_FFF491F3  ; XREF OUT: 0xFFF491F3:loc_FFF491F3
  FFF491D8  EF71              mov.l   r7, r1
  FFF491DA  EF82              mov.l   r8, r2
  FFF491DC  3958FB            bsr.w   sub_FFF48D34  ; XREF OUT: 0xFFF48D34:sub_FFF48D34
  FFF491DF  6101              cmp     #0, r1
  FFF491E1  1A                bne.s   loc_FFF491EB  ; XREF OUT: 0xFFF491EB:loc_FFF491EB
loc_FFF491E2:
  ; XREF IN: 0xFFF49161(Code_Near_Jump)
  FFF491E2  FB72100B0000      mov.l   #byte_B10, r7  ; XREF OUT: 0x00000B10:byte_B10
  FFF491E8  3C7201            mov.b   #1, 2[r7]
loc_FFF491EB:
  ; XREF IN: 0xFFF49115(Code_Near_Jump), 0xFFF4911A(Code_Near_Jump), 0xFFF4915C(Code_Near_Jump), 0xFFF491C4(Code_Near_Jump), 0xFFF491E1(Code_Near_Jump)
  FFF491EB  FB52A5E10000      mov.l   #byte_E1A5, r5  ; XREF OUT: 0x0000E1A5:byte_E1A5
  FFF491F1  F050              bset    #0, [r5].b
loc_FFF491F3:
  ; XREF IN: 0xFFF491D6(Code_Near_Jump)
  FFF491F3  6106              cmp     #0, r6
  FFF491F5  12                beq.s   loc_FFF491FF  ; XREF OUT: 0xFFF491FF:loc_FFF491FF
  FFF491F6  FB72100B0000      mov.l   #byte_B10, r7  ; XREF OUT: 0x00000B10:byte_B10
  FFF491FC  3C7101            mov.b   #1, 1[r7]
loc_FFF491FF:
  ; XREF IN: 0xFFF491F5(Code_Near_Jump)
  FFF491FF  5801              movu.b  8+var_8[sp], r1
  FFF49201  6101              cmp     #0, r1
  FFF49203  3AD001            beq.w   loc_FFF493D3  ; XREF OUT: 0xFFF493D3:loc_FFF493D3
  FFF49206  39B9F5            bsr.w   sub_FFF487BF  ; XREF OUT: 0xFFF487BF:sub_FFF487BF
  FFF49209  5805              movu.b  8+var_8[sp], r5
  FFF4920B  6125              cmp     #2, r5
  FFF4920D  3BB401            bne.w   loc_FFF493C1  ; XREF OUT: 0xFFF493C1:loc_FFF493C1
  FFF49210  05E7CAFE          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF49214  FBA2340B0000      mov.l   #byte_B34, r10  ; XREF OUT: 0x00000B34:byte_B34
  FFF4921A  FB6201DD0000      mov.l   #byte_DD01, r6  ; XREF OUT: 0x0000DD01:byte_DD01
  FFF49220  E06A              mov.l   [r6], [r10]
  FFF49222  71A104            add     #4, r10, r1
  FFF49225  716205            add     #5, r6, r2
  FFF49228  6633              mov.l   #3, r3
  FFF4922A  6609              mov.l   #0, r9
  FFF4922C  7F8F              smovf
  FFF4922E  F9A40730          mov.b   #30h, 7[r10] ; '0'
  FFF49232  C56A0808          mov.b   8[r6], 8[r10]
  FFF49236  EFA1              mov.l   r10, r1
  FFF49238  6692              mov.l   #9, r2
  FFF4923A  3993FE            bsr.w   sub_FFF490CD  ; XREF OUT: 0xFFF490CD:sub_FFF490CD
  FFF4923D  FB12080C0000      mov.l   #byte_C08, r1  ; XREF OUT: 0x00000C08:byte_C08
  FFF49243  EF62              mov.l   r6, r2
  FFF49245  6673              mov.l   #7, r3
  FFF49247  7F8F              smovf
  FFF49249  FB12080C0000      mov.l   #byte_C08, r1  ; XREF OUT: 0x00000C08:byte_C08
  FFF4924F  C5610807          mov.b   8[r6], 7[r1]
  FFF49253  6682              mov.l   #8, r2
  FFF49255  FB823D0B0000      mov.l   #byte_B3D, r8  ; XREF OUT: 0x00000B3D:byte_B3D
  FFF4925B  716709            add     #9, r6, r7
  FFF4925E  396FFE            bsr.w   sub_FFF490CD  ; XREF OUT: 0xFFF490CD:sub_FFF490CD
  FFF49261  EF81              mov.l   r8, r1
  FFF49263  EF72              mov.l   r7, r2
  FFF49265  6653              mov.l   #5, r3
  FFF49267  7F8F              smovf
  FFF49269  718105            add     #5, r8, r1
  FFF4926C  71620F            add     #0Fh, r6, r2
  FFF4926F  6633              mov.l   #3, r3
  FFF49271  7F8F              smovf
  FFF49273  F9840830          mov.b   #30h, 8[r8] ; '0'
  FFF49277  C5681209          mov.b   12h[r6], 9[r8]
  FFF4927B  EF81              mov.l   r8, r1
  FFF4927D  66A2              mov.l   #0Ah, r2
  FFF4927F  394EFE            bsr.w   sub_FFF490CD  ; XREF OUT: 0xFFF490CD:sub_FFF490CD
  FFF49282  FB12100C0000      mov.l   #byte_C10, r1  ; XREF OUT: 0x00000C10:byte_C10
  FFF49288  EF72              mov.l   r7, r2
  FFF4928A  6683              mov.l   #8, r3
  FFF4928C  7F8F              smovf
  FFF4928E  FB12100C0000      mov.l   #byte_C10, r1  ; XREF OUT: 0x00000C10:byte_C10
  FFF49294  C5611208          mov.b   12h[r6], 8[r1]
  FFF49298  6692              mov.l   #9, r2
  FFF4929A  3933FE            bsr.w   sub_FFF490CD  ; XREF OUT: 0xFFF490CD:sub_FFF490CD
  FFF4929D  0577CAFE          bsr.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
  FFF492A1  FB72100B0000      mov.l   #byte_B10, r7  ; XREF OUT: 0x00000B10:byte_B10
  FFF492A7  BC75              movu.w  20h[r7], r5
  FFF492A9  5D7F11            movu.w  22h[r7], r15
  FFF492AC  EF51              mov.l   r5, r1
  FFF492AE  93F5              mov.w   r5, 1Ch[r7]
  FFF492B0  D77F0F            mov.w   r15, 1Eh[r7]
  FFF492B3  76056801          cmp     #168h, r5
  FFF492B7  2505              bleu.b  loc_FFF492BC  ; XREF OUT: 0xFFF492BC:loc_FFF492BC
  FFF492B9  388400            bra.w   loc_FFF4933D  ; XREF OUT: 0xFFF4933D:loc_FFF4933D
loc_FFF492BC:
  ; XREF IN: 0xFFF492B7(Code_Near_Jump)
  FFF492BC  760F0F27          cmp     #270Fh, r15
  FFF492C0  247D              bgtu.b  loc_FFF4933D  ; XREF OUT: 0xFFF4933D:loc_FFF4933D
  FFF492C2  EF14              mov.l   r1, r4
  FFF492C4  FD749464          divu    #64h, r4 ; 'd'
  FFF492C8  66A2              mov.l   #0Ah, r2
  FFF492CA  EF45              mov.l   r4, r5
  FFF492CC  FC2725            divu    r2, r5
  FFF492CF  4F25              mul     r2, r5
  FFF492D1  4354              sub     r5, r4
  FFF492D3  754630            mov.l   #30h, r6 ; '0'
  FFF492D6  4B64              add     r6, r4
  FFF492D8  FB32190C0000      mov.l   #byte_C19, r3  ; XREF OUT: 0x00000C19:byte_C19
  FFF492DE  C334              mov.b   r4, [r3]
  FFF492E0  EF14              mov.l   r1, r4
  FFF492E2  FC2724            divu    r2, r4
  FFF492E5  EF45              mov.l   r4, r5
  FFF492E7  FC2725            divu    r2, r5
  FFF492EA  4F25              mul     r2, r5
  FFF492EC  4354              sub     r5, r4
  FFF492EE  4B64              add     r6, r4
  FFF492F0  EF15              mov.l   r1, r5
  FFF492F2  803C              mov.b   r4, 1[r3]
  FFF492F4  FC2725            divu    r2, r5
  FFF492F7  EFF4              mov.l   r15, r4
  FFF492F9  FD7894E803        divu    #3E8h, r4
  FFF492FE  4F25              mul     r2, r5
  FFF49300  4351              sub     r5, r1
  FFF49302  EF45              mov.l   r4, r5
  FFF49304  FC2725            divu    r2, r5
  FFF49307  4F25              mul     r2, r5
  FFF49309  4B61              add     r6, r1
  FFF4930B  4354              sub     r5, r4
  FFF4930D  80B1              mov.b   r1, 2[r3]
  FFF4930F  4B64              add     r6, r4
  FFF49311  FB321C0C0000      mov.l   #byte_C1C, r3  ; XREF OUT: 0x00000C1C:byte_C1C
  FFF49317  C334              mov.b   r4, [r3]
  FFF49319  EFF4              mov.l   r15, r4
  FFF4931B  FD749464          divu    #64h, r4 ; 'd'
  FFF4931F  EF45              mov.l   r4, r5
  FFF49321  FC2725            divu    r2, r5
  FFF49324  4F25              mul     r2, r5
  FFF49326  4354              sub     r5, r4
  FFF49328  FC272F            divu    r2, r15
  FFF4932B  4B64              add     r6, r4
  FFF4932D  803C              mov.b   r4, 1[r3]
  FFF4932F  EFF4              mov.l   r15, r4
  FFF49331  FC2724            divu    r2, r4
  FFF49334  4F24              mul     r2, r4
  FFF49336  434F              sub     r4, r15
  FFF49338  4B6F              add     r6, r15
  FFF4933A  C73F02            mov.b   r15, 2[r3]
loc_FFF4933D:
  ; XREF IN: 0xFFF492B9(Code_Near_Jump), 0xFFF492C0(Code_Near_Jump)
  FFF4933D  EFA2              mov.l   r10, r2
  FFF4933F  FB123AE20000      mov.l   #byte_E23A, r1  ; XREF OUT: 0x0000E23A:byte_E23A
  FFF49345  6693              mov.l   #9, r3
  FFF49347  05B42203          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4934B  6101              cmp     #0, r1
  FFF4934D  2010              beq.b   loc_FFF4935D  ; XREF OUT: 0xFFF4935D:loc_FFF4935D
  FFF4934F  FB123AE20000      mov.l   #byte_E23A, r1  ; XREF OUT: 0x0000E23A:byte_E23A
  FFF49355  EFA2              mov.l   r10, r2
  FFF49357  6693              mov.l   #9, r3
  FFF49359  7F8F              smovf
  FFF4935B  6619              mov.l   #1, r9
loc_FFF4935D:
  ; XREF IN: 0xFFF4934D(Code_Near_Jump)
  FFF4935D  EF82              mov.l   r8, r2
  FFF4935F  FB1243E20000      mov.l   #byte_E243, r1  ; XREF OUT: 0x0000E243:byte_E243
  FFF49365  66A3              mov.l   #0Ah, r3
  FFF49367  05942203          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4936B  6101              cmp     #0, r1
  FFF4936D  200F              beq.b   loc_FFF4937C  ; XREF OUT: 0xFFF4937C:loc_FFF4937C
  FFF4936F  FB1243E20000      mov.l   #byte_E243, r1  ; XREF OUT: 0x0000E243:byte_E243
  FFF49375  EF82              mov.l   r8, r2
  FFF49377  66A3              mov.l   #0Ah, r3
  FFF49379  7F8F              smovf
  FFF4937B  0D                bra.s   loc_FFF49380  ; XREF OUT: 0xFFF49380:loc_FFF49380
loc_FFF4937C:
  ; XREF IN: 0xFFF4936D(Code_Near_Jump)
  FFF4937C  6109              cmp     #0, r9
  FFF4937E  2010              beq.b   loc_FFF4938E  ; XREF OUT: 0xFFF4938E:loc_FFF4938E
loc_FFF49380:
  ; XREF IN: 0xFFF4937B(Code_Near_Jump)
  FFF49380  6615              mov.l   #1, r5
  FFF49382  80F5              mov.b   r5, 2[r7]
  FFF49384  C375              mov.b   r5, [r7]
  FFF49386  EF82              mov.l   r8, r2
  FFF49388  EFA1              mov.l   r10, r1
  FFF4938A  05C03201          bsr.a   sub_FFF5C64A  ; XREF OUT: 0xFFF5C64A:sub_FFF5C64A
loc_FFF4938E:
  ; XREF IN: 0xFFF4937E(Code_Near_Jump)
  FFF4938E  FB42240C0000      mov.l   #byte_C24, r4  ; XREF OUT: 0x00000C24:byte_C24
  FFF49394  F84431            mov.b   #31h, [r4] ; '1'
  FFF49397  FB42D2E90000      mov.l   #byte_E9D2, r4  ; XREF OUT: 0x0000E9D2:byte_E9D2
  FFF4939D  FB52A5E10000      mov.l   #byte_E1A5, r5  ; XREF OUT: 0x0000E1A5:byte_E1A5
  FFF493A3  F84478            mov.b   #78h, [r4] ; 'x'
  FFF493A6  F055              bset    #5, [r5].b
  FFF493A8  FB52AE390000      mov.l   #byte_39AE, r5  ; XREF OUT: 0x000039AE:byte_39AE
  FFF493AE  FB42A6E10000      mov.l   #byte_E1A6, r4  ; XREF OUT: 0x0000E1A6:byte_E1A6
  FFF493B4  F15612            bset    #6, 12h[r5].b
  FFF493B7  5845              movu.b  [r4], r5
  FFF493B9  75251F            and     #1Fh, r5
  FFF493BC  C345              mov.b   r5, [r4]
  FFF493BE  3F6A06            rtsd    #18h, r6-r10
loc_FFF493C1:
  ; XREF IN: 0xFFF4920D(Code_Near_Jump)
  FFF493C1  FB42240C0000      mov.l   #byte_C24, r4  ; XREF OUT: 0x00000C24:byte_C24
  FFF493C7  FB52AE390000      mov.l   #byte_39AE, r5  ; XREF OUT: 0x000039AE:byte_39AE
  FFF493CD  F84430            mov.b   #30h, [r4] ; '0'
  FFF493D0  F15E12            bclr    #6, 12h[r5].b
loc_FFF493D3:
  ; XREF IN: 0xFFF49203(Code_Near_Jump)
  FFF493D3  3F6A06            rtsd    #18h, r6-r10
