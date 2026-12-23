; ============================================================================
; Function: sub_FFF5A8A8
; Address:  0xFFF5A8A8 - 0xFFF5A8AD (size=5 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4DC28 (sub_FFF4DBF6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5A84E (sub_FFF5A84E) [Code_Near_Call]
;   -> 0xFFF5A87E (sub_FFF5A87E) [Code_Near_Jump]
; ============================================================================

sub_FFF5A8A8:
  ; XREF IN: 0xFFF4DC28(Code_Near_Call)
  FFF5A8A8  39A6FF            bsr.w   sub_FFF5A84E  ; XREF OUT: 0xFFF5A84E:sub_FFF5A84E
  FFF5A8AB  2ED3              bra.b   sub_FFF5A87E  ; XREF OUT: 0xFFF5A87E:sub_FFF5A87E
