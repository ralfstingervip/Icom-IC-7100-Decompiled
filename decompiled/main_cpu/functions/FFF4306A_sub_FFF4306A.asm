; ============================================================================
; Function: sub_FFF4306A
; Address:  0xFFF4306A - 0xFFF43084 (size=26 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF79C3D (sub_FFF79C3D) [Code_Near_Call]
;   -> 0xFFF005DC (sub_FFF005DB) [Code_Near_Call]
;   -> 0xFFF430F9 (sub_FFF430F9) [Code_Near_Call]
; ============================================================================

sub_FFF4306A:
  ; XREF IN: 0xFFF4307D(Code_Near_Jump), 0xFFF43082(Code_Near_Jump)
  FFF4306A  05D36B03          bsr.a   sub_FFF79C3D  ; XREF OUT: 0xFFF79C3D:sub_FFF79C3D
  FFF4306E  FB42E8DA0000      mov.l   #byte_DAE8, r4  ; XREF OUT: 0x0000DAE8:byte_DAE8
  FFF43074  5845              movu.b  [r4], r5
  FFF43076  6105              cmp     #0, r5
  FFF43078  17                beq.s   loc_FFF4307F  ; XREF OUT: 0xFFF4307F:loc_FFF4307F
  FFF43079  0563D5FB          bsr.a   loc_FFF005DC  ; XREF OUT: 0xFFF005DC:loc_FFF005DC
  FFF4307D  2EED              bra.b   sub_FFF4306A  ; XREF OUT: 0xFFF4306A:sub_FFF4306A
loc_FFF4307F:
  ; XREF IN: 0xFFF43078(Code_Near_Jump)
  FFF4307F  397A00            bsr.w   sub_FFF430F9  ; XREF OUT: 0xFFF430F9:sub_FFF430F9
  FFF43082  2EE8              bra.b   sub_FFF4306A  ; XREF OUT: 0xFFF4306A:sub_FFF4306A
