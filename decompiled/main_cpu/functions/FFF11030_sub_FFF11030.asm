; ============================================================================
; Function: sub_FFF11030
; Address:  0xFFF11030 - 0xFFF11039 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF69012 (sub_FFF69000) [Code_Near_Call]
;   <- 0xFFF69079 (sub_FFF69067) [Code_Near_Call]
; ============================================================================

sub_FFF11030:
  ; XREF IN: 0xFFF69012(Code_Near_Call), 0xFFF69079(Code_Near_Call)
  FFF11030  FB5210040000      mov.l   #byte_410, r5  ; XREF OUT: 0x00000410:byte_410
  FFF11036  A1D1              mov.l   r1, 18h[r5]
  FFF11038  02                rts
