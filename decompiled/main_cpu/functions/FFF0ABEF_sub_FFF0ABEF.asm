; ============================================================================
; Function: sub_FFF0ABEF
; Address:  0xFFF0ABEF - 0xFFF0AC11 (size=38 bytes, chunks=2)
; Callers (9):
;   <- 0xFFF0728F (sub_FFF070F8) [Code_Near_Call]
;   <- 0xFFF0AC35 (sub_FFF0AC11) [Code_Near_Jump]
;   <- 0xFFF0AC47 (sub_FFF0AC37) [Code_Near_Jump]
;   <- 0xFFF0AC59 (sub_FFF0AC49) [Code_Near_Jump]
;   <- 0xFFF0AC77 (sub_FFF0AC5C) [Code_Near_Jump]
;   <- 0xFFF0AC95 (sub_FFF0AC7A) [Code_Near_Jump]
;   <- 0xFFF0ACB3 (sub_FFF0AC98) [Code_Near_Jump]
;   <- 0xFFF0ACC5 (sub_FFF0ACBA) [Code_Near_Jump]
;   <- 0xFFF0BA9C (sub_FFF0BA65) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF0AB97 (sub_FFF0AB97) [Code_Near_Call]
;   -> 0xFFF0A9AF (sub_FFF0A9AF) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF0ABEF..0xFFF0AC11 ---
sub_FFF0ABEF:
  ; XREF IN: 0xFFF0728F(Code_Near_Call)
  FFF0ABEF  6602              mov.l   #0, r2
  FFF0ABF1  EF21              mov.l   r2, r1
  FFF0ABF3  39A4FF            bsr.w   sub_FFF0AB97  ; XREF OUT: 0xFFF0AB97:sub_FFF0AB97
  FFF0ABF6  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0ABFC  59456C            movu.b  6Ch[r4], r5
  FFF0ABFF  6105              cmp     #0, r5
  FFF0AC01  FCDB30            sceq.l  r3
  FFF0AC04  FB524C080000      mov.l   #byte_84C, r5  ; XREF OUT: 0x0000084C:byte_84C
  FFF0AC0A  EC52              mov.l   [r5], r2
  FFF0AC0C  39A3FD            bsr.w   sub_FFF0A9AF  ; XREF OUT: 0xFFF0A9AF:sub_FFF0A9AF
  FFF0AC0F  2EBA              bra.b   loc_FFF0ABC9  ; XREF OUT: 0xFFF0ABC9:loc_FFF0ABC9
; --- Chunk 0xFFF0ABC9..0xFFF0ABCD ---
loc_FFF0ABC9:
  ; XREF IN: 0xFFF0AC0F(Code_Near_Jump), 0xFFF0AC35(Code_Near_Jump), 0xFFF0AC47(Code_Near_Jump), 0xFFF0AC59(Code_Near_Jump), 0xFFF0AC77(Code_Near_Jump), 0xFFF0AC95(Code_Near_Jump), 0xFFF0ACB3(Code_Near_Jump), 0xFFF0ACC5(Code_Near_Jump), ... (+1)
  FFF0ABC9  F814FD            mov.b   #-3, [r1]
  FFF0ABCC  02                rts
