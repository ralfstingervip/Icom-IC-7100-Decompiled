; ============================================================================
; Function: sub_FFF167D7
; Address:  0xFFF167D7 - 0xFFF167FC (size=37 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF166E1 (sub_FFF166C2) [Code_Near_Call]
;   <- 0xFFF241F5 (sub_FFF241F5) [Code_Near_Call]
; ============================================================================

sub_FFF167D7:
  ; XREF IN: 0xFFF166E1(Code_Near_Call), 0xFFF241F5(Code_Near_Call)
  FFF167D7  FB2250050000      mov.l   #byte_550, r2  ; XREF OUT: 0x00000550:byte_550
  FFF167DD  5923AE            movu.b  0AEh[r2], r3
  FFF167E0  FB42FA050000      mov.l   #byte_5FA, r4  ; XREF OUT: 0x000005FA:byte_5FA
  FFF167E6  FEC345            movu.b  [r3, r4], r5
  FFF167E9  6611              mov.l   #1, r1
  FFF167EB  755520            cmp     #20h, r5 ; ' '
  FFF167EE  200D              beq.b   loc_FFF167FB  ; XREF OUT: 0xFFF167FB:loc_FFF167FB
  FFF167F0  6133              cmp     #3, r3
  FFF167F2  2809              bge.b   loc_FFF167FB  ; XREF OUT: 0xFFF167FB:loc_FFF167FB
  FFF167F4  6213              add     #1, r3
  FFF167F6  C723AE            mov.b   r3, 0AEh[r2]
  FFF167F9  6601              mov.l   #0, r1
loc_FFF167FB:
  ; XREF IN: 0xFFF167EE(Code_Near_Jump), 0xFFF167F2(Code_Near_Jump)
  FFF167FB  02                rts
