; ============================================================================
; Function: sub_FFE53E
; Address:  0x00FFE53E - 0x00FFE550 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0x00FFE116 (SubLoader_Entry) [Code_Near_Call]
; ============================================================================

sub_FFE53E:
  ; XREF IN: 0x00FFE116(Code_Near_Call)
  00FFE53E  6A2000FF0660      mov.b   @byte_FF0660:32, r0h  ; XREF OUT: 0x00FF0660:byte_FF0660
  00FFE544  7210              bclr    #1, r0h
  00FFE546  7020              bset    #2, r0h
  00FFE548  6AA000FF0660      mov.b   r0h, @byte_FF0660:32  ; XREF OUT: 0x00FF0660:byte_FF0660
  00FFE54E  5470              rts
