; ============================================================================
; Function: sub_FFF0F7FF
; Address:  0xFFF0F7FF - 0xFFF0F811 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F799 (sub_FFF0F487) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF0F7FF:
  ; XREF IN: 0xFFF0F799(Code_Near_Call)
  FFF0F7FF  66E1              mov.l   #0Eh, r1
  FFF0F801  39B515            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0F804  39B515            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF0F807  39E715            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF0F80A  6101              cmp     #0, r1
  FFF0F80C  14                beq.s   loc_FFF0F810  ; XREF OUT: 0xFFF0F810:loc_FFF0F810
  FFF0F80D  38D8FB            bra.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF0F810:
  ; XREF IN: 0xFFF0F80C(Code_Near_Jump)
  FFF0F810  02                rts
