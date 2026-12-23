; ============================================================================
; Function: sub_FFF4DADD
; Address:  0xFFF4DADD - 0xFFF4DAE7 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF37A8F (sub_FFF37A7E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF571AF (sub_FFF571AF) [Code_Near_Call]
; ============================================================================

sub_FFF4DADD:
  ; XREF IN: 0xFFF37A8F(Code_Near_Call)
  FFF4DADD  05D29600          bsr.a   sub_FFF571AF  ; XREF OUT: 0xFFF571AF:sub_FFF571AF
  FFF4DAE1  6101              cmp     #0, r1
  FFF4DAE3  FCDB11            scne.l  r1
  FFF4DAE6  02                rts
