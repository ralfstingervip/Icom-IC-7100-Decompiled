; ============================================================================
; Function: sub_FFF660C9
; Address:  0xFFF660C9 - 0xFFF660DD (size=20 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF681E3 (sub_FFF680B6) [Code_Near_Call]
;   <- 0xFFF6BCCA (sub_FFF6BCCA) [Code_Near_Jump]
;   <- 0xFFF6BEF8 (sub_FFF6BEEC) [Code_Near_Jump]
; ============================================================================

sub_FFF660C9:
  ; XREF IN: 0xFFF681E3(Code_Near_Call), 0xFFF6BCCA(Code_Near_Jump), 0xFFF6BEF8(Code_Near_Jump)
  FFF660C9  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF660CF  F056              bset    #6, [r5].b
  FFF660D1  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF660D7  F054              bset    #4, [r5].b
  FFF660D9  3C4102            mov.b   #2, 1[r4]
  FFF660DC  02                rts
