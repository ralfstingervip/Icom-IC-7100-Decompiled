; ============================================================================
; Function: sub_FFF58CD1
; Address:  0xFFF58CD1 - 0xFFF58D4D (size=124 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF50F51 (sub_FFF50F43) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF58F90 (sub_FFF58F90) [Code_Near_Call]
;   -> 0xFFF58D4D (sub_FFF58D4D) [Code_Near_Call]
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
;   -> 0xFFF57811 (sub_FFF57811) [Code_Near_Call]
; ============================================================================

sub_FFF58CD1:
  ; XREF IN: 0xFFF50F51(Code_Near_Call)
  FFF58CD1  6E6C              pushm   r6-r12
  FFF58CD3  60C0              sub     #0Ch, sp
  FFF58CD5  5B1C              movu.b  r1, r12
  FFF58CD7  5B21              movu.b  r2, r1
  FFF58CD9  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF58CDF  FDC115            shll    #1, r1, r5
  FFF58CE2  A00C              mov.l   r4, 0Ch+var_8[sp]
  FFF58CE4  4B54              add     r5, r4
  FFF58CE6  5E498503          movu.w  70Ah[r4], r9
  FFF58CEA  FB326C430000      mov.l   #byte_436C, r3  ; XREF OUT: 0x0000436C:byte_436C
  FFF58CF0  661A              mov.l   #1, r10
  FFF58CF2  06C439            cmp     [r3].uw, r9
  FFF58CF5  2853              bge.b   loc_FFF58D48  ; XREF OUT: 0xFFF58D48:loc_FFF58D48
  FFF58CF7  399902            bsr.w   sub_FFF58F90  ; XREF OUT: 0xFFF58F90:sub_FFF58F90
  FFF58CFA  4B91              add     r9, r1
  FFF58CFC  5F1B              movu.w  r1, r11
  FFF58CFE  E70B02            mov.l   r11, 0Ch+var_4[sp]
  FFF58D01  E30B              mov.l   r11, 0Ch+var_C[sp]
  FFF58D03  ED0B01            mov.l   0Ch+var_8[sp], r11
  FFF58D06  EF97              mov.l   r9, r7
  FFF58D08  FB62D3CE0000      mov.l   #byte_CED3, r6  ; XREF OUT: 0x0000CED3:byte_CED3
  FFF58D0E  2E24              bra.b   loc_FFF58D32  ; XREF OUT: 0xFFF58D32:loc_FFF58D32
loc_FFF58D10:
  ; XREF IN: 0xFFF58D38(Code_Near_Jump)
  FFF58D10  FDC174            shll    #1, r7, r4
  FFF58D13  4BB4              add     r11, r4
  FFF58D15  EF71              mov.l   r7, r1
  FFF58D17  5D4801            movu.w  2[r4], r8
  FFF58D1A  393300            bsr.w   sub_FFF58D4D  ; XREF OUT: 0xFFF58D4D:sub_FFF58D4D
  FFF58D1D  6101              cmp     #0, r1
  FFF58D1F  1D                bne.s   loc_FFF58D24  ; XREF OUT: 0xFFF58D24:loc_FFF58D24
  FFF58D20  610C              cmp     #0, r12
  FFF58D22  210E              bne.b   loc_FFF58D30  ; XREF OUT: 0xFFF58D30:loc_FFF58D30
loc_FFF58D24:
  ; XREF IN: 0xFFF58D1F(Code_Near_Jump)
  FFF58D24  EF82              mov.l   r8, r2
  FFF58D26  EFC3              mov.l   r12, r3
  FFF58D28  EF61              mov.l   r6, r1
  FFF58D2A  05761DFC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF58D2E  660A              mov.l   #0, r10
loc_FFF58D30:
  ; XREF IN: 0xFFF58D22(Code_Near_Jump)
  FFF58D30  6217              add     #1, r7
loc_FFF58D32:
  ; XREF IN: 0xFFF58D0E(Code_Near_Jump)
  FFF58D32  5F77              movu.w  r7, r7
  FFF58D34  06850702          cmp     0Ch+var_4[sp].l, r7
  FFF58D38  29D8              blt.b   loc_FFF58D10  ; XREF OUT: 0xFFF58D10:loc_FFF58D10
  FFF58D3A  EC0B              mov.l   0Ch+var_C[sp], r11
  FFF58D3C  EFC3              mov.l   r12, r3
  FFF58D3E  601B              sub     #1, r11
  FFF58D40  EF91              mov.l   r9, r1
  FFF58D42  5FB2              movu.w  r11, r2
  FFF58D44  05CDEAFF          bsr.a   sub_FFF57811  ; XREF OUT: 0xFFF57811:sub_FFF57811
loc_FFF58D48:
  ; XREF IN: 0xFFF58CF5(Code_Near_Jump)
  FFF58D48  EFA1              mov.l   r10, r1
  FFF58D4A  3F6C0A            rtsd    #28h, r6-r12
