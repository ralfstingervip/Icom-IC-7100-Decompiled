; ============================================================================
; Function: sub_FFF347B9
; Address:  0xFFF347B9 - 0xFFF347CD (size=20 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF4DFD2 (sub_FFF4DFD2) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF347B9:
  ; XREF IN: 0xFFF7FD20(Data_Offset)
  FFF347B9  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF347BF  5C45              movu.w  [r4], r5
  FFF347C1  6602              mov.l   #0, r2
  FFF347C3  5B51              movu.b  r5, r1
  FFF347C5  050D9801          bsr.a   sub_FFF4DFD2  ; XREF OUT: 0xFFF4DFD2:sub_FFF4DFD2
  FFF347C9  04A67700          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
