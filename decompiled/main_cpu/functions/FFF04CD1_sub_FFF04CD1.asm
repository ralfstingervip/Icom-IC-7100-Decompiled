; ============================================================================
; Function: sub_FFF04CD1
; Address:  0xFFF04CD1 - 0xFFF04D5B (size=138 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF05091 (sub_FFF05085) [Code_Near_Call]
;   <- 0xFFF053D8 (sub_FFF053C3) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF425CF (sub_FFF425CF) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF04E30 (sub_FFF04E30) [Code_Near_Call]
;   -> 0xFFF04C76 (sub_FFF04C76) [Code_Near_Call]
; ============================================================================

sub_FFF04CD1:
  ; XREF IN: 0xFFF05091(Code_Near_Call), 0xFFF053D8(Code_Near_Call)
  FFF04CD1  7EA6              push.l  r6
  FFF04CD3  6080              sub     #8, sp
  FFF04CD5  05FAD803          bsr.a   sub_FFF425CF  ; XREF OUT: 0xFFF425CF:sub_FFF425CF
  FFF04CD9  6101              cmp     #0, r1
  FFF04CDB  217D              bne.b   loc_FFF04D58  ; XREF OUT: 0xFFF04D58:loc_FFF04D58
  FFF04CDD  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF04CE3  F55732            btst    #7, 32h[r5].b
  FFF04CE6  2172              bne.b   loc_FFF04D58  ; XREF OUT: 0xFFF04D58:loc_FFF04D58
  FFF04CE8  05EE2003          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF04CEC  6101              cmp     #0, r1
  FFF04CEE  216A              bne.b   loc_FFF04D58  ; XREF OUT: 0xFFF04D58:loc_FFF04D58
  FFF04CF0  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF04CF6  F451              btst    #1, [r5].b
  FFF04CF8  FCDB52            scgeu.l r5
  FFF04CFB  210D              bne.b   loc_FFF04D08  ; XREF OUT: 0xFFF04D08:loc_FFF04D08
  FFF04CFD  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF04D03  F54301            btst    #3, 1[r4].b
  FFF04D06  2152              bne.b   loc_FFF04D58  ; XREF OUT: 0xFFF04D58:loc_FFF04D58
loc_FFF04D08:
  ; XREF IN: 0xFFF04CFB(Code_Near_Jump)
  FFF04D08  392801            bsr.w   sub_FFF04E30  ; XREF OUT: 0xFFF04E30:sub_FFF04E30
  FFF04D0B  FB5201D60000      mov.l   #byte_D601, r5  ; XREF OUT: 0x0000D601:byte_D601
  FFF04D11  EF56              mov.l   r5, r6
  FFF04D13  FB3213890000      mov.l   #byte_8913, r3  ; XREF OUT: 0x00008913:byte_8913
  FFF04D19  6101              cmp     #0, r1
  FFF04D1B  17                beq.s   loc_FFF04D22  ; XREF OUT: 0xFFF04D22:loc_FFF04D22
  FFF04D1C  F430              btst    #0, [r3].b
  FFF04D1E  FCF852            bmgeu   #6, [r5].b
  FFF04D21  0E                bra.s   loc_FFF04D27  ; XREF OUT: 0xFFF04D27:loc_FFF04D27
loc_FFF04D22:
  ; XREF IN: 0xFFF04D1B(Code_Near_Jump)
  FFF04D22  F430              btst    #0, [r3].b
  FFF04D24  FCFC52            bmgeu   #7, [r5].b
loc_FFF04D27:
  ; XREF IN: 0xFFF04D21(Code_Near_Jump)
  FFF04D27  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF04D2D  B5CD              movu.b  17h[r4], r5
  FFF04D2F  FB12BFC10000      mov.l   #byte_C1BF, r1  ; XREF OUT: 0x0000C1BF:byte_C1BF
  FFF04D35  6115              cmp     #1, r5
  FFF04D37  210D              bne.b   loc_FFF04D44  ; XREF OUT: 0xFFF04D44:loc_FFF04D44
  FFF04D39  FB52E8D50000      mov.l   #byte_D5E8, r5  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF04D3F  5851              movu.b  [r5], r1
  FFF04D41  3935FF            bsr.w   sub_FFF04C76  ; XREF OUT: 0xFFF04C76:sub_FFF04C76
loc_FFF04D44:
  ; XREF IN: 0xFFF04D37(Code_Near_Jump)
  FFF04D44  C060              mov.b   [r6], 8+var_8[sp]
  FFF04D46  C41004            mov.b   [r1], 8+var_4[sp]
  FFF04D49  F407              btst    #7, [sp].b
  FFF04D4B  FCFD0204          bmgeu   #7, 8+var_4[sp].b
  FFF04D4F  F406              btst    #6, [sp].b
  FFF04D51  FCF90204          bmgeu   #6, 8+var_4[sp].b
  FFF04D55  C10104            mov.b   8+var_4[sp], [r1]
loc_FFF04D58:
  ; XREF IN: 0xFFF04CDB(Code_Near_Jump), 0xFFF04CE6(Code_Near_Jump), 0xFFF04CEE(Code_Near_Jump), 0xFFF04D06(Code_Near_Jump)
  FFF04D58  3F6603            rtsd    #0Ch, r6-r6
