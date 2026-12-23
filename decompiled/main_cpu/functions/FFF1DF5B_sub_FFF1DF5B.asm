; ============================================================================
; Function: sub_FFF1DF5B
; Address:  0xFFF1DF5B - 0xFFF1DF82 (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1DFC2 (sub_FFF1DFA9) [Code_Near_Call]
; ============================================================================

sub_FFF1DF5B:
  ; XREF IN: 0xFFF1DFC2(Code_Near_Call)
  FFF1DF5B  5B11              movu.b  r1, r1
  FFF1DF5D  6151              cmp     #5, r1
  FFF1DF5F  220C              bgeu.b  loc_FFF1DF6B  ; XREF OUT: 0xFFF1DF6B:loc_FFF1DF6B
  FFF1DF61  FB52B6B50000      mov.l   #byte_B5B6, r5  ; XREF OUT: 0x0000B5B6:byte_B5B6
  FFF1DF67  4B15              add     r1, r5
  FFF1DF69  2E16              bra.b   loc_FFF1DF7F  ; XREF OUT: 0xFFF1DF7F:loc_FFF1DF7F
loc_FFF1DF6B:
  ; XREF IN: 0xFFF1DF5F(Code_Near_Jump)
  FFF1DF6B  FB4204AB0000      mov.l   #byte_AB04, r4  ; XREF OUT: 0x0000AB04:byte_AB04
  FFF1DF71  6161              cmp     #6, r1
  FFF1DF73  230A              bltu.b  loc_FFF1DF7D  ; XREF OUT: 0xFFF1DF7D:loc_FFF1DF7D
  FFF1DF75  FB4239AA0000      mov.l   #byte_AA39, r4  ; XREF OUT: 0x0000AA39:byte_AA39
  FFF1DF7B  4B14              add     r1, r4
loc_FFF1DF7D:
  ; XREF IN: 0xFFF1DF73(Code_Near_Jump)
  FFF1DF7D  EF45              mov.l   r4, r5
loc_FFF1DF7F:
  ; XREF IN: 0xFFF1DF69(Code_Near_Jump)
  FFF1DF7F  EF51              mov.l   r5, r1
  FFF1DF81  02                rts
