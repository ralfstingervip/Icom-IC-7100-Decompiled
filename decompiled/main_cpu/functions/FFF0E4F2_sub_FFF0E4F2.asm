; ============================================================================
; Function: sub_FFF0E4F2
; Address:  0xFFF0E4F2 - 0xFFF0E516 (size=36 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF06B4A (sub_FFF06B44) [Code_Near_Call]
;   <- 0xFFF0E546 (sub_FFF0E540) [Code_Near_Jump]
;   <- 0xFFF0E553 (sub_FFF0E548) [Code_Near_Jump]
; ============================================================================

sub_FFF0E4F2:
  ; XREF IN: 0xFFF06B4A(Code_Near_Call), 0xFFF0E546(Code_Near_Jump), 0xFFF0E553(Code_Near_Jump)
  FFF0E4F2  6604              mov.l   #0, r4
loc_FFF0E4F4:
  ; XREF IN: 0xFFF0E50B(Code_Near_Jump)
  FFF0E4F4  06852101          cmp     4[r2].l, r1
  FFF0E4F8  240A              bgtu.b  loc_FFF0E502  ; XREF OUT: 0xFFF0E502:loc_FFF0E502
  FFF0E4FA  068421            cmp     [r2].l, r1
  FFF0E4FD  FCDB53            scltu.l r5
  FFF0E500  2E0F              bra.b   loc_FFF0E50F  ; XREF OUT: 0xFFF0E50F:loc_FFF0E50F
loc_FFF0E502:
  ; XREF IN: 0xFFF0E4F8(Code_Near_Jump)
  FFF0E502  6282              add     #8, r2
  FFF0E504  5825              movu.b  [r2], r5
  FFF0E506  6214              add     #1, r4
  FFF0E508  7555FF            cmp     #-1, r5
  FFF0E50B  21E9              bne.b   loc_FFF0E4F4  ; XREF OUT: 0xFFF0E4F4:loc_FFF0E4F4
  FFF0E50D  6615              mov.l   #1, r5
loc_FFF0E50F:
  ; XREF IN: 0xFFF0E500(Code_Near_Jump)
  FFF0E50F  6C75              shll    #7, r5
  FFF0E511  4B45              add     r4, r5
  FFF0E513  5B51              movu.b  r5, r1
  FFF0E515  02                rts
