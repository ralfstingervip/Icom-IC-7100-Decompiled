; ============================================================================
; Function: isr_PROG2_3_I2S1
; Address:  0x0001668A - 0x000167A6 (size=284 bytes, chunks=1)
; ============================================================================

isr_PROG2_3_I2S1:
  0001668A  F406F91F98        and     #0F91Fh, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  0001668F  F506410098        or      #4100h, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  00016694  46F5              bset    ARMS
  00016696  4604              bclr    AR0LC
  00016698  4614              bclr    AR1LC
  0001669A  4624              bclr    AR2LC
  0001669C  4634              bclr    AR3LC
  0001669E  4644              bclr    AR4LC
  000166A0  4654              bclr    AR5LC
  000166A2  4664              bclr    AR6LC
  000166A4  4674              bclr    AR7LC
  000166A6  4684              bclr    CDPLC
  000166A8  B50898            psh     mmap(@ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  000166AB  5007              psh     dbl(AC0)
  000166AD  B51498            psh     mmap(@AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  000166B0  5017              psh     dbl(AC1)
  000166B2  B51A98            psh     mmap(@AC1G)  ; XREF OUT: 0x0000001A:MMR_AC1G
  000166B5  5095              pshboth XAR1
  000166B7  50A5              pshboth XAR2
  000166B9  50B5              pshboth XAR3
  000166BB  50C5              pshboth XAR4
  000166BD  AA513518          mov     port(#3518h), AR2
  000166C1  E651053518        mov     #5, port(#3518h)
  000166C6  A9511C15          mov     port(#1C15h), AR1
  000166CA  EC0090            bset    @0, AR1
  000166CD  C9511C15          mov     AR1, port(#1C15h)
  000166D1  EC04A8            btst    @2, AR2, TC1
  000166D4  047459            bcc     loc_16730, !TC1  ; XREF OUT: 0x00016730:loc_16730
  000166D7  A951353C          mov     port(#353Ch), AR1
  000166DB  18FFC9            and     #0FFh, AR1, AR4
  000166DE  A931002DFB        mov     *(#word_5BF6), AR1  ; XREF OUT: 0x00005BF6:word_5BF6
  000166E3  7D0FFF99          and     #0FFFh, AR1, AR1
  000166E7  7A00000A          mov     #0 << #16, AC0
  000166EB  7DFFFF19          and     #0FFFFh, AR1, AC1
  000166EF  7E2DFF00          or      #2DFFh, AC0, AC0
  000166F3  2410              add     AC1, AC0
  000166F5  900B              mov     AC0, XAR3
  000166F7  4656              bclr    SATA
  000166F9  4019              add     #1, AR1
  000166FB  7D0FFF99          and     #0FFFh, AR1, AR1
  000166FF  CC61              mov     AR4, *AR3
  00016701  C931002DFB        mov     AR1, *(#word_5BF6)  ; XREF OUT: 0x00005BF6:word_5BF6
  00016706  F0310001003EFF    cmp     *(#word_7DFE) == #1, TC1  ; XREF OUT: 0x00007DFE:word_7DFE
  0001670D  047420            bcc     loc_16730, !TC1  ; XREF OUT: 0x00016730:loc_16730
  00016710  F731FFFF003F00    add     #-1, *(#word_7E00)  ; XREF OUT: 0x00007E00:word_7E00
  00016717  A931003F00        mov     *(#word_7E00), AR1  ; XREF OUT: 0x00007E00:word_7E00
  0001671C  041911            bcc     loc_16730, AR1 != #0  ; XREF OUT: 0x00016730:loc_16730
  0001671F  E63100003EFF      mov     #0, *(#word_7DFE)  ; XREF OUT: 0x00007DFE:word_7DFE
  00016725  A9511C0A          mov     port(#1C0Ah), AR1
  00016729  EC1E92            bclr    @0Fh, AR1
  0001672C  C9511C0A          mov     AR1, port(#1C0Ah)
loc_16730:
  ; XREF IN: 0x000166D4(Code_Near_Jump), 0x0001670D(Code_Near_Jump), 0x0001671C(Code_Near_Jump)
  00016730  EC00A8            btst    @0, AR2, TC1
  00016733  047453            bcc     loc_16789, !TC1  ; XREF OUT: 0x00016789:loc_16789
  00016736  F0310001003F01    cmp     *(#word_7E02) == #1, TC1  ; XREF OUT: 0x00007E02:word_7E02
  0001673D  047441            bcc     loc_16781, !TC1  ; XREF OUT: 0x00016781:loc_16781
  00016740  DF31A3002DFE      mov     uns(low_byte(*(#word_5BFC))), AR2  ; XREF OUT: 0x00005BFC:word_5BFC
  00016746  DF3193002DFD      mov     uns(low_byte(*(#word_5BFA))), AR1  ; XREF OUT: 0x00005BFA:word_5BFA
  0001674C  129CA4            cmpu    AR1 != AR2, TC1
  0001674F  21                || nop
  00016750  9674              xcc     !TC1
  00016752  E63100003F01      mov     #0, *(#word_7E02)  ; XREF OUT: 0x00007E02:word_7E02
  00016758  7600FF98          mov     #0FFh, AR1
  0001675C  9EF4              xccpart !TC1
  0001675E  047424            bcc     loc_16785, !TC1  ; XREF OUT: 0x00016785:loc_16785
  00016761  7A00000A          mov     #0 << #16, AC0
  00016765  7DFFFF1A          and     #0FFFFh, AR2, AC1
  00016769  7E3DFF00          or      #3DFFh, AC0, AC0
  0001676D  2410              add     AC1, AC0
  0001676F  900B              mov     AC0, XAR3
  00016771  4656              bclr    SATA
  00016773  401A              add     #1, AR2
  00016775  A961              mov     *AR3, AR1
  00016777  19FFAA            || and #0FFh, AR2, AR2
  0001677A  CA31002DFE        mov     AR2, *(#word_5BFC)  ; XREF OUT: 0x00005BFC:word_5BFC
  0001677F  4A04              b       loc_16785  ; XREF OUT: 0x00016785:loc_16785
loc_16781:
  ; XREF IN: 0x0001673D(Code_Near_Jump)
  00016781  7600FF98          mov     #0FFh, AR1
loc_16785:
  ; XREF IN: 0x0001675E(Code_Near_Jump), 0x0001677F(Code_Near_Jump)
  00016785  C9513538          mov     AR1, port(#3538h)
loc_16789:
  ; XREF IN: 0x00016733(Code_Near_Jump)
  00016789  50C4              popboth XAR4
  0001678B  50B4              popboth XAR3
  0001678D  50A4              popboth XAR2
  0001678F  5094              popboth XAR1
  00016791  BB1A98            pop     mmap(@AC1G)  ; XREF OUT: 0x0000001A:MMR_AC1G
  00016794  5013              pop     dbl(AC1)
  00016796  BB1498            pop     mmap(@AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  00016799  5003              pop     dbl(AC0)
  0001679B  BB0898            pop     mmap(@ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  0001679E  20                nop
  0001679F  20                nop
  000167A0  20                nop
  000167A1  20                nop
  000167A2  20                nop
  000167A3  20                nop
  000167A4  4805              reti
