; ============================================================================
; Function: sub_FFF36E42
; Address:  0xFFF36E42 - 0xFFF36E6F (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF36B82 (sub_FFF3698E) [Code_Near_Call]
; ============================================================================

sub_FFF36E42:
  ; XREF IN: 0xFFF36B82(Code_Near_Call)
  FFF36E42  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF36E48  5A544101          movu.b  141h[r5], r4
  FFF36E4C  FB3272CCF8FF      mov.l   #unk_FFF8CC72, r3  ; XREF OUT: 0xFFF8CC72:unk_FFF8CC72
  FFF36E52  FED435            movu.w  [r4, r3], r5
  FFF36E55  6601              mov.l   #0, r1
  FFF36E57  7705FFFF00        cmp     #0FFFFh, r5
  FFF36E5C  2012              beq.b   loc_FFF36E6E  ; XREF OUT: 0xFFF36E6E:loc_FFF36E6E
  FFF36E5E  FB326FDA0000      mov.l   #byte_DA6F, r3  ; XREF OUT: 0x0000DA6F:byte_DA6F
  FFF36E64  B134              movu.b  4[r3], r4
  FFF36E66  5B55              movu.b  r5, r5
  FFF36E68  4754              cmp     r5, r4
  FFF36E6A  2904              blt.b   loc_FFF36E6E  ; XREF OUT: 0xFFF36E6E:loc_FFF36E6E
  FFF36E6C  6611              mov.l   #1, r1
loc_FFF36E6E:
  ; XREF IN: 0xFFF36E5C(Code_Near_Jump), 0xFFF36E6A(Code_Near_Jump)
  FFF36E6E  02                rts
