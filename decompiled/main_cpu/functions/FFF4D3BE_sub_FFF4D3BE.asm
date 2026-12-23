; ============================================================================
; Function: sub_FFF4D3BE
; Address:  0xFFF4D3BE - 0xFFF4D3C2 (size=4 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3C9C3 (sub_FFF3C9A1) [Code_Near_Call]
;   <- 0xFFF53152 (sub_FFF5310F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5A95C (sub_FFF5A95C) [Code_Near_Jump]
; ============================================================================

sub_FFF4D3BE:
  ; XREF IN: 0xFFF3C9C3(Code_Near_Call), 0xFFF53152(Code_Near_Call)
  FFF4D3BE  049ED500          bra.a   sub_FFF5A95C  ; XREF OUT: 0xFFF5A95C:sub_FFF5A95C
