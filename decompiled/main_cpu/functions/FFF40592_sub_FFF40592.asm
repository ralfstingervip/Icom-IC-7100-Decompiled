; ============================================================================
; Function: sub_FFF40592
; Address:  0xFFF40592 - 0xFFF405E0 (size=78 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4057F (sub_FFF40572) [Code_Near_Call]
; ============================================================================

sub_FFF40592:
  ; XREF IN: 0xFFF4057F(Code_Near_Call)
  FFF40592  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF40597  5B15              movu.b  r1, r5
  FFF40599  F5407D            btst    #0, 7Dh[r4].b
  FFF4059C  2012              beq.b   loc_FFF405AE  ; XREF OUT: 0xFFF405AE:loc_FFF405AE
  FFF4059E  EF54              mov.l   r5, r4
  FFF405A0  FB3214370000      mov.l   #byte_3714, r3  ; XREF OUT: 0x00003714:byte_3714
  FFF405A6  6364              mul     #6, r4
  FFF405A8  6615              mov.l   #1, r5
  FFF405AA  FE0435            mov.b   r5, [r4, r3]
  FFF405AD  02                rts
loc_FFF405AE:
  ; XREF IN: 0xFFF4059C(Code_Near_Jump)
  FFF405AE  5F23              movu.w  r2, r3
  FFF405B0  FB2214370000      mov.l   #byte_3714, r2  ; XREF OUT: 0x00003714:byte_3714
  FFF405B6  6365              mul     #6, r5
  FFF405B8  4B52              add     r5, r2
  FFF405BA  5825              movu.b  [r2], r5
  FFF405BC  6105              cmp     #0, r5
  FFF405BE  2121              bne.b   loc_FFF405DF  ; XREF OUT: 0xFFF405DF:loc_FFF405DF
  FFF405C0  B82C              movu.w  2[r2], r4
  FFF405C2  B8A5              movu.w  4[r2], r5
  FFF405C4  4754              cmp     r5, r4
  FFF405C6  2806              bge.b   loc_FFF405CC  ; XREF OUT: 0xFFF405CC:loc_FFF405CC
  FFF405C8  4735              cmp     r3, r5
  FFF405CA  2912              blt.b   loc_FFF405DC  ; XREF OUT: 0xFFF405DC:loc_FFF405DC
loc_FFF405CC:
  ; XREF IN: 0xFFF405C6(Code_Near_Jump)
  FFF405CC  4735              cmp     r3, r5
  FFF405CE  2806              bge.b   loc_FFF405D4  ; XREF OUT: 0xFFF405D4:loc_FFF405D4
  FFF405D0  4743              cmp     r4, r3
  FFF405D2  290A              blt.b   loc_FFF405DC  ; XREF OUT: 0xFFF405DC:loc_FFF405DC
loc_FFF405D4:
  ; XREF IN: 0xFFF405CE(Code_Near_Jump)
  FFF405D4  4743              cmp     r4, r3
  FFF405D6  2809              bge.b   loc_FFF405DF  ; XREF OUT: 0xFFF405DF:loc_FFF405DF
  FFF405D8  4754              cmp     r5, r4
  FFF405DA  2805              bge.b   loc_FFF405DF  ; XREF OUT: 0xFFF405DF:loc_FFF405DF
loc_FFF405DC:
  ; XREF IN: 0xFFF405CA(Code_Near_Jump), 0xFFF405D2(Code_Near_Jump)
  FFF405DC  F82401            mov.b   #1, [r2]
loc_FFF405DF:
  ; XREF IN: 0xFFF405BE(Code_Near_Jump), 0xFFF405D6(Code_Near_Jump), 0xFFF405DA(Code_Near_Jump)
  FFF405DF  02                rts
