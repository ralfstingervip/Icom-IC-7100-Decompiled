; ============================================================================
; Function: sub_FFF0D343
; Address:  0xFFF0D343 - 0xFFF0D353 (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0D316 (sub_FFF0D2FD) [Code_Near_Call]
; ============================================================================

sub_FFF0D343:
  ; XREF IN: 0xFFF0D316(Code_Near_Call)
  FFF0D343  6605              mov.l   #0, r5
  FFF0D345  FD2015            mov.b   r5, [r1+]
  FFF0D348  6625              mov.l   #2, r5
  FFF0D34A  FD2015            mov.b   r5, [r1+]
  FFF0D34D  F81401            mov.b   #1, [r1]
  FFF0D350  6211              add     #1, r1
  FFF0D352  02                rts
