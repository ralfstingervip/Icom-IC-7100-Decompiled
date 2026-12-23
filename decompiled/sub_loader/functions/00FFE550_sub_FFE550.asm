; ============================================================================
; Function: sub_FFE550
; Address:  0x00FFE550 - 0x00FFE562 (size=18 bytes, chunks=1)
; ============================================================================

sub_FFE550:
  00FFE550  6A2000FF0660      mov.b   @byte_FF0660:32, r0h  ; XREF OUT: 0x00FF0660:byte_FF0660
  00FFE556  7010              bset    #1, r0h
  00FFE558  7020              bset    #2, r0h
  00FFE55A  6AA000FF0660      mov.b   r0h, @byte_FF0660:32  ; XREF OUT: 0x00FF0660:byte_FF0660
  00FFE560  5470              rts
