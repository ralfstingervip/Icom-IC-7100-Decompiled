; ============================================================================
; Function: sub_FFF4F944
; Address:  0xFFF4F944 - 0xFFF4F96C (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF117DB (sub_FFF1178D) [Code_Near_Call]
; ============================================================================

sub_FFF4F944:
  ; XREF IN: 0xFFF117DB(Code_Near_Call)
  FFF4F944  FB52303E0000      mov.l   #byte_3E30, r5  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4F94A  F15601            bset    #6, 1[r5].b
  FFF4F94D  FB52383E0000      mov.l   #byte_3E38, r5  ; XREF OUT: 0x00003E38:byte_3E38
  FFF4F953  F15601            bset    #6, 1[r5].b
  FFF4F956  FB42C43F0000      mov.l   #byte_3FC4, r4  ; XREF OUT: 0x00003FC4:byte_3FC4
  FFF4F95C  EF12              mov.l   r1, r2
  FFF4F95E  F84400            mov.b   #0, [r4]
  FFF4F961  FB12B5E80000      mov.l   #byte_E8B5, r1  ; XREF OUT: 0x0000E8B5:byte_E8B5
  FFF4F967  6683              mov.l   #8, r3
  FFF4F969  7F8F              smovf
  FFF4F96B  02                rts
