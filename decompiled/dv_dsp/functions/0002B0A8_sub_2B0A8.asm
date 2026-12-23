; ============================================================================
; Function: sub_2B0A8
; Address:  0x0002B0A8 - 0x0002B133 (size=139 bytes, chunks=1)
; Callers (2):
;   <- 0x00029A1F (sub_298B1) [Code_Near_Call]
;   <- 0x00029F09 (sub_29EAB) [Code_Near_Call]
; Callees (1):
;   -> 0x0002B089 (sub_2B089) [Code_Near_Call]
; ============================================================================

sub_2B0A8:
  ; XREF IN: 0x00029A1F(Code_Near_Call), 0x00029F09(Code_Near_Call)
  0002B0A8  5066              psh     T2
  0002B0AA  50D5              pshboth XAR5
  0002B0AC  50E5              pshboth XAR6
  0002B0AE  50F5              pshboth XAR7
  0002B0B0  2345              || mov T0, T1
  0002B0B2  4EFF              aadd    #-1, SP
  0002B0B4  EC21EE            amar    *AR1, XAR6
  0002B0B7  3D64              || mov #6, T0
  0002B0B9  08FFCD            call    sub_2B089  ; XREF OUT: 0x0002B089:sub_2B089
  0002B0BC  ECC1BE            amar    *AR6, XAR3
  0002B0BF  1407B4            aadd    #7, AR3
  0002B0C2  EC31DE00CB9F      amar    *(#word_1973E), XAR5  ; XREF OUT: 0x0001973E:word_1973E
  0002B0C8  EC61FE            amar    *AR3, XAR7
  0002B0CB  1404B4            aadd    #4, AR3
  0002B0CE  3D76              || mov #7, T2
  0002B0D0  EC31CE00CBA6      amar    *(#word_1974C), XAR4  ; XREF OUT: 0x0001974C:word_1974C
loc_2B0D6:
  ; XREF IN: 0x0002B0E5(Code_Near_Jump)
  0002B0D6  A483              mov     *AR4+, T0
  0002B0D8  EC619E            amar    *AR3, XAR1
  0002B0DB  08FFAB            call    sub_2B089  ; XREF OUT: 0x0002B089:sub_2B089
  0002B0DE  A9A3              mov     *AR5+, AR1
  0002B0E0  4216              sub     #1, T2
  0002B0E2  1490B0            aadd    AR1, AR3
  0002B0E5  0416EE            bcc     loc_2B0D6, T2 != #0  ; XREF OUT: 0x0002B0D6:loc_2B0D6
  0002B0E8  ECE19E            amar    *AR7, XAR1
  0002B0EB  3D44              || mov #4, T0
  0002B0ED  08FF99            call    sub_2B089  ; XREF OUT: 0x0002B089:sub_2B089
  0002B0F0  ECC1BE            amar    *AR6, XAR3
  0002B0F3  EC31CE00CB9F      amar    *(#word_1973E), XAR4  ; XREF OUT: 0x0001973E:word_1973E
  0002B0F9  140BB4            aadd    #0Bh, AR3
  0002B0FC  3D76              || mov #7, T2
  0002B0FE  EC31DE00CBA6      amar    *(#word_1974C), XAR5  ; XREF OUT: 0x0001974C:word_1974C
loc_2B104:
  ; XREF IN: 0x0002B119(Code_Near_Jump)
  0002B104  AAA3              mov     *AR5+, AR2
  0002B106  EC619E            amar    *AR3, XAR1
  0002B109  8D8198            sub     AR2, *AR4, T0
  0002B10C  184AA0            || aadd AR2, AR1
  0002B10F  08FF77            call    sub_2B089  ; XREF OUT: 0x0002B089:sub_2B089
  0002B112  A983              mov     *AR4+, AR1
  0002B114  4216              sub     #1, T2
  0002B116  1490B0            aadd    AR1, AR3
  0002B119  0416E8            bcc     loc_2B104, T2 != #0  ; XREF OUT: 0x0002B104:loc_2B104
  0002B11C  ECC19E            amar    *AR6, XAR1
  0002B11F  140694            aadd    #6, AR1
  0002B122  3D14              || mov #1, T0
  0002B124  08FF62            call    sub_2B089  ; XREF OUT: 0x0002B089:sub_2B089
  0002B127  4E01              aadd    #1, SP
  0002B129  50F4              popboth XAR7
  0002B12B  50E4              popboth XAR6
  0002B12D  50D4              popboth XAR5
  0002B12F  5062              pop     T2
  0002B131  4804              ret
