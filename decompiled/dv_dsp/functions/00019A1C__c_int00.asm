; ============================================================================
; Function: _c_int00
; Address:  0x00019A1C - 0x00019A50 (size=52 bytes, chunks=1)
; Callees (3):
;   -> 0x00019883 (_auto_init) [Code_Near_Call]
;   -> 0x000198D0 (sub_198D0) [Code_Near_Call]
;   -> 0x000199A2 (sub_199A2) [Code_Near_Call]
; ============================================================================

_c_int00:
  00019A1C  EC314E006300      amar    *(#word_C600), XSP  ; XREF OUT: 0x0000C600:word_C600
  00019A22  EC315E007000      amar    *(#word_E000), XSSP  ; XREF OUT: 0x0000E000:word_E000
  00019A28  F406F91F98        and     #0F91Fh, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  00019A2D  F506410098        or      #4100h, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  00019A32  F496FA0098        and     #0FA00h, mmap(@ST2_55)  ; XREF OUT: 0x00000096:MMR_ST2_55
  00019A37  F596800098        or      #8000h, mmap(@ST2_55)  ; XREF OUT: 0x00000096:MMR_ST2_55
  00019A3C  4656              bclr    SATA
  00019A3E  4617              bset    SMUL
  00019A40  4606              bclr    SST
  00019A42  6C019883          call    _auto_init  ; XREF OUT: 0x00019883:_auto_init
  00019A46  6C0198D0          call    sub_198D0  ; XREF OUT: 0x000198D0:sub_198D0
  00019A4A  3C19              mov     #1, AR1
  00019A4C  6C0199A2          call    sub_199A2  ; XREF OUT: 0x000199A2:sub_199A2
