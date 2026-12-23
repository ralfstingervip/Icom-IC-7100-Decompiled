; ============================================================================
; Function: sub_26DCF
; Address:  0x00026DCF - 0x00026E50 (size=129 bytes, chunks=1)
; Callers (1):
;   <- 0x0002702C (sub_26FE2) [Code_Near_Call]
; Callees (1):
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
; ============================================================================

sub_26DCF:
  ; XREF IN: 0x0002702C(Code_Near_Call)
  00026DCF  3876              psh     T3, T2
  00026DD1  50D5              pshboth XAR5
  00026DD3  50E5              pshboth XAR6
  00026DD5  50F5              pshboth XAR7
  00026DD7  4EFE              aadd    #-2, SP
  00026DD9  224E              mov     T0, AR6
  00026DDB  52E1              mov     AR6, hi(AC1)
  00026DDD  2357              || mov T1, T3
  00026DDF  105920            mant    AC1, AC1
  00026DE2  EC21DE            amar    *AR1, XAR5
  00026DE5  5370              || mov T3, hi(AC0)
  00026DE7  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  00026DEA  100900            mant    AC0, AC0
  00026DED  EC01FE            amar    *AR0, XAR7
  00026DF0  4515              || mov hi(AC1), T1
  00026DF2  2268              mov     T2, AR0
  00026DF4  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  00026DF8  A500              mov     IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  00026DFA  42F5              sub     #0Fh, T1
  00026DFC  5240              mov     T0, hi(AC0)
  00026DFE  5CC5              sfts    AC0, T1, AC3
  00026E00  3D29              || mov #2, AR1
  00026E02  12E490            cmp     AR6 < AR1, TC1
  00026E05  80A384            mov     *AR5, *AR7
  00026E08  1B0023            || or #0, AC3, AC2
  00026E0B  04642C            bcc     loc_26E3A, TC1  ; XREF OUT: 0x00026E3A:loc_26E3A
  00026E0E  7C00029E          sub     #2, AR6, AR1
  00026E12  529E              mov     AR1, BRC0
  00026E14  ECE1BE            amar    *AR7, XAR3
  00026E17  4763              || bset FRCT
  00026E19  ECADAE0001        amar    *AR5(#1), XAR2
  00026E1E  4424              mov     hi(AC2), T0
  00026E20  112710            || sftl AC2, #16, AC0
  00026E23  B463              amar    *AR3+
  00026E25  4B8E              || rptblocal loc_26E35  ; XREF OUT: 0x00026E35:loc_26E35
  00026E27  5001              sftl    AC0, #-1
  00026E29  B1AB              mov     *AR5(T0) << #16, AC1
  00026E2B  2532              || add AC3, AC2
  00026E2D  D24B10            macm    *AR2(T0), AC0, AC1
  00026E30  D2AB14            masm    *AR5(T0), AC0, AC1
  00026E33  4524              || mov hi(AC2), T0
loc_26E35:
  ; XREF IN: 0x00026E25(Data_Informational)
  00026E35  BD63              mov     hi(AC1), *AR3+
  00026E37  112710            || sftl AC2, #16, AC0
loc_26E3A:
  ; XREF IN: 0x00026E0B(Code_Near_Jump)
  00026E3A  2274              mov     T3, T0
  00026E3C  14E0F0            aadd    AR6, AR7
  00026E3F  80BF84            mov     *AR5(T0), *AR7
  00026E42  4762              || bclr FRCT
  00026E44  4E02              aadd    #2, SP
  00026E46  50F4              popboth XAR7
  00026E48  50E4              popboth XAR6
  00026E4A  50D4              popboth XAR5
  00026E4C  3A76              pop     T3, T2
  00026E4E  4804              ret
