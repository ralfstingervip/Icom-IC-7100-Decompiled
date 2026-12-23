; ============================================================================
; Function: sub_FFF24E64
; Address:  0xFFF24E64 - 0xFFF24E6D (size=9 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF1BBC8 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF24E9D (sub_FFF24E94) [Code_Near_Call]
;   <- 0xFFF54A44 (sub_FFF549D4) [Code_Near_Call]
;   <- 0xFFF54B0D (sub_FFF549D4) [Code_Near_Call]
;   <- 0xFFF54B3C (sub_FFF549D4) [Code_Near_Call]
; ============================================================================

sub_FFF24E64:
  ; XREF IN: 0xFFF1BBC8(Code_Near_Call), 0xFFF24E9D(Code_Near_Call), 0xFFF54A44(Code_Near_Call), 0xFFF54B0D(Code_Near_Call), 0xFFF54B3C(Code_Near_Call)
  FFF24E64  FB5202AF0000      mov.l   #byte_AF02, r5  ; XREF OUT: 0x0000AF02:byte_AF02
  FFF24E6A  C351              mov.b   r1, [r5]
  FFF24E6C  02                rts
