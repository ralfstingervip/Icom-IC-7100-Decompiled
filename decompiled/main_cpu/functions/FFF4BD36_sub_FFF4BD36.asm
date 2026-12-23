; ============================================================================
; Function: sub_FFF4BD36
; Address:  0xFFF4BD36 - 0xFFF4BD49 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2BC26 (sub_FFF2B8AD) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4BE3F (sub_FFF4BE3F) [Code_Near_Call]
;   -> 0xFFF4BDD6 (sub_FFF4BDD6) [Code_Near_Call]
;   -> 0xFFF4BE64 (sub_FFF4BE64) [Code_Near_Jump]
; ============================================================================

sub_FFF4BD36:
  ; XREF IN: 0xFFF2BC26(Code_Near_Call)
  FFF4BD36  5F11              movu.w  r1, r1
  FFF4BD38  390701            bsr.w   sub_FFF4BE3F  ; XREF OUT: 0xFFF4BE3F:sub_FFF4BE3F
  FFF4BD3B  EF12              mov.l   r1, r2
  FFF4BD3D  FB12FE390000      mov.l   #byte_39FE, r1  ; XREF OUT: 0x000039FE:byte_39FE
  FFF4BD43  399300            bsr.w   sub_FFF4BDD6  ; XREF OUT: 0xFFF4BDD6:sub_FFF4BDD6
  FFF4BD46  381E01            bra.w   sub_FFF4BE64  ; XREF OUT: 0xFFF4BE64:sub_FFF4BE64
