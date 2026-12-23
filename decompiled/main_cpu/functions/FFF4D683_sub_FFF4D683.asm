; ============================================================================
; Function: sub_FFF4D683
; Address:  0xFFF4D683 - 0xFFF4D68D (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF287CF (sub_FFF287BA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF571AF (sub_FFF571AF) [Code_Near_Call]
; ============================================================================

sub_FFF4D683:
  ; XREF IN: 0xFFF287CF(Code_Near_Call)
  FFF4D683  052C9B00          bsr.a   sub_FFF571AF  ; XREF OUT: 0xFFF571AF:sub_FFF571AF
  FFF4D687  6101              cmp     #0, r1
  FFF4D689  FCDB10            sceq.l  r1
  FFF4D68C  02                rts
