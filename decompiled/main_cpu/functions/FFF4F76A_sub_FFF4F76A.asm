; ============================================================================
; Function: sub_FFF4F76A
; Address:  0xFFF4F76A - 0xFFF4F790 (size=38 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4D5B8 (sub_FFF4D5B8) [Code_Near_Jump]
; ============================================================================

sub_FFF4F76A:
  ; XREF IN: 0xFFF4D5B8(Code_Near_Jump)
  FFF4F76A  FB52303E0000      mov.l   #byte_3E30, r5  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4F770  F055              bset    #5, [r5].b
  FFF4F772  FB52383E0000      mov.l   #byte_3E38, r5  ; XREF OUT: 0x00003E38:byte_3E38
  FFF4F778  F055              bset    #5, [r5].b
  FFF4F77A  FB42443E0000      mov.l   #byte_3E44, r4  ; XREF OUT: 0x00003E44:byte_3E44
  FFF4F780  EF12              mov.l   r1, r2
  FFF4F782  F84400            mov.b   #0, [r4]
  FFF4F785  FB12ADE80000      mov.l   #byte_E8AD, r1  ; XREF OUT: 0x0000E8AD:byte_E8AD
  FFF4F78B  6683              mov.l   #8, r3
  FFF4F78D  7F8F              smovf
  FFF4F78F  02                rts
