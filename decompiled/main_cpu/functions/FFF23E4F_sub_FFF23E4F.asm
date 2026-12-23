; ============================================================================
; Function: sub_FFF23E4F
; Address:  0xFFF23E4F - 0xFFF23F4F (size=256 bytes, chunks=1)
; Callees (9):
;   -> 0xFFF1D881 (sub_FFF1D881) [Code_Near_Call]
;   -> 0xFFF15D58 (sub_FFF15D58) [Code_Near_Call]
;   -> 0xFFF15BB9 (sub_FFF15BB9) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
;   -> 0xFFF15877 (sub_FFF15877) [Code_Near_Call]
;   -> 0xFFF164FB (sub_FFF164FB) [Code_Near_Call]
;   -> 0xFFF156A1 (sub_FFF156A1) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Call]
; ============================================================================

sub_FFF23E4F:
  ; XREF IN: 0xFFF7F97C(Data_Offset)
  FFF23E4F  7EA6              push.l  r6
  FFF23E51  FB4240050000      mov.l   #byte_540, r4  ; XREF OUT: 0x00000540:byte_540
  FFF23E57  5845              movu.b  [r4], r5
  FFF23E59  6626              mov.l   #2, r6
  FFF23E5B  61F5              cmp     #0Fh, r5
  FFF23E5D  3ADA00            beq.w   loc_FFF23F37  ; XREF OUT: 0xFFF23F37:loc_FFF23F37
  FFF23E60  6175              cmp     #7, r5
  FFF23E62  3AC000            beq.w   loc_FFF23F22  ; XREF OUT: 0xFFF23F22:loc_FFF23F22
  FFF23E65  B0C5              movu.b  2[r4], r5
  FFF23E67  6105              cmp     #0, r5
  FFF23E69  17                beq.s   loc_FFF23E70  ; XREF OUT: 0xFFF23E70:loc_FFF23E70
  FFF23E6A  39179A            bsr.w   sub_FFF1D881  ; XREF OUT: 0xFFF1D881:sub_FFF1D881
  FFF23E6D  388B00            bra.w   loc_FFF23EF8  ; XREF OUT: 0xFFF23EF8:loc_FFF23EF8
loc_FFF23E70:
  ; XREF IN: 0xFFF23E69(Code_Near_Jump)
  FFF23E70  FBF250050000      mov.l   #byte_550, r15  ; XREF OUT: 0x00000550:byte_550
  FFF23E76  59F597            movu.b  97h[r15], r5
  FFF23E79  6155              cmp     #5, r5
  FFF23E7B  3A8100            beq.w   loc_FFF23EFC  ; XREF OUT: 0xFFF23EFC:loc_FFF23EFC
  FFF23E7E  6145              cmp     #4, r5
  FFF23E80  207C              beq.b   loc_FFF23EFC  ; XREF OUT: 0xFFF23EFC:loc_FFF23EFC
  FFF23E82  6125              cmp     #2, r5
  FFF23E84  2A74              bgt.b   loc_FFF23EF8  ; XREF OUT: 0xFFF23EF8:loc_FFF23EF8
  FFF23E86  59F596            movu.b  96h[r15], r5
  FFF23E89  6105              cmp     #0, r5
  FFF23E8B  205E              beq.b   loc_FFF23EE9  ; XREF OUT: 0xFFF23EE9:loc_FFF23EE9
  FFF23E8D  59F5A1            movu.b  0A1h[r15], r5
  FFF23E90  6105              cmp     #0, r5
  FFF23E92  11                beq.s   loc_FFF23E9B  ; XREF OUT: 0xFFF23E9B:loc_FFF23E9B
  FFF23E93  6611              mov.l   #1, r1
  FFF23E95  05C31EFF          bsr.a   sub_FFF15D58  ; XREF OUT: 0xFFF15D58:sub_FFF15D58
  FFF23E99  2E50              bra.b   loc_FFF23EE9  ; XREF OUT: 0xFFF23EE9:loc_FFF23EE9
loc_FFF23E9B:
  ; XREF IN: 0xFFF23E92(Code_Near_Jump)
  FFF23E9B  051E1DFF          bsr.a   sub_FFF15BB9  ; XREF OUT: 0xFFF15BB9:sub_FFF15BB9
  FFF23E9F  6101              cmp     #0, r1
  FFF23EA1  2114              bne.b   loc_FFF23EB5  ; XREF OUT: 0xFFF23EB5:loc_FFF23EB5
  FFF23EA3  6603              mov.l   #0, r3
  FFF23EA5  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF23EAB  6614              mov.l   #1, r4
  FFF23EAD  EF32              mov.l   r3, r2
  FFF23EAF  39A1AD            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23EB2  389800            bra.w   loc_FFF23F4A  ; XREF OUT: 0xFFF23F4A:loc_FFF23F4A
loc_FFF23EB5:
  ; XREF IN: 0xFFF23EA1(Code_Near_Jump)
  FFF23EB5  6604              mov.l   #0, r4
  FFF23EB7  FB122A63F1FF      mov.l   #sub_FFF1632A, r1  ; XREF OUT: 0xFFF1632A:sub_FFF1632A
  FFF23EBD  EF43              mov.l   r4, r3
  FFF23EBF  EF42              mov.l   r4, r2
  FFF23EC1  398FAD            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23EC4  6601              mov.l   #0, r1
  FFF23EC6  05C106FF          bsr.a   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF23ECA  FBF250050000      mov.l   #byte_550, r15  ; XREF OUT: 0x00000550:byte_550
  FFF23ED0  59F598            movu.b  98h[r15], r5
  FFF23ED3  6616              mov.l   #1, r6
  FFF23ED5  6125              cmp     #2, r5
  FFF23ED7  2073              beq.b   loc_FFF23F4A  ; XREF OUT: 0xFFF23F4A:loc_FFF23F4A
  FFF23ED9  059E19FF          bsr.a   sub_FFF15877  ; XREF OUT: 0xFFF15877:sub_FFF15877
  FFF23EDD  6101              cmp     #0, r1
  FFF23EDF  206B              beq.b   loc_FFF23F4A  ; XREF OUT: 0xFFF23F4A:loc_FFF23F4A
  FFF23EE1  6611              mov.l   #1, r1
  FFF23EE3  05A406FF          bsr.a   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF23EE7  2E63              bra.b   loc_FFF23F4A  ; XREF OUT: 0xFFF23F4A:loc_FFF23F4A
