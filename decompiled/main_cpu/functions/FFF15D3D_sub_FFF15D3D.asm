; ============================================================================
; Function: sub_FFF15D3D
; Address:  0xFFF15D3D - 0xFFF15D58 (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF15CA1 (sub_FFF15C65) [Code_Near_Call]
; ============================================================================

sub_FFF15D3D:
  ; XREF IN: 0xFFF15CA1(Code_Near_Call)
  FFF15D3D  EF15              mov.l   r1, r5
  FFF15D3F  FB1250050000      mov.l   #byte_550, r1  ; XREF OUT: 0x00000550:byte_550
  FFF15D45  4912A6            add     0A6h[r1], r2
  FFF15D48  6212              add     #1, r2
  FFF15D4A  5B23              movu.b  r2, r3
  FFF15D4C  5B55              movu.b  r5, r5
  FFF15D4E  4753              cmp     r5, r3
  FFF15D50  2904              blt.b   loc_FFF15D54  ; XREF OUT: 0xFFF15D54:loc_FFF15D54
  FFF15D52  6603              mov.l   #0, r3
loc_FFF15D54:
  ; XREF IN: 0xFFF15D50(Code_Near_Jump)
  FFF15D54  C713A6            mov.b   r3, 0A6h[r1]
  FFF15D57  02                rts
