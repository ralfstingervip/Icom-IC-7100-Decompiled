; ============================================================================
; Function: sub_24134
; Address:  0x00024134 - 0x00024152 (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0x000231E5 (sub_231C1) [Code_Near_Call]
; ============================================================================

sub_24134:
  ; XREF IN: 0x000231E5(Code_Near_Call)
  00024134  7C000F54          sub     #0Fh, T0, T1
  00024138  4693              bset    SATD
  0002413A  5C05              sfts    AC0, T1
  0002413C  ED121898          mov     dbl(mmap(@AC0H)), AC1  ; XREF OUT: 0x00000012:MMR_AC0H
  00024140  3C00              mov     #0, AC0
  00024142  7EFFFF00          or      #0FFFFh, AC0, AC0
  00024146  2401              add     AC0, AC1
  00024148  4692              bclr    SATD
  0002414A  7AFFFF0A          mov     #-1 << #16, AC0
  0002414E  2810              and     AC1, AC0
  00024150  4804              ret
