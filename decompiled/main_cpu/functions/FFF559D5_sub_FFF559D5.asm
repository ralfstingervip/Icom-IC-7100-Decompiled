; ============================================================================
; Function: sub_FFF559D5
; Address:  0xFFF559D5 - 0xFFF559E7 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF31D3D (sub_FFF31CBC) [Code_Near_Call]
; ============================================================================

sub_FFF559D5:
  ; XREF IN: 0xFFF31D3D(Code_Near_Call)
  FFF559D5  5B24              movu.b  r2, r4
  FFF559D7  FB2220F20000      mov.l   #byte_F220, r2  ; XREF OUT: 0x0000F220:byte_F220
  FFF559DD  6C44              shll    #4, r4
  FFF559DF  4B42              add     r4, r2
  FFF559E1  754310            mov.l   #10h, r3
  FFF559E4  7F8F              smovf
  FFF559E6  02                rts
