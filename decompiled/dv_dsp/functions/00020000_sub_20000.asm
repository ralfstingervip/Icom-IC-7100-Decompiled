; ============================================================================
; Function: sub_20000
; Address:  0x00020000 - 0x00020087 (size=135 bytes, chunks=1)
; Callers (1):
;   <- 0x00020B9A (sub_20B31) [Code_Near_Call]
; Callees (2):
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
;   -> 0x000240D0 (sub_240D0) [Code_Near_Call]
; ============================================================================

sub_20000:
  ; XREF IN: 0x00020B9A(Code_Near_Call), 0x000203D2(Data_Read), 0x00020752(Data_Read), 0x00020D9E(Data_Read), 0x000232D2(Data_Read), 0x000234D7(Data_Read), 0x000288B4(Data_Read), 0x000288E8(Data_Read), ... (+6)
  00020000  1600E9            mov     #0Eh, BRC0
  00020003  5166              || psh T2
  00020005  4EFE              aadd    #-2, SP
  00020007  8E018D            mov     dbl(*AR0), AC0
  0002000A  1C0802            || aadd #2, AR0
  0002000D  4A86              rptblocal loc_20018  ; XREF OUT: 0x00020018:loc_20018
  0002000F  11053B            || sfts AC0, #-5
  00020012  ED0318            mov     dbl(*AR0+), AC1
  00020015  10553C            sfts    AC1, #-4
loc_20018:
  ; XREF IN: 0x0002000D(Data_Informational)
  00020018  2410              add     AC1, AC0
  0002001A  104500            sfts    AC0, #0, AC1
  0002001D  101820            exp     AC1, T2
  00020020  5251              mov     T1, hi(AC1)
  00020022  5C09              sfts    AC0, T2
  00020024  1A0021            or      #0, AC1, AC2
  00020027  2764              || sub T2, T0
  00020029  102820            exp     AC2, T2
  0002002C  3DF8              || mov #0Fh, AR0
  0002002E  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  00020031  4154              || add #5, T0
  00020033  2668              sub     T2, AR0
  00020035  5D59              || sfts AC1, T2
  00020037  C400              mov     T0, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00020039  4515              || mov hi(AC1), T1
  0002003B  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  0002003F  6584              bcc     loc_2004C, T0 == #0  ; XREF OUT: 0x0002004C:loc_2004C
  00020041  76FFE1A8          mov     #-1Fh, AR2
  00020045  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  00020047  1298A0            cmp     AR1 >= AR2, TC1
  0002004A  6364              bcc     loc_20052, TC1  ; XREF OUT: 0x00020052:loc_20052
loc_2004C:
  ; XREF IN: 0x0002003F(Code_Near_Jump)
  0002004C  7AA6010A          mov     #-59FFh << #16, AC0
  00020050  4A2D              b       loc_2007F  ; XREF OUT: 0x0002007F:loc_2007F
loc_20052:
  ; XREF IN: 0x0002004A(Code_Near_Jump)
  00020052  A500              mov     IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  00020054  6C0240D0          call    sub_240D0  ; XREF OUT: 0x000240D0:sub_240D0
  00020058  104500            sfts    AC0, #0, AC1
  0002005B  101820            exp     AC1, T2
  0002005E  5C09              sfts    AC0, T2
  00020060  7AC0A80A          mov     #-3F58h << #16, AC0
  00020064  4505              || mov hi(AC0), T1
  00020066  100700            sftl    AC0, #0
  00020069  3CA5              mov     #0Ah, T1
  0002006B  5904              || mpy T1, AC0
  0002006D  2665              sub     T2, T1
  0002006F  7A4B9F0A          mov     #4B9Fh << #16, AC0
  00020073  5D45              || sfts AC0, T1, AC1
  00020075  10053C            sfts    AC0, #-4
  00020078  2410              add     AC1, AC0
  0002007A  100500            sfts    AC0, #0
  0002007D  540B              round   AC0
loc_2007F:
  ; XREF IN: 0x00020050(Code_Near_Jump)
  0002007F  4404              mov     hi(AC0), T0
  00020081  4E02              aadd    #2, SP
  00020083  5062              pop     T2
  00020085  4804              ret
