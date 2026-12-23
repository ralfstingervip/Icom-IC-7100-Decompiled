; ============================================================================
; Function: sub_FFF348E3
; Address:  0xFFF348E3 - 0xFFF34910 (size=45 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF55965 (sub_FFF55965) [Code_Near_Call]
;   -> 0xFFF55953 (sub_FFF55953) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
;   -> 0xFFF55979 (sub_FFF55979) [Code_Near_Call]
;   -> 0xFFF34866 (sub_FFF34866) [Code_Near_Jump]
; ============================================================================

sub_FFF348E3:
  ; XREF IN: 0xFFF7FD74(Data_Offset), 0xFFF7FD80(Data_Offset)
  FFF348E3  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF348E9  5851              movu.b  [r5], r1
  FFF348EB  057A1002          bsr.a   sub_FFF55965  ; XREF OUT: 0xFFF55965:sub_FFF55965
  FFF348EF  05641002          bsr.a   sub_FFF55953  ; XREF OUT: 0xFFF55953:sub_FFF55953
  FFF348F3  6111              cmp     #1, r1
  FFF348F5  10                beq.s   loc_FFF348FD  ; XREF OUT: 0xFFF348FD:loc_FFF348FD
  FFF348F6  75417B            mov.l   #7Bh, r1 ; '{'
  FFF348F9  04F47700          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF348FD:
  ; XREF IN: 0xFFF348F5(Code_Near_Jump)
  FFF348FD  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF34903  5852              movu.b  [r5], r2
  FFF34905  6601              mov.l   #0, r1
  FFF34907  05721002          bsr.a   sub_FFF55979  ; XREF OUT: 0xFFF55979:sub_FFF55979
  FFF3490B  6621              mov.l   #2, r1
  FFF3490D  3859FF            bra.w   sub_FFF34866  ; XREF OUT: 0xFFF34866:sub_FFF34866
