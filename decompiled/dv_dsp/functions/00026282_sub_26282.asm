; ============================================================================
; Function: sub_26282
; Address:  0x00026282 - 0x000263DC (size=346 bytes, chunks=1)
; Callers (2):
;   <- 0x00023757 (sub_23560) [Code_Near_Call]
;   <- 0x00023811 (sub_23560) [Code_Near_Call]
; Callees (3):
;   -> 0x0002625C (sub_2625C) [Code_Near_Call]
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
;   -> 0x00025D22 (sub_25D22) [Code_Near_Call]
; ============================================================================

sub_26282:
  ; XREF IN: 0x00023757(Code_Near_Call), 0x00023811(Code_Near_Call)
  00026282  3876              psh     T3, T2
  00026284  50D5              pshboth XAR5
  00026286  50E5              pshboth XAR6
  00026288  50F5              pshboth XAR7
  0002628A  4EF8              aadd    #-8, SP
  0002628C  EC01DE            amar    *AR0, XAR5
  0002628F  EC41EE            amar    *AR2, XAR6
  00026292  EB0095            mov     XAR1, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00026295  EC81FE            amar    *AR4, XAR7
  00026298  A920              mov     AR0, AR1  ; XREF OUT: 0x00000020:MMR_AR0
  0002629A  A71E              mov     TRN0, T3  ; XREF OUT: 0x0000001E:MMR_TRN0
  0002629C  C90A              mov     AR1, @MMR_ST3_55+2  ; XREF OUT: 0x0000000A
  0002629E  C508              mov     T1, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  000262A0  EB04B5            mov     XAR3, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  000262A3  A91C              mov     T3, AR1  ; XREF OUT: 0x0000001C:word_1C
  000262A5  ECE18E            amar    *AR7, XAR0
  000262A8  C90C              mov     AR1, ST0  ; XREF OUT: 0x0000000C:dword_C
  000262AA  AA0A              mov     @MMR_ST3_55+2, AR2  ; XREF OUT: 0x0000000A
  000262AC  2346              || mov T0, T2
  000262AE  A50C              mov     ST0, T1  ; XREF OUT: 0x0000000C:dword_C
  000262B0  2374              || mov T3, T0
  000262B2  ED049F            mov     dbl(ST0_55), XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  000262B5  08FFA4            call    sub_2625C  ; XREF OUT: 0x0002625C:sub_2625C
  000262B8  76010058          mov     #100h, T1
  000262BC  ECA18E            amar    *AR5, XAR0
  000262BF  C40E              mov     T0, ST1  ; XREF OUT: 0x0000000E
  000262C1  3D04              || mov #0, T0
  000262C3  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  000262C7  527A              mov     T3, CDP
  000262C9  AA4E98            mov     mmap(@CDP), AR2  ; XREF OUT: 0x0000004E:MMR_CDP
  000262CC  A90C              mov     ST0, AR1  ; XREF OUT: 0x0000000C:dword_C
  000262CE  12A890            cmp     AR2 >= AR1, TC1
  000262D1  3C07              mov     #0, T3
  000262D3  6D6400C0          bcc     loc_26397, TC1  ; XREF OUT: 0x00026397:loc_26397
  000262D7  AB4E98            mov     mmap(@CDP), AR3  ; XREF OUT: 0x0000004E:MMR_CDP
  000262DA  26B9              sub     AR3, AR1
  000262DC  4219              sub     #1, AR1
  000262DE  529E              mov     AR1, BRC0
  000262E0  ED04AF            mov     dbl(ST0_55), XAR2  ; XREF OUT: 0x00000004:MMR_ST0_55
  000262E3  D64EAA98          add     mmap(@CDP), AR2  ; XREF OUT: 0x0000004E:MMR_CDP
  000262E7  0E00A9            rptb    loc_26393  ; XREF OUT: 0x00026393:loc_26393
  000262EA  AB0A              mov     @MMR_ST3_55+2, AR3  ; XREF OUT: 0x0000000A
  000262EC  A941              mov     *AR2, AR1
  000262EE  129CB0            cmp     AR1 != AR3, TC1
  000262F1  6D640099          bcc     loc_2638E, TC1  ; XREF OUT: 0x0002638E:loc_2638E
  000262F5  A44E98            mov     mmap(@CDP), T0  ; XREF OUT: 0x0000004E:MMR_CDP
  000262F8  7B000184          add     #1, T0, AR0
  000262FC  B0CB              mov     *AR6(T0) << #16, AC0
  000262FE  10453A            sfts    AC0, #-6, AC1
  00026301  5280              mov     AR0, hi(AC0)
  00026303  4763              || bset FRCT
  00026305  5808              mpy     T2, AC0
  00026307  104309            add     AC0 << #9, AC1
  0002630A  3D00              || mov #0, AC0
  0002630C  7E800000          or      #8000h, AC0, AC0
  00026310  2410              add     AC1, AC0
  00026312  104537            sfts    AC0, #-9, AC1
  00026315  ECE1CE            amar    *AR7, XAR4
  00026318  4519              || mov hi(AC1), AR1
  0002631A  D64ECC98          add     mmap(@CDP), AR4  ; XREF OUT: 0x0000004E:MMR_CDP
  0002631E  76018028          mov     #180h, AC2
  00026322  5393              || mov AR1, hi(AC3)
  00026324  A90E              mov     ST1, AR1  ; XREF OUT: 0x0000000E
  00026326  1B0013            || or #0, AC3, AC1
  00026329  3495              neg     AR1, T1
  0002632B  11A510            || sfts AC2, #16
  0002632E  7A0001D0          add     #1 << #16, AC3, AC1
  00026332  9EA1              xccpart AC1 < #0
  00026334  101409            sub     AC1 << #9, AC0
  00026337  100506            sfts    AC0, #6
  0002633A  79020000          mpyk    #200h, AC0
  0002633E  3C01              mov     #0, AC1
  00026340  120410            cmp     AC0 < AC1, TC1
  00026343  7AFFFF1A          mov     #-1 << #16, AC1
  00026347  3400              neg     AC0
  00026349  9EE4              xccpart TC1
  0002634B  2810              and     AC1, AC0
  0002634D  3400              neg     AC0
  0002634F  9EE4              xccpart TC1
  00026351  7A01FF1A          mov     #1FFh << #16, AC1
  00026355  5180              || sftl AR0, #1
  00026357  2810              and     AC1, AC0
  00026359  ECA1BE            amar    *AR5, XAR3
  0002635C  4504              || mov hi(AC0), T0
  0002635E  EC319E00C65A      amar    *(#word_18CB4), XAR1  ; XREF OUT: 0x00018CB4:word_18CB4
  00026364  1480B0            aadd    AR0, AR3
  00026367  1B0010            || or #0, AC0, AC1
  0002636A  8680F000          mpym    *AR4, *AR1(T0), AC0
  0002636E  4514              || mov hi(AC1), T0
  00026370  7A01FF1A          mov     #1FFh << #16, AC1
  00026374  5D05              || sfts AC0, T1
  00026376  7EFFFF11          or      #0FFFFh, AC1, AC1
  0002637A  BC61              mov     hi(AC0), *AR3
  0002637C  5340              || mov T0, hi(AC0)
  0002637E  2420              add     AC2, AC0
  00026380  2801              and     AC0, AC1
  00026382  4414              mov     hi(AC1), T0
  00026384  8680F000          mpym    *AR4, *AR1(T0), AC0
  00026388  5C05              sfts    AC0, T1
  0002638A  BC73              mov     hi(AC0), *AR3(short(#1))
  0002638C  4017              add     #1, T3
loc_2638E:
  ; XREF IN: 0x000262F1(Code_Near_Jump)
  0002638E  A94E98            mov     mmap(@CDP), AR1  ; XREF OUT: 0x0000004E:MMR_CDP
  00026391  4019              add     #1, AR1
loc_26393:
  ; XREF IN: 0x000262E7(Data_Informational)
  00026393  B443              amar    *AR2+
  00026395  539A              || mov AR1, CDP
loc_26397:
  ; XREF IN: 0x000262D3(Code_Near_Jump)
  00026397  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  0002639A  A908              mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  0002639C  D60E99            add     ST1, AR1  ; XREF OUT: 0x0000000E
  0002639F  7B001749          add     #17h, AR1, T0
  000263A3  C461              mov     T0, *AR3
  000263A5  9637              xcc     T3 <= #0
  000263A7  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  000263AA  E661E0            mov     #-20h, *AR3
  000263AD  9E37              || xcc T3 <= #0
  000263AF  043712            bcc     loc_263C4, T3 <= #0  ; XREF OUT: 0x000263C4:loc_263C4
  000263B2  3C09              mov     #0, AR1
  000263B4  4662              bclr    FRCT
  000263B6  ECA18E            amar    *AR5, XAR0
  000263B9  3D85              || mov #8, T1
  000263BB  6C025D22          call    sub_25D22  ; XREF OUT: 0x00025D22:sub_25D22
  000263BF  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  000263C2  C461              mov     T0, *AR3
loc_263C4:
  ; XREF IN: 0x000263AF(Code_Near_Jump)
  000263C4  4662              bclr    FRCT
  000263C6  A9A1              mov     *AR5, AR1
  000263C8  4792              || bclr SATD
  000263CA  C9AD0100          mov     AR1, *AR5(#100h)
  000263CE  2274              mov     T3, T0
  000263D0  4E08              aadd    #8, SP
  000263D2  50F4              popboth XAR7
  000263D4  50E4              popboth XAR6
  000263D6  50D4              popboth XAR5
  000263D8  3A76              pop     T3, T2
  000263DA  4804              ret
