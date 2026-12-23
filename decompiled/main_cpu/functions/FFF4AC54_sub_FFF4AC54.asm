; ============================================================================
; Function: sub_FFF4AC54
; Address:  0xFFF4AC54 - 0xFFF4AC5D (size=9 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2C736 (sub_FFF2C70E) [Code_Near_Call]
;   <- 0xFFF4EE76 (sub_FFF4EE0F) [Code_Near_Call]
;   <- 0xFFF544E0 (sub_FFF544D3) [Code_Near_Call]
; ============================================================================

sub_FFF4AC54:
  ; XREF IN: 0xFFF2C736(Code_Near_Call), 0xFFF4EE76(Code_Near_Call), 0xFFF544E0(Code_Near_Call)
  FFF4AC54  FB52A3E10000      mov.l   #byte_E1A3, r5  ; XREF OUT: 0x0000E1A3:byte_E1A3
  FFF4AC5A  F050              bset    #0, [r5].b
  FFF4AC5C  02                rts
