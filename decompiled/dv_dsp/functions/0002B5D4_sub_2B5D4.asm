; ============================================================================
; Function: sub_2B5D4
; Address:  0x0002B5D4 - 0x0002B5E8 (size=20 bytes, chunks=1)
; Callers (30):
;   <- 0x00020B78 (sub_20B31) [Code_Near_Call]
;   <- 0x00022E3D (sub_22BEB) [Code_Near_Call]
;   <- 0x00022FB3 (sub_22F67) [Code_Near_Call]
;   <- 0x0002363C (sub_23560) [Code_Near_Call]
;   <- 0x00023897 (sub_23560) [Code_Near_Call]
;   <- 0x00023A7A (sub_23A2B) [Code_Near_Call]
;   <- 0x00023AF3 (sub_23A2B) [Code_Near_Call]
;   <- 0x00023CA9 (sub_23BA2) [Code_Near_Call]
;   <- 0x00023CB7 (sub_23BA2) [Code_Near_Call]
;   <- 0x00024C3E (sub_24BF4) [Code_Near_Call]
;   <- 0x00024CD1 (sub_24BF4) [Code_Near_Call]
;   <- 0x000251B4 (sub_25180) [Code_Near_Call]
;   <- 0x000272E3 (sub_27260) [Code_Near_Call]
;   <- 0x00027D51 (sub_27C6E) [Code_Near_Call]
;   <- 0x00027DEF (sub_27D85) [Code_Near_Call]
;   <- 0x00027E0B (sub_27D85) [Code_Near_Call]
;   <- 0x00027EFD (sub_27D85) [Code_Near_Call]
;   <- 0x000281CB (sub_281B1) [Code_Near_Call]
;   <- 0x00028215 (sub_281F5) [Code_Near_Call]
;   <- 0x00028746 (sub_28689) [Code_Near_Call]
;   <- 0x000287B8 (sub_28756) [Code_Near_Call]
;   <- 0x0002930F (sub_29252) [Code_Near_Call]
;   <- 0x00029374 (sub_2931F) [Code_Near_Call]
;   <- 0x00029A31 (sub_298B1) [Code_Near_Call]
;   <- 0x00029EFB (sub_29EAB) [Code_Near_Call]
;   <- 0x0002A273 (sub_2A24D) [Code_Near_Call]
;   <- 0x0002A400 (sub_2A3E6) [Code_Near_Call]
;   <- 0x0002AC44 (sub_2ABFB) [Code_Near_Call]
;   <- 0x0002B1AB (sub_2B133) [Code_Near_Call]
;   <- 0x0002B5B8 (sub_2B593) [Code_Near_Call]
; ============================================================================

sub_2B5D4:
  ; XREF IN: 0x00020B78(Code_Near_Call), 0x00022E3D(Code_Near_Call), 0x00022FB3(Code_Near_Call), 0x0002363C(Code_Near_Call), 0x00023897(Code_Near_Call), 0x00023A7A(Code_Near_Call), 0x00023AF3(Code_Near_Call), 0x00023CA9(Code_Near_Call), ... (+22)
  0002B5D4  6734              bcc     loc_2B5E4, T0 <= #0  ; XREF OUT: 0x0002B5E4:loc_2B5E4
  0002B5D6  7C0001A4          sub     #1, T0, AR2
  0002B5DA  52AC              mov     AR2, CSR
  0002B5DC  EC01BE            amar    *AR0, XAR3
  0002B5DF  4900              || rpt CSR
  0002B5E1  802594            mov     *AR1+, *AR3+
loc_2B5E4:
  ; XREF IN: 0x0002B5D4(Code_Near_Jump)
  0002B5E4  B407              amar    *(AR0+T0)
  0002B5E6  4804              ret
