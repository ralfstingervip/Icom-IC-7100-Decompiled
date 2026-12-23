; ============================================================================
; Function: sub_FFF50D15
; Address:  0xFFF50D15 - 0xFFF50D34 (size=31 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF57F95 (sub_FFF57EA9) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF50CD1 (sub_FFF50CD1) [Code_Near_Call]
;   -> 0xFFF50BD4 (sub_FFF50BD4) [Code_Near_Call]
; ============================================================================

sub_FFF50D15:
  ; XREF IN: 0xFFF57F95(Code_Near_Call)
  FFF50D15  7EA6              push.l  r6
  FFF50D17  FB62C40C0000      mov.l   #byte_CC4, r6  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50D1D  F567ED            btst    #7, 0EDh[r6].b
  FFF50D20  17                beq.s   loc_FFF50D27  ; XREF OUT: 0xFFF50D27:loc_FFF50D27
  FFF50D21  39B0FF            bsr.w   sub_FFF50CD1  ; XREF OUT: 0xFFF50CD1:sub_FFF50CD1
  FFF50D24  F16FED            bclr    #7, 0EDh[r6].b
loc_FFF50D27:
  ; XREF IN: 0xFFF50D20(Code_Near_Jump)
  FFF50D27  F566ED            btst    #6, 0EDh[r6].b
  FFF50D2A  17                beq.s   loc_FFF50D31  ; XREF OUT: 0xFFF50D31:loc_FFF50D31
  FFF50D2B  39A9FE            bsr.w   sub_FFF50BD4  ; XREF OUT: 0xFFF50BD4:sub_FFF50BD4
  FFF50D2E  F16EED            bclr    #6, 0EDh[r6].b
loc_FFF50D31:
  ; XREF IN: 0xFFF50D2A(Code_Near_Jump)
  FFF50D31  3F6601            rtsd    #4, r6-r6
