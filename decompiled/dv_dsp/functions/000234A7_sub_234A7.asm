; ============================================================================
; Function: sub_234A7
; Address:  0x000234A7 - 0x00023560 (size=185 bytes, chunks=1)
; Callers (1):
;   <- 0x000237CD (sub_23560) [Code_Near_Call]
; Callees (1):
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
; ============================================================================

sub_234A7:
  ; XREF IN: 0x000237CD(Code_Near_Call)
  000234A7  5066              psh     T2
  000234A9  50D5              pshboth XAR5
  000234AB  50E5              pshboth XAR6
  000234AD  50F5              pshboth XAR7
  000234AF  EC81DE            amar    *AR4, XAR5
  000234B2  4EF7              aadd    #-9, SP
  000234B4  EC21FE            amar    *AR1, XAR7
  000234B7  EDAD0800A8        mov     dbl(*AR5(#0A8h)), AC0
  000234BC  EDE114            sub     AC0, dbl(*AR7), AC1
  000234BF  EC41EE            amar    *AR2, XAR6
  000234C2  4550              || sfts AC0, #1
  000234C4  EB0C08            mov     AC0, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  000234C7  EB00B5            mov     XAR3, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000234CA  EB0485            mov     XAR0, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  000234CD  A90C              mov     ST0, AR1  ; XREF OUT: 0x0000000C:dword_C
  000234CF  EB0818            mov     AC1, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  000234D2  043947            bcc     loc_2351C, AR1 <= #0  ; XREF OUT: 0x0002351C:loc_2351C
  000234D5  5241              mov     T0, hi(AC1)
  000234D7  EC31BE010000      amar    *(#sub_20000), XAR3  ; XREF OUT: 0x00020000:sub_20000
  000234DD  1A0001            or      #0, AC1, AC0
  000234E0  90B2              mov     XAR3, AC2
  000234E2  ED0C08            mov     dbl(ST0), AC0  ; XREF OUT: 0x0000000C:dword_C
  000234E5  110820            || exp AC0, T2
  000234E8  ECA19E            amar    *AR5, XAR1
  000234EB  2720              || sub AC2, AC0
  000234ED  EB0C08            mov     AC0, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  000234F0  ED0C08            mov     dbl(ST0), AC0  ; XREF OUT: 0x0000000C:dword_C
  000234F3  4793              || bset SATD
  000234F5  B42F00AB          amar    *+AR1(#0ABh)
  000234F9  4692              bclr    SATD
  000234FB  3500              || neg AC0
  000234FD  10053F            sfts    AC0, #-1
  00023500  1A0020            or      #0, AC0, AC2
  00023503  102810            exp     AC2, T1
  00023506  3DF4              || mov #0Fh, T0
  00023508  2654              sub     T1, T0
  0002350A  3F48              || mov #-4, AR0
  0002350C  2668              sub     T2, AR0
  0002350E  5D59              || sfts AC1, T2
  00023510  4415              mov     hi(AC1), T1
  00023512  5D05              || sfts AC0, T1
  00023514  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  00023518  C4AD00AA          mov     T0, *AR5(#0AAh)
loc_2351C:
  ; XREF IN: 0x000234D2(Code_Near_Jump)
  0002351C  ED04BF            mov     dbl(ST0_55), XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002351F  ED0C08            mov     dbl(ST0), AC0  ; XREF OUT: 0x0000000C:dword_C
  00023522  EBAD0800A8        mov     AC0, dbl(*AR5(#0A8h))
  00023527  ED0C08            mov     dbl(ST0), AC0  ; XREF OUT: 0x0000000C:dword_C
  0002352A  EB6108            mov     AC0, dbl(*AR3)
  0002352D  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  00023530  B061              mov     *AR3 << #16, AC0
  00023532  4693              bset    SATD
  00023534  4550              || sfts AC0, #1
  00023536  8BC1              mov     *AR6 << #16, AC0
  00023538  80BC              || mov hi(AC0), *AR3
  0002353A  4450              sfts    AC0, #1
  0002353C  BCC1              mov     hi(AC0), *AR6
  0002353E  20                nop
  0002353F  ED0808            mov     dbl(ST3_55), AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00023542  4792              || bclr SATD
  00023544  4450              sfts    AC0, #1
  00023546  EDAD0000A8        add     dbl(*AR5(#0A8h)), AC0
  0002354B  EB0808            mov     AC0, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002354E  ED0808            mov     dbl(ST3_55), AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00023551  EBE108            mov     AC0, dbl(*AR7)
  00023554  4E09              aadd    #9, SP
  00023556  50F4              popboth XAR7
  00023558  50E4              popboth XAR6
  0002355A  50D4              popboth XAR5
  0002355C  5062              pop     T2
  0002355E  4804              ret
