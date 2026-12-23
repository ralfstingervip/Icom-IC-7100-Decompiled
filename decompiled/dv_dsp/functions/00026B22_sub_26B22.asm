; ============================================================================
; Function: sub_26B22
; Address:  0x00026B22 - 0x00026BD1 (size=175 bytes, chunks=1)
; Callers (1):
;   <- 0x00026CA7 (sub_26BD1) [Code_Near_Call]
; Callees (2):
;   -> 0x00028756 (sub_28756) [Code_Near_Call]
;   -> 0x0002B60B (sub_2B60B) [Code_Near_Call]
; ============================================================================

sub_26B22:
  ; XREF IN: 0x00026CA7(Code_Near_Call)
  00026B22  3876              psh     T3, T2
  00026B24  50D5              pshboth XAR5
  00026B26  50E5              pshboth XAR6
  00026B28  50F5              pshboth XAR7
  00026B2A  EC01DE            amar    *AR0, XAR5
  00026B2D  4EFA              aadd    #-6, SP
  00026B2F  EC21FE            amar    *AR1, XAR7
  00026B32  EC31EE00CBA2      amar    *(#word_19744), XAR6  ; XREF OUT: 0x00019744:word_19744
  00026B38  EB04A5            mov     XAR2, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00026B3B  3D09              || mov #0, AR1
  00026B3D  C908              mov     AR1, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
loc_26B3F:
  ; XREF IN: 0x00026BC1(Code_Near_Jump)
  00026B3F  A7E3              mov     *AR7+, T3
  00026B41  7C000247          sub     #2, T3, T0
  00026B45  A6C3              mov     *AR6+, T2
  00026B47  043443            bcc     loc_26B8D, T0 <= #0  ; XREF OUT: 0x00026B8D:loc_26B8D
  00026B4A  F9080208          mov     ST3_55 << #2, AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026B4E  2209              mov     AC0, AR1
  00026B50  EC31CE00B7E0      amar    *(#word_16FC0), XAR4  ; XREF OUT: 0x00016FC0:word_16FC0
  00026B56  3C4A              mov     #4, AR2
  00026B58  8A08C91890        mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026B5D  ECA18E            amar    *AR5, XAR0
  00026B60  3D4B              || mov #4, AR3
  00026B62  2290              mov     AR1, AC0
  00026B64  13A840            || cmp AR2 >= T0, TC1
  00026B67  ED04AF            mov     dbl(ST0_55), XAR2  ; XREF OUT: 0x00000004:MMR_ST0_55
  00026B6A  140284            aadd    #2, AR0
  00026B6D  114506            || sfts AC0, #6, AC1
  00026B70  3C44              mov     #4, T0
  00026B72  9EF4              xccpart !TC1
  00026B74  7A00000A          mov     #0 << #16, AC0
  00026B78  7EBFFA00          or      #0BFFAh, AC0, AC0
  00026B7C  2365              || mov T2, T1
  00026B7E  EB00A5            mov     XAR2, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00026B81  2510              || add AC1, AC0
  00026B83  9009              mov     AC0, XAR1
  00026B85  3D4A              || mov #4, AR2
  00026B87  6C028756          call    sub_28756  ; XREF OUT: 0x00028756:sub_28756
  00026B8B  4A26              b       loc_26BB3  ; XREF OUT: 0x00026BB3:loc_26BB3
loc_26B8D:
  ; XREF IN: 0x00026B47(Code_Near_Jump)
  00026B8D  76001098          mov     #10h, AR1
  00026B91  129860            cmp     AR1 >= T2, TC1
  00026B94  046411            bcc     loc_26BA8, TC1  ; XREF OUT: 0x00026BA8:loc_26BA8
  00026B97  ED048F            mov     dbl(ST0_55), XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00026B9A  3C05              mov     #0, T1
  00026B9C  76001048          mov     #10h, T0
  00026BA0  6C02B60B          call    sub_2B60B  ; XREF OUT: 0x0002B60B:sub_2B60B
  00026BA4  7C001066          sub     #10h, T2
loc_26BA8:
  ; XREF IN: 0x00026B94(Code_Near_Jump)
  00026BA8  ED048F            mov     dbl(ST0_55), XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00026BAB  2264              mov     T2, T0
  00026BAD  3D05              || mov #0, T1
  00026BAF  6C02B60B          call    sub_2B60B  ; XREF OUT: 0x0002B60B:sub_2B60B
loc_26BB3:
  ; XREF IN: 0x00026B8B(Code_Near_Jump)
  00026BB3  F7080001          add     #1, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026BB7  A908              mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026BB9  3D4A              || mov #4, AR2
  00026BBB  1294A0            cmp     AR1 < AR2, TC1
  00026BBE  1470D0            aadd    T3, AR5
  00026BC1  6D64FF7A          bcc     loc_26B3F, TC1  ; XREF OUT: 0x00026B3F:loc_26B3F
  00026BC5  4E06              aadd    #6, SP
  00026BC7  50F4              popboth XAR7
  00026BC9  50E4              popboth XAR6
  00026BCB  50D4              popboth XAR5
  00026BCD  3A76              pop     T3, T2
  00026BCF  4804              ret
