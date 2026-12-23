; ============================================================================
; Function: sub_FFF79C21
; Address:  0xFFF79C21 - 0xFFF79C3D (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BE75 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF79C21:
  ; XREF IN: 0xFFF1BE75(Code_Near_Call)
  FFF79C21  FB42EE880000      mov.l   #byte_88EE, r4  ; XREF OUT: 0x000088EE:byte_88EE
  FFF79C27  F84500            mov.w   #0, [r4]
  FFF79C2A  FB42EC880000      mov.l   #byte_88EC, r4  ; XREF OUT: 0x000088EC:byte_88EC
  FFF79C30  F84504            mov.w   #4, [r4]
  FFF79C33  FB427B320100      mov.l   #byte_1327B, r4  ; XREF OUT: 0x0001327B:byte_1327B
  FFF79C39  F84400            mov.b   #0, [r4]
  FFF79C3C  02                rts
