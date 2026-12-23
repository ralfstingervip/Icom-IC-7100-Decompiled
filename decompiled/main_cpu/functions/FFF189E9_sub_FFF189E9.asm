; ============================================================================
; Function: sub_FFF189E9
; Address:  0xFFF189E9 - 0xFFF18A74 (size=139 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF18346 (sub_FFF1832D) [Code_Near_Call]
; ============================================================================

sub_FFF189E9:
  ; XREF IN: 0xFFF18346(Code_Near_Call)
  FFF189E9  6080              sub     #8, sp
  FFF189EB  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF189F1  595224            movu.b  24h[r5], r2
  FFF189F4  FB428C070000      mov.l   #byte_78C, r4  ; XREF OUT: 0x0000078C:byte_78C
  FFF189FA  6102              cmp     #0, r2
  FFF189FC  2121              bne.b   loc_FFF18A1D  ; XREF OUT: 0xFFF18A1D:loc_FFF18A1D
  FFF189FE  FB5245AA0000      mov.l   #byte_AA45, r5  ; XREF OUT: 0x0000AA45:byte_AA45
  FFF18A04  6603              mov.l   #0, r3
  FFF18A06  F457              btst    #7, [r5].b
  FFF18A08  1E                bne.s   loc_FFF18A0E  ; XREF OUT: 0xFFF18A0E:loc_FFF18A0E
  FFF18A09  F456              btst    #6, [r5].b
  FFF18A0B  13                beq.s   loc_FFF18A0E  ; XREF OUT: 0xFFF18A0E:loc_FFF18A0E
  FFF18A0C  6613              mov.l   #1, r3
loc_FFF18A0E:
  ; XREF IN: 0xFFF18A08(Code_Near_Jump), 0xFFF18A0B(Code_Near_Jump)
  FFF18A0E  6103              cmp     #0, r3
  FFF18A10  FCDB50            sceq.l  r5
  FFF18A13  7C05              btst    #0, r5
  FFF18A15  FCF54201          bmgeu   #5, 1[r4].b
  FFF18A19  F14B01            bclr    #3, 1[r4].b
  FFF18A1C  0F                bra.s   loc_FFF18A23  ; XREF OUT: 0xFFF18A23:loc_FFF18A23
loc_FFF18A1D:
  ; XREF IN: 0xFFF189FC(Code_Near_Jump)
  FFF18A1D  F14501            bset    #5, 1[r4].b
  FFF18A20  F14301            bset    #3, 1[r4].b
loc_FFF18A23:
  ; XREF IN: 0xFFF18A1C(Code_Near_Jump)
  FFF18A23  FB1246AA0000      mov.l   #byte_AA46, r1  ; XREF OUT: 0x0000AA46:byte_AA46
  FFF18A29  5815              movu.b  [r1], r5
  FFF18A2B  FB32F2B10000      mov.l   #byte_B1F2, r3  ; XREF OUT: 0x0000B1F2:byte_B1F2
  FFF18A31  C030              mov.b   [r3], 8+var_8[sp]
  FFF18A33  6604              mov.l   #0, r4
  FFF18A35  6105              cmp     #0, r5
  FFF18A37  200D              beq.b   loc_FFF18A44  ; XREF OUT: 0xFFF18A44:loc_FFF18A44
  FFF18A39  FB5245AA0000      mov.l   #byte_AA45, r5  ; XREF OUT: 0x0000AA45:byte_AA45
  FFF18A3F  F456              btst    #6, [r5].b
  FFF18A41  13                beq.s   loc_FFF18A44  ; XREF OUT: 0xFFF18A44:loc_FFF18A44
  FFF18A42  6614              mov.l   #1, r4
loc_FFF18A44:
  ; XREF IN: 0xFFF18A37(Code_Near_Jump), 0xFFF18A41(Code_Near_Jump)
  FFF18A44  6104              cmp     #0, r4
  FFF18A46  FCDB50            sceq.l  r5
  FFF18A49  E40001            mov.l   8+var_8[sp], 8+var_4[sp]
  FFF18A4C  6102              cmp     #0, r2
  FFF18A4E  210C              bne.b   loc_FFF18A5A  ; XREF OUT: 0xFFF18A5A:loc_FFF18A5A
  FFF18A50  7C05              btst    #0, r5
  FFF18A52  FCF10204          bmgeu   #4, 8+var_4[sp].b
  FFF18A56  F10B04            bclr    #3, 8+var_4[sp].b
  FFF18A59  0F                bra.s   loc_FFF18A60  ; XREF OUT: 0xFFF18A60:loc_FFF18A60
loc_FFF18A5A:
  ; XREF IN: 0xFFF18A4E(Code_Near_Jump)
  FFF18A5A  F10404            bset    #4, 8+var_4[sp].b
  FFF18A5D  F10304            bset    #3, 8+var_4[sp].b
loc_FFF18A60:
  ; XREF IN: 0xFFF18A59(Code_Near_Jump)
  FFF18A60  5804              movu.b  8+var_8[sp], r4
  FFF18A62  450404            cmp     8+var_4[sp], r4
  FFF18A65  200D              beq.b   loc_FFF18A72  ; XREF OUT: 0xFFF18A72:loc_FFF18A72
  FFF18A67  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF18A6D  F054              bset    #4, [r5].b
  FFF18A6F  C10304            mov.b   8+var_4[sp], [r3]
loc_FFF18A72:
  ; XREF IN: 0xFFF18A65(Code_Near_Jump)
  FFF18A72  6702              rtsd    #2
