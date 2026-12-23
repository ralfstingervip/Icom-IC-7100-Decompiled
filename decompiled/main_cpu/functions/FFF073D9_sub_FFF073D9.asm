; ============================================================================
; Function: sub_FFF073D9
; Address:  0xFFF073D9 - 0xFFF073EA (size=17 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0895A (sub_FFF0894A) [Code_Near_Call]
;   <- 0xFFF0A795 (sub_FFF0A78D) [Code_Near_Call]
;   <- 0xFFF0B15B (sub_FFF0B146) [Code_Near_Call]
; ============================================================================

sub_FFF073D9:
  ; XREF IN: 0xFFF0895A(Code_Near_Call), 0xFFF0A795(Code_Near_Call), 0xFFF0B15B(Code_Near_Call)
  FFF073D9  5815              movu.b  [r1], r5
  FFF073DB  6604              mov.l   #0, r4
  FFF073DD  6115              cmp     #1, r5
  FFF073DF  2908              blt.b   loc_FFF073E7  ; XREF OUT: 0xFFF073E7:loc_FFF073E7
  FFF073E1  6155              cmp     #5, r5
  FFF073E3  2A04              bgt.b   loc_FFF073E7  ; XREF OUT: 0xFFF073E7:loc_FFF073E7
  FFF073E5  EF54              mov.l   r5, r4
loc_FFF073E7:
  ; XREF IN: 0xFFF073DF(Code_Near_Jump), 0xFFF073E3(Code_Near_Jump)
  FFF073E7  5B41              movu.b  r4, r1
  FFF073E9  02                rts
