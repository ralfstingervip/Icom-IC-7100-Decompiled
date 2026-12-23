; ============================================================================
; Function: sub_25A46
; Address:  0x00025A46 - 0x00025A88 (size=66 bytes, chunks=1)
; Callers (1):
;   <- 0x00025BF8 (sub_25B96) [Code_Near_Call]
; ============================================================================

sub_25A46:
  ; XREF IN: 0x00025BF8(Code_Near_Call)
  00025A46  5066              psh     T2
  00025A48  46A3              bset    M40
  00025A4A  4663              bset    FRCT
  00025A4C  2256              mov     T1, T2
  00025A4E  2240              mov     T0, AC0
  00025A50  3D34              || mov #3, T0
  00025A52  9089              mov     XAR0, XAR1
  00025A54  4540              || sfts AC0, #-1
  00025A56  7C0001A0          sub     #1, AC0, AR2
  00025A5A  52AE              mov     AR2, BRC0
  00025A5C  4029              add     #2, AR1
  00025A5E  909A              mov     XAR1, XAR2
  00025A60  B043              mov     *AR2+ << #16, AC0
  00025A62  4B98              || rptblocal loc_25A7C  ; XREF OUT: 0x00025A7C:loc_25A7C
  00025A64  8D013E            add     *AR0 << #16, AC0, AC2
  00025A67  B124              || mov *(AR2+T0) << #16, AC1
  00025A69  8D001E            sub     AC0, *AR0 << #16, AC3
  00025A6C  E736A8            || mov hi(AC2 << T2), *AR0+
  00025A6F  20                nop
  00025A70  8D009E            add     *AR0 << #16, AC1, AC2
  00025A73  E764E8            || mov hi(AC3 << T2), *AR1+
  00025A76  8D003E            sub     AC1, *AR0 << #16, AC3
  00025A79  E776A8            || mov hi(AC2 << T2), *(AR0+T0)
loc_25A7C:
  ; XREF IN: 0x00025A62(Data_Informational)
  00025A7C  8744BCC0          mov     *AR2+ << #16, AC0
  00025A80  4662              bclr    FRCT
  00025A82  46A2              bclr    M40
  00025A84  5062              pop     T2
  00025A86  4804              ret
