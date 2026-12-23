; ============================================================================
; Function: sub_20087
; Address:  0x00020087 - 0x00020144 (size=189 bytes, chunks=1)
; Callers (1):
;   <- 0x000205AB (sub_20500) [Code_Near_Call]
; Callees (1):
;   -> 0x00024538 (sub_24538) [Code_Near_Call]
; ============================================================================

sub_20087:
  ; XREF IN: 0x000205AB(Code_Near_Call)
  00020087  50D5              pshboth XAR5
  00020089  EC21BE            amar    *AR1, XAR3
  0002008C  1700F9            || mov #0Fh, BRC0
  0002008F  EC41DE            amar    *AR2, XAR5
  00020092  3D00              || mov #0, AC0
  00020094  4EFE              aadd    #-2, SP
  00020096  EC01AE            amar    *AR0, XAR2
  00020099  4B88              || rptblocal loc_200A3  ; XREF OUT: 0x000200A3:loc_200A3
  0002009B  A563              mov     *AR3+, T1
  0002009D  4295              sub     #9, T1
  0002009F  B143              mov     *AR2+ << #16, AC1
  000200A1  5C55              sfts    AC1, T1
loc_200A3:
  ; XREF IN: 0x00020099(Data_Informational)
  000200A3  2410              add     AC1, AC0
  000200A5  76A600B8          mov     #-5A00h, AR3
  000200A9  450A              || mov hi(AC0), AR2
  000200AB  12A8B0            cmp     AR2 >= AR3, TC1
  000200AE  76A600A8          mov     #-5A00h, AR2
  000200B2  9EF4              xccpart !TC1
  000200B4  7A28000A          mov     #2800h << #16, AC0
  000200B8  53A1              || mov AR2, hi(AC1)
  000200BA  2410              add     AC1, AC0
  000200BC  440A              mov     hi(AC0), AR2
  000200BE  1600F9            mov     #0Fh, BRC0
  000200C1  ECA1BE            amar    *AR5, XAR3
  000200C4  53A0              || mov AR2, hi(AC0)
  000200C6  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000200C9  3D03              || mov #0, AC3
  000200CB  0E0048            rptb    loc_20118  ; XREF OUT: 0x00020118:loc_20118
  000200CE  3D00              || mov #0, AC0
  000200D0  AA03              mov     *AR0+, AR2
  000200D2  34AA              neg     AR2
  000200D4  A523              mov     *AR1+, T1
  000200D6  3502              || neg AC0, AC2
  000200D8  52A1              mov     AR2, hi(AC1)
  000200DA  4355              || sub #5, T1
  000200DC  10A50A            sfts    AC2, #10
  000200DF  5C55              sfts    AC1, T1
  000200E1  10A500            sfts    AC2, #0
  000200E4  105500            sfts    AC1, #0
  000200E7  4793              || bset SATD
  000200E9  2412              add     AC1, AC2
  000200EB  ED00A0            add     dbl(IER0), AC2  ; XREF OUT: 0x00000000:MMR_IER0
  000200EE  760400C8          mov     #400h, AR4
  000200F2  452A              || mov hi(AC2), AR2
  000200F4  12A4C0            cmp     AR2 < AR4, TC1
  000200F7  67E4              bcc     loc_20108, TC1  ; XREF OUT: 0x00020108:loc_20108
  000200F9  762800C8          mov     #2800h, AR4
  000200FD  12C8A0            cmp     AR4 >= AR2, TC1
  00020100  762800A8          mov     #2800h, AR2
  00020104  9EF4              xccpart !TC1
  00020106  4A04              b       loc_2010C  ; XREF OUT: 0x0002010C:loc_2010C
loc_20108:
  ; XREF IN: 0x000200F7(Code_Near_Jump)
  00020108  760400A8          mov     #400h, AR2
loc_2010C:
  ; XREF IN: 0x00020106(Code_Near_Jump)
  0002010C  4692              bclr    SATD
  0002010E  23A1              || mov AR2, AC1
  00020110  3C01              mov     #0, AC1
  00020112  2513              || add AC1, AC3
  00020114  7E999811          or      #9998h, AC1, AC1
loc_20118:
  ; XREF IN: 0x000200CB(Data_Informational)
  00020118  CA63              mov     AR2, *AR3+
  0002011A  2510              || add AC1, AC0
  0002011C  10353C            sfts    AC3, #-4, AC0
  0002011F  7A03FF0A          mov     #3FFh << #16, AC0
  00020123  2304              || mov AC0, T0
  00020125  7EFFFF00          or      #0FFFFh, AC0, AC0
  00020129  6C024538          call    sub_24538  ; XREF OUT: 0x00024538:sub_24538
  0002012D  20                nop
  0002012E  2205              mov     AC0, T1
  00020130  1700F9            || mov #0Fh, BRC0
  00020133  4A83              rptblocal loc_2013A  ; XREF OUT: 0x0002013A:loc_2013A
  00020135  4763              || bset FRCT
  00020137  D3A105            mpym    *AR5, T1, AC0
loc_2013A:
  ; XREF IN: 0x00020133(Data_Informational)
  0002013A  BCA3              mov     hi(AC0), *AR5+
  0002013C  4E02              aadd    #2, SP
  0002013E  50D4              popboth XAR5
  00020140  4662              bclr    FRCT
  00020142  4804              ret
