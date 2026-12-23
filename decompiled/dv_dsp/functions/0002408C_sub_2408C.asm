; ============================================================================
; Function: sub_2408C
; Address:  0x0002408C - 0x000240A9 (size=29 bytes, chunks=1)
; Callees (1):
;   -> 0x00024059 (sub_24059) [Code_Near_Call]
; ============================================================================

sub_2408C:
  0002408C  4EFF              aadd    #-1, SP
  0002408E  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00024091  C400              mov     T0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00024093  08FFC1            call    sub_24059  ; XREF OUT: 0x00024059:sub_24059
  00024096  235C              || mov T1, AR4
  00024098  D8005C            sub     AR4, IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  0002409B  5C05              sfts    AC0, T1
  0002409D  ED120898          mov     dbl(mmap(@AC0H)), AC0  ; XREF OUT: 0x00000012:MMR_AC0H
  000240A1  540B              round   AC0
  000240A3  4404              mov     hi(AC0), T0
  000240A5  4E01              aadd    #1, SP
  000240A7  4804              ret
