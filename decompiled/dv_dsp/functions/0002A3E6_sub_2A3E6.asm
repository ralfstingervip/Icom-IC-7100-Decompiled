; ============================================================================
; Function: sub_2A3E6
; Address:  0x0002A3E6 - 0x0002A476 (size=144 bytes, chunks=1)
; Callers (2):
;   <- 0x0002A47F (sub_2A476) [Code_Near_Jump]
;   <- 0x0002A4F3 (sub_2A4E5) [Code_Near_Call]
; Callees (1):
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
; ============================================================================

sub_2A3E6:
  ; XREF IN: 0x0002A4F3(Code_Near_Call)
  0002A3E6  5066              psh     T2
  0002A3E8  50D5              pshboth XAR5
  0002A3EA  50E5              pshboth XAR6
  0002A3EC  50F5              pshboth XAR7
  0002A3EE  4EFF              aadd    #-1, SP
  0002A3F0  EC01FE            amar    *AR0, XAR7
  0002A3F3  EC21EE            amar    *AR1, XAR6
  0002A3F6  141484            aadd    #14h, AR0
  0002A3F9  2346              || mov T0, T2
  0002A3FB  E6ED000013        mov     #0, *AR7(#13h)
  0002A400  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  0002A404  ECEDDE0013        amar    *AR7(#13h), XAR5
  0002A409  76004098          mov     #40h, AR1
  0002A40D  ECC1BE            amar    *AR6, XAR3
  0002A410  1460B0            aadd    T2, AR3
  0002A413  136890            || cmp T2 >= AR1, TC1
  0002A416  B06DFFFF          mov     *AR3(#-1) << #16, AC0
  0002A41A  046420            bcc     loc_2A43D, TC1  ; XREF OUT: 0x0002A43D:loc_2A43D
  0002A41D  76003F98          mov     #3Fh, AR1
  0002A421  2669              sub     T2, AR1
  0002A423  529E              mov     AR1, BRC0
  0002A425  ECEDBE0014        amar    *AR7(#14h), XAR3
  0002A42A  1460B0            aadd    T2, AR3
  0002A42D  4793              || bset SATD
  0002A42F  7A05C52A          mov     #5C5h << #16, AC2
  0002A433  529C              mov     AR1, CSR
  0002A435  4800              rpt     CSR
  0002A437  2720              || sub AC2, AC0
  0002A439  BC63              mov     hi(AC0), *AR3+
  0002A43B  2720              || sub AC2, AC0
loc_2A43D:
  ; XREF IN: 0x0002A41A(Code_Near_Jump)
  0002A43D  76002E98          mov     #2Eh, AR1
  0002A441  126490            cmp     T2 < AR1, TC1
  0002A444  ECADBE003F        amar    *AR5(#3Fh), XAR3
  0002A449  046410            bcc     loc_2A45C, TC1  ; XREF OUT: 0x0002A45C:loc_2A45C
  0002A44C  7C002E96          sub     #2Eh, T2, AR1
  0002A450  529C              mov     AR1, CSR
  0002A452  ECADAE0041        amar    *AR5(#41h), XAR2
  0002A457  4800              rpt     CSR
  0002A459  806914            mov     *AR3-, *AR2+
loc_2A45C:
  ; XREF IN: 0x0002A449(Code_Near_Jump), 0x0002A47F(Code_Near_Jump)
  0002A45C  ECA1BE            amar    *AR5, XAR3
  0002A45F  B4A3              amar    *AR5+
  0002A461  B465              amar    *AR3-
  0002A463  4D12              || rpt #12h
  0002A465  80A5A4            mov     *AR5+, *AR3-
  0002A468  4692              bclr    SATD
  0002A46A  4E01              aadd    #1, SP
  0002A46C  50F4              popboth XAR7
  0002A46E  50E4              popboth XAR6
  0002A470  50D4              popboth XAR5
  0002A472  5062              pop     T2
  0002A474  4804              ret
