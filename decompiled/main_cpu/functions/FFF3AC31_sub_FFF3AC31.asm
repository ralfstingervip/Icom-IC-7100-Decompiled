; ============================================================================
; Function: sub_FFF3AC31
; Address:  0xFFF3AC31 - 0xFFF3AC4C (size=27 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF3AC5C (sub_FFF3AC4C) [Code_Near_Jump]
;   <- 0xFFF3ACAF (sub_FFF3AC5E) [Code_Near_Call]
;   <- 0xFFF3AD5C (sub_FFF3AD28) [Code_Near_Jump]
;   <- 0xFFF3AFF5 (sub_FFF3AFD6) [Code_Near_Call]
;   <- 0xFFF3B01A (sub_FFF3AFD6) [Code_Near_Jump]
; ============================================================================

sub_FFF3AC31:
  ; XREF IN: 0xFFF3AC5C(Code_Near_Jump), 0xFFF3ACAF(Code_Near_Call), 0xFFF3AD5C(Code_Near_Jump), 0xFFF3AFF5(Code_Near_Call), 0xFFF3B01A(Code_Near_Jump)
  FFF3AC31  FB12BC080000      mov.l   #byte_8BC, r1  ; XREF OUT: 0x000008BC:byte_8BC
  FFF3AC37  75433D            mov.l   #3Dh, r3 ; '='
  FFF3AC3A  6602              mov.l   #0, r2
  FFF3AC3C  7F88              sstr.b
  FFF3AC3E  FB56FF            mov.l   #-1, r5
  FFF3AC41  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3AC47  A0C5              mov.l   r5, 8[r4]
  FFF3AC49  A0CD              mov.l   r5, 0Ch[r4]
  FFF3AC4B  02                rts
