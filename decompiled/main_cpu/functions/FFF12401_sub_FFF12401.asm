; ============================================================================
; Function: sub_FFF12401
; Address:  0xFFF12401 - 0xFFF12419 (size=24 bytes, chunks=1)
; ============================================================================

sub_FFF12401:
  FFF12401  FB42788D0000      mov.l   #byte_8D78, r4  ; XREF OUT: 0x00008D78:byte_8D78
  FFF12407  F84401            mov.b   #1, [r4]
  FFF1240A  FB42748D0000      mov.l   #byte_8D74, r4  ; XREF OUT: 0x00008D74:byte_8D74
  FFF12410  FB52798D0000      mov.l   #byte_8D79, r5  ; XREF OUT: 0x00008D79:byte_8D79
  FFF12416  E045              mov.l   [r4], [r5]
  FFF12418  02                rts
