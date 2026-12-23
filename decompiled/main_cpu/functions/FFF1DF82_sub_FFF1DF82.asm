; ============================================================================
; Function: sub_FFF1DF82
; Address:  0xFFF1DF82 - 0xFFF1DFA9 (size=39 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1DFC9 (sub_FFF1DFA9) [Code_Near_Call]
;   <- 0xFFF1DFEC (sub_FFF1DFA9) [Code_Near_Call]
; ============================================================================

sub_FFF1DF82:
  ; XREF IN: 0xFFF1DFC9(Code_Near_Call), 0xFFF1DFEC(Code_Near_Call)
  FFF1DF82  5B11              movu.b  r1, r1
  FFF1DF84  6151              cmp     #5, r1
  FFF1DF86  220C              bgeu.b  loc_FFF1DF92  ; XREF OUT: 0xFFF1DF92:loc_FFF1DF92
  FFF1DF88  FB52DEB10000      mov.l   #byte_B1DE, r5  ; XREF OUT: 0x0000B1DE:byte_B1DE
  FFF1DF8E  4B15              add     r1, r5
  FFF1DF90  2E16              bra.b   loc_FFF1DFA6  ; XREF OUT: 0xFFF1DFA6:loc_FFF1DFA6
loc_FFF1DF92:
  ; XREF IN: 0xFFF1DF86(Code_Near_Jump)
  FFF1DF92  FB4205AB0000      mov.l   #byte_AB05, r4  ; XREF OUT: 0x0000AB05:byte_AB05
  FFF1DF98  6161              cmp     #6, r1
  FFF1DF9A  230A              bltu.b  loc_FFF1DFA4  ; XREF OUT: 0xFFF1DFA4:loc_FFF1DFA4
  FFF1DF9C  FB420BAB0000      mov.l   #byte_AB0B, r4  ; XREF OUT: 0x0000AB0B:byte_AB0B
  FFF1DFA2  4B14              add     r1, r4
loc_FFF1DFA4:
  ; XREF IN: 0xFFF1DF9A(Code_Near_Jump)
  FFF1DFA4  EF45              mov.l   r4, r5
loc_FFF1DFA6:
  ; XREF IN: 0xFFF1DF90(Code_Near_Jump)
  FFF1DFA6  EF51              mov.l   r5, r1
  FFF1DFA8  02                rts
