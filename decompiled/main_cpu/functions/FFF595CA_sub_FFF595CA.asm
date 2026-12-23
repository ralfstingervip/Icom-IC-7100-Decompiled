; ============================================================================
; Function: sub_FFF595CA
; Address:  0xFFF595CA - 0xFFF596B1 (size=231 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF596D8 (sub_FFF596B1) [Code_Near_Call]
;   <- 0xFFF59A50 (sub_FFF599DD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF50768 (sub_FFF50768) [Code_Near_Call]
; ============================================================================

sub_FFF595CA:
  ; XREF IN: 0xFFF596D8(Code_Near_Call), 0xFFF59A50(Code_Near_Call)
  FFF595CA  6E6C              pushm   r6-r12
  FFF595CC  7100E8            add     #-18h, sp, sp
  FFF595CF  713801            add     #1, r3, r8
  FFF595D2  5B33              movu.b  r3, r3
  FFF595D4  FBF2A1CE0000      mov.l   #byte_CEA1, r15  ; XREF OUT: 0x0000CEA1:byte_CEA1
  FFF595DA  FDC13B            shll    #1, r3, r11
  FFF595DD  4BFB              add     r15, r11
  FFF595DF  5F17              movu.w  r1, r7
  FFF595E1  EF2C              mov.l   r2, r12
  FFF595E3  EF4A              mov.l   r4, r10
  FFF595E5  E70F05            mov.l   r15, 18h+var_4[sp]
  FFF595E8  06C4B7            cmp     [r11].uw, r7
  FFF595EB  2807              bge.b   loc_FFF595F2  ; XREF OUT: 0xFFF595F2:loc_FFF595F2
  FFF595ED  FB7EFFFF00        mov.l   #byte_FFFF, r7  ; XREF OUT: 0x0000FFFF:byte_FFFF
loc_FFF595F2:
  ; XREF IN: 0xFFF595EB(Code_Near_Jump)
  FFF595F2  FBE26C430000      mov.l   #byte_436C, r14  ; XREF OUT: 0x0000436C:byte_436C
  FFF595F8  5CE2              movu.w  [r14], r2
  FFF595FA  2E0F              bra.b   loc_FFF59609  ; XREF OUT: 0xFFF59609:loc_FFF59609
loc_FFF595FC:
  ; XREF IN: 0xFFF5960E(Code_Near_Jump)
  FFF595FC  FED8F5            movu.w  [r8, r15], r5
  FFF595FF  4725              cmp     r2, r5
  FFF59601  2806              bge.b   loc_FFF59607  ; XREF OUT: 0xFFF59607:loc_FFF59607
  FFF59603  FC1757            min     r5, r7
  FFF59606  0A                bra.s   loc_FFF59610  ; XREF OUT: 0xFFF59610:loc_FFF59610
loc_FFF59607:
  ; XREF IN: 0xFFF59601(Code_Near_Jump)
  FFF59607  6218              add     #1, r8
loc_FFF59609:
  ; XREF IN: 0xFFF595FA(Code_Near_Jump)
  FFF59609  5B88              movu.b  r8, r8
  FFF5960B  755818            cmp     #18h, r8
  FFF5960E  2BEE              ble.b   loc_FFF595FC  ; XREF OUT: 0xFFF595FC:loc_FFF595FC
loc_FFF59610:
  ; XREF IN: 0xFFF59606(Code_Near_Jump)
  FFF59610  5F77              movu.w  r7, r7
  FFF59612  4727              cmp     r2, r7
  FFF59614  2840              bge.b   loc_FFF59654  ; XREF OUT: 0xFFF59654:loc_FFF59654
  FFF59616  FF0672            sub     r7, r2, r6
  FFF59619  5F66              movu.w  r6, r6
  FFF5961B  FB9299C70000      mov.l   #byte_C799, r9  ; XREF OUT: 0x0000C799:byte_C799
  FFF59621  FDC175            shll    #1, r7, r5
  FFF59624  4B59              add     r5, r9
  FFF59626  6106              cmp     #0, r6
  FFF59628  2028              beq.b   loc_FFF59650  ; XREF OUT: 0xFFF59650:loc_FFF59650
  FFF5962A  719502            add     #2, r9, r5
  FFF5962D  FDC163            shll    #1, r6, r3
  FFF59630  4795              cmp     r9, r5
  FFF59632  2A0A              bgt.b   loc_FFF5963C  ; XREF OUT: 0xFFF5963C:loc_FFF5963C
  FFF59634  EF51              mov.l   r5, r1
  FFF59636  EF92              mov.l   r9, r2
  FFF59638  7F8F              smovf
  FFF5963A  2E0E              bra.b   loc_FFF59648  ; XREF OUT: 0xFFF59648:loc_FFF59648
loc_FFF5963C:
  ; XREF IN: 0xFFF59632(Code_Near_Jump)
  FFF5963C  FF2153            add     r5, r3, r1
  FFF5963F  FF2293            add     r9, r3, r2
  FFF59642  6011              sub     #1, r1
  FFF59644  6012              sub     #1, r2
  FFF59646  7F8B              smovb
loc_FFF59648:
  ; XREF IN: 0xFFF5963A(Code_Near_Jump)
  FFF59648  FBE26C430000      mov.l   #byte_436C, r14  ; XREF OUT: 0x0000436C:byte_436C
  FFF5964E  5CE2              movu.w  [r14], r2
loc_FFF59650:
  ; XREF IN: 0xFFF59628(Code_Near_Jump)
  FFF59650  6216              add     #1, r6
  FFF59652  2E11              bra.b   loc_FFF59663  ; XREF OUT: 0xFFF59663:loc_FFF59663
loc_FFF59654:
  ; XREF IN: 0xFFF59614(Code_Near_Jump)
  FFF59654  FB9299C70000      mov.l   #byte_C799, r9  ; XREF OUT: 0x0000C799:byte_C799
  FFF5965A  FDC124            shll    #1, r2, r4
  FFF5965D  4B49              add     r4, r9
  FFF5965F  6616              mov.l   #1, r6
  FFF59661  EF27              mov.l   r2, r7
loc_FFF59663:
  ; XREF IN: 0xFFF59652(Code_Near_Jump)
  FFF59663  D39C              mov.w   r12, [r9]
  FFF59665  2E17              bra.b   loc_FFF5967C  ; XREF OUT: 0xFFF5967C:loc_FFF5967C
loc_FFF59667:
  ; XREF IN: 0xFFF5967F(Code_Near_Jump)
  FFF59667  A90C              mov.l   18h+var_4[sp], r4
  FFF59669  FDC185            shll    #1, r8, r5
  FFF5966C  4B54              add     r5, r4
  FFF5966E  5C45              movu.w  [r4], r5
  FFF59670  4725              cmp     r2, r5
  FFF59672  2806              bge.b   loc_FFF59678  ; XREF OUT: 0xFFF59678:loc_FFF59678
  FFF59674  6215              add     #1, r5
  FFF59676  D345              mov.w   r5, [r4]
loc_FFF59678:
  ; XREF IN: 0xFFF59672(Code_Near_Jump)
  FFF59678  6218              add     #1, r8
  FFF5967A  5B88              movu.b  r8, r8
loc_FFF5967C:
  ; XREF IN: 0xFFF59665(Code_Near_Jump)
  FFF5967C  755818            cmp     #18h, r8
  FFF5967F  2BE8              ble.b   loc_FFF59667  ; XREF OUT: 0xFFF59667:loc_FFF59667
  FFF59681  06C4B2            cmp     [r11].uw, r2
  FFF59684  2A04              bgt.b   loc_FFF59688  ; XREF OUT: 0xFFF59688:loc_FFF59688
  FFF59686  D3B7              mov.w   r7, [r11]
loc_FFF59688:
  ; XREF IN: 0xFFF59684(Code_Near_Jump)
  FFF59688  6212              add     #1, r2
  FFF5968A  FBE26C430000      mov.l   #byte_436C, r14  ; XREF OUT: 0x0000436C:byte_436C
  FFF59690  6C16              shll    #1, r6
  FFF59692  D3E2              mov.w   r2, [r14]
  FFF59694  C30A              mov.b   r10, 18h+var_18[sp]
  FFF59696  3C0100            mov.b   #0, 18h+var_17[sp]
  FFF59699  3C0201            mov.b   #1, 18h+var_16[sp]
  FFF5969C  3C0404            mov.b   #4, 18h+var_14[sp]
  FFF5969F  9107              mov.w   r7, 18h+var_10[sp]
  FFF596A1  E70903            mov.l   r9, 18h+var_C[sp]
  FFF596A4  9206              mov.w   r6, 18h+var_8[sp]
  FFF596A6  EF01              mov.l   sp, r1
  FFF596A8  05C070FF          bsr.a   sub_FFF50768  ; XREF OUT: 0xFFF50768:sub_FFF50768
  FFF596AC  5F71              movu.w  r7, r1
  FFF596AE  3F6C0D            rtsd    #34h, r6-r12
