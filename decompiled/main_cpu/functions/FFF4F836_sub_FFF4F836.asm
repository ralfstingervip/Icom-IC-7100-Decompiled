; ============================================================================
; Function: sub_FFF4F836
; Address:  0xFFF4F836 - 0xFFF4F869 (size=51 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4B4E2 (sub_FFF4B46E) [Code_Near_Call]
;   <- 0xFFF50DBD (sub_FFF50D34) [Code_Near_Call]
;   <- 0xFFF538DD (sub_FFF537EE) [Code_Near_Call]
; ============================================================================

sub_FFF4F836:
  ; XREF IN: 0xFFF4B4E2(Code_Near_Call), 0xFFF50DBD(Code_Near_Call), 0xFFF538DD(Code_Near_Call)
  FFF4F836  FB52303E0000      mov.l   #byte_3E30, r5  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4F83C  F051              bset    #1, [r5].b
  FFF4F83E  FB52383E0000      mov.l   #byte_3E38, r5  ; XREF OUT: 0x00003E38:byte_3E38
  FFF4F844  F051              bset    #1, [r5].b
  FFF4F846  6605              mov.l   #0, r5
  FFF4F848  FB42243F0000      mov.l   #byte_3F24, r4  ; XREF OUT: 0x00003F24:byte_3F24
  FFF4F84E  C345              mov.b   r5, [r4]
  FFF4F850  FB42283F0000      mov.l   #byte_3F28, r4  ; XREF OUT: 0x00003F28:byte_3F28
  FFF4F856  C345              mov.b   r5, [r4]
  FFF4F858  FB422C3F0000      mov.l   #byte_3F2C, r4  ; XREF OUT: 0x00003F2C:byte_3F2C
  FFF4F85E  C345              mov.b   r5, [r4]
  FFF4F860  FB42303F0000      mov.l   #byte_3F30, r4  ; XREF OUT: 0x00003F30:byte_3F30
  FFF4F866  C345              mov.b   r5, [r4]
  FFF4F868  02                rts
