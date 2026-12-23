; ============================================================================
; Function: sub_FFE588
; Address:  0x00FFE588 - 0x00FFE5AA (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0x00FFE468 (sub_FFE458) [Code_Near_Call]
; ============================================================================

sub_FFE588:
  ; XREF IN: 0x00FFE468(Code_Near_Call)
  00FFE588  6A2800FF0660      mov.b   @byte_FF0660:32, r0l  ; XREF OUT: 0x00FF0660:byte_FF0660
  00FFE58E  6A2000FF0660      mov.b   @byte_FF0660:32, r0h  ; XREF OUT: 0x00FF0660:byte_FF0660
  00FFE594  7208              bclr    #0, r0l
  00FFE596  7238              bclr    #3, r0l
  00FFE598  7000              bset    #0, r0h
  00FFE59A  7030              bset    #3, r0h
  00FFE59C  6AA800FF0660      mov.b   r0l, @byte_FF0660:32  ; XREF OUT: 0x00FF0660:byte_FF0660
  00FFE5A2  6AA000FF0660      mov.b   r0h, @byte_FF0660:32  ; XREF OUT: 0x00FF0660:byte_FF0660
  00FFE5A8  5470              rts
