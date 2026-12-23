; ============================================================================
; Function: sub_FFF50CD1
; Address:  0xFFF50CD1 - 0xFFF50D15 (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF50D21 (sub_FFF50D15) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF58F90 (sub_FFF58F90) [Code_Near_Call]
;   -> 0xFFF50D34 (sub_FFF50D34) [Code_Near_Call]
; ============================================================================

sub_FFF50CD1:
  ; XREF IN: 0xFFF50D21(Code_Near_Call)
  FFF50CD1  6E67              pushm   r6-r7
  FFF50CD3  FB72C40C0000      mov.l   #byte_CC4, r7  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF50CD9  5971E8            movu.b  0E8h[r7], r1
  FFF50CDC  4471              cmp     [r7], r1
  FFF50CDE  11                beq.s   loc_FFF50CE7  ; XREF OUT: 0xFFF50CE7:loc_FFF50CE7
  FFF50CDF  05B18200          bsr.a   sub_FFF58F90  ; XREF OUT: 0xFFF58F90:sub_FFF58F90
  FFF50CE3  7116FF            add     #-1, r1, r6
  FFF50CE6  0D                bra.s   loc_FFF50CEB  ; XREF OUT: 0xFFF50CEB:loc_FFF50CEB
loc_FFF50CE7:
  ; XREF IN: 0xFFF50CDE(Code_Near_Jump)
  FFF50CE7  B87E              movu.w  2[r7], r6
  FFF50CE9  6216              add     #1, r6
loc_FFF50CEB:
  ; XREF IN: 0xFFF50CE6(Code_Near_Jump)
  FFF50CEB  5971E8            movu.b  0E8h[r7], r1
  FFF50CEE  5F66              movu.w  r6, r6
  FFF50CF0  05A08200          bsr.a   sub_FFF58F90  ; XREF OUT: 0xFFF58F90:sub_FFF58F90
  FFF50CF4  4716              cmp     r1, r6
  FFF50CF6  290C              blt.b   loc_FFF50D02  ; XREF OUT: 0xFFF50D02:loc_FFF50D02
  FFF50CF8  5971E8            movu.b  0E8h[r7], r1
  FFF50CFB  05958200          bsr.a   sub_FFF58F90  ; XREF OUT: 0xFFF58F90:sub_FFF58F90
  FFF50CFF  7116FF            add     #-1, r1, r6
loc_FFF50D02:
  ; XREF IN: 0xFFF50CF6(Code_Near_Jump)
  FFF50D02  C177E8            mov.b   0E8h[r7], [r7]
  FFF50D05  907E              mov.w   r6, 2[r7]
  FFF50D07  392D00            bsr.w   sub_FFF50D34  ; XREF OUT: 0xFFF50D34:sub_FFF50D34
  FFF50D0A  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF50D10  F054              bset    #4, [r5].b
  FFF50D12  3F6702            rtsd    #8, r6-r7
