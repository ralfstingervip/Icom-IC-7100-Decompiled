; ============================================================================
; Function: sub_FFF0AC37
; Address:  0xFFF0AC37 - 0xFFF0AC49 (size=22 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF0724E (sub_FFF070F8) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0AB97 (sub_FFF0AB97) [Code_Near_Call]
;   -> 0xFFF0B6A4 (sub_FFF0B6A4) [Code_Near_Call]
;   -> 0xFFF0ABC9 (sub_FFF0ABEF) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF0AC37..0xFFF0AC49 ---
sub_FFF0AC37:
  ; XREF IN: 0xFFF0724E(Code_Near_Call)
  FFF0AC37  6612              mov.l   #1, r2
  FFF0AC39  75411C            mov.l   #1Ch, r1
  FFF0AC3C  395BFF            bsr.w   sub_FFF0AB97  ; XREF OUT: 0xFFF0AB97:sub_FFF0AB97
  FFF0AC3F  F81400            mov.b   #0, [r1]
  FFF0AC42  6211              add     #1, r1
  FFF0AC44  39600A            bsr.w   sub_FFF0B6A4  ; XREF OUT: 0xFFF0B6A4:sub_FFF0B6A4
  FFF0AC47  2E82              bra.b   loc_FFF0ABC9  ; XREF OUT: 0xFFF0ABC9:loc_FFF0ABC9
; --- Chunk 0xFFF0ABC9..0xFFF0ABCD ---
loc_FFF0ABC9:
  ; XREF IN: 0xFFF0AC0F(Code_Near_Jump), 0xFFF0AC35(Code_Near_Jump), 0xFFF0AC47(Code_Near_Jump), 0xFFF0AC59(Code_Near_Jump), 0xFFF0AC77(Code_Near_Jump), 0xFFF0AC95(Code_Near_Jump), 0xFFF0ACB3(Code_Near_Jump), 0xFFF0ACC5(Code_Near_Jump), ... (+1)
  FFF0ABC9  F814FD            mov.b   #-3, [r1]
  FFF0ABCC  02                rts
