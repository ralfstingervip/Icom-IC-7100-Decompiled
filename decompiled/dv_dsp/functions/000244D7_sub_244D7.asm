; ============================================================================
; Function: sub_244D7
; Address:  0x000244D7 - 0x000244FA (size=35 bytes, chunks=1)
; Callers (4):
;   <- 0x00020BD6 (sub_20B31) [Code_Near_Call]
;   <- 0x00024A87 (sub_24A3C) [Code_Near_Call]
;   <- 0x0002952B (sub_29519) [Code_Near_Call]
;   <- 0x000297D0 (sub_29717) [Code_Near_Call]
; Callees (1):
;   -> 0x00024488 (sub_24488) [Code_Near_Call]
; ============================================================================

sub_244D7:
  ; XREF IN: 0x00020BD6(Code_Near_Call), 0x00024A87(Code_Near_Call), 0x0002952B(Code_Near_Call), 0x000297D0(Code_Near_Call)
  000244D7  4EFF              aadd    #-1, SP
  000244D9  228C              mov     AR0, AR4
  000244DB  42F5              sub     #0Fh, T1
  000244DD  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  000244E0  5240              mov     T0, hi(AC0)
  000244E2  5C05              sfts    AC0, T1
  000244E4  4008              add     #0, AR0
  000244E6  08FF9F            call    sub_24488  ; XREF OUT: 0x00024488:sub_24488
  000244E9  D8005C            sub     AR4, IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  000244EC  5C05              sfts    AC0, T1
  000244EE  ED120898          mov     dbl(mmap(@AC0H)), AC0  ; XREF OUT: 0x00000012:MMR_AC0H
  000244F2  540B              round   AC0
  000244F4  4404              mov     hi(AC0), T0
  000244F6  4E01              aadd    #1, SP
  000244F8  4804              ret
