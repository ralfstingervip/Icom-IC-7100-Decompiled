; ============================================================================
; Function: sub_FFF0ACBA
; Address:  0xFFF0ACBA - 0xFFF0ACC8 (size=18 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF0ACB9 (sub_FFF0ACB6) [Code_Near_Jump]
;   <- 0xFFF0BE07 (sub_FFF0BDFB) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0AB97 (sub_FFF0AB97) [Code_Near_Call]
;   -> 0xFFF0ABC9 (sub_FFF0ABEF) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF0ACBA..0xFFF0ACC8 ---
sub_FFF0ACBA:
  ; XREF IN: 0xFFF0BE07(Code_Near_Call)
  FFF0ACBA  7541FA            mov.l   #-6, r1
loc_FFF0ACBD:
  ; XREF IN: 0xFFF0ACB9(Code_Near_Jump)
  FFF0ACBD  7542FF            mov.l   #-1, r2
  FFF0ACC0  5B11              movu.b  r1, r1
  FFF0ACC2  39D5FE            bsr.w   sub_FFF0AB97  ; XREF OUT: 0xFFF0AB97:sub_FFF0AB97
  FFF0ACC5  3804FF            bra.w   loc_FFF0ABC9  ; XREF OUT: 0xFFF0ABC9:loc_FFF0ABC9
; --- Chunk 0xFFF0ABC9..0xFFF0ABCD ---
loc_FFF0ABC9:
  ; XREF IN: 0xFFF0AC0F(Code_Near_Jump), 0xFFF0AC35(Code_Near_Jump), 0xFFF0AC47(Code_Near_Jump), 0xFFF0AC59(Code_Near_Jump), 0xFFF0AC77(Code_Near_Jump), 0xFFF0AC95(Code_Near_Jump), 0xFFF0ACB3(Code_Near_Jump), 0xFFF0ACC5(Code_Near_Jump), ... (+1)
  FFF0ABC9  F814FD            mov.b   #-3, [r1]
  FFF0ABCC  02                rts
