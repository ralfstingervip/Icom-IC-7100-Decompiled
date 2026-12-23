; ============================================================================
; Function: sub_FFF4DB38
; Address:  0xFFF4DB38 - 0xFFF4DB42 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF37AAD (sub_FFF37A7E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF571AF (sub_FFF571AF) [Code_Near_Call]
; ============================================================================

sub_FFF4DB38:
  ; XREF IN: 0xFFF37AAD(Code_Near_Call)
  FFF4DB38  05779600          bsr.a   sub_FFF571AF  ; XREF OUT: 0xFFF571AF:sub_FFF571AF
  FFF4DB3C  6101              cmp     #0, r1
  FFF4DB3E  FCDB11            scne.l  r1
  FFF4DB41  02                rts
