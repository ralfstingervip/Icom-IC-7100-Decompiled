; ============================================================================
; Function: sub_FFF407CA
; Address:  0xFFF407CA - 0xFFF407CE (size=4 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28E17 (sub_FFF28C7C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF40A98 (sub_FFF40A98) [Code_Near_Jump]
; ============================================================================

sub_FFF407CA:
  ; XREF IN: 0xFFF28E17(Code_Near_Call)
  FFF407CA  04CE0200          bra.a   sub_FFF40A98  ; XREF OUT: 0xFFF40A98:sub_FFF40A98
