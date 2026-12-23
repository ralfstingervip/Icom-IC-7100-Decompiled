; ============================================================================
; Function: sub_28CF4
; Address:  0x00028CF4 - 0x00028DF5 (size=257 bytes, chunks=1)
; Callers (1):
;   <- 0x00016D0F (sub_16D0D) [Code_Near_Call]
; Callees (5):
;   -> 0x00025148 (sub_25148) [Code_Near_Call]
;   -> 0x000240A9 (sub_240A9) [Code_Near_Call]
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
;   -> 0x00022943 (sub_22943) [Code_Near_Call]
;   -> 0x00028C83 (sub_28C83) [Code_Near_Call]
; ============================================================================

sub_28CF4:
  ; XREF IN: 0x00016D0F(Code_Near_Call)
  00028CF4  5066              psh     T2
  00028CF6  50D5              pshboth XAR5
  00028CF8  50E5              pshboth XAR6
  00028CFA  EC01EE            amar    *AR0, XAR6
  00028CFD  ECC1BE            amar    *AR6, XAR3
  00028D00  51F5              || pshboth XAR7
  00028D02  4EFD              aadd    #-3, SP
  00028D04  B46F0312          amar    *+AR3(#312h)
  00028D08  EB00B5            mov     XAR3, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00028D0B  E6CD0003BE        mov     #0, *AR6(#3BEh)
  00028D10  E6CD0003BF        mov     #0, *AR6(#3BFh)
  00028D15  E6CD0003C1        mov     #0, *AR6(#3C1h)
  00028D1A  E6CDE203C2        mov     #-1Eh, *AR6(#3C2h)
  00028D1F  FBCD1C9403C0      mov     #1C94h, *AR6(#3C0h)
  00028D25  B40F0238          amar    *+AR0(#238h)
  00028D29  6C025148          call    sub_25148  ; XREF OUT: 0x00025148:sub_25148
  00028D2D  ECC18E            amar    *AR6, XAR0
  00028D30  B40F027C          amar    *+AR0(#27Ch)
  00028D34  6C025148          call    sub_25148  ; XREF OUT: 0x00025148:sub_25148
  00028D38  ED00DF            mov     dbl(IER0), XAR5  ; XREF OUT: 0x00000000:MMR_IER0
  00028D3B  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  00028D3E  ECC1FE            amar    *AR6, XAR7
  00028D41  76005468          mov     #54h, T2
  00028D45  E6CD0003BB        mov     #0, *AR6(#3BBh)
  00028D4A  B4A3              amar    *AR5+
  00028D4C  8E61F614000C      mov     #0, *AR3
loc_28D52:
  ; XREF IN: 0x00028D5D(Code_Near_Jump)
  00028D52  ED008F            mov     dbl(IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00028D55  6C0240A9          call    sub_240A9  ; XREF OUT: 0x000240A9:sub_240A9
  00028D59  4216              sub     #1, T2
  00028D5B  C4A3              mov     T0, *AR5+
  00028D5D  0416F2            bcc     loc_28D52, T2 != #0  ; XREF OUT: 0x00028D52:loc_28D52
  00028D60  ED008F            mov     dbl(IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00028D63  76005458          mov     #54h, T1
  00028D67  145584            aadd    #55h, AR0
  00028D6A  3D04              || mov #0, T0
  00028D6C  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00028D70  3C00              mov     #0, AC0
  00028D72  E6ED0000AC        mov     #0, *AR7(#0ACh)
  00028D77  E6ED0000AA        mov     #0, *AR7(#0AAh)
  00028D7C  E6ED0000AB        mov     #0, *AR7(#0ABh)
  00028D81  EBED0800A8        mov     AC0, dbl(*AR7(#0A8h))
  00028D86  7600A858          mov     #0A8h, T1
  00028D8A  ECE18E            amar    *AR7, XAR0
  00028D8D  3D04              || mov #0, T0
  00028D8F  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00028D93  76003858          mov     #38h, T1
  00028D97  ECE18E            amar    *AR7, XAR0
  00028D9A  3D04              || mov #0, T0
  00028D9C  B40F00AD          amar    *+AR0(#0ADh)
  00028DA0  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00028DA4  E6ED0000E5        mov     #0, *AR7(#0E5h)
  00028DA9  76010158          mov     #101h, T1
  00028DAD  ECE18E            amar    *AR7, XAR0
  00028DB0  3D04              || mov #0, T0
  00028DB2  B40F00E6          amar    *+AR0(#0E6h)
  00028DB6  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00028DBA  ECC18E            amar    *AR6, XAR0
  00028DBD  3D00              || mov #0, AC0
  00028DBF  EBD508            mov     AC0, dbl(*AR6(short(#2)))
  00028DC2  EBC108            mov     AC0, dbl(*AR6)
  00028DC5  EBDD08            mov     AC0, dbl(*AR6(short(#6)))
  00028DC8  EBD908            mov     AC0, dbl(*AR6(short(#4)))
  00028DCB  EBCD08000A        mov     AC0, dbl(*AR6(#0Ah))
  00028DD0  EBCD080008        mov     AC0, dbl(*AR6(#8))
  00028DD5  B40F02C0          amar    *+AR0(#2C0h)
  00028DD9  6C022943          call    sub_22943  ; XREF OUT: 0x00022943:sub_22943
  00028DDD  76002048          mov     #20h, T0
  00028DE1  ECC18E            amar    *AR6, XAR0
  00028DE4  3FA5              || mov #-0Ah, T1
  00028DE6  08FE9A            call    sub_28C83  ; XREF OUT: 0x00028C83:sub_28C83
  00028DE9  4E03              aadd    #3, SP
  00028DEB  50F4              popboth XAR7
  00028DED  50E4              popboth XAR6
  00028DEF  50D4              popboth XAR5
  00028DF1  5062              pop     T2
  00028DF3  4804              ret
