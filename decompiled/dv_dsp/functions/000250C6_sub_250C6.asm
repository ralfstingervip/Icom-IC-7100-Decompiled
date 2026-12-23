; ============================================================================
; Function: sub_250C6
; Address:  0x000250C6 - 0x00025148 (size=130 bytes, chunks=1)
; Callers (1):
;   <- 0x00016D25 (sub_16D23) [Code_Near_Call]
; Callees (1):
;   -> 0x0002B420 (sub_2B420) [Code_Near_Call]
; ============================================================================

sub_250C6:
  ; XREF IN: 0x00016D25(Code_Near_Call)
  000250C6  5066              psh     T2
  000250C8  AA2D0A56          mov     *AR1(#0A56h), AR2
  000250CC  041A61            bcc     loc_25130, AR2 != #0  ; XREF OUT: 0x00025130:loc_25130
  000250CF  EC21AE            amar    *AR1, XAR2
  000250D2  3C06              mov     #0, T2
  000250D4  170019            || mov #1, BRC0
  000250D7  7AB0010A          mov     #-4FFFh << #16, AC0
  000250DB  7600FF48          mov     #0FFh, T0
  000250DF  FB13B001          mov     #-4FFFh, *(AR0+T1)
  000250E3  FB0100FF          mov     #0FFh, *AR0
  000250E7  B44F0A5B          amar    *+AR2(#0A5Bh)
  000250EB  76008058          mov     #80h, T1
  000250EF  0E003A            rptb    loc_2512C  ; XREF OUT: 0x0002512C:loc_2512C
  000250F2  7600FFC8          mov     #0FFh, AR4
  000250F6  AB43              mov     *AR2+, AR3
  000250F8  12B0C0            cmp     AR3 == AR4, TC1
  000250FB  04642E            bcc     loc_2512C, TC1  ; XREF OUT: 0x0002512C:loc_2512C
  000250FE  2261              mov     T2, AC1
  00025100  9090              mov     XAR1, AC0
  00025102  5010              sftl    AC1, #1
  00025104  2410              add     AC1, AC0
  00025106  900C              mov     AC0, XAR4
  00025108  22B4              mov     AR3, T0
  0002510A  124850            cmp     T0 >= T1, TC1
  0002510D  C401              mov     T0, *AR0
  0002510F  EC81BE            amar    *AR4, XAR3
  00025112  B46F0A5E          amar    *+AR3(#0A5Eh)
  00025116  B061              mov     *AR3 << #16, AC0
  00025118  9E74              || xcc !TC1
  0002511A  6774              bcc     loc_2512A, !TC1  ; XREF OUT: 0x0002512A:loc_2512A
  0002511C  B08D0A5D          mov     *AR4(#0A5Dh) << #16, AC0
  00025120  B061              mov     *AR3 << #16, AC0
  00025122  11453F            || sfts AC0, #-1, AC1
  00025125  10053F            sfts    AC0, #-1
  00025128  2410              add     AC1, AC0
loc_2512A:
  ; XREF IN: 0x0002511A(Code_Near_Jump)
  0002512A  BC13              mov     hi(AC0), *(AR0+T1)
loc_2512C:
  ; XREF IN: 0x000250FB(Code_Near_Jump), 0x000250EF(Data_Informational)
  0002512C  4016              add     #1, T2
  0002512E  4A0C              b       loc_2513C  ; XREF OUT: 0x0002513C:loc_2513C
loc_25130:
  ; XREF IN: 0x000250CC(Code_Near_Jump)
  00025130  A42D0A58          mov     *AR1(#0A58h), T0
  00025134  C401              mov     T0, *AR0
  00025136  B02D0A57          mov     *AR1(#0A57h) << #16, AC0
  0002513A  BC13              mov     hi(AC0), *(AR0+T1)
loc_2513C:
  ; XREF IN: 0x0002512E(Code_Near_Jump)
  0002513C  B403              amar    *AR0+
  0002513E  4505              || mov hi(AC0), T1
  00025140  6C02B420          call    sub_2B420  ; XREF OUT: 0x0002B420:sub_2B420
  00025144  5062              pop     T2
  00025146  4804              ret
