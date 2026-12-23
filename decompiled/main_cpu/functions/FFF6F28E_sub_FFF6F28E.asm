; ============================================================================
; Function: sub_FFF6F28E
; Address:  0xFFF6F28E - 0xFFF6F298 (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1CC70 (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF2919D (sub_FFF29139) [Code_Near_Call]
; ============================================================================

sub_FFF6F28E:
  ; XREF IN: 0xFFF1CC70(Code_Near_Call), 0xFFF2919D(Code_Near_Call)
  FFF6F28E  FB4292270100      mov.l   #byte_12792, r4  ; XREF OUT: 0x00012792:byte_12792
  FFF6F294  F84401            mov.b   #1, [r4]
  FFF6F297  02                rts
