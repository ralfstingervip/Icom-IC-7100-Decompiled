; ============================================================================
; Function: sub_FFF15742
; Address:  0xFFF15742 - 0xFFF1578B (size=73 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23C2F (sub_FFF23C03) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF158E9 (sub_FFF158E9) [Code_Near_Call]
; ============================================================================

sub_FFF15742:
  ; XREF IN: 0xFFF23C2F(Code_Near_Call)
  FFF15742  6E68              pushm   r6-r8
  FFF15744  FB32E0050000      mov.l   #byte_5E0, r3  ; XREF OUT: 0x000005E0:byte_5E0
  FFF1574A  B13C              movu.b  5[r3], r4
  FFF1574C  FB5250050000      mov.l   #byte_550, r5  ; XREF OUT: 0x00000550:byte_550
  FFF15752  595894            movu.b  94h[r5], r8
  FFF15755  6606              mov.l   #0, r6
  FFF15757  ED5724            mov.l   90h[r5], r7
  FFF1575A  6184              cmp     #8, r4
  FFF1575C  2207              bgeu.b  loc_FFF15763  ; XREF OUT: 0xFFF15763:loc_FFF15763
  FFF1575E  3C3408            mov.b   #8, 4[r3]
  FFF15761  2E11              bra.b   loc_FFF15772  ; XREF OUT: 0xFFF15772:loc_FFF15772
loc_FFF15763:
  ; XREF IN: 0xFFF1575C(Code_Near_Jump)
  FFF15763  EC35              mov.l   [r3], r5
  FFF15765  6084              sub     #8, r4
  FFF15767  6285              add     #8, r5
  FFF15769  E335              mov.l   r5, [r3]
  FFF1576B  813C              mov.b   r4, 5[r3]
  FFF1576D  3C3404            mov.b   #4, 4[r3]
  FFF15770  6686              mov.l   #8, r6
loc_FFF15772:
  ; XREF IN: 0xFFF15761(Code_Near_Jump)
  FFF15772  5B11              movu.b  r1, r1
  FFF15774  397501            bsr.w   sub_FFF158E9  ; XREF OUT: 0xFFF158E9:sub_FFF158E9
  FFF15777  FB32E0050000      mov.l   #byte_5E0, r3  ; XREF OUT: 0x000005E0:byte_5E0
  FFF1577D  B13D              movu.b  5[r3], r5
  FFF1577F  C73804            mov.b   r8, 4[r3]
  FFF15782  4B65              add     r6, r5
  FFF15784  813D              mov.b   r5, 5[r3]
  FFF15786  E337              mov.l   r7, [r3]
  FFF15788  3F6803            rtsd    #0Ch, r6-r8
