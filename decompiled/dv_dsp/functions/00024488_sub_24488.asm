; ============================================================================
; Function: sub_24488
; Address:  0x00024488 - 0x000244D7 (size=79 bytes, chunks=1)
; Callers (3):
;   <- 0x000244E6 (sub_244D7) [Code_Near_Call]
;   <- 0x000247CA (sub_24778) [Code_Near_Call]
;   <- 0x0002A157 (sub_2A0EB) [Code_Near_Call]
; ============================================================================

sub_24488:
  ; XREF IN: 0x000244E6(Code_Near_Call), 0x000247CA(Code_Near_Call), 0x0002A157(Code_Near_Call)
  00024488  4409              mov     hi(AC0), AR1
  0002448A  2292              mov     AR1, AC2
  0002448C  10A510            sfts    AC2, #16
  0002448F  2620              sub     AC2, AC0
  00024491  EC31BE00C648      amar    *(#word_18C90), XAR3  ; XREF OUT: 0x00018C90:word_18C90
  00024497  10053F            sfts    AC0, #-1
  0002449A  4763              || bset FRCT
  0002449C  2205              mov     AC0, T1
  0002449E  D36355            mpymr   *AR3+, T1, AC1
  000244A1  10553D            sfts    AC1, #-3
  000244A4  DE6354            add     *AR3+ << #16, AC1
  000244A7  5855              mpyr    T1, AC1
  000244A9  10553D            sfts    AC1, #-3
  000244AC  B263              mov     *AR3+ << #16, AC2
  000244AE  10A53F            sfts    AC2, #-1
  000244B1  2421              add     AC2, AC1
  000244B3  5855              mpyr    T1, AC1
  000244B5  10553E            sfts    AC1, #-2
  000244B8  B263              mov     *AR3+ << #16, AC2
  000244BA  10A53F            sfts    AC2, #-1
  000244BD  2421              add     AC2, AC1
  000244BF  5855              mpyr    T1, AC1
  000244C1  10553F            sfts    AC1, #-1
  000244C4  DE6354            add     *AR3+ << #16, AC1
  000244C7  5855              mpyr    T1, AC1
  000244C9  10553F            sfts    AC1, #-1
  000244CC  DE6344            add     *AR3+ << #16, AC1, AC0
  000244CF  4019              add     #1, AR1
  000244D1  C901              mov     AR1, *AR0
  000244D3  4762              || bclr FRCT
  000244D5  4804              ret
