; ============================================================================
; Function: sub_FFF1612A
; Address:  0xFFF1612A - 0xFFF161C6 (size=156 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0FDE9 (sub_FFF0FDCF) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1610E (sub_FFF1610E) [Code_Near_Call]
;   -> 0xFFF1ADA0 (sub_FFF1ADA0) [Code_Near_Call]
;   -> 0xFFF14717 (sub_FFF14717) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF1612A:
  ; XREF IN: 0xFFF0FDE9(Code_Near_Call)
  FFF1612A  6E6B              pushm   r6-r11
  FFF1612C  FBB250050000      mov.l   #byte_550, r11  ; XREF OUT: 0x00000550:byte_550
  FFF16132  5DB84D            movu.w  9Ah[r11], r8
  FFF16135  5B19              movu.b  r1, r9
  FFF16137  660A              mov.l   #0, r10
  FFF16139  FB621FA80000      mov.l   #byte_A81F, r6  ; XREF OUT: 0x0000A81F:byte_A81F
loc_FFF1613F:
  ; XREF IN: 0xFFF161B6(Code_Near_Jump)
  FFF1613F  59B39C            movu.b  9Ch[r11], r3
  FFF16142  45B3A0            cmp     0A0h[r11], r3
  FFF16145  2112              bne.b   loc_FFF16157  ; XREF OUT: 0xFFF16157:loc_FFF16157
  FFF16147  59B199            movu.b  99h[r11], r1
  FFF1614A  EF93              mov.l   r9, r3
  FFF1614C  EF82              mov.l   r8, r2
  FFF1614E  39C0FF            bsr.w   sub_FFF1610E  ; XREF OUT: 0xFFF1610E:sub_FFF1610E
  FFF16151  EF87              mov.l   r8, r7
  FFF16153  EF18              mov.l   r1, r8
  FFF16155  2E11              bra.b   loc_FFF16166  ; XREF OUT: 0xFFF16166:loc_FFF16166
loc_FFF16157:
  ; XREF IN: 0xFFF16145(Code_Near_Jump)
  FFF16157  C7B3A0            mov.b   r3, 0A0h[r11]
  FFF1615A  754513            mov.l   #13h, r5
  FFF1615D  6109              cmp     #0, r9
  FFF1615F  13                beq.s   loc_FFF16162  ; XREF OUT: 0xFFF16162:loc_FFF16162
  FFF16160  6605              mov.l   #0, r5
loc_FFF16162:
  ; XREF IN: 0xFFF1615F(Code_Near_Jump)
  FFF16162  EF58              mov.l   r5, r8
  FFF16164  EF57              mov.l   r5, r7
loc_FFF16166:
  ; XREF IN: 0xFFF16155(Code_Near_Jump)
  FFF16166  5F88              movu.w  r8, r8
  FFF16168  7708FFFF00        cmp     #0FFFFh, r8
  FFF1616D  2054              beq.b   loc_FFF161C1  ; XREF OUT: 0xFFF161C1:loc_FFF161C1
  FFF1616F  6109              cmp     #0, r9
  FFF16171  2014              beq.b   loc_FFF16185  ; XREF OUT: 0xFFF16185:loc_FFF16185
  FFF16173  5F77              movu.w  r7, r7
  FFF16175  4778              cmp     r7, r8
  FFF16177  280E              bge.b   loc_FFF16185  ; XREF OUT: 0xFFF16185:loc_FFF16185
  FFF16179  59B39D            movu.b  9Dh[r11], r3
  FFF1617C  59B1A0            movu.b  0A0h[r11], r1
  FFF1617F  6614              mov.l   #1, r4
  FFF16181  6602              mov.l   #0, r2
  FFF16183  2E16              bra.b   loc_FFF16199  ; XREF OUT: 0xFFF16199:loc_FFF16199
loc_FFF16185:
  ; XREF IN: 0xFFF16171(Code_Near_Jump), 0xFFF16177(Code_Near_Jump)
  FFF16185  6109              cmp     #0, r9
  FFF16187  2119              bne.b   loc_FFF161A0  ; XREF OUT: 0xFFF161A0:loc_FFF161A0
  FFF16189  5F75              movu.w  r7, r5
  FFF1618B  4758              cmp     r5, r8
  FFF1618D  2B13              ble.b   loc_FFF161A0  ; XREF OUT: 0xFFF161A0:loc_FFF161A0
  FFF1618F  6604              mov.l   #0, r4
  FFF16191  EF42              mov.l   r4, r2
  FFF16193  59B39D            movu.b  9Dh[r11], r3
  FFF16196  59B1A0            movu.b  0A0h[r11], r1
loc_FFF16199:
  ; XREF IN: 0xFFF16183(Code_Near_Jump)
  FFF16199  05074C00          bsr.a   sub_FFF1ADA0  ; XREF OUT: 0xFFF1ADA0:sub_FFF1ADA0
  FFF1619D  C7B1A0            mov.b   r1, 0A0h[r11]
loc_FFF161A0:
  ; XREF IN: 0xFFF16187(Code_Near_Jump), 0xFFF1618D(Code_Near_Jump)
  FFF161A0  59B3A0            movu.b  0A0h[r11], r3
  FFF161A3  45B39C            cmp     9Ch[r11], r3
  FFF161A6  17                beq.s   loc_FFF161AD  ; XREF OUT: 0xFFF161AD:loc_FFF161AD
  FFF161A7  C7B39C            mov.b   r3, 9Ch[r11]
  FFF161AA  396DE5            bsr.w   sub_FFF14717  ; XREF OUT: 0xFFF14717:sub_FFF14717
loc_FFF161AD:
  ; XREF IN: 0xFFF161A6(Code_Near_Jump)
  FFF161AD  EF85              mov.l   r8, r5
  FFF161AF  6335              mul     #3, r5
  FFF161B1  FEC564            movu.b  [r5, r6], r4
  FFF161B4  6104              cmp     #0, r4
  FFF161B6  2089              beq.b   loc_FFF1613F  ; XREF OUT: 0xFFF1613F:loc_FFF1613F
  FFF161B8  D7B84D            mov.w   r8, 9Ah[r11]
  FFF161BB  054D7C03          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF161BF  661A              mov.l   #1, r10
loc_FFF161C1:
  ; XREF IN: 0xFFF1616D(Code_Near_Jump)
  FFF161C1  EFA1              mov.l   r10, r1
  FFF161C3  3F6B06            rtsd    #18h, r6-r11
