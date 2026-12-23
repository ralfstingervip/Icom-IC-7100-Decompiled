; ============================================================================
; Function: sub_21995
; Address:  0x00021995 - 0x000219F2 (size=93 bytes, chunks=1)
; Callers (1):
;   <- 0x00021B33 (sub_21A7C) [Code_Near_Call]
; Callees (1):
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
; ============================================================================

sub_21995:
  ; XREF IN: 0x00021B33(Code_Near_Call)
  00021995  5066              psh     T2
  00021997  50D5              pshboth XAR5
  00021999  4EFB              aadd    #-5, SP
  0002199B  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  0002199E  ED0052            sub     dbl(IER0), AC1  ; XREF OUT: 0x00000000:MMR_IER0
  000219A1  EC01DE            amar    *AR0, XAR5
  000219A4  043131            bcc     loc_219D8, AC1 <= #0  ; XREF OUT: 0x000219D8:loc_219D8
  000219A7  100900            mant    AC0, AC0
  000219AA  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000219AD  101920            mant    AC1, AC0
  000219B0  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  000219B3  2368              || mov T2, AR0
  000219B5  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  000219B8  4505              || mov hi(AC0), T1
  000219BA  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  000219BE  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  000219C0  3D8A              || mov #8, AR2
  000219C2  1298A0            cmp     AR1 >= AR2, TC1
  000219C5  046410            bcc     loc_219D8, TC1  ; XREF OUT: 0x000219D8:loc_219D8
  000219C8  F0040007          cmp     ST0_55 == #7, TC1  ; XREF OUT: 0x00000004:MMR_ST0_55
  000219CC  76640098          mov     #6400h, AR1
  000219D0  9EE4              xccpart TC1
  000219D2  3094              min     AR1, T0
  000219D4  9EE4              xccpart TC1
  000219D6  4A07              b       loc_219DF  ; XREF OUT: 0x000219DF:loc_219DF
loc_219D8:
  ; XREF IN: 0x000219A4(Code_Near_Jump), 0x000219C5(Code_Near_Jump)
  000219D8  76640048          mov     #6400h, T0
  000219DC  E60407            mov     #7, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
loc_219DF:
  ; XREF IN: 0x000219D6(Code_Near_Jump)
  000219DF  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  000219E1  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  000219E4  C9A1              mov     AR1, *AR5
  000219E6  3C04              mov     #0, T0
  000219E8  9EA0              xccpart AC0 < #0
  000219EA  4E05              aadd    #5, SP
  000219EC  50D4              popboth XAR5
  000219EE  5062              pop     T2
  000219F0  4804              ret
