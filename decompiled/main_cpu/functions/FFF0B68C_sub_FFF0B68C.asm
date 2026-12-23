; ============================================================================
; Function: sub_FFF0B68C
; Address:  0xFFF0B68C - 0xFFF0B6A4 (size=24 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
; ============================================================================

sub_FFF0B68C:
  ; XREF IN: 0xFFF7DC38(Data_Offset)
  FFF0B68C  7EA6              push.l  r6
  FFF0B68E  FB52C1D50000      mov.l   #byte_D5C1, r5  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF0B694  EF16              mov.l   r1, r6
  FFF0B696  B3D1              movu.b  0Eh[r5], r1
  FFF0B698  0531F300          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF0B69C  C361              mov.b   r1, [r6]
  FFF0B69E  716101            add     #1, r6, r1
  FFF0B6A1  3F6601            rtsd    #4, r6-r6
