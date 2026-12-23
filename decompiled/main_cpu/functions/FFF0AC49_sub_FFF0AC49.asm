; ============================================================================
; Function: sub_FFF0AC49
; Address:  0xFFF0AC49 - 0xFFF0AC5C (size=23 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF0727C (sub_FFF070F8) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0AB97 (sub_FFF0AB97) [Code_Near_Call]
;   -> 0xFFF0B6D1 (sub_FFF0B6D1) [Code_Near_Call]
;   -> 0xFFF0ABC9 (sub_FFF0ABEF) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF0AC49..0xFFF0AC5C ---
sub_FFF0AC49:
  ; XREF IN: 0xFFF0727C(Code_Near_Call)
  FFF0AC49  6612              mov.l   #1, r2
  FFF0AC4B  75411C            mov.l   #1Ch, r1
  FFF0AC4E  3949FF            bsr.w   sub_FFF0AB97  ; XREF OUT: 0xFFF0AB97:sub_FFF0AB97
  FFF0AC51  F81403            mov.b   #3, [r1]
  FFF0AC54  6211              add     #1, r1
  FFF0AC56  397B0A            bsr.w   sub_FFF0B6D1  ; XREF OUT: 0xFFF0B6D1:sub_FFF0B6D1
  FFF0AC59  3870FF            bra.w   loc_FFF0ABC9  ; XREF OUT: 0xFFF0ABC9:loc_FFF0ABC9
; --- Chunk 0xFFF0ABC9..0xFFF0ABCD ---
loc_FFF0ABC9:
  ; XREF IN: 0xFFF0AC0F(Code_Near_Jump), 0xFFF0AC35(Code_Near_Jump), 0xFFF0AC47(Code_Near_Jump), 0xFFF0AC59(Code_Near_Jump), 0xFFF0AC77(Code_Near_Jump), 0xFFF0AC95(Code_Near_Jump), 0xFFF0ACB3(Code_Near_Jump), 0xFFF0ACC5(Code_Near_Jump), ... (+1)
  FFF0ABC9  F814FD            mov.b   #-3, [r1]
  FFF0ABCC  02                rts
