; ============================================================================
; Function: sub_10046
; Address:  0x00010046 - 0x000100EC (size=166 bytes, chunks=1)
; Callers (1):
;   <- 0x00015B41 (sub_15A70) [Code_Near_Call]
; Callees (2):
;   -> 0x00019963 (sub_19963) [Code_Near_Call]
;   -> 0x0001000D (sub_1000D) [Code_Near_Call]
; ============================================================================

sub_10046:
  ; XREF IN: 0x00015B41(Code_Near_Call)
  00010046  5066              psh     T2
  00010048  7600FF68          mov     #0FFh, T2
  0001004C  EC319E0045AE      amar    *(#word_8B5C), XAR1  ; XREF OUT: 0x00008B5C:word_8B5C
  00010052  7600C2B8          mov     #0C2h, AR3
  00010056  AA2D017F          mov     *AR1(#17Fh), AR2
  0001005A  12A0B4            cmpu    AR2 == AR3, TC1
  0001005D  21                || nop
  0001005E  046466            bcc     loc_100C7, TC1  ; XREF OUT: 0x000100C7:loc_100C7
  00010061  760051C8          mov     #51h, AR4
  00010065  AB3100472D        mov     *(#word_8E5A), AR3  ; XREF OUT: 0x00008E5A:word_8E5A
  0001006A  12B4C4            cmpu    AR3 < AR4, TC1
  0001006D  21                || nop
  0001006E  04646F            bcc     loc_100E0, TC1  ; XREF OUT: 0x000100E0:loc_100E0
  00010071  760055B8          mov     #55h, AR3
  00010075  12B4A4            cmpu    AR3 < AR2, TC1
  00010078  21                || nop
  00010079  046464            bcc     loc_100E0, TC1  ; XREF OUT: 0x000100E0:loc_100E0
  0001007C  3C8B              mov     #8, AR3
  0001007E  AA3100479C        mov     *(#word_8F38), AR2  ; XREF OUT: 0x00008F38:word_8F38
  00010083  12A4B4            cmpu    AR2 < AR3, TC1
  00010086  21                || nop
  00010087  9674              xcc     !TC1
  00010089  E6310800479C      mov     #8, *(#word_8F38)  ; XREF OUT: 0x00008F38:word_8F38
  0001008F  3C14              mov     #1, T0
  00010091  3C54              mov     #5, T0
  00010093  9EE4              xccpart TC1
  00010095  DF311500479C      mov     uns(*(#word_8F38)), AC1  ; XREF OUT: 0x00008F38:word_8F38
  0001009B  1A0001            or      #0, AC1, AC0
  0001009E  101302            add     AC1 << #2, AC0
  000100A1  9091              mov     XAR1, AC1
  000100A3  2401              add     AC0, AC1
  000100A5  B42F0180          amar    *+AR1(#180h)
  000100A9  9018              mov     AC1, XAR0
  000100AB  6C019963          call    sub_19963  ; XREF OUT: 0x00019963:sub_19963
  000100AF  F731000100479C    add     #1, *(#word_8F38)  ; XREF OUT: 0x00008F38:word_8F38
  000100B6  F031000900479C    cmp     *(#word_8F38) == #9, TC1  ; XREF OUT: 0x00008F38:word_8F38
  000100BD  9664              xcc     TC1
  000100BF  E631030047A2      mov     #3, *(#word_8F44)  ; XREF OUT: 0x00008F44:word_8F44
  000100C5  4A19              b       loc_100E0  ; XREF OUT: 0x000100E0:loc_100E0
loc_100C7:
  ; XREF IN: 0x0001005E(Code_Near_Jump)
  000100C7  EC31BE0045AE      amar    *(#word_8B5C), XAR3  ; XREF OUT: 0x00008B5C:word_8B5C
  000100CD  A96D0181          mov     *AR3(#181h), AR1
  000100D1  AA6D0180          mov     *AR3(#180h), AR2
  000100D5  12AC94            cmpu    AR2 != AR1, TC1
  000100D8  21                || nop
  000100D9  62E4              bcc     loc_100E0, TC1  ; XREF OUT: 0x000100E0:loc_100E0
  000100DB  08FF2F            call    sub_1000D  ; XREF OUT: 0x0001000D:sub_1000D
  000100DE  2246              mov     T0, T2
loc_100E0:
  ; XREF IN: 0x0001006E(Code_Near_Jump), 0x00010079(Code_Near_Jump), 0x000100C5(Code_Near_Jump), 0x000100D9(Code_Near_Jump)
  000100E0  E631000047A5      mov     #0, *(#word_8F4A)  ; XREF OUT: 0x00008F4A:word_8F4A
  000100E6  2264              mov     T2, T0
  000100E8  5062              pop     T2
  000100EA  4804              ret
