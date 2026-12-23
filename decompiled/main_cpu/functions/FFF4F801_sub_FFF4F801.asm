; ============================================================================
; Function: sub_FFF4F801
; Address:  0xFFF4F801 - 0xFFF4F81C (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5666E (sub_FFF5666E) [Code_Near_Call]
; ============================================================================

sub_FFF4F801:
  ; XREF IN: 0xFFF5666E(Code_Near_Call)
  FFF4F801  FB52303E0000      mov.l   #byte_3E30, r5  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4F807  F05A              bclr    #2, [r5].b
  FFF4F809  FB52543E0000      mov.l   #byte_3E54, r5  ; XREF OUT: 0x00003E54:byte_3E54
  FFF4F80F  754434            mov.l   #34h, r4 ; '4'
loc_FFF4F812:
  ; XREF IN: 0xFFF4F819(Code_Near_Jump)
  FFF4F812  F85400            mov.b   #0, [r5]
  FFF4F815  6245              add     #4, r5
  FFF4F817  6014              sub     #1, r4
  FFF4F819  21F9              bne.b   loc_FFF4F812  ; XREF OUT: 0xFFF4F812:loc_FFF4F812
  FFF4F81B  02                rts
