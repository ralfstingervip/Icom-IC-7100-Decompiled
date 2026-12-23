; ============================================================================
; Function: sub_18BA
; Address:  0x000018BA - 0x000018DC (size=34 bytes, chunks=1)
; ============================================================================

sub_18BA:
  000018BA  6A2800FF0660      mov.b   @byte_FF0660:32, r0l  ; XREF OUT: 0x00FF0660:byte_FF0660
  000018C0  6A2000FF0660      mov.b   @byte_FF0660:32, r0h  ; XREF OUT: 0x00FF0660:byte_FF0660
  000018C6  7208              bclr    #0, r0l
  000018C8  7238              bclr    #3, r0l
  000018CA  7000              bset    #0, r0h
  000018CC  7030              bset    #3, r0h
  000018CE  6AA800FF0660      mov.b   r0l, @byte_FF0660:32  ; XREF OUT: 0x00FF0660:byte_FF0660
  000018D4  6AA000FF0660      mov.b   r0h, @byte_FF0660:32  ; XREF OUT: 0x00FF0660:byte_FF0660
  000018DA  5470              rts
