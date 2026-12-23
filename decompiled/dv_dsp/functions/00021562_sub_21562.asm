; ============================================================================
; Function: sub_21562
; Address:  0x00021562 - 0x00021602 (size=160 bytes, chunks=1)
; Callers (1):
;   <- 0x00021647 (sub_21602) [Code_Near_Call]
; Callees (1):
;   -> 0x00020E59 (sub_20E59) [Code_Near_Call]
; ============================================================================

sub_21562:
  ; XREF IN: 0x00021647(Code_Near_Call)
  00021562  3876              psh     T3, T2
  00021564  50D5              pshboth XAR5
  00021566  50E5              pshboth XAR6
  00021568  78000004          mov     #0, CDP
  0002156C  EC31EE00CB56      amar    *(#word_196AC), XAR6  ; XREF OUT: 0x000196AC:word_196AC
  00021572  ECC1BE            amar    *AR6, XAR3
  00021575  51F5              || pshboth XAR7
  00021577  EC01DE            amar    *AR0, XAR5
  0002157A  4EFE              aadd    #-2, SP
  0002157C  B463              amar    *AR3+
  0002157E  EC21FE            amar    *AR1, XAR7
  00021581  3F10              || mov #-1, AC0
  00021583  EB0008            mov     AC0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00021586  3D06              || mov #0, T2
loc_21588:
  ; XREF IN: 0x000215F0(Code_Near_Jump)
  00021588  A9C1              mov     *AR6, AR1
  0002158A  2290              mov     AR1, AC0
  0002158C  2291              mov     AR1, AC1
  0002158E  D86100            sub     AC0, *AR3, AC0
  00021591  100510            sfts    AC0, #16
  00021594  5010              sftl    AC1, #1
  00021596  90F0              mov     XAR7, AC0
  00021598  4507              || mov hi(AC0), T3
  0002159A  2410              add     AC1, AC0
  0002159C  900C              mov     AC0, XAR4
  0002159E  EC31AE050000      amar    *(#50000h), XAR2  ; XREF OUT: 0x000A0000
  000215A4  5273              mov     T3, hi(AC3)
  000215A6  90A0              mov     XAR2, AC0
  000215A8  2430              add     AC3, AC0
  000215AA  EC818E            amar    *AR4, XAR0
  000215AD  4504              || mov hi(AC0), T0
  000215AF  08F8A7            call    sub_20E59  ; XREF OUT: 0x00020E59:sub_20E59
  000215B2  3C69              mov     #6, AR1
  000215B4  127490            cmp     T3 < AR1, TC1
  000215B7  1A0020            or      #0, AC0, AC2
  000215BA  046417            bcc     loc_215D4, TC1  ; XREF OUT: 0x000215D4:loc_215D4
  000215BD  EC31AE050000      amar    *(#50000h), XAR2  ; XREF OUT: 0x000A0000
  000215C3  90A0              mov     XAR2, AC0
  000215C5  EC818E            amar    *AR4, XAR0
  000215C8  2703              || sub AC0, AC3
  000215CA  140A84            aadd    #0Ah, AR0
  000215CD  4534              || mov hi(AC3), T0
  000215CF  08F887            call    sub_20E59  ; XREF OUT: 0x00020E59:sub_20E59
  000215D2  2602              sub     AC0, AC2
loc_215D4:
  ; XREF IN: 0x000215BA(Code_Near_Jump)
  000215D4  ED0008            mov     dbl(IER0), AC0  ; XREF OUT: 0x00000000:MMR_IER0
  000215D7  122400            cmp     AC2 < AC0, TC1
  000215DA  3D49              || mov #4, AR1
  000215DC  526A              mov     T2, CDP
  000215DE  9EF4              xccpart !TC1
  000215E0  EB0028            mov     AC2, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000215E3  9EF4              xccpart !TC1
  000215E5  4016              add     #1, T2
  000215E7  1402B4            aadd    #2, AR3
  000215EA  136490            || cmp T2 < AR1, TC1
  000215ED  1402E4            aadd    #2, AR6
  000215F0  046495            bcc     loc_21588, TC1  ; XREF OUT: 0x00021588:loc_21588
  000215F3  E5A118            mov     CDP, *AR5
  000215F6  4E02              aadd    #2, SP
  000215F8  50F4              popboth XAR7
  000215FA  50E4              popboth XAR6
  000215FC  50D4              popboth XAR5
  000215FE  3A76              pop     T3, T2
  00021600  4804              ret
