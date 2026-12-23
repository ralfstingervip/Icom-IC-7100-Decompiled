; ============================================================================
; Function: sub_245B8
; Address:  0x000245B8 - 0x00024618 (size=96 bytes, chunks=1)
; Callers (1):
;   <- 0x00023B0E (sub_23A2B) [Code_Near_Call]
; Callees (1):
;   -> 0x000282AA (sub_282AA) [Code_Near_Call]
; ============================================================================

sub_245B8:
  ; XREF IN: 0x00023B0E(Code_Near_Call)
  000245B8  4EBD              aadd    #-43h, SP
  000245BA  C400              mov     T0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  000245BC  1701F9            || mov #1Fh, BRC0
  000245BF  4693              bset    SATD
  000245C1  EC04BE            amar    ST0_55, XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  000245C4  4BB5              || rptblocal loc_245FB  ; XREF OUT: 0x000245FB:loc_245FB
  000245C6  A323              mov     *AR1+, AC3
  000245C8  3D01              || mov #0, AC1
  000245CA  3230              abs     AC3, AC0
  000245CC  A323              mov     *AR1+, AC3
  000245CE  2501              || add AC0, AC1
  000245D0  3230              abs     AC3, AC0
  000245D2  A323              mov     *AR1+, AC3
  000245D4  2501              || add AC0, AC1
  000245D6  3230              abs     AC3, AC0
  000245D8  A323              mov     *AR1+, AC3
  000245DA  2501              || add AC0, AC1
  000245DC  3230              abs     AC3, AC0
  000245DE  A323              mov     *AR1+, AC3
  000245E0  2501              || add AC0, AC1
  000245E2  3230              abs     AC3, AC0
  000245E4  A323              mov     *AR1+, AC3
  000245E6  2501              || add AC0, AC1
  000245E8  3230              abs     AC3, AC0
  000245EA  A323              mov     *AR1+, AC3
  000245EC  2501              || add AC0, AC1
  000245EE  3230              abs     AC3, AC0
  000245F0  A323              mov     *AR1+, AC3
  000245F2  2501              || add AC0, AC1
  000245F4  3230              abs     AC3, AC0
  000245F6  2401              add     AC0, AC1
  000245F8  10550D            sfts    AC1, #13
loc_245FB:
  ; XREF IN: 0x000245C4(Data_Informational)
  000245FB  EB6318            mov     AC1, dbl(*AR3+)
  000245FE  4692              bclr    SATD
  00024600  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00024603  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  00024606  76002048          mov     #20h, T0
  0002460A  6C0282AA          call    sub_282AA  ; XREF OUT: 0x000282AA:sub_282AA
  0002460E  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  00024610  7C000349          sub     #3, AR1, T0
  00024614  4E43              aadd    #43h, SP
  00024616  4804              ret
