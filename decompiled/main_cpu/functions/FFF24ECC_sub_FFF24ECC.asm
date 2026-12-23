; ============================================================================
; Function: sub_FFF24ECC
; Address:  0xFFF24ECC - 0xFFF24ED5 (size=9 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1BA89 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1BAD8 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1C193 (sub_FFF1C175) [Code_Near_Call]
; ============================================================================

sub_FFF24ECC:
  ; XREF IN: 0xFFF1BA89(Code_Near_Call), 0xFFF1BAD8(Code_Near_Call), 0xFFF1C193(Code_Near_Call)
  FFF24ECC  FB52FFAE0000      mov.l   #byte_AEFF, r5  ; XREF OUT: 0x0000AEFF:byte_AEFF
  FFF24ED2  C351              mov.b   r1, [r5]
  FFF24ED4  02                rts