loc_FFF23EE9:
  ; XREF IN: 0xFFF23E8B(Code_Near_Jump), 0xFFF23E99(Code_Near_Jump)
  FFF23EE9  FB22E364F1FF      mov.l   #sub_FFF164E3, r2  ; XREF OUT: 0xFFF164E3:sub_FFF164E3
  FFF23EEF  EF21              mov.l   r2, r1
  FFF23EF1  6604              mov.l   #0, r4
  FFF23EF3  754325            mov.l   #25h, r3 ; '%'
  FFF23EF6  2E3C              bra.b   loc_FFF23F32  ; XREF OUT: 0xFFF23F32:loc_FFF23F32
loc_FFF23EF8:
  ; XREF IN: 0xFFF23E6D(Code_Near_Jump), 0xFFF23E84(Code_Near_Jump)
  FFF23EF8  6606              mov.l   #0, r6
  FFF23EFA  2E50              bra.b   loc_FFF23F4A  ; XREF OUT: 0xFFF23F4A:loc_FFF23F4A
loc_FFF23EFC:
  ; XREF IN: 0xFFF23E7B(Code_Near_Jump), 0xFFF23E80(Code_Near_Jump)
  FFF23EFC  59F596            movu.b  96h[r15], r5
  FFF23EFF  6105              cmp     #0, r5
  FFF23F01  17                beq.s   loc_FFF23F08  ; XREF OUT: 0xFFF23F08:loc_FFF23F08
  FFF23F02  6611              mov.l   #1, r1
  FFF23F04  05541EFF          bsr.a   sub_FFF15D58  ; XREF OUT: 0xFFF15D58:sub_FFF15D58
loc_FFF23F08:
  ; XREF IN: 0xFFF23F01(Code_Near_Jump)
  FFF23F08  754110            mov.l   #10h, r1
  FFF23F0B  05F025FF          bsr.a   sub_FFF164FB  ; XREF OUT: 0xFFF164FB:sub_FFF164FB
  FFF23F0F  6111              cmp     #1, r1
  FFF23F11  1D                bne.s   loc_FFF23F16  ; XREF OUT: 0xFFF23F16:loc_FFF23F16
  FFF23F12  6626              mov.l   #2, r6
  FFF23F14  2E36              bra.b   loc_FFF23F4A  ; XREF OUT: 0xFFF23F4A:loc_FFF23F4A
loc_FFF23F16:
  ; XREF IN: 0xFFF23F11(Code_Near_Jump)
  FFF23F16  6602              mov.l   #0, r2
  FFF23F18  EF24              mov.l   r2, r4
  FFF23F1A  FB123F65F1FF      mov.l   #sub_FFF1653F, r1  ; XREF OUT: 0xFFF1653F:sub_FFF1653F
  FFF23F20  2E10              bra.b   loc_FFF23F30  ; XREF OUT: 0xFFF23F30:loc_FFF23F30
loc_FFF23F22:
  ; XREF IN: 0xFFF23E62(Code_Near_Jump)
  FFF23F22  057F17FF          bsr.a   sub_FFF156A1  ; XREF OUT: 0xFFF156A1:sub_FFF156A1
  FFF23F26  6602              mov.l   #0, r2
  FFF23F28  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF23F2E  6614              mov.l   #1, r4
loc_FFF23F30:
  ; XREF IN: 0xFFF23F20(Code_Near_Jump)
  FFF23F30  EF23              mov.l   r2, r3
loc_FFF23F32:
  ; XREF IN: 0xFFF23EF6(Code_Near_Jump)
  FFF23F32  391EAD            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23F35  2E13              bra.b   loc_FFF23F48  ; XREF OUT: 0xFFF23F48:loc_FFF23F48
loc_FFF23F37:
  ; XREF IN: 0xFFF23E5D(Code_Near_Jump)
  FFF23F37  6603              mov.l   #0, r3
  FFF23F39  FB229E46F1FF      mov.l   #sub_FFF1469E, r2  ; XREF OUT: 0xFFF1469E:sub_FFF1469E
  FFF23F3F  EF34              mov.l   r3, r4
  FFF23F41  754153            mov.l   #53h, r1 ; 'S'
  FFF23F44  0529D0FE          bsr.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
loc_FFF23F48:
  ; XREF IN: 0xFFF23F35(Code_Near_Jump)
  FFF23F48  6616              mov.l   #1, r6
loc_FFF23F4A:
  ; XREF IN: 0xFFF23EB2(Code_Near_Jump), 0xFFF23ED7(Code_Near_Jump), 0xFFF23EDF(Code_Near_Jump), 0xFFF23EE7(Code_Near_Jump), 0xFFF23EFA(Code_Near_Jump), 0xFFF23F14(Code_Near_Jump)
  FFF23F4A  EF61              mov.l   r6, r1
  FFF23F4C  3F6601            rtsd    #4, r6-r6
