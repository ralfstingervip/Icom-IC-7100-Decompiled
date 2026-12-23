; ============================================================================
; Function: sub_FFF4DF46
; Address:  0xFFF4DF46 - 0xFFF4DF5F (size=25 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4DF2A (sub_FFF4DF2A) [Code_Near_Call]
; ============================================================================

sub_FFF4DF46:
  ; XREF IN: 0xFFF4DF72(Data_Offset)
  FFF4DF46  7EA6              push.l  r6
  FFF4DF48  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF4DF4E  5C45              movu.w  [r4], r5
  FFF4DF50  EF26              mov.l   r2, r6
  FFF4DF52  5B52              movu.b  r5, r2
  FFF4DF54  39D6FF            bsr.w   sub_FFF4DF2A  ; XREF OUT: 0xFFF4DF2A:sub_FFF4DF2A
  FFF4DF57  F86404            mov.b   #4, [r6]
  FFF4DF5A  6611              mov.l   #1, r1
  FFF4DF5C  3F6601            rtsd    #4, r6-r6
