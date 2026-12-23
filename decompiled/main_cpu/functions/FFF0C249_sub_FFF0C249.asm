; ============================================================================
; Function: sub_FFF0C249
; Address:  0xFFF0C249 - 0xFFF0C2B3 (size=106 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0C1E9 (sub_FFF0C1E9) [Code_Near_Call]
;   <- 0xFFF0C1FC (sub_FFF0C1FC) [Code_Near_Call]
;   <- 0xFFF0D3A5 (sub_FFF0D353) [Code_Near_Call]
;   <- 0xFFF1B957 (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF0C249:
  ; XREF IN: 0xFFF0C1E9(Code_Near_Call), 0xFFF0C1FC(Code_Near_Call), 0xFFF0D3A5(Code_Near_Call), 0xFFF1B957(Code_Near_Call)
  FFF0C249  FB1274030000      mov.l   #byte_374, r1  ; XREF OUT: 0x00000374:byte_374
  FFF0C24F  754318            mov.l   #18h, r3
  FFF0C252  6602              mov.l   #0, r2
  FFF0C254  7F88              sstr.b
  FFF0C256  6605              mov.l   #0, r5
  FFF0C258  FB42A4020000      mov.l   #byte_2A4, r4  ; XREF OUT: 0x000002A4:byte_2A4
  FFF0C25E  A04D              mov.l   r5, 4[r4]
  FFF0C260  FB426F8B0000      mov.l   #byte_8B6F, r4  ; XREF OUT: 0x00008B6F:byte_8B6F
  FFF0C266  C345              mov.b   r5, [r4]
  FFF0C268  FB42708B0000      mov.l   #byte_8B70, r4  ; XREF OUT: 0x00008B70:byte_8B70
  FFF0C26E  C345              mov.b   r5, [r4]
  FFF0C270  FB42718B0000      mov.l   #byte_8B71, r4  ; XREF OUT: 0x00008B71:byte_8B71
  FFF0C276  C345              mov.b   r5, [r4]
  FFF0C278  FB42C58B0000      mov.l   #byte_8BC5, r4  ; XREF OUT: 0x00008BC5:byte_8BC5
  FFF0C27E  C345              mov.b   r5, [r4]
  FFF0C280  FB42C68B0000      mov.l   #byte_8BC6, r4  ; XREF OUT: 0x00008BC6:byte_8BC6
  FFF0C286  F844FF            mov.b   #-1, [r4]
  FFF0C289  FB4208040000      mov.l   #byte_408, r4  ; XREF OUT: 0x00000408:byte_408
  FFF0C28F  E345              mov.l   r5, [r4]
  FFF0C291  FB42C88A0000      mov.l   #byte_8AC8, r4  ; XREF OUT: 0x00008AC8:byte_8AC8
  FFF0C297  C345              mov.b   r5, [r4]
  FFF0C299  FB42C38A0000      mov.l   #byte_8AC3, r4  ; XREF OUT: 0x00008AC3:byte_8AC3
  FFF0C29F  C345              mov.b   r5, [r4]
  FFF0C2A1  FB42C68A0000      mov.l   #byte_8AC6, r4  ; XREF OUT: 0x00008AC6:byte_8AC6
  FFF0C2A7  C345              mov.b   r5, [r4]
  FFF0C2A9  FB4200040000      mov.l   #byte_400, r4  ; XREF OUT: 0x00000400:byte_400
  FFF0C2AF  F846FF            mov.l   #-1, [r4]
  FFF0C2B2  02                rts
