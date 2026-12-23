; ============================================================================
; Function: sub_FFF6FE0C
; Address:  0xFFF6FE0C - 0xFFF6FE16 (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1CC78 (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF291A5 (sub_FFF29139) [Code_Near_Call]
; ============================================================================

sub_FFF6FE0C:
  ; XREF IN: 0xFFF1CC78(Code_Near_Call), 0xFFF291A5(Code_Near_Call)
  FFF6FE0C  FB4299270100      mov.l   #byte_12799, r4  ; XREF OUT: 0x00012799:byte_12799
  FFF6FE12  F84401            mov.b   #1, [r4]
  FFF6FE15  02                rts
