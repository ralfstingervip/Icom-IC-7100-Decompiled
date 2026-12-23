; ============================================================================
; Function: sub_2B463
; Address:  0x0002B463 - 0x0002B49E (size=59 bytes, chunks=1)
; Callers (2):
;   <- 0x00022D47 (sub_22BEB) [Code_Near_Call]
;   <- 0x00022D5B (sub_22BEB) [Code_Near_Call]
; ============================================================================

sub_2B463:
  ; XREF IN: 0x00022D47(Code_Near_Call), 0x00022D5B(Code_Near_Call)
  0002B463  7AAAAA2A          mov     #-5556h << #16, AC2
  0002B467  7EAAAA22          or      #0AAAAh, AC2, AC2
  0002B46B  2802              and     AC0, AC2
  0002B46D  040229            bcc     loc_2B499, AC2 == #0  ; XREF OUT: 0x0002B499:loc_2B499
  0002B470  04341D            bcc     loc_2B490, T0 <= #0  ; XREF OUT: 0x0002B490:loc_2B490
  0002B473  7AAAAA0A          mov     #-5556h << #16, AC0
  0002B477  7EAAAA00          or      #0AAAAh, AC0, AC0
  0002B47B  2810              and     AC1, AC0
  0002B47D  040010            bcc     loc_2B490, AC0 == #0  ; XREF OUT: 0x0002B490:loc_2B490
  0002B480  5250              mov     T1, hi(AC0)
  0002B482  104508            sfts    AC0, #8, AC1
  0002B485  5240              mov     T0, hi(AC0)
  0002B487  2610              sub     AC1, AC0
loc_2B489:
  ; XREF IN: 0x0002B495(Code_Near_Jump)
  0002B489  100730            sftl    AC0, #-16
  0002B48C  C001              mov     AC0, *AR0
  0002B48E  4A0C              b       locret_2B49C  ; XREF OUT: 0x0002B49C:locret_2B49C
loc_2B490:
  ; XREF IN: 0x0002B470(Code_Near_Jump), 0x0002B47D(Code_Near_Jump)
  0002B490  5250              mov     T1, hi(AC0)
  0002B492  100508            sfts    AC0, #8
  0002B495  4A70              b       loc_2B489  ; XREF OUT: 0x0002B489:loc_2B489
  0002B497  4540              || sfts AC0, #-1
loc_2B499:
  ; XREF IN: 0x0002B46D(Code_Near_Jump)
  0002B499  E60100            mov     #0, *AR0
locret_2B49C:
  ; XREF IN: 0x0002B48E(Code_Near_Jump)
  0002B49C  4804              ret
