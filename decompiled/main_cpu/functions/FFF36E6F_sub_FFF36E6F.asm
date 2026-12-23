; ============================================================================
; Function: sub_FFF36E6F
; Address:  0xFFF36E6F - 0xFFF36E9C (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF36BCE (sub_FFF3698E) [Code_Near_Call]
; ============================================================================

sub_FFF36E6F:
  ; XREF IN: 0xFFF36BCE(Code_Near_Call)
  FFF36E6F  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF36E75  5A544201          movu.b  142h[r5], r4
  FFF36E79  FB3288CCF8FF      mov.l   #unk_FFF8CC88, r3  ; XREF OUT: 0xFFF8CC88:unk_FFF8CC88
  FFF36E7F  FED435            movu.w  [r4, r3], r5
  FFF36E82  6601              mov.l   #0, r1
  FFF36E84  7705FFFF00        cmp     #0FFFFh, r5
  FFF36E89  2012              beq.b   loc_FFF36E9B  ; XREF OUT: 0xFFF36E9B:loc_FFF36E9B
  FFF36E8B  FB326FDA0000      mov.l   #byte_DA6F, r3  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF36E91  B0BC              movu.b  3[r3], r4
  FFF36E93  5B55              movu.b  r5, r5
  FFF36E95  4754              cmp     r5, r4
  FFF36E97  2904              blt.b   loc_FFF36E9B  ; XREF OUT: 0xFFF36E9B:loc_FFF36E9B
  FFF36E99  6611              mov.l   #1, r1
loc_FFF36E9B:
  ; XREF IN: 0xFFF36E89(Code_Near_Jump), 0xFFF36E97(Code_Near_Jump)
  FFF36E9B  02                rts
