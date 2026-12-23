; ============================================================================
; Function: sub_120A8
; Address:  0x000120A8 - 0x00012151 (size=169 bytes, chunks=1)
; Callers (1):
;   <- 0x00013804 (sub_133B3) [Code_Near_Call]
; ============================================================================

sub_120A8:
  ; XREF IN: 0x00013804(Code_Near_Call)
  000120A8  2243              mov     T0, AC3
  000120AA  2251              mov     T1, AC1
  000120AC  7A00000A          mov     #0 << #16, AC0
  000120B0  180323            and     #3, AC3, AC2
  000120B3  7E49F400          or      #49F4h, AC0, AC0
  000120B7  5020              sftl    AC2, #1
  000120B9  2420              add     AC2, AC0
  000120BB  900B              mov     AC0, XAR3
  000120BD  ED61BF            mov     dbl(*AR3), XAR3
  000120C0  EB31B5004A10      mov     XAR3, dbl(*(#dword_9420))  ; XREF OUT: 0x00009420:dword_9420
  000120C6  76FFFC93          bfxtr   #0FFFCh, AC3, AR1
  000120CA  7A00000A          mov     #0 << #16, AC0
  000120CE  180329            and     #3, AR1, AC2
  000120D1  7E49FA00          or      #49FAh, AC0, AC0
  000120D5  5020              sftl    AC2, #1
  000120D7  2420              add     AC2, AC0
  000120D9  900B              mov     AC0, XAR3
  000120DB  ED61BF            mov     dbl(*AR3), XAR3
  000120DE  EB31B5004A12      mov     XAR3, dbl(*(#dword_9424))  ; XREF OUT: 0x00009424:dword_9424
  000120E4  7A00000A          mov     #0 << #16, AC0
  000120E8  180321            and     #3, AC1, AC2
  000120EB  7E4A0000          or      #4A00h, AC0, AC0
  000120EF  5020              sftl    AC2, #1
  000120F1  2420              add     AC2, AC0
  000120F3  900B              mov     AC0, XAR3
  000120F5  ED61BF            mov     dbl(*AR3), XAR3
  000120F8  EB31B5004A14      mov     XAR3, dbl(*(#dword_9428))  ; XREF OUT: 0x00009428:dword_9428
  000120FE  7A00000A          mov     #0 << #16, AC0
  00012102  76FFFC91          bfxtr   #0FFFCh, AC1, AR1
  00012106  7E4A0600          or      #4A06h, AC0, AC0
  0001210A  180329            and     #3, AR1, AC2
  0001210D  5020              sftl    AC2, #1
  0001210F  2420              add     AC2, AC0
  00012111  900B              mov     AC0, XAR3
  00012113  ED61BF            mov     dbl(*AR3), XAR3
  00012116  EB31B5004A16      mov     XAR3, dbl(*(#dword_942C))  ; XREF OUT: 0x0000942C:dword_942C
  0001211C  76001091          bfxtr   #10h, AC1, AR1
  00012120  C931004A18        mov     AR1, *(#word_9430)  ; XREF OUT: 0x00009430:word_9430
  00012125  76002091          bfxtr   #20h, AC1, AR1 ; ' '
  00012129  C931004A19        mov     AR1, *(#word_9432)  ; XREF OUT: 0x00009432:word_9432
  0001212E  7A00000A          mov     #0 << #16, AC0
  00012132  181F11            and     #1Fh, AC1, AC1
  00012135  7E51E400          or      #51E4h, AC0, AC0
  00012139  2410              add     AC1, AC0
  0001213B  900B              mov     AC0, XAR3
  0001213D  A961              mov     *AR3, AR1
  0001213F  C931004A1A        mov     AR1, *(#word_9434)  ; XREF OUT: 0x00009434:word_9434
  00012144  EC31BE0181D8      amar    *(#word_303B0), XAR3  ; XREF OUT: 0x000303B0:word_303B0
  0001214A  4C0B              rpt     #0Bh
  0001214C  E66300            mov     #0, *AR3+
  0001214F  4804              ret
