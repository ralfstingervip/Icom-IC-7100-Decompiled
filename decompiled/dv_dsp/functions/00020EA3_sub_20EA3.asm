; ============================================================================
; Function: sub_20EA3
; Address:  0x00020EA3 - 0x00020EEE (size=75 bytes, chunks=1)
; Callers (4):
;   <- 0x000210DD (sub_210AF) [Code_Near_Call]
;   <- 0x000210F2 (sub_210AF) [Code_Near_Call]
;   <- 0x0002118C (sub_210AF) [Code_Near_Call]
;   <- 0x000211A1 (sub_210AF) [Code_Near_Call]
; Callees (1):
;   -> 0x00020E59 (sub_20E59) [Code_Near_Call]
; ============================================================================

sub_20EA3:
  ; XREF IN: 0x000210DD(Code_Near_Call), 0x000210F2(Code_Near_Call), 0x0002118C(Code_Near_Call), 0x000211A1(Code_Near_Call)
  00020EA3  3876              psh     T3, T2
  00020EA5  50D5              pshboth XAR5
  00020EA7  50E5              pshboth XAR6
  00020EA9  3C02              mov     #0, AC2
  00020EAB  EC21CE            amar    *AR1, XAR4
  00020EAE  3D74              || mov #7, T0
  00020EB0  EC01DE            amar    *AR0, XAR5
  00020EB3  3D07              || mov #0, T3
  00020EB5  EC41EE            amar    *AR2, XAR6
  00020EB8  3D06              || mov #0, T2
  00020EBA  4EFF              aadd    #-1, SP
loc_20EBC:
  ; XREF IN: 0x00020EDC(Code_Near_Jump)
  00020EBC  A163              mov     *AR3+, AC1
  00020EBE  90E0              mov     XAR6, AC0
  00020EC0  5010              sftl    AC1, #1
  00020EC2  2410              add     AC1, AC0
  00020EC4  9008              mov     AC0, XAR0
  00020EC6  08FF90            call    sub_20E59  ; XREF OUT: 0x00020E59:sub_20E59
  00020EC9  120420            cmp     AC0 < AC2, TC1
  00020ECC  2267              mov     T2, T3
  00020ECE  9EF4              xccpart !TC1
  00020ED0  3C49              mov     #4, AR1
  00020ED2  1A0020            or      #0, AC0, AC2
  00020ED5  9EF4              xccpart !TC1
  00020ED7  4016              add     #1, T2
  00020ED9  126490            cmp     T2 < AR1, TC1
  00020EDC  0464DD            bcc     loc_20EBC, TC1  ; XREF OUT: 0x00020EBC:loc_20EBC
  00020EDF  EBA128            mov     AC2, dbl(*AR5)
  00020EE2  C781              mov     T3, *AR4
  00020EE4  4E01              aadd    #1, SP
  00020EE6  50E4              popboth XAR6
  00020EE8  50D4              popboth XAR5
  00020EEA  3A76              pop     T3, T2
  00020EEC  4804              ret
