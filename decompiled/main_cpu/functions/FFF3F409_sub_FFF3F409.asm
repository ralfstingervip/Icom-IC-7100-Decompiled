; ============================================================================
; Function: sub_FFF3F409
; Address:  0xFFF3F409 - 0xFFF3F41C (size=19 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF0756E (sub_FFF0752D) [Code_Near_Call]
;   <- 0xFFF080AB (sub_FFF08046) [Code_Near_Call]
;   <- 0xFFF08E77 (sub_FFF08DD6) [Code_Near_Call]
;   <- 0xFFF2DE1C (sub_FFF2DE06) [Code_Near_Call]
;   <- 0xFFF516A7 (sub_FFF51680) [Code_Near_Call]
; ============================================================================

sub_FFF3F409:
  ; XREF IN: 0xFFF0756E(Code_Near_Call), 0xFFF080AB(Code_Near_Call), 0xFFF08E77(Code_Near_Call), 0xFFF2DE1C(Code_Near_Call), 0xFFF516A7(Code_Near_Call)
  FFF3F409  5B11              movu.b  r1, r1
  FFF3F40B  6101              cmp     #0, r1
  FFF3F40D  18                bne.s   loc_FFF3F415  ; XREF OUT: 0xFFF3F415:loc_FFF3F415
  FFF3F40E  FB121C969800      mov.l   #98961Ch, r1
  FFF3F414  02                rts
loc_FFF3F415:
  ; XREF IN: 0xFFF3F40D(Code_Near_Jump)
  FFF3F415  FB129CE0F505      mov.l   #5F5E09Ch, r1
  FFF3F41B  02                rts
