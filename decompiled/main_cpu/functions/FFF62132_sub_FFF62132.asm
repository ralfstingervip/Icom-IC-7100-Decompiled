; ============================================================================
; Function: sub_FFF62132
; Address:  0xFFF62132 - 0xFFF6215A (size=40 bytes, chunks=1)
; ============================================================================

sub_FFF62132:
  FFF62132  FB128C160100      mov.l   #byte_1168C, r1  ; XREF OUT: 0x0001168C:byte_1168C
  FFF62138  6683              mov.l   #8, r3
  FFF6213A  754220            mov.l   #20h, r2 ; ' '
  FFF6213D  7F88              sstr.b
  FFF6213F  FB1294160100      mov.l   #byte_11694, r1  ; XREF OUT: 0x00011694:byte_11694
  FFF62145  6683              mov.l   #8, r3
  FFF62147  754220            mov.l   #20h, r2 ; ' '
  FFF6214A  7F88              sstr.b
  FFF6214C  FB129C160100      mov.l   #byte_1169C, r1  ; XREF OUT: 0x0001169C:byte_1169C
  FFF62152  6683              mov.l   #8, r3
  FFF62154  754220            mov.l   #20h, r2 ; ' '
  FFF62157  7F88              sstr.b
  FFF62159  02                rts
