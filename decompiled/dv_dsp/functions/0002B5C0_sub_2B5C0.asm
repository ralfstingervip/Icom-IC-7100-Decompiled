; ============================================================================
; Function: sub_2B5C0
; Address:  0x0002B5C0 - 0x0002B5D4 (size=20 bytes, chunks=1)
; Callers (57):
;   <- 0x00022976 (sub_22943) [Code_Near_Call]
;   <- 0x00022AB2 (sub_22A89) [Code_Near_Call]
;   <- 0x00023010 (sub_22FE6) [Code_Near_Call]
;   <- 0x0002364D (sub_23560) [Code_Near_Call]
;   <- 0x000236AC (sub_23560) [Code_Near_Call]
;   <- 0x00024C1B (sub_24BF4) [Code_Near_Call]
;   <- 0x00024DB8 (sub_24D78) [Code_Near_Call]
;   <- 0x00024DE4 (sub_24D78) [Code_Near_Call]
;   <- 0x00024E00 (sub_24D78) [Code_Near_Call]
;   <- 0x00024E0F (sub_24D78) [Code_Near_Call]
;   <- 0x00024E1E (sub_24D78) [Code_Near_Call]
;   <- 0x00024E2F (sub_24D78) [Code_Near_Call]
;   <- 0x00024E8F (sub_24D78) [Code_Near_Call]
;   <- 0x00024EA5 (sub_24D78) [Code_Near_Call]
;   <- 0x00024EEE (sub_24D78) [Code_Near_Call]
;   <- 0x00024F0D (sub_24D78) [Code_Near_Call]
;   <- 0x00024F1C (sub_24D78) [Code_Near_Call]
;   <- 0x00024F50 (sub_24D78) [Code_Near_Call]
;   <- 0x00024F60 (sub_24D78) [Code_Near_Call]
;   <- 0x00024F72 (sub_24D78) [Code_Near_Call]
;   <- 0x00024F82 (sub_24D78) [Code_Near_Call]
;   <- 0x00024F94 (sub_24D78) [Code_Near_Call]
;   <- 0x00024FA1 (sub_24D78) [Code_Near_Call]
;   <- 0x00024FC5 (sub_24D78) [Code_Near_Call]
;   <- 0x00024FD6 (sub_24D78) [Code_Near_Call]
;   <- 0x00024FE5 (sub_24D78) [Code_Near_Call]
;   <- 0x00025012 (sub_24D78) [Code_Near_Call]
;   <- 0x0002502A (sub_24D78) [Code_Near_Call]
;   <- 0x0002503A (sub_24D78) [Code_Near_Call]
;   <- 0x00025049 (sub_24D78) [Code_Near_Call]
;   <- 0x00025054 (sub_24D78) [Code_Near_Call]
;   <- 0x00025173 (sub_25148) [Code_Near_Call]
;   <- 0x000251E6 (sub_251BC) [Code_Near_Call]
;   <- 0x00025241 (sub_251BC) [Code_Near_Call]
;   <- 0x00025428 (sub_253D6) [Code_Near_Call]
;   <- 0x0002552D (sub_253D6) [Code_Near_Call]
;   <- 0x000262C3 (sub_26282) [Code_Near_Call]
;   <- 0x0002693E (sub_26916) [Code_Near_Call]
;   <- 0x00026A94 (sub_26A31) [Code_Near_Call]
;   <- 0x00026F5F (sub_26EF4) [Code_Near_Call]
;   <- 0x00027953 (sub_278FD) [Code_Near_Call]
;   <- 0x00027E7B (sub_27D85) [Code_Near_Call]
;   <- 0x0002886B (sub_287E7) [Code_Near_Call]
;   <- 0x00028A24 (sub_28A00) [Code_Near_Call]
;   <- 0x00028D6C (sub_28CF4) [Code_Near_Call]
;   <- 0x00028D8F (sub_28CF4) [Code_Near_Call]
;   <- 0x00028DA0 (sub_28CF4) [Code_Near_Call]
;   <- 0x00028DB6 (sub_28CF4) [Code_Near_Call]
;   <- 0x000290B4 (sub_28FF2) [Code_Near_Call]
;   <- 0x0002915E (sub_28FF2) [Code_Near_Call]
;   ... (7 more callers)
; ============================================================================

sub_2B5C0:
  ; XREF IN: 0x00022976(Code_Near_Call), 0x00022AB2(Code_Near_Call), 0x00023010(Code_Near_Call), 0x0002364D(Code_Near_Call), 0x000236AC(Code_Near_Call), 0x00024C1B(Code_Near_Call), 0x00024DB8(Code_Near_Call), 0x00024DE4(Code_Near_Call), ... (+49)
  0002B5C0  66B5              bcc     loc_2B5CF, T1 <= #0  ; XREF OUT: 0x0002B5CF:loc_2B5CF
  0002B5C2  7C000195          sub     #1, T1, AR1
  0002B5C6  529C              mov     AR1, CSR
  0002B5C8  EC01BE            amar    *AR0, XAR3
  0002B5CB  4900              || rpt CSR
  0002B5CD  C463              mov     T0, *AR3+
loc_2B5CF:
  ; XREF IN: 0x0002B5C0(Code_Near_Jump)
  0002B5CF  145080            aadd    T1, AR0
  0002B5D2  4904              || ret
