; ============================================================================
; Function: sub_FFF462EB
; Address:  0xFFF462EB - 0xFFF46306 (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF462B4 (sub_FFF46298) [Code_Near_Call]
; ============================================================================

sub_FFF462EB:
  ; XREF IN: 0xFFF462B4(Code_Near_Call)
  FFF462EB  FB42E4DC0000      mov.l   #byte_DCE4, r4  ; XREF OUT: 0x0000DCE4:byte_DCE4
  FFF462F1  F84400            mov.b   #0, [r4]
  FFF462F4  FB12BCDC0000      mov.l   #byte_DCBC, r1  ; XREF OUT: 0x0000DCBC:byte_DCBC
  FFF462FA  FB22D0DC0000      mov.l   #byte_DCD0, r2  ; XREF OUT: 0x0000DCD0:byte_DCD0
  FFF46300  754314            mov.l   #14h, r3
  FFF46303  7F8F              smovf
  FFF46305  02                rts
