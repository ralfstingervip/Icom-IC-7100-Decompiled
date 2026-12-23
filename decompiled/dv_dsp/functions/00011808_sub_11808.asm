; ============================================================================
; Function: sub_11808
; Address:  0x00011808 - 0x0001190D (size=261 bytes, chunks=1)
; Callees (5):
;   -> 0x0001178A (sub_1178A) [Code_Near_Call]
;   -> 0x000115F0 (sub_115F0) [Code_Near_Call]
;   -> 0x000117C9 (sub_117C9) [Code_Near_Call]
;   -> 0x00011645 (sub_11645) [Code_Near_Call]
;   -> 0x000116EC (sub_116EC) [Code_Near_Call]
; ============================================================================

sub_11808:
  00011808  50D5              pshboth XAR5
  0001180A  50E5              pshboth XAR6
  0001180C  50F5              pshboth XAR7
  0001180E  20                nop
  0001180F  EC31DE0045AE      amar    *(#word_8B5C), XAR5  ; XREF OUT: 0x00008B5C:word_8B5C
  00011815  A9AD0052          mov     *AR5(#52h), AR1
  00011819  ECA1FE            amar    *AR5, XAR7
  0001181C  1452F4            aadd    #52h, AR7
  0001181F  192809            || and #28h, AR1, AC0
  00011822  C0E1              mov     AC0, *AR7
  00011824  E6AD000053        mov     #0, *AR5(#53h)
  00011829  E6AD000054        mov     #0, *AR5(#54h)
  0001182E  ECA1BE            amar    *AR5, XAR3
  00011831  1455B4            aadd    #55h, AR3
  00011834  EC61EE            amar    *AR3, XAR6
  00011837  ECC18E            amar    *AR6, XAR0
  0001183A  08FF4D            call    sub_1178A  ; XREF OUT: 0x0001178A:sub_1178A
  0001183D  3C29              mov     #2, AR1
  0001183F  124490            cmp     T0 < AR1, TC1
  00011842  21                || nop
  00011843  046444            bcc     loc_1188A, TC1  ; XREF OUT: 0x0001188A:loc_1188A
  00011846  ECA19E            amar    *AR5, XAR1
  00011849  ECC18E            amar    *AR6, XAR0
  0001184C  147E94            aadd    #7Eh, AR1
  0001184F  08FD9E            call    sub_115F0  ; XREF OUT: 0x000115F0:sub_115F0
  00011852  ECA1BE            amar    *AR5, XAR3
  00011855  145DB4            aadd    #5Dh, AR3
  00011858  90B0              mov     XAR3, AC0
  0001185A  9008              mov     AC0, XAR0
  0001185C  08FF2B            call    sub_1178A  ; XREF OUT: 0x0001178A:sub_1178A
  0001185F  3C29              mov     #2, AR1
  00011861  124490            cmp     T0 < AR1, TC1
  00011864  21                || nop
  00011865  6764              bcc     loc_11875, TC1  ; XREF OUT: 0x00011875:loc_11875
  00011867  ECA19E            amar    *AR5, XAR1
  0001186A  9008              mov     AC0, XAR0
  0001186C  B42F0086          amar    *+AR1(#86h)
  00011870  08FD7D            call    sub_115F0  ; XREF OUT: 0x000115F0:sub_115F0
  00011873  4A2C              b       loc_118A1  ; XREF OUT: 0x000118A1:loc_118A1
loc_11875:
  ; XREF IN: 0x00011865(Code_Near_Jump)
  00011875  ECA1FE            amar    *AR5, XAR7
  00011878  1452F4            aadd    #52h, AR7
  0001187B  E6E100            mov     #0, *AR7
  0001187E  900B              mov     AC0, XAR3
  00011880  ECC1AE            amar    *AR6, XAR2
  00011883  4D07              || rpt #7
  00011885  806514            mov     *AR3+, *AR2+
  00011888  4A17              b       loc_118A1  ; XREF OUT: 0x000118A1:loc_118A1
loc_1188A:
  ; XREF IN: 0x00011843(Code_Near_Jump)
  0001188A  ECA1FE            amar    *AR5, XAR7
  0001188D  1452F4            aadd    #52h, AR7
  00011890  E6E100            mov     #0, *AR7
  00011893  ECA1AE            amar    *AR5, XAR2
  00011896  145DA4            aadd    #5Dh, AR2
  00011899  ECC1BE            amar    *AR6, XAR3
  0001189C  4D07              || rpt #7
  0001189E  806514            mov     *AR3+, *AR2+
loc_118A1:
  ; XREF IN: 0x00011873(Code_Near_Jump), 0x00011888(Code_Near_Jump)
  000118A1  ECA1BE            amar    *AR5, XAR3
  000118A4  1465B4            aadd    #65h, AR3
  000118A7  EC61EE            amar    *AR3, XAR6
  000118AA  ECC18E            amar    *AR6, XAR0
  000118AD  08FF19            call    sub_117C9  ; XREF OUT: 0x000117C9:sub_117C9
  000118B0  3C29              mov     #2, AR1
  000118B2  124490            cmp     T0 < AR1, TC1
  000118B5  21                || nop
  000118B6  66E4              bcc     loc_118C5, TC1  ; XREF OUT: 0x000118C5:loc_118C5
  000118B8  ECA19E            amar    *AR5, XAR1
  000118BB  ECC18E            amar    *AR6, XAR0
  000118BE  B42F008E          amar    *+AR1(#8Eh)
  000118C2  08FD2B            call    sub_115F0  ; XREF OUT: 0x000115F0:sub_115F0
loc_118C5:
  ; XREF IN: 0x000118B6(Code_Near_Jump)
  000118C5  ECA19E            amar    *AR5, XAR1
  000118C8  ECA18E            amar    *AR5, XAR0
  000118CB  B42F0096          amar    *+AR1(#96h)
  000118CF  146D84            aadd    #6Dh, AR0
  000118D2  08FD70            call    sub_11645  ; XREF OUT: 0x00011645:sub_11645
  000118D5  ECE18E            amar    *AR7, XAR0
  000118D8  08FE11            call    sub_116EC  ; XREF OUT: 0x000116EC:sub_116EC
  000118DB  3C19              mov     #1, AR1
  000118DD  124090            cmp     T0 == AR1, TC1
  000118E0  21                || nop
  000118E1  046416            bcc     loc_118FA, TC1  ; XREF OUT: 0x000118FA:loc_118FA
  000118E4  1429D4            aadd    #29h, AR5
  000118E7  4C28              rpt     #28h
  000118E9  80E694            mov     *AR7+, *AR5+
  000118EC  E63164004727      mov     #64h, *(#word_8E4E)  ; XREF OUT: 0x00008E4E:word_8E4E
  000118F2  E63101004742      mov     #1, *(#word_8E84)  ; XREF OUT: 0x00008E84:word_8E84
  000118F8  4A06              b       loc_11900  ; XREF OUT: 0x00011900:loc_11900
loc_118FA:
  ; XREF IN: 0x000118E1(Code_Near_Jump)
  000118FA  E63168004727      mov     #68h, *(#word_8E4E)  ; XREF OUT: 0x00008E4E:word_8E4E
loc_11900:
  ; XREF IN: 0x000118F8(Code_Near_Jump)
  00011900  A431004727        mov     *(#word_8E4E), T0  ; XREF OUT: 0x00008E4E:word_8E4E
  00011905  50F4              popboth XAR7
  00011907  50E4              popboth XAR6
  00011909  50D4              popboth XAR5
  0001190B  4804              ret
