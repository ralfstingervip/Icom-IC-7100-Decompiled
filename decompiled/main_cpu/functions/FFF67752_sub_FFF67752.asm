; ============================================================================
; Function: sub_FFF67752
; Address:  0xFFF67752 - 0xFFF67763 (size=17 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF67CCA (sub_FFF67B96) [Code_Near_Call]
;   <- 0xFFF67DE3 (sub_FFF67B96) [Code_Near_Call]
;   <- 0xFFF67F39 (sub_FFF67B96) [Code_Near_Call]
;   <- 0xFFF683DF (sub_FFF68448) [Code_Near_Call]
; ============================================================================

sub_FFF67752:
  ; XREF IN: 0xFFF67CCA(Code_Near_Call), 0xFFF67DE3(Code_Near_Call), 0xFFF67F39(Code_Near_Call), 0xFFF683DF(Code_Near_Call)
  FFF67752  5C14              movu.w  [r1], r4
  FFF67754  5F25              movu.w  r2, r5
  FFF67756  6214              add     #1, r4
  FFF67758  5F44              movu.w  r4, r4
  FFF6775A  4754              cmp     r5, r4
  FFF6775C  2904              blt.b   loc_FFF67760  ; XREF OUT: 0xFFF67760:loc_FFF67760
  FFF6775E  6604              mov.l   #0, r4
loc_FFF67760:
  ; XREF IN: 0xFFF6775C(Code_Near_Jump)
  FFF67760  D314              mov.w   r4, [r1]
  FFF67762  02                rts
