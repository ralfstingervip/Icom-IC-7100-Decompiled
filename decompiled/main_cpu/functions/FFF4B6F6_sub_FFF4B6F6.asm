; ============================================================================
; Function: sub_FFF4B6F6
; Address:  0xFFF4B6F6 - 0xFFF4B706 (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3865E (sub_FFF3864E) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF59A9E (sub_FFF59A9E) [Code_Near_Call]
;   -> 0xFFF4B46E (sub_FFF4B46E) [Code_Near_Jump]
; ============================================================================

sub_FFF4B6F6:
  ; XREF IN: 0xFFF3865E(Code_Near_Call)
  FFF4B6F6  05A8E300          bsr.a   sub_FFF59A9E  ; XREF OUT: 0xFFF59A9E:sub_FFF59A9E
  FFF4B6FA  FB421AD60000      mov.l   #byte_D61A, r4  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF4B700  F84400            mov.b   #0, [r4]
  FFF4B703  386BFD            bra.w   sub_FFF4B46E  ; XREF OUT: 0xFFF4B46E:sub_FFF4B46E
