; ============================================================================
; Function: sub_FFF5658D
; Address:  0xFFF5658D - 0xFFF565B0 (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BBB6 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF5658D:
  ; XREF IN: 0xFFF1BBB6(Code_Near_Call)
  FFF5658D  6602              mov.l   #0, r2
  FFF5658F  FB42C4420000      mov.l   #byte_42C4, r4  ; XREF OUT: 0x000042C4:byte_42C4
  FFF56595  C7426D            mov.b   r2, 6Dh[r4]
  FFF56598  C7426E            mov.b   r2, 6Eh[r4]
  FFF5659B  FB12C9420000      mov.l   #byte_42C9, r1  ; XREF OUT: 0x000042C9:byte_42C9
  FFF565A1  6643              mov.l   #4, r3
  FFF565A3  7F88              sstr.b
  FFF565A5  FB42C4420000      mov.l   #byte_42C4, r4  ; XREF OUT: 0x000042C4:byte_42C4
  FFF565AB  F9447100          mov.b   #0, 71h[r4]
  FFF565AF  02                rts
