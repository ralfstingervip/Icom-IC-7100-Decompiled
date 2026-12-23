; ============================================================================
; Function: sub_FFF1948C
; Address:  0xFFF1948C - 0xFFF194A2 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD7F (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF1948C:
  ; XREF IN: 0xFFF1BD7F(Code_Near_Call)
  FFF1948C  FB1233AA0000      mov.l   #byte_AA33, r1  ; XREF OUT: 0x0000AA33:byte_AA33
  FFF19492  6653              mov.l   #5, r3
  FFF19494  6602              mov.l   #0, r2
  FFF19496  7F88              sstr.b
  FFF19498  FB5261DA0000      mov.l   #byte_DA61, r5  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF1949E  3C5300            mov.b   #0, 3[r5]
  FFF194A1  02                rts
