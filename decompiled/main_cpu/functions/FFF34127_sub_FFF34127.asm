; ============================================================================
; Function: sub_FFF34127
; Address:  0xFFF34127 - 0xFFF3413B (size=20 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2ACDD (sub_FFF2ACDD) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF34127:
  ; XREF IN: 0xFFF7FAEC(Data_Offset)
  FFF34127  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF3412D  5C45              movu.w  [r4], r5
  FFF3412F  6215              add     #1, r5
  FFF34131  5B51              movu.b  r5, r1
  FFF34133  05AA6BFF          bsr.a   sub_FFF2ACDD  ; XREF OUT: 0xFFF2ACDD:sub_FFF2ACDD
  FFF34137  04387E00          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
