; ============================================================================
; Function: sub_FFF39EE5
; Address:  0xFFF39EE5 - 0xFFF39F0D (size=40 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF05B55 (sub_FFF05B47) [Code_Near_Call]
;   <- 0xFFF0F8A4 (sub_FFF0F85A) [Code_Near_Call]
;   <- 0xFFF10464 (sub_FFF103F4) [Code_Near_Jump]
;   <- 0xFFF104D5 (sub_FFF10487) [Code_Near_Call]
;   <- 0xFFF201C5 (sub_FFF20179) [Code_Near_Call]
;   <- 0xFFF20221 (sub_FFF201D5) [Code_Near_Call]
;   <- 0xFFF21D56 (sub_FFF21D2D) [Code_Near_Call]
;   <- 0xFFF23B42 (sub_FFF23B13) [Code_Near_Call]
;   <- 0xFFF39DEE (sub_FFF39D9D) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF1D8BB (sub_FFF1D8BB) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
; ============================================================================

sub_FFF39EE5:
  ; XREF IN: 0xFFF05B55(Code_Near_Call), 0xFFF0F8A4(Code_Near_Call), 0xFFF10464(Code_Near_Jump), 0xFFF104D5(Code_Near_Call), 0xFFF201C5(Code_Near_Call), 0xFFF20221(Code_Near_Call), 0xFFF21D56(Code_Near_Call), 0xFFF23B42(Code_Near_Call), ... (+2)
  FFF39EE5  052BCEFF          bsr.a   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
  FFF39EE9  39A202            bsr.w   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF39EEC  05CF39FE          bsr.a   sub_FFF1D8BB  ; XREF OUT: 0xFFF1D8BB:sub_FFF1D8BB
  FFF39EF0  6101              cmp     #0, r1
  FFF39EF2  2012              beq.b   loc_FFF39F04  ; XREF OUT: 0xFFF39F04:loc_FFF39F04
  FFF39EF4  6602              mov.l   #0, r2
  FFF39EF6  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF39EFC  6614              mov.l   #1, r4
  FFF39EFE  EF23              mov.l   r2, r3
  FFF39F00  05504DFE          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF39F04:
  ; XREF IN: 0xFFF39EF2(Code_Near_Jump)
  FFF39F04  6621              mov.l   #2, r1
  FFF39F06  05CABCFC          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF39F0A  6601              mov.l   #0, r1
  FFF39F0C  02                rts
