; ============================================================================
; Function: isr_vec_128
; Address:  0xFFF39871 - 0xFFF39A0F (size=414 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF00200 (non-func) [Code_Near_Jump]
; Callees (5):
;   -> 0xFFF03154 (sub_FFF03154) [Code_Near_Call]
;   -> 0xFFF1A4F6 (sub_FFF1A4F6) [Code_Near_Call]
;   -> 0xFFF39A1B (sub_FFF39A1B) [Code_Near_Call]
;   -> 0xFFF39A5F (sub_FFF39A5F) [Code_Near_Call]
;   -> 0xFFF0314C (sub_FFF0314C) [Code_Near_Jump]
; ============================================================================

isr_vec_128:
  ; XREF IN: 0xFFF00200(Code_Near_Jump)
  FFF39871  6E6A              pushm   r6-r10
  FFF39873  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF39878  5E45AD08          movu.w  115Ah[r4], r5
  FFF3987C  FB8E808008        mov.l   #byte_88080, r8  ; XREF OUT: 0x00088080:byte_88080
  FFF39881  7255D707          add     #7D7h, r5, r5
  FFF39885  DB45AD08          mov.w   r5, 115Ah[r4]
  FFF39889  F14880            bclr    #0, 80h[r4].b
  FFF3988C  05C898FC          bsr.a   sub_FFF03154  ; XREF OUT: 0xFFF03154:sub_FFF03154
  FFF39890  F18510            bset    #5, 10h[r8].b
  FFF39893  FBA2A6360000      mov.l   #byte_36A6, r10  ; XREF OUT: 0x000036A6:byte_36A6
  FFF39899  5CA5              movu.w  [r10], r5
  FFF3989B  725600FC          add     #-400h, r5, r6
  FFF3989F  DF66              mov.w   r6, r6
  FFF398A1  760600FC          cmp     #-400h, r6
  FFF398A5  1D                bne.s   loc_FFF398AA  ; XREF OUT: 0xFFF398AA:loc_FFF398AA
  FFF398A6  FB6A01FC          mov.l   #-3FFh, r6
loc_FFF398AA:
  ; XREF IN: 0xFFF398A5(Code_Near_Jump)
  FFF398AA  FDA265            shar    #2, r6, r5
  FFF398AD  DF55              mov.w   r5, r5
  FFF398AF  FD74557F          min     #7Fh, r5
  FFF398B3  FD744581          max     #-7Fh, r5
  FFF398B7  CF51              mov.b   r5, r1
  FFF398B9  053D0CFE          bsr.a   sub_FFF1A4F6  ; XREF OUT: 0xFFF1A4F6:sub_FFF1A4F6
loc_FFF398BD:
  ; XREF IN: 0xFFF398C0(Code_Near_Jump)
  FFF398BD  F58510            btst    #5, 10h[r8].b
  FFF398C0  21FD              bne.b   loc_FFF398BD  ; XREF OUT: 0xFFF398BD:loc_FFF398BD
  FFF398C2  D08A              mov.w   [r8], [r10]
  FFF398C4  F18510            bset    #5, 10h[r8].b
  FFF398C7  FB5280080000      mov.l   #byte_880, r5  ; XREF OUT: 0x00000880:byte_880
  FFF398CD  EC52              mov.l   [r5], r2
  FFF398CF  EF61              mov.l   r6, r1
  FFF398D1  FB623E350000      mov.l   #byte_353E, r6  ; XREF OUT: 0x0000353E:byte_353E
  FFF398D7  FBF212D90000      mov.l   #byte_D912, r15  ; XREF OUT: 0x0000D912:byte_D912
loc_FFF398DD:
  ; XREF IN: 0xFFF399FE(Code_Near_Jump)
  FFF398DD  5825              movu.b  [r2], r5
  FFF398DF  6105              cmp     #0, r5
  FFF398E1  3BF900            bne.w   loc_FFF399DA  ; XREF OUT: 0xFFF399DA:loc_FFF399DA
  FFF398E4  DF11              mov.w   r1, r1
  FFF398E6  393501            bsr.w   sub_FFF39A1B  ; XREF OUT: 0xFFF39A1B:sub_FFF39A1B
  FFF398E9  FB3216D90000      mov.l   #byte_D916, r3  ; XREF OUT: 0x0000D916:byte_D916
  FFF398EF  5834              movu.b  [r3], r4
  FFF398F1  EF16              mov.l   r1, r6
  FFF398F3  714500            add     #0, r4, r5
  FFF398F6  1B                bne.s   loc_FFF398F9  ; XREF OUT: 0xFFF398F9:loc_FFF398F9
  FFF398F7  6645              mov.l   #4, r5
loc_FFF398F9:
  ; XREF IN: 0xFFF398F6(Code_Near_Jump)
  FFF398F9  6015              sub     #1, r5
  FFF398FB  FB72DE350000      mov.l   #byte_35DE, r7  ; XREF OUT: 0x000035DE:byte_35DE
  FFF39901  C335              mov.b   r5, [r3]
  FFF39903  EF72              mov.l   r7, r2
  FFF39905  EF61              mov.l   r6, r1
  FFF39907  395801            bsr.w   sub_FFF39A5F  ; XREF OUT: 0xFFF39A5F:sub_FFF39A5F
  FFF3990A  717256            add     #56h, r7, r2 ; 'V'
  FFF3990D  EF61              mov.l   r6, r1
  FFF3990F  395001            bsr.w   sub_FFF39A5F  ; XREF OUT: 0xFFF39A5F:sub_FFF39A5F
  FFF39912  FB3216D90000      mov.l   #byte_D916, r3  ; XREF OUT: 0x0000D916:byte_D916
  FFF39918  5835              movu.b  [r3], r5
  FFF3991A  6105              cmp     #0, r5
  FFF3991C  217A              bne.b   loc_FFF39996  ; XREF OUT: 0xFFF39996:loc_FFF39996
  FFF3991E  FB3217D90000      mov.l   #byte_D917, r3  ; XREF OUT: 0x0000D917:byte_D917
  FFF39924  5834              movu.b  [r3], r4
  FFF39926  714500            add     #0, r4, r5
  FFF39929  1C                bne.s   loc_FFF3992D  ; XREF OUT: 0xFFF3992D:loc_FFF3992D
  FFF3992A  754512            mov.l   #12h, r5
loc_FFF3992D:
  ; XREF IN: 0xFFF39929(Code_Near_Jump)
  FFF3992D  6015              sub     #1, r5
  FFF3992F  C335              mov.b   r5, [r3]
  FFF39931  5D752A            movu.w  54h[r7], r5
  FFF39934  FB9218D90000      mov.l   #byte_D918, r9  ; XREF OUT: 0x0000D918:byte_D918
  FFF3993A  06C17555          sub     0AAh[r7].uw, r5
  FFF3993E  5892              movu.b  [r9], r2
  FFF39940  FBF28A360000      mov.l   #byte_368A, r15  ; XREF OUT: 0x0000368A:byte_368A
  FFF39946  FE52F4            mov.w   [r2, r15], r4
  FFF39949  DF53              mov.w   r5, r3
  FFF3994B  FB7284080000      mov.l   #byte_884, r7  ; XREF OUT: 0x00000884:byte_884
  FFF39951  FF0543            sub     r4, r3, r5
  FFF39954  EC74              mov.l   [r7], r4
  FFF39956  DF55              mov.w   r5, r5
  FFF39958  4B54              add     r5, r4
  FFF3995A  EF21              mov.l   r2, r1
  FFF3995C  E374              mov.l   r4, [r7]
  FFF3995E  FE12F3            mov.w   r3, [r2, r15]
  FFF39961  6102              cmp     #0, r2
  FFF39963  1B                bne.s   loc_FFF39966  ; XREF OUT: 0xFFF39966:loc_FFF39966
  FFF39964  6681              mov.l   #8, r1
loc_FFF39966:
  ; XREF IN: 0xFFF39963(Code_Near_Jump)
  FFF39966  FB329A360000      mov.l   #byte_369A, r3  ; XREF OUT: 0x0000369A:byte_369A
  FFF3996C  6A34              shar    #3, r4
  FFF3996E  5C35              movu.w  [r3], r5
  FFF39970  6011              sub     #1, r1
  FFF39972  DF44              mov.w   r4, r4
  FFF39974  C391              mov.b   r1, [r9]
  FFF39976  4754              cmp     r5, r4
  FFF39978  290D              blt.b   loc_FFF39985  ; XREF OUT: 0xFFF39985:loc_FFF39985
  FFF3997A  FB4219D90000      mov.l   #byte_D919, r4  ; XREF OUT: 0x0000D919:byte_D919
  FFF39980  F84401            mov.b   #1, [r4]
  FFF39983  2E50              bra.b   loc_FFF399D3  ; XREF OUT: 0xFFF399D3:loc_FFF399D3
loc_FFF39985:
  ; XREF IN: 0xFFF39978(Code_Near_Jump)
  FFF39985  7E15              neg     r5
  FFF39987  4754              cmp     r5, r4
  FFF39989  2A4A              bgt.b   loc_FFF399D3  ; XREF OUT: 0xFFF399D3:loc_FFF399D3
  FFF3998B  FB4219D90000      mov.l   #byte_D919, r4  ; XREF OUT: 0x0000D919:byte_D919
  FFF39991  F84400            mov.b   #0, [r4]
  FFF39994  2E3F              bra.b   loc_FFF399D3  ; XREF OUT: 0xFFF399D3:loc_FFF399D3
loc_FFF39996:
  ; XREF IN: 0xFFF3991C(Code_Near_Jump)
  FFF39996  6125              cmp     #2, r5
  FFF39998  213B              bne.b   loc_FFF399D3  ; XREF OUT: 0xFFF399D3:loc_FFF399D3
  FFF3999A  5D752A            movu.w  54h[r7], r5
  FFF3999D  FB32A0360000      mov.l   #byte_36A0, r3  ; XREF OUT: 0x000036A0:byte_36A0
  FFF399A3  06E00435          max     [r3].uw, r5
  FFF399A7  5D7455            movu.w  0AAh[r7], r4
  FFF399AA  D335              mov.w   r5, [r3]
  FFF399AC  06E1043401        max     2[r3].uw, r4
  FFF399B1  FB22A4360000      mov.l   #byte_36A4, r2  ; XREF OUT: 0x000036A4:byte_36A4
  FFF399B7  5C25              movu.w  [r2], r5
  FFF399B9  903C              mov.w   r4, 2[r3]
  FFF399BB  6105              cmp     #0, r5
  FFF399BD  2112              bne.b   loc_FFF399CF  ; XREF OUT: 0xFFF399CF:loc_FFF399CF
  FFF399BF  FB529C360000      mov.l   #byte_369C, r5  ; XREF OUT: 0x0000369C:byte_369C
  FFF399C5  D035              mov.w   [r3], [r5]
  FFF399C7  905C              mov.w   r4, 2[r5]
  FFF399C9  75455B            mov.l   #5Bh, r5 ; '['
  FFF399CC  F83600            mov.l   #0, [r3]
loc_FFF399CF:
  ; XREF IN: 0xFFF399BD(Code_Near_Jump)
  FFF399CF  6015              sub     #1, r5
  FFF399D1  D325              mov.w   r5, [r2]
loc_FFF399D3:
  ; XREF IN: 0xFFF39983(Code_Near_Jump), 0xFFF39989(Code_Near_Jump), 0xFFF39994(Code_Near_Jump), 0xFFF39998(Code_Near_Jump), 0xFFF399D6(Code_Near_Jump)
  FFF399D3  F58510            btst    #5, 10h[r8].b
  FFF399D6  21FD              bne.b   loc_FFF399D3  ; XREF OUT: 0xFFF399D3:loc_FFF399D3
  FFF399D8  2E29              bra.b   loc_FFF39A01  ; XREF OUT: 0xFFF39A01:loc_FFF39A01
loc_FFF399DA:
  ; XREF IN: 0xFFF398E1(Code_Near_Jump)
  FFF399DA  58F4              movu.b  [r15], r4
  FFF399DC  FE5463            mov.w   [r4, r6], r3
  FFF399DF  FE1461            mov.w   r1, [r4, r6]
  FFF399E2  B02D              movu.b  1[r2], r5
  FFF399E4  6105              cmp     #0, r5
  FFF399E6  1C                bne.s   loc_FFF399EA  ; XREF OUT: 0xFFF399EA:loc_FFF399EA
  FFF399E7  4B31              add     r3, r1
  FFF399E9  0B                bra.s   loc_FFF399EC  ; XREF OUT: 0xFFF399EC:loc_FFF399EC
loc_FFF399EA:
  ; XREF IN: 0xFFF399E6(Code_Near_Jump)
  FFF399EA  4331              sub     r3, r1
loc_FFF399EC:
  ; XREF IN: 0xFFF399E9(Code_Near_Jump)
  FFF399EC  6104              cmp     #0, r4
  FFF399EE  1B                bne.s   loc_FFF399F1  ; XREF OUT: 0xFFF399F1:loc_FFF399F1
  FFF399EF  5824              movu.b  [r2], r4
loc_FFF399F1:
  ; XREF IN: 0xFFF399EE(Code_Near_Jump)
  FFF399F1  6014              sub     #1, r4
  FFF399F3  FD20F4            mov.b   r4, [r15+]
  FFF399F6  5825              movu.b  [r2], r5
  FFF399F8  6222              add     #2, r2
  FFF399FA  6C15              shll    #1, r5
  FFF399FC  4B56              add     r5, r6
  FFF399FE  38DFFE            bra.w   loc_FFF398DD  ; XREF OUT: 0xFFF398DD:loc_FFF398DD
loc_FFF39A01:
  ; XREF IN: 0xFFF399D8(Code_Near_Jump)
  FFF39A01  5C85              movu.w  [r8], r5
  FFF39A03  5CA4              movu.w  [r10], r4
  FFF39A05  4B54              add     r5, r4
  FFF39A07  D3A4              mov.w   r4, [r10]
  FFF39A09  6F6A              popm    r6-r10
  FFF39A0B  044197FC          bra.a   sub_FFF0314C  ; XREF OUT: 0xFFF0314C:sub_FFF0314C
