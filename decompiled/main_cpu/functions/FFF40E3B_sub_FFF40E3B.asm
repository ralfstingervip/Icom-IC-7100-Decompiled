; ============================================================================
; Function: sub_FFF40E3B
; Address:  0xFFF40E3B - 0xFFF40E55 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40F12 (sub_FFF40E55) [Code_Near_Call]
; ============================================================================

sub_FFF40E3B:
  ; XREF IN: 0xFFF40F12(Code_Near_Call)
  FFF40E3B  5B11              movu.b  r1, r1
  FFF40E3D  FB42340A0000      mov.l   #byte_A34, r4  ; XREF OUT: 0x00000A34:byte_A34
  FFF40E43  45414F            cmp     4Fh[r4], r1
  FFF40E46  2806              bge.b   loc_FFF40E4C  ; XREF OUT: 0xFFF40E4C:loc_FFF40E4C
  FFF40E48  3C4100            mov.b   #0, 1[r4]
  FFF40E4B  02                rts
loc_FFF40E4C:
  ; XREF IN: 0xFFF40E46(Code_Near_Jump)
  FFF40E4C  45414E            cmp     4Eh[r4], r1
  FFF40E4F  2B05              ble.b   loc_FFF40E54  ; XREF OUT: 0xFFF40E54:loc_FFF40E54
  FFF40E51  3C4101            mov.b   #1, 1[r4]
loc_FFF40E54:
  ; XREF IN: 0xFFF40E4F(Code_Near_Jump)
  FFF40E54  02                rts
