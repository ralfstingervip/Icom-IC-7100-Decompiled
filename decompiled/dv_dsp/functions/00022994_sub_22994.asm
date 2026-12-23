; ============================================================================
; Function: sub_22994
; Address:  0x00022994 - 0x00022A1D (size=137 bytes, chunks=1)
; Callers (2):
;   <- 0x00022B59 (sub_22A89) [Code_Near_Call]
;   <- 0x00022B6A (sub_22A89) [Code_Near_Call]
; ============================================================================

sub_22994:
  ; XREF IN: 0x00022B59(Code_Near_Call), 0x00022B6A(Code_Near_Call)
  00022994  768801A8          mov     #-77FFh, AR2
  00022998  1258A0            cmp     T1 >= AR2, TC1
  0002299B  76880158          mov     #-77FFh, T1
  0002299F  9EF4              xccpart !TC1
  000229A1  225C              mov     T1, AR4
  000229A3  043433            bcc     loc_229D9, T0 <= #0  ; XREF OUT: 0x000229D9:loc_229D9
  000229A6  7C0001A4          sub     #1, T0, AR2
  000229AA  52AE              mov     AR2, BRC0
  000229AC  5291              mov     AR1, hi(AC1)
  000229AE  4793              || bset SATD
  000229B0  EC01BE            amar    *AR0, XAR3
  000229B3  1B0001            || or #0, AC1, AC0
  000229B6  14A0B0            aadd    AR2, AR3
  000229B9  4B9C              || rptblocal loc_229D7  ; XREF OUT: 0x000229D7:loc_229D7
  000229BB  AA61              mov     *AR3, AR2
  000229BD  53C2              || mov AR4, hi(AC2)
  000229BF  2602              sub     AC0, AC2
  000229C1  13A8C0            || cmp AR2 >= AR4, TC1
  000229C4  CC61              mov     AR4, *AR3
  000229C6  9EF4              xccpart !TC1
  000229C8  768801A8          mov     #-77FFh, AR2
  000229CC  452C              || mov hi(AC2), AR4
  000229CE  12C8A0            cmp     AR4 >= AR2, TC1
  000229D1  768801C8          mov     #-77FFh, AR4
  000229D5  9EF4              xccpart !TC1
loc_229D7:
  ; XREF IN: 0x000229B9(Data_Informational)
  000229D7  B465              amar    *AR3-
loc_229D9:
  ; XREF IN: 0x000229A3(Code_Near_Jump)
  000229D9  760037A8          mov     #37h, AR2
  000229DD  1248A0            cmp     T0 >= AR2, TC1
  000229E0  046436            bcc     loc_22A19, TC1  ; XREF OUT: 0x00022A19:loc_22A19
  000229E3  7B0001A4          add     #1, T0, AR2
  000229E7  76003698          mov     #36h, AR1
  000229EB  5391              || mov AR1, hi(AC1)
  000229ED  2649              sub     T0, AR1
  000229EF  529E              mov     AR1, BRC0
  000229F1  4693              bset    SATD
  000229F3  1A0001            or      #0, AC1, AC0
  000229F6  14A080            aadd    AR2, AR0
  000229F9  4B9C              || rptblocal loc_22A17  ; XREF OUT: 0x00022A17:loc_22A17
  000229FB  A901              mov     *AR0, AR1
  000229FD  5352              || mov T1, hi(AC2)
  000229FF  2602              sub     AC0, AC2
  00022A01  139850            || cmp AR1 >= T1, TC1
  00022A04  C501              mov     T1, *AR0
  00022A06  9EF4              xccpart !TC1
  00022A08  76880198          mov     #-77FFh, AR1
  00022A0C  4525              || mov hi(AC2), T1
  00022A0E  125890            cmp     T1 >= AR1, TC1
  00022A11  76880158          mov     #-77FFh, T1
  00022A15  9EF4              xccpart !TC1
loc_22A17:
  ; XREF IN: 0x000229F9(Data_Informational)
  00022A17  B403              amar    *AR0+
loc_22A19:
  ; XREF IN: 0x000229E0(Code_Near_Jump)
  00022A19  4692              bclr    SATD
  00022A1B  4804              ret
