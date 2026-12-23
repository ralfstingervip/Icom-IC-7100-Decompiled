; ============================================================================
; Function: sub_2B3CB
; Address:  0x0002B3CB - 0x0002B420 (size=85 bytes, chunks=1)
; Callers (1):
;   <- 0x00028790 (sub_28756) [Code_Near_Call]
; ============================================================================

sub_2B3CB:
  ; XREF IN: 0x00028790(Code_Near_Call)
  0002B3CB  3876              psh     T3, T2
  0002B3CD  50D5              pshboth XAR5
  0002B3CF  3C07              mov     #0, T3
  0002B3D1  043540            bcc     loc_2B414, T1 <= #0  ; XREF OUT: 0x0002B414:loc_2B414
  0002B3D4  7C0001B5          sub     #1, T1, AR3
  0002B3D8  52BE              mov     AR3, BRC0
  0002B3DA  7A7FFF3A          mov     #7FFFh << #16, AC3
  0002B3DE  F506024098        or      #240h, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  0002B3E3  3C06              mov     #0, T2
  0002B3E5  7C0001D4          sub     #1, T0, AR5
  0002B3E9  EC21CE            amar    *AR1, XAR4
  0002B3EC  274A              || sub T0, AR2
  0002B3EE  22A4              mov     AR2, T0
  0002B3F0  4214              sub     #1, T0
  0002B3F2  52DC              mov     AR5, CSR
  0002B3F4  7EFFFF33          or      #0FFFFh, AC3, AC3
  0002B3F8  4B96              || rptblocal loc_2B410  ; XREF OUT: 0x0002B410:loc_2B410
  0002B3FA  EC01BE            amar    *AR0, XAR3
  0002B3FD  3D01              || mov #0, AC1
  0002B3FF  818594            sub     *AR4+, *AR3+, AC0
  0002B402  4900              || rpt CSR
  0002B404  868591E0          sqdst   *AR4+, *AR3+, AC0, AC1
  0002B408  3013              min     AC1, AC3
  0002B40A  53DC              || mov AR5, CSR
  0002B40C  2267              mov     T2, T3
  0002B40E  9EF6              xccpart !CARRY
loc_2B410:
  ; XREF IN: 0x0002B3F8(Data_Informational)
  0002B410  B487              amar    *(AR4+T0)
  0002B412  4116              || add #1, T2
loc_2B414:
  ; XREF IN: 0x0002B3D1(Code_Near_Jump)
  0002B414  4662              bclr    FRCT
  0002B416  4692              bclr    SATD
  0002B418  2274              mov     T3, T0
  0002B41A  50D4              popboth XAR5
  0002B41C  3A76              pop     T3, T2
  0002B41E  4804              ret
