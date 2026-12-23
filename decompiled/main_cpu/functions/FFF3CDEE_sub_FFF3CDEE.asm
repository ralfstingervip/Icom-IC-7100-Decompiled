; ============================================================================
; Function: sub_FFF3CDEE
; Address:  0xFFF3CDEE - 0xFFF3CE13 (size=37 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3D0BA (sub_FFF3D0BA) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF3CDEE:
  ; XREF IN: 0xFFF3CDD6(Data_Offset)
  FFF3CDEE  FB5228D90000      mov.l   #byte_D928, r5  ; XREF OUT: 0x0000D928:byte_D928
  FFF3CDF4  5853              movu.b  [r5], r3
  FFF3CDF6  FB428072F8FF      mov.l   #unk_FFF87280, r4  ; XREF OUT: 0xFFF87280:unk_FFF87280
  FFF3CDFC  6C53              shll    #5, r3
  FFF3CDFE  4B34              add     r3, r4
  FFF3CE00  EC41              mov.l   [r4], r1
  FFF3CE02  B143              movu.b  4[r4], r3
  FFF3CE04  714208            add     #8, r4, r2
  FFF3CE07  7F8F              smovf
  FFF3CE09  39B102            bsr.w   sub_FFF3D0BA  ; XREF OUT: 0xFFF3D0BA:sub_FFF3D0BA
  FFF3CE0C  05D925FD          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
  FFF3CE10  6631              mov.l   #3, r1
  FFF3CE12  02                rts
