; ============================================================================
; Function: _c_int00
; Address:  0x0000F2AA - 0x0000F2DE (size=52 bytes, chunks=1)
; Callees (3):
;   -> 0x0000F1D4 (_auto_init) [Code_Near_Call]
;   -> 0x0000F221 (sub_F221) [Code_Near_Call]
;   -> 0x0000F26C (sub_F26C) [Code_Near_Call]
; ============================================================================

_c_int00:
  0000F2AA  EC314E006400      amar    *(#word_C800), XSP  ; XREF OUT: 0x0000C800:word_C800
  0000F2B0  EC315E007000      amar    *(#sub_E000), XSSP  ; XREF OUT: 0x0000E000:sub_E000
  0000F2B6  F406F91F98        and     #0F91Fh, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  0000F2BB  F506410098        or      #4100h, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  0000F2C0  F496FA0098        and     #0FA00h, mmap(@ST2_55)  ; XREF OUT: 0x00000096:MMR_ST2_55
  0000F2C5  F596800098        or      #8000h, mmap(@ST2_55)  ; XREF OUT: 0x00000096:MMR_ST2_55
  0000F2CA  4656              bclr    SATA
  0000F2CC  4617              bset    SMUL
  0000F2CE  4606              bclr    SST
  0000F2D0  6C00F1D4          call    _auto_init  ; XREF OUT: 0x0000F1D4:_auto_init
  0000F2D4  6C00F221          call    sub_F221  ; XREF OUT: 0x0000F221:sub_F221
  0000F2D8  3C19              mov     #1, AR1
  0000F2DA  6C00F26C          call    sub_F26C  ; XREF OUT: 0x0000F26C:sub_F26C
