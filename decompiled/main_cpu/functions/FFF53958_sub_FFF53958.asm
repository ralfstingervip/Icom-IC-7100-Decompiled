; ============================================================================
; Function: sub_FFF53958
; Address:  0xFFF53958 - 0xFFF53A1D (size=197 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF388CD (sub_FFF388C9) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF1AAA0 (sub_FFF1AAA0) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF5AF5B (sub_FFF5AF5B) [Code_Near_Call]
;   -> 0xFFF5AF1B (sub_FFF5AF1B) [Code_Near_Call]
;   -> 0xFFF3B912 (sub_FFF3B8FC) [Code_Near_Call]
;   -> 0xFFF54024 (sub_FFF54024) [Code_Near_Call]
;   -> 0xFFF53FC6 (sub_FFF53FC6) [Code_Near_Call]
;   -> 0xFFF5394C (sub_FFF5394C) [Code_Near_Call]
;   -> 0xFFF4D2A5 (sub_FFF4D2A5) [Code_Near_Jump]
; ============================================================================

sub_FFF53958:
  ; XREF IN: 0xFFF388CD(Code_Near_Call)
  FFF53958  6E68              pushm   r6-r8
  FFF5395A  FB827FF10000      mov.l   #byte_F17F, r8  ; XREF OUT: 0x0000F17F:byte_F17F
  FFF53960  5885              movu.b  [r8], r5
  FFF53962  FB6244CF0000      mov.l   #byte_CF44, r6  ; XREF OUT: 0x0000CF44:byte_CF44
  FFF53968  FEC562            movu.b  [r5, r6], r2
  FFF5396B  FBF2ECEB0000      mov.l   #byte_EBEC, r15  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF53971  FB1265F10000      mov.l   #byte_F165, r1  ; XREF OUT: 0x0000F165:byte_F165
  FFF53977  6613              mov.l   #1, r3
  FFF53979  5AF79305          movu.b  593h[r15], r7
  FFF5397D  052371FC          bsr.a   sub_FFF1AAA0  ; XREF OUT: 0xFFF1AAA0:sub_FFF1AAA0
  FFF53981  5884              movu.b  [r8], r4
  FFF53983  714501            add     #1, r4, r5
  FFF53986  7555C8            cmp     #-38h, r5
  FFF53989  2221              bgeu.b  loc_FFF539AA  ; XREF OUT: 0xFFF539AA:loc_FFF539AA
  FFF5398B  4B64              add     r6, r4
  FFF5398D  714201            add     #1, r4, r2
  FFF53990  7543C8            mov.l   #-38h, r3
  FFF53993  4353              sub     r5, r3
  FFF53995  4724              cmp     r2, r4
  FFF53997  2A08              bgt.b   loc_FFF5399F  ; XREF OUT: 0xFFF5399F:loc_FFF5399F
  FFF53999  EF41              mov.l   r4, r1
  FFF5399B  7F8F              smovf
  FFF5399D  2E0D              bra.b   loc_FFF539AA  ; XREF OUT: 0xFFF539AA:loc_FFF539AA
loc_FFF5399F:
  ; XREF IN: 0xFFF53997(Code_Near_Jump)
  FFF5399F  FF2143            add     r4, r3, r1
  FFF539A2  4B32              add     r3, r2
  FFF539A4  6011              sub     #1, r1
  FFF539A6  6012              sub     #1, r2
  FFF539A8  7F8B              smovb
loc_FFF539AA:
  ; XREF IN: 0xFFF53989(Code_Near_Jump), 0xFFF5399D(Code_Near_Jump)
  FFF539AA  FBF2ECEB0000      mov.l   #byte_EBEC, r15  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF539B0  5AF59305          movu.b  593h[r15], r5
  FFF539B4  7544C7            mov.l   #-39h, r4
  FFF539B7  42F59305          sub     593h[r15], r5
  FFF539BB  6215              add     #1, r5
  FFF539BD  2E0E              bra.b   loc_FFF539CB  ; XREF OUT: 0xFFF539CB:loc_FFF539CB
loc_FFF539BF:
  ; XREF IN: 0xFFF539CF(Code_Near_Jump)
  FFF539BF  5B44              movu.b  r4, r4
  FFF539C1  7543FF            mov.l   #-1, r3
  FFF539C4  FE0463            mov.b   r3, [r4, r6]
  FFF539C7  6014              sub     #1, r4
  FFF539C9  6015              sub     #1, r5
loc_FFF539CB:
  ; XREF IN: 0xFFF539BD(Code_Near_Jump)
  FFF539CB  5B55              movu.b  r5, r5
  FFF539CD  6105              cmp     #0, r5
  FFF539CF  21F0              bne.b   loc_FFF539BF  ; XREF OUT: 0xFFF539BF:loc_FFF539BF
  FFF539D1  5884              movu.b  [r8], r4
  FFF539D3  FEC465            movu.b  [r4, r6], r5
  FFF539D6  7555FF            cmp     #-1, r5
  FFF539D9  1D                bne.s   loc_FFF539DE  ; XREF OUT: 0xFFF539DE:loc_FFF539DE
  FFF539DA  6014              sub     #1, r4
  FFF539DC  C384              mov.b   r4, [r8]
loc_FFF539DE:
  ; XREF IN: 0xFFF539D9(Code_Near_Jump)
  FFF539DE  5B45              movu.b  r4, r5
  FFF539E0  7555C8            cmp     #-38h, r5
  FFF539E3  2305              bltu.b  loc_FFF539E8  ; XREF OUT: 0xFFF539E8:loc_FFF539E8
  FFF539E5  F88400            mov.b   #0, [r8]
loc_FFF539E8:
  ; XREF IN: 0xFFF539E3(Code_Near_Jump)
  FFF539E8  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF539EE  B94D              movu.w  0Ah[r4], r5
  FFF539F0  755596            cmp     #-6Ah, r5
  FFF539F3  1D                bne.s   loc_FFF539F8  ; XREF OUT: 0xFFF539F8:loc_FFF539F8
  FFF539F4  057B85FE          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF539F8:
  ; XREF IN: 0xFFF539F3(Code_Near_Jump)
  FFF539F8  05637500          bsr.a   sub_FFF5AF5B  ; XREF OUT: 0xFFF5AF5B:sub_FFF5AF5B
  FFF539FC  051F7500          bsr.a   sub_FFF5AF1B  ; XREF OUT: 0xFFF5AF1B:sub_FFF5AF1B
  FFF53A00  05127FFE          bsr.a   loc_FFF3B912  ; XREF OUT: 0xFFF3B912:loc_FFF3B912
  FFF53A04  5882              movu.b  [r8], r2
  FFF53A06  FB12C0F10000      mov.l   #byte_F1C0, r1  ; XREF OUT: 0x0000F1C0:byte_F1C0
  FFF53A0C  391806            bsr.w   sub_FFF54024  ; XREF OUT: 0xFFF54024:sub_FFF54024
  FFF53A0F  39B705            bsr.w   sub_FFF53FC6  ; XREF OUT: 0xFFF53FC6:sub_FFF53FC6
  FFF53A12  393AFF            bsr.w   sub_FFF5394C  ; XREF OUT: 0xFFF5394C:sub_FFF5394C
  FFF53A15  EF71              mov.l   r7, r1
  FFF53A17  6F68              popm    r6-r8
  FFF53A19  048C98FF          bra.a   sub_FFF4D2A5  ; XREF OUT: 0xFFF4D2A5:sub_FFF4D2A5
