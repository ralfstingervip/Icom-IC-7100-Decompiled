; ============================================================================
; Function: sub_19963
; Address:  0x00019963 - 0x000199A2 (size=63 bytes, chunks=1)
; Callers (1):
;   <- 0x000100AB (sub_10046) [Code_Near_Call]
; ============================================================================

sub_19963:
  ; XREF IN: 0x000100AB(Code_Near_Call)
  00019963  DF400598          mov     uns(mmap(@T0)), AC0  ; XREF OUT: 0x00000040:MMR_T0
  00019967  EC01AE            amar    *AR0, XAR2
  0001996A  6F051824          bccu    loc_19992, AC0 < #18h  ; XREF OUT: 0x00019992:loc_19992
  0001996E  228B              mov     AR0, AR3
  00019970  2A9B              or      AR1, AR3
  00019972  1801BB            and     #1, AR3, AR3
  00019975  041B1A            bcc     loc_19992, AR3 != #0  ; XREF OUT: 0x00019992:loc_19992
  00019978  5001              sftl    AC0, #-1
  0001997A  190150            || and #1, AC0, T1
  0001997D  4210              sub     #1, AC0
  0001997F  64A0              bcc     loc_1998A, AC0 < #0  ; XREF OUT: 0x0001998A:loc_1998A
  00019981  DC100398          mov     mmap(@AC0L), CSR  ; XREF OUT: 0x00000010:MMR_AC0L
  00019985  4800              rpt     CSR
  00019987  802510            mov     dbl(*AR1+), dbl(*AR2+)
loc_1998A:
  ; XREF IN: 0x0001997F(Code_Near_Jump)
  0001998A  020500            retcc   T1 == #0
  0001998D  802104            mov     *AR1, *AR2
  00019990  4804              ret
loc_19992:
  ; XREF IN: 0x0001996A(Code_Near_Jump), 0x00019975(Code_Near_Jump)
  00019992  020000            retcc   AC0 == #0
  00019995  4310              || sub #1, AC0
  00019997  DC100398          mov     mmap(@AC0L), CSR  ; XREF OUT: 0x00000010:MMR_AC0L
  0001999B  4800              rpt     CSR
  0001999D  802514            mov     *AR1+, *AR2+
  000199A0  4804              ret
