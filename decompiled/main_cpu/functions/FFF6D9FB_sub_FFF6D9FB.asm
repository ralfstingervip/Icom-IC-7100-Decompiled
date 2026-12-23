; ============================================================================
; Function: sub_FFF6D9FB
; Address:  0xFFF6D9FB - 0xFFF6DA05 (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1CC74 (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF291A1 (sub_FFF29139) [Code_Near_Call]
; ============================================================================

sub_FFF6D9FB:
  ; XREF IN: 0xFFF1CC74(Code_Near_Call), 0xFFF291A1(Code_Near_Call)
  FFF6D9FB  FB4248210100      mov.l   #byte_12148, r4  ; XREF OUT: 0x00012148:byte_12148
  FFF6DA01  F84401            mov.b   #1, [r4]
  FFF6DA04  02                rts
