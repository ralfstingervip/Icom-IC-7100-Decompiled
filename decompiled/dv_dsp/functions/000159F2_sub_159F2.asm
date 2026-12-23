; ============================================================================
; Function: sub_159F2
; Address:  0x000159F2 - 0x000159F9 (size=7 bytes, chunks=1)
; Callers (2):
;   <- 0x000148F8 (sub_1486F) [Code_Near_Call]
;   <- 0x00015E78 (isr_PROG0_I2S0_TX) [Code_Near_Call]
; ============================================================================

sub_159F2:
  ; XREF IN: 0x000148F8(Code_Near_Call), 0x00015E78(Code_Near_Call)
  000159F2  A4310049EB        mov     *(#word_93D6), T0  ; XREF OUT: 0x000093D6:word_93D6
  000159F7  4804              ret
