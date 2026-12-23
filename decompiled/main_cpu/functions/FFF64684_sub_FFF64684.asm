; ============================================================================
; Function: sub_FFF64684
; Address:  0xFFF64684 - 0xFFF64697 (size=19 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF61CEA (sub_FFF61CBE) [Code_Near_Call]
;   <- 0xFFF63780 (sub_FFF636E1) [Code_Near_Call]
;   <- 0xFFF63C77 (sub_FFF63BCD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6276A (sub_FFF6276A) [Code_Near_Call]
; ============================================================================

sub_FFF64684:
  ; XREF IN: 0xFFF61CEA(Code_Near_Call), 0xFFF63780(Code_Near_Call), 0xFFF63C77(Code_Near_Call)
  FFF64684  EF25              mov.l   r2, r5
  FFF64686  EF34              mov.l   r3, r4
  FFF64688  6612              mov.l   #1, r2
  FFF6468A  EF13              mov.l   r1, r3
  FFF6468C  EF51              mov.l   r5, r1
  FFF6468E  39DCE0            bsr.w   sub_FFF6276A  ; XREF OUT: 0xFFF6276A:sub_FFF6276A
  FFF64691  6101              cmp     #0, r1
  FFF64693  FCDB11            scne.l  r1
  FFF64696  02                rts
