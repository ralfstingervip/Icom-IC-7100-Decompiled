; ============================================================================
; Function: sub_24B1C
; Address:  0x00024B1C - 0x00024BF4 (size=216 bytes, chunks=1)
; Callers (1):
;   <- 0x00023B2D (sub_23A2B) [Code_Near_Call]
; ============================================================================

sub_24B1C:
  ; XREF IN: 0x00023B2D(Code_Near_Call)
  00024B1C  4EFD              aadd    #-3, SP
  00024B1E  763334A8          mov     #3334h, AR2
  00024B22  AC01              mov     *AR0, AR4
  00024B24  12C4A0            cmp     AR4 < AR2, TC1
  00024B27  046413            bcc     loc_24B3D, TC1  ; XREF OUT: 0x00024B3D:loc_24B3D
  00024B2A  A515              mov     *(AR0-T1), T1
  00024B2C  763333A8          mov     #3333h, AR2
  00024B30  EC01BE            amar    *AR0, XAR3
  00024B33  1354A0            || cmp T1 < AR2, TC1
  00024B36  1402B4            aadd    #2, AR3
  00024B39  6D6400AB          bcc     loc_24BE8, TC1  ; XREF OUT: 0x00024BE8:loc_24BE8
loc_24B3D:
  ; XREF IN: 0x00024B27(Code_Near_Jump)
  00024B3D  76199A58          mov     #199Ah, T1
  00024B41  EC01BE            amar    *AR0, XAR3
  00024B44  13C450            || cmp AR4 < T1, TC1
  00024B47  8A15              mov     *(AR0-T1), AR2
  00024B49  BA1C02            || aadd #2, AR3
  00024B4C  65E4              bcc     loc_24B59, TC1  ; XREF OUT: 0x00024B59:loc_24B59
  00024B4E  22C5              mov     AR4, T1
  00024B50  4445              sfts    T1, #-1
  00024B52  12A450            cmp     AR2 < T1, TC1
  00024B55  6D64008F          bcc     loc_24BE8, TC1  ; XREF OUT: 0x00024BE8:loc_24BE8
loc_24B59:
  ; XREF IN: 0x00024B4C(Code_Near_Jump)
  00024B59  76333458          mov     #3334h, T1
  00024B5D  12A450            cmp     AR2 < T1, TC1
  00024B60  6564              bcc     loc_24B6C, TC1  ; XREF OUT: 0x00024B6C:loc_24B6C
  00024B62  76333358          mov     #3333h, T1
  00024B66  12C450            cmp     AR4 < T1, TC1
  00024B69  046474            bcc     loc_24BE0, TC1  ; XREF OUT: 0x00024BE0:loc_24BE0
loc_24B6C:
  ; XREF IN: 0x00024B60(Code_Near_Jump)
  00024B6C  76199A58          mov     #199Ah, T1
  00024B70  12A450            cmp     AR2 < T1, TC1
  00024B73  6464              bcc     loc_24B7D, TC1  ; XREF OUT: 0x00024B7D:loc_24B7D
  00024B75  444A              sfts    AR2, #-1
  00024B77  12C4A0            cmp     AR4 < AR2, TC1
  00024B7A  046463            bcc     loc_24BE0, TC1  ; XREF OUT: 0x00024BE0:loc_24BE0
loc_24B7D:
  ; XREF IN: 0x00024B73(Code_Near_Jump)
  00024B7D  F9010F18          mov     *AR0 << #15, AC1
  00024B81  F9610F08          mov     *AR3 << #15, AC0
  00024B85  2410              add     AC1, AC0
  00024B87  BC13              mov     hi(AC0), *(AR0+T1)
  00024B89  B335              mov     *(AR1-T1) << #16, AC3
  00024B8B  AA21              mov     *AR1, AR2
  00024B8D  10B53F            sfts    AC3, #-1, AC2
  00024B90  EB0028            mov     AC2, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00024B93  53A1              || mov AR2, hi(AC1)
  00024B95  ED0028            mov     dbl(IER0), AC2  ; XREF OUT: 0x00000000:MMR_IER0
  00024B98  11153F            || sfts AC1, #-1, AC0
  00024B9B  760CCCC8          mov     #0CCCh, AR4
  00024B9F  2502              || add AC0, AC2
  00024BA1  BE33              mov     hi(AC2), *(AR1+T1)
  00024BA3  AB01              mov     *AR0, AR3
  00024BA5  12B8C0            cmp     AR3 >= AR4, TC1
  00024BA8  046445            bcc     loc_24BF0, TC1  ; XREF OUT: 0x00024BF0:loc_24BF0
  00024BAB  ED0052            sub     dbl(IER0), AC1  ; XREF OUT: 0x00000000:MMR_IER0
  00024BAE  76333258          mov     #3332h, T1
  00024BB2  53A2              || mov AR2, hi(AC2)
  00024BB4  3211              abs     AC1
  00024BB6  5666              mas     T1, AC2, AC1
  00024BB8  042119            bcc     loc_24BD4, AC1 < #0  ; XREF OUT: 0x00024BD4:loc_24BD4
  00024BBB  1A0013            or      #0, AC3, AC1
  00024BBE  52A2              mov     AR2, hi(AC2)
  00024BC0  76199858          mov     #1998h, T1
  00024BC4  2701              || sub AC0, AC1
  00024BC6  3211              abs     AC1
  00024BC8  5666              mas     T1, AC2, AC1
  00024BCA  2430              add     AC3, AC0
  00024BCC  9EA1              xccpart AC1 < #0
  00024BCE  BC33              mov     hi(AC0), *(AR1+T1)
  00024BD0  9EA1              xccpart AC1 < #0
  00024BD2  4A1C              b       loc_24BF0  ; XREF OUT: 0x00024BF0:loc_24BF0
loc_24BD4:
  ; XREF IN: 0x00024BB8(Code_Near_Jump)
  00024BD4  ED0018            mov     dbl(IER0), AC1  ; XREF OUT: 0x00000000:MMR_IER0
  00024BD7  10553F            sfts    AC1, #-1
  00024BDA  2401              add     AC0, AC1
  00024BDC  BD33              mov     hi(AC1), *(AR1+T1)
  00024BDE  4A10              b       loc_24BF0  ; XREF OUT: 0x00024BF0:loc_24BF0
loc_24BE0:
  ; XREF IN: 0x00024B69(Code_Near_Jump), 0x00024B7A(Code_Near_Jump)
  00024BE0  AA21              mov     *AR1, AR2
  00024BE2  CA33              mov     AR2, *(AR1+T1)
  00024BE4  A901              mov     *AR0, AR1
  00024BE6  4A06              b       loc_24BEE  ; XREF OUT: 0x00024BEE:loc_24BEE
loc_24BE8:
  ; XREF IN: 0x00024B39(Code_Near_Jump), 0x00024B55(Code_Near_Jump)
  00024BE8  AA35              mov     *(AR1-T1), AR2
  00024BEA  CA33              mov     AR2, *(AR1+T1)
  00024BEC  A961              mov     *AR3, AR1
loc_24BEE:
  ; XREF IN: 0x00024BE6(Code_Near_Jump)
  00024BEE  C913              mov     AR1, *(AR0+T1)
loc_24BF0:
  ; XREF IN: 0x00024BA8(Code_Near_Jump), 0x00024BD2(Code_Near_Jump), 0x00024BDE(Code_Near_Jump)
  00024BF0  4E03              aadd    #3, SP
  00024BF2  4804              ret
