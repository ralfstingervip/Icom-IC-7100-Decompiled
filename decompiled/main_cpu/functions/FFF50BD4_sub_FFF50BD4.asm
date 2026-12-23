; ============================================================================
; Function: sub_FFF50BD4
; Address:  0xFFF50BD4 - 0xFFF50BFB (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF50D2B (sub_FFF50D15) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF58F90 (sub_FFF58F90) [Code_Near_Call]
;   -> 0xFFF50D34 (sub_FFF50D34) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Jump]
; ============================================================================

sub_FFF50BD4:
  ; XREF IN: 0xFFF50D2B(Code_Near_Call)
  FFF50BD4  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50BDA  5931E8            movu.b  0E8h[r3], r1
  FFF50BDD  4431              cmp     [r3], r1
  FFF50BDF  10                beq.s   loc_FFF50BE7  ; XREF OUT: 0xFFF50BE7:loc_FFF50BE7
  FFF50BE0  05B08300          bsr.a   sub_FFF58F90  ; XREF OUT: 0xFFF58F90:sub_FFF58F90
  FFF50BE4  6011              sub     #1, r1
  FFF50BE6  0B                bra.s   loc_FFF50BE9  ; XREF OUT: 0xFFF50BE9:loc_FFF50BE9
loc_FFF50BE7:
  ; XREF IN: 0xFFF50BDF(Code_Near_Jump)
  FFF50BE7  B839              movu.w  2[r3], r1
loc_FFF50BE9:
  ; XREF IN: 0xFFF50BE6(Code_Near_Jump)
  FFF50BE9  FB32C40C0000      mov.l   #byte_CC4, r3  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50BEF  C133E8            mov.b   0E8h[r3], [r3]
  FFF50BF2  9039              mov.w   r1, 2[r3]
  FFF50BF4  394001            bsr.w   sub_FFF50D34  ; XREF OUT: 0xFFF50D34:sub_FFF50D34
  FFF50BF7  0411D2FF          bra.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
