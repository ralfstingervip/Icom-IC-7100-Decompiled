; ============================================================================
; Function: sub_24AA4
; Address:  0x00024AA4 - 0x00024B1C (size=120 bytes, chunks=1)
; Callers (1):
;   <- 0x00023E57 (sub_23CEF) [Code_Near_Call]
; Callees (1):
;   -> 0x00024A3C (sub_24A3C) [Code_Near_Call]
; ============================================================================

sub_24AA4:
  ; XREF IN: 0x00023E57(Code_Near_Call)
  00024AA4  5066              psh     T2
  00024AA6  50D5              pshboth XAR5
  00024AA8  50E5              pshboth XAR6
  00024AAA  50F5              pshboth XAR7
  00024AAC  4EFB              aadd    #-5, SP
  00024AAE  7642B8C8          mov     #42B8h, AR4
  00024AB2  EC61DE            amar    *AR3, XAR5
  00024AB5  EC41EE            amar    *AR2, XAR6
  00024AB8  76B800B8          mov     #-4800h, AR3
  00024ABC  760480A8          mov     #480h, AR2
  00024AC0  EC21FE            amar    *AR1, XAR7
  00024AC3  5340              || mov T0, hi(AC0)
  00024AC5  EB0485            mov     XAR0, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00024AC8  110508            || sfts AC0, #8
  00024ACB  A5C1              mov     *AR6, T1
  00024ACD  4506              || mov hi(AC0), T2
  00024ACF  C600              mov     T2, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00024AD1  8AE284A9          mov     *AR7, T0
  00024AD5  ED048F            mov     dbl(ST0_55), XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00024AD8  08FF61            call    sub_24A3C  ; XREF OUT: 0x00024A3C:sub_24A3C
  00024ADB  ED048F            mov     dbl(ST0_55), XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00024ADE  B403              amar    *AR0+
  00024AE0  7632B8C8          mov     #32B8h, AR4
  00024AE4  76B000B8          mov     #-5000h, AR3
  00024AE8  760400A8          mov     #400h, AR2
  00024AEC  A9B5              mov     *(AR5-T1), AR1
  00024AEE  A5D5              mov     *(AR6-T1), T1
  00024AF0  A4F3              mov     *(AR7+T1), T0
  00024AF2  08FF47            call    sub_24A3C  ; XREF OUT: 0x00024A3C:sub_24A3C
  00024AF5  7622B8C8          mov     #22B8h, AR4
  00024AF9  ED048F            mov     dbl(ST0_55), XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00024AFC  76AC00B8          mov     #-5400h, AR3
  00024B00  760380A8          mov     #380h, AR2
  00024B04  A9B9              mov     +AR5, AR1
  00024B06  A5D9              mov     +AR6, T1
  00024B08  8AF5              mov     *(AR7-T1), T0
  00024B0A  841C02            || aadd #2, AR0
  00024B0D  08FF2C            call    sub_24A3C  ; XREF OUT: 0x00024A3C:sub_24A3C
  00024B10  4E05              aadd    #5, SP
  00024B12  50F4              popboth XAR7
  00024B14  50E4              popboth XAR6
  00024B16  50D4              popboth XAR5
  00024B18  5062              pop     T2
  00024B1A  4804              ret
