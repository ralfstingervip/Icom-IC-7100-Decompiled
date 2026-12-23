; ============================================================================
; Function: sub_FFF0EC55
; Address:  0xFFF0EC55 - 0xFFF0EC74 (size=31 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0EDBA (sub_FFF0EC95) [Code_Near_Call]
;   <- 0xFFF0EDBF (sub_FFF0EC95) [Code_Near_Call]
;   <- 0xFFF0EDF5 (sub_FFF0EC95) [Code_Near_Call]
;   <- 0xFFF0EE10 (sub_FFF0EC95) [Code_Near_Call]
; ============================================================================

sub_FFF0EC55:
  ; XREF IN: 0xFFF0EDBA(Code_Near_Call), 0xFFF0EDBF(Code_Near_Call), 0xFFF0EDF5(Code_Near_Call), 0xFFF0EE10(Code_Near_Call)
  FFF0EC55  FB32088D0000      mov.l   #byte_8D08, r3  ; XREF OUT: 0x00008D08:byte_8D08
  FFF0EC5B  B135              movu.b  4[r3], r5
  FFF0EC5D  FB42088D0000      mov.l   #byte_8D08, r4  ; XREF OUT: 0x00008D08:byte_8D08
  FFF0EC63  FE0541            mov.b   r1, [r5, r4]
  FFF0EC66  6215              add     #1, r5
  FFF0EC68  8135              mov.b   r5, 4[r3]
  FFF0EC6A  5B55              movu.b  r5, r5
  FFF0EC6C  6145              cmp     #4, r5
  FFF0EC6E  2305              bltu.b  loc_FFF0EC73  ; XREF OUT: 0xFFF0EC73:loc_FFF0EC73
  FFF0EC70  3C3400            mov.b   #0, 4[r3]
loc_FFF0EC73:
  ; XREF IN: 0xFFF0EC6E(Code_Near_Jump)
  FFF0EC73  02                rts
