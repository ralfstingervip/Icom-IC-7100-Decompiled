; ============================================================================
; Function: sub_2613C
; Address:  0x0002613C - 0x000261C8 (size=140 bytes, chunks=1)
; Callers (1):
;   <- 0x0002624D (sub_261C8) [Code_Near_Call]
; Callees (6):
;   -> 0x0002821D (sub_2821D) [Code_Near_Call]
;   -> 0x0002A6B1 (sub_2A6B1) [Code_Near_Call]
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
;   -> 0x00024059 (sub_24059) [Code_Near_Call]
;   -> 0x00028338 (sub_28338) [Code_Near_Call]
;   -> 0x000282FB (sub_282FB) [Code_Near_Call]
; ============================================================================

sub_2613C:
  ; XREF IN: 0x0002624D(Code_Near_Call)
  0002613C  3876              psh     T3, T2
  0002613E  50D5              pshboth XAR5
  00026140  50E5              pshboth XAR6
  00026142  50F5              pshboth XAR7
  00026144  4EFE              aadd    #-2, SP
  00026146  22A6              mov     AR2, T2
  00026148  EC01DE            amar    *AR0, XAR5
  0002614B  EC21FE            amar    *AR1, XAR7
  0002614E  ECE1AE            amar    *AR7, XAR2
  00026151  2347              || mov T0, T3
  00026153  ECA19E            amar    *AR5, XAR1
  00026156  235E              || mov T1, AR6
  00026158  6C02821D          call    sub_2821D  ; XREF OUT: 0x0002821D:sub_2821D
  0002615C  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002615F  ECA1AE            amar    *AR5, XAR2
  00026162  ECA19E            amar    *AR5, XAR1
  00026165  2374              || mov T3, T0
  00026167  6C02A6B1          call    sub_2A6B1  ; XREF OUT: 0x0002A6B1:sub_2A6B1
  0002616B  A000              mov     IER0, AC0  ; XREF OUT: 0x00000000:MMR_IER0
  0002616D  1B0010            || or #0, AC0, AC1
  00026170  F9E10100          add     *AR7 << #1, AC0
  00026174  4519              || mov hi(AC1), AR1
  00026176  C000              mov     AC0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00026178  040941            bcc     loc_261BC, AR1 == #0  ; XREF OUT: 0x000261BC:loc_261BC
  0002617B  EC029E            amar    IFR0, XAR1  ; XREF OUT: 0x00000002:MMR_IFR0
  0002617E  A800              mov     IER0, AR0  ; XREF OUT: 0x00000000:MMR_IER0
  00026180  2364              || mov T2, T0
  00026182  52E0              mov     AR6, hi(AC0)
  00026184  4515              || mov hi(AC1), T1
  00026186  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  0002618A  EC028E            amar    IFR0, XAR0  ; XREF OUT: 0x00000002:MMR_IFR0
  0002618D  5340              || mov T0, hi(AC0)
  0002618F  6C024059          call    sub_24059  ; XREF OUT: 0x00024059:sub_24059
  00026193  ECA19E            amar    *AR5, XAR1
  00026196  2374              || mov T3, T0
  00026198  ECA18E            amar    *AR5, XAR0
  0002619B  4505              || mov hi(AC0), T1
  0002619D  6C028338          call    sub_28338  ; XREF OUT: 0x00028338:sub_28338
  000261A1  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  000261A3  D6E159            add     *AR7, AR1, T1
  000261A6  C5E1              mov     T1, *AR7
  000261A8  043511            bcc     loc_261BC, T1 <= #0  ; XREF OUT: 0x000261BC:loc_261BC
  000261AB  ECA18E            amar    *AR5, XAR0
  000261AE  3D0A              || mov #0, AR2
  000261B0  ECA19E            amar    *AR5, XAR1
  000261B3  2374              || mov T3, T0
  000261B5  6C0282FB          call    sub_282FB  ; XREF OUT: 0x000282FB:sub_282FB
  000261B9  E6E100            mov     #0, *AR7
loc_261BC:
  ; XREF IN: 0x00026178(Code_Near_Jump), 0x000261A8(Code_Near_Jump)
  000261BC  4E02              aadd    #2, SP
  000261BE  50F4              popboth XAR7
  000261C0  50E4              popboth XAR6
  000261C2  50D4              popboth XAR5
  000261C4  3A76              pop     T3, T2
  000261C6  4804              ret
