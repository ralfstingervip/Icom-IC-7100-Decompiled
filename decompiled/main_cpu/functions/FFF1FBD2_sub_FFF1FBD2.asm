; ============================================================================
; Function: sub_FFF1FBD2
; Address:  0xFFF1FBD2 - 0xFFF1FBF0 (size=30 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3BDDB (sub_FFF3BDDB) [Code_Near_Call]
;   -> 0xFFF2CA1E (sub_FFF2CA1E) [Code_Near_Call]
; ============================================================================

sub_FFF1FBD2:
  ; XREF IN: 0xFFF7F774(Data_Offset)
  FFF1FBD2  7EA6              push.l  r6
  FFF1FBD4  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1FBDA  B959              movu.w  0Ah[r5], r1
  FFF1FBDC  6646              mov.l   #4, r6
  FFF1FBDE  05FDC101          bsr.a   sub_FFF3BDDB  ; XREF OUT: 0xFFF3BDDB:sub_FFF3BDDB
  FFF1FBE2  6101              cmp     #0, r1
  FFF1FBE4  17                beq.s   loc_FFF1FBEB  ; XREF OUT: 0xFFF1FBEB:loc_FFF1FBEB
  FFF1FBE5  0539CE00          bsr.a   sub_FFF2CA1E  ; XREF OUT: 0xFFF2CA1E:sub_FFF2CA1E
  FFF1FBE9  EF16              mov.l   r1, r6
loc_FFF1FBEB:
  ; XREF IN: 0xFFF1FBE4(Code_Near_Jump)
  FFF1FBEB  EF61              mov.l   r6, r1
  FFF1FBED  3F6601            rtsd    #4, r6-r6
