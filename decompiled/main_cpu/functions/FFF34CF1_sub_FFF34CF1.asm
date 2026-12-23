; ============================================================================
; Function: sub_FFF34CF1
; Address:  0xFFF34CF1 - 0xFFF34D00 (size=15 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF34D0A (sub_FFF34D00) [Code_Near_Call]
;   <- 0xFFF34F89 (sub_FFF34F69) [Code_Near_Call]
; ============================================================================

sub_FFF34CF1:
  ; XREF IN: 0xFFF34D0A(Code_Near_Call), 0xFFF34F89(Code_Near_Call)
  FFF34CF1  5B11              movu.b  r1, r1
  FFF34CF3  6605              mov.l   #0, r5
  FFF34CF5  6171              cmp     #7, r1
  FFF34CF7  14                beq.s   loc_FFF34CFB  ; XREF OUT: 0xFFF34CFB:loc_FFF34CFB
  FFF34CF8  6181              cmp     #8, r1
  FFF34CFA  1B                bne.s   loc_FFF34CFD  ; XREF OUT: 0xFFF34CFD:loc_FFF34CFD
loc_FFF34CFB:
  ; XREF IN: 0xFFF34CF7(Code_Near_Jump)
  FFF34CFB  6615              mov.l   #1, r5
loc_FFF34CFD:
  ; XREF IN: 0xFFF34CFA(Code_Near_Jump)
  FFF34CFD  EF51              mov.l   r5, r1
  FFF34CFF  02                rts
