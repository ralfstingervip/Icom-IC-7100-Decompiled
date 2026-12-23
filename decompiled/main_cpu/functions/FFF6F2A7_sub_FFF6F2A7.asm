; ============================================================================
; Function: sub_FFF6F2A7
; Address:  0xFFF6F2A7 - 0xFFF6F2B1 (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6ED7B (sub_FFF6ED05) [Code_Near_Call]
;   <- 0xFFF6EE1B (sub_FFF6ED05) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF665AA (sub_FFF665AA) [Code_Near_Jump]
; ============================================================================

sub_FFF6F2A7:
  ; XREF IN: 0xFFF6ED7B(Code_Near_Call), 0xFFF6EE1B(Code_Near_Call)
  FFF6F2A7  FB1287270100      mov.l   #byte_12787, r1  ; XREF OUT: 0x00012787:byte_12787
  FFF6F2AD  04FD72FF          bra.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
