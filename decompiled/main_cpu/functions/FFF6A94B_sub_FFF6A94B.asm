; ============================================================================
; Function: sub_FFF6A94B
; Address:  0xFFF6A94B - 0xFFF6A95A (size=15 bytes, chunks=1)
; ============================================================================

sub_FFF6A94B:
  ; XREF IN: 0xFFF6AD50(Data_Offset)
  FFF6A94B  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6A951  F84434            mov.b   #34h, [r4] ; '4'
  FFF6A954  F81401            mov.b   #1, [r1]
  FFF6A957  6621              mov.l   #2, r1
  FFF6A959  02                rts
