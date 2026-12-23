; ============================================================================
; Function: sub_FFF3587F
; Address:  0xFFF3587F - 0xFFF358AA (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF65FA8 (sub_FFF65F8D) [Code_Near_Call]
; ============================================================================

sub_FFF3587F:
  ; XREF IN: 0xFFF65FA8(Code_Near_Call)
  FFF3587F  6602              mov.l   #0, r2
  FFF35881  FB423A340000      mov.l   #byte_343A, r4  ; XREF OUT: 0x0000343A:byte_343A
  FFF35887  D342              mov.w   r2, [r4]
  FFF35889  FB428FB10000      mov.l   #byte_B18F, r4  ; XREF OUT: 0x0000B18F:byte_B18F
  FFF3588F  804A              mov.b   r2, 1[r4]
  FFF35891  80C2              mov.b   r2, 2[r4]
  FFF35893  FB42BEB10000      mov.l   #byte_B1BE, r4  ; XREF OUT: 0x0000B1BE:byte_B1BE
  FFF35899  F849FFFF          mov.w   #-1, [r4]
  FFF3589D  FB123E690000      mov.l   #byte_693E, r1  ; XREF OUT: 0x0000693E:byte_693E
  FFF358A3  FB3A401F          mov.l   #1F40h, r3
  FFF358A7  7F88              sstr.b
  FFF358A9  02                rts
