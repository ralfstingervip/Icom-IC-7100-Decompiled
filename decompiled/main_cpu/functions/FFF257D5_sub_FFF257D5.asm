; ============================================================================
; Function: sub_FFF257D5
; Address:  0xFFF257D5 - 0xFFF257F9 (size=36 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF25847 (sub_FFF257F9) [Code_Near_Call]
;   <- 0xFFF25856 (sub_FFF257F9) [Code_Near_Call]
; ============================================================================

sub_FFF257D5:
  ; XREF IN: 0xFFF25847(Code_Near_Call), 0xFFF25856(Code_Near_Call)
  FFF257D5  5B22              movu.b  r2, r2
  FFF257D7  EF14              mov.l   r1, r4
  FFF257D9  6601              mov.l   #0, r1
  FFF257DB  6102              cmp     #0, r2
  FFF257DD  2019              beq.b   loc_FFF257F6  ; XREF OUT: 0xFFF257F6:loc_FFF257F6
  FFF257DF  CF44              mov.b   r4, r4
  FFF257E1  4B24              add     r2, r4
  FFF257E3  EF3F              mov.l   r3, r15
  FFF257E5  5B45              movu.b  r4, r5
  FFF257E7  5B33              movu.b  r3, r3
  FFF257E9  4F35              mul     r3, r5
  FFF257EB  FD8124            shlr    #1, r2, r4
  FFF257EE  4B45              add     r4, r5
  FFF257F0  FC2725            divu    r2, r5
  FFF257F3  FF01F5            sub     r15, r5, r1
loc_FFF257F6:
  ; XREF IN: 0xFFF257DD(Code_Near_Jump)
  FFF257F6  CF11              mov.b   r1, r1
  FFF257F8  02                rts
