; ============================================================================
; Function: sub_27841
; Address:  0x00027841 - 0x000278FD (size=188 bytes, chunks=1)
; Callers (2):
;   <- 0x00026CBA (sub_26BD1) [Code_Near_Call]
;   <- 0x00029CFC (sub_29BCB) [Code_Near_Call]
; Callees (2):
;   -> 0x0002B276 (sub_2B276) [Code_Near_Call]
;   -> 0x00024538 (sub_24538) [Code_Near_Call]
; ============================================================================

sub_27841:
  ; XREF IN: 0x00026CBA(Code_Near_Call), 0x00029CFC(Code_Near_Call)
  00027841  3876              psh     T3, T2
  00027843  50D5              pshboth XAR5
  00027845  50E5              pshboth XAR6
  00027847  50F5              pshboth XAR7
  00027849  4EF4              aadd    #-0Ch, SP
  0002784B  C510              mov     T1, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
  0002784D  EB08A5            mov     XAR2, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00027850  EB0085            mov     XAR0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00027853  2346              || mov T0, T2
  00027855  EB0495            mov     XAR1, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027858  3D84              || mov #8, T0
  0002785A  EB0CB5            mov     XAR3, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  0002785D  3D85              || mov #8, T1
  0002785F  ED08DF            mov     dbl(ST3_55), XAR5  ; XREF OUT: 0x00000008:MMR_ST3_55
  00027862  ED048F            mov     dbl(ST0_55), XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027865  6C02B276          call    sub_2B276  ; XREF OUT: 0x0002B276:sub_2B276
  00027869  ED04BF            mov     dbl(ST0_55), XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002786C  160039            mov     #3, BRC0
  0002786F  7AB5043A          mov     #-4AFCh << #16, AC3
  00027873  4A93              rptblocal loc_2788B  ; XREF OUT: 0x0002788B:loc_2788B
  00027875  11F700            || sftl AC3, #0
  00027878  F9730F28          mov     *AR3(short(#1)) << #15, AC2
  0002787C  F9610F08          mov     *AR3 << #15, AC0
  00027880  1A0010            or      #0, AC0, AC1
  00027883  2620              sub     AC2, AC0
  00027885  2421              add     AC2, AC1
  00027887  BD63              mov     hi(AC1), *AR3+
  00027889  5536              || mpy AC3, AC0
loc_2788B:
  ; XREF IN: 0x00027873(Data_Informational)
  0002788B  BC63              mov     hi(AC0), *AR3+
  0002788D  ED04FF            mov     dbl(ST0_55), XAR7  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027890  3C47              mov     #4, T3
  00027892  ED0CEF            mov     dbl(ST0), XAR6  ; XREF OUT: 0x0000000C:dword_C
loc_27895:
  ; XREF IN: 0x000278AB(Code_Near_Jump)
  00027895  80E684            mov     *AR7+, *AR5
  00027898  A9E3              mov     *AR7+, AR1
  0002789A  ECA18E            amar    *AR5, XAR0
  0002789D  C9B3              mov     AR1, *AR5(short(#1))
  0002789F  A4C3              mov     *AR6+, T0
  000278A1  3D65              || mov #6, T1
  000278A3  244D              add     T0, AR5
  000278A5  6C02B276          call    sub_2B276  ; XREF OUT: 0x0002B276:sub_2B276
  000278A9  4217              sub     #1, T3
  000278AB  0417E7            bcc     loc_27895, T3 != #0  ; XREF OUT: 0x00027895:loc_27895
  000278AE  A010              mov     AC0L, AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  000278B0  ED04BF            mov     dbl(ST0_55), XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  000278B3  ED0CAF            mov     dbl(ST0), XAR2  ; XREF OUT: 0x0000000C:dword_C
  000278B6  100510            sfts    AC0, #16
  000278B9  3D24              || mov #2, T0
  000278BB  4663              bset    FRCT
  000278BD  4C03              rpt     #3
  000278BF  5908              || mpy T2, AC0
  000278C1  866D1060          masm    *(AR3+T0), *AR2+, AC0
  000278C5  EB1408            mov     AC0, dbl(AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  000278C8  4662              bclr    FRCT
  000278CA  2264              mov     T2, T0
  000278CC  6C024538          call    sub_24538  ; XREF OUT: 0x00024538:sub_24538
  000278D0  043619            bcc     loc_278EC, T2 <= #0  ; XREF OUT: 0x000278EC:loc_278EC
  000278D3  2209              mov     AC0, AR1
  000278D5  7C000196          sub     #1, T2, AR1
  000278D9  5391              || mov AR1, hi(AC1)
  000278DB  ED08BF            mov     dbl(ST3_55), XAR3  ; XREF OUT: 0x00000008:MMR_ST3_55
  000278DE  539E              || mov AR1, BRC0
  000278E0  ED00AF            mov     dbl(IER0), XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  000278E3  4793              || bset SATD
  000278E5  4A83              rptblocal loc_278EA  ; XREF OUT: 0x000278EA:loc_278EA
  000278E7  DE6344            add     *AR3+ << #16, AC1, AC0
loc_278EA:
  ; XREF IN: 0x000278E5(Data_Informational)
  000278EA  BC43              mov     hi(AC0), *AR2+
loc_278EC:
  ; XREF IN: 0x000278D0(Code_Near_Jump)
  000278EC  ED1408            mov     dbl(AC0G), AC0  ; XREF OUT: 0x00000014:MMR_AC0G
  000278EF  4692              bclr    SATD
  000278F1  4E0C              aadd    #0Ch, SP
  000278F3  50F4              popboth XAR7
  000278F5  50E4              popboth XAR6
  000278F7  50D4              popboth XAR5
  000278F9  3A76              pop     T3, T2
  000278FB  4804              ret
