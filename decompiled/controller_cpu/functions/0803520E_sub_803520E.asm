; ============================================================================
; Function: sub_803520E
; Address:  0x0803520E - 0x08035E50 (size=3138 bytes, chunks=1)
; Callees (11):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x080401BC (sub_80401BC) [Code_Near_Call]
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0803C0DE (sub_803C0DE) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803AA9A (sub_803AA9A) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F002 (sub_802F002) [Code_Near_Call]
; ============================================================================

sub_803520E:
  ; XREF IN: 0x08040774(Data_Offset)
  0803520E  F0B5              PUSH    {R4-R7,LR}
  08035210  89B0              SUB     SP, SP, #0x24
  08035212  0DF10D02          ADD.W   R2, SP, #0x38+var_2B
  08035216  0021              MOVS    R1, #0
  08035218  03A8              ADD     R0, SP, #0x38+var_2C
  0803521A  0BF044F9          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0803521E  504C              LDR     R4, =unk_20001044  ; XREF OUT: 0x08035360:off_8035360, 0x20001044:unk_20001044
  08035220  04F22705          ADDW    R5, R4, #0x27 ; '''
  08035224  6978              LDRB    R1, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08035226  94F82720          LDRB.W  R2, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  0803522A  9DF80D00          LDRB.W  R0, [SP,#0x38+var_2B]
  0803522E  DFF8046A          LDR.W   R6, =unk_80559A4  ; XREF OUT: 0x08035C34:off_8035C34, 0x080559A4:unk_80559A4
  08035232  02EB0123          ADD.W   R3, R2, R1,LSL#8
  08035236  4FF48277          MOV.W   R7, #0x104
  0803523A  9BB2              UXTH    R3, R3
  0803523C  BB42              CMP     R3, R7
  0803523E  0FD3              BCC     loc_8035260  ; XREF OUT: 0x08035260:loc_8035260
  08035240  42F26601          MOVW    R1, #(byte_8057A0A - 0x80559A4)  ; XREF OUT: 0x08057A0A:byte_8057A0A
  08035244  895D              LDRB    R1, [R1,R6]; byte_8057A0A  ; XREF OUT: 0x08057A0A:byte_8057A0A
  08035246  0191              STR     R1, [SP,#0x38+var_34]
  08035248  0021              MOVS    R1, #0
  0803524A  0091              STR     R1, [SP,#0x38+var_38]
  0803524C  0023              MOVS    R3, #0
  0803524E  0A46              MOV     R2, R1
  08035250  9DF80C10          LDRB.W  R1, [SP,#0x38+var_2C]
  08035254  42F26C07          MOVW    R7, #0x206C
  08035258  06EBC000          ADD.W   R0, R6, R0,LSL#3
  0803525C  3858              LDR     R0, [R7,R0]
  0803525E  0EE0              B       loc_803527E  ; XREF OUT: 0x0803527E:loc_803527E
loc_8035260:
  ; XREF IN: 0x0803523E(Code_Near_Jump)
  08035260  02EB0121          ADD.W   R1, R2, R1,LSL#8
  08035264  06EB4116          ADD.W   R6, R6, R1,LSL#5
  08035268  B179              LDRB    R1, [R6,#6]
  0803526A  0191              STR     R1, [SP,#0x38+var_34]
  0803526C  0021              MOVS    R1, #0
  0803526E  0091              STR     R1, [SP,#0x38+var_38]
  08035270  0023              MOVS    R3, #0
  08035272  0A46              MOV     R2, R1
  08035274  9DF80C10          LDRB.W  R1, [SP,#0x38+var_2C]
  08035278  06EBC000          ADD.W   R0, R6, R0,LSL#3
  0803527C  C068              LDR     R0, [R0,#0xC]
loc_803527E:
  ; XREF IN: 0x0803525E(Code_Near_Jump)
  0803527E  0AF09DFF          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  08035282  7222              MOVS    R2, #0x72 ; 'r'
  08035284  0E21              MOVS    R1, #0xE
  08035286  0020              MOVS    R0, #0
  08035288  F9F737FF          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803528C  C622              MOVS    R2, #0xC6
  0803528E  7F21              MOVS    R1, #0x7F
  08035290  0120              MOVS    R0, #1
  08035292  F9F70BFE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08035296  7222              MOVS    R2, #0x72 ; 'r'
  08035298  0E21              MOVS    R1, #0xE
  0803529A  C720              MOVS    R0, #0xC7
  0803529C  F9F72DFF          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  080352A0  DFF8E86C          LDR.W   R6, =unk_804CEF4  ; XREF OUT: 0x08035F8C:off_8035F8C, 0x0804CEF4:unk_804CEF4
  080352A4  0620              MOVS    R0, #6
  080352A6  0290              STR     R0, [SP,#0x38+var_30]
  080352A8  0220              MOVS    R0, #2
  080352AA  0190              STR     R0, [SP,#0x38+var_34]
  080352AC  06F10800          ADD.W   R0, R6, #8
  080352B0  0090              STR     R0, [SP,#0x38+var_38]
  080352B2  1823              MOVS    R3, #0x18
  080352B4  2622              MOVS    R2, #0x26 ; '&'
  080352B6  3121              MOVS    R1, #0x31 ; '1'
  080352B8  0320              MOVS    R0, #3
  080352BA  06F010FF          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  080352BE  4520              MOVS    R0, #0x45 ; 'E'
  080352C0  8DF81000          STRB.W  R0, [SP,#0x38+var_28]
  080352C4  3520              MOVS    R0, #0x35 ; '5'
  080352C6  8DF81100          STRB.W  R0, [SP,#0x38+var_27]
  080352CA  3E20              MOVS    R0, #0x3E ; '>'
  080352CC  8DF81200          STRB.W  R0, [SP,#0x38+var_26]
  080352D0  1020              MOVS    R0, #0x10
  080352D2  8DF81300          STRB.W  R0, [SP,#0x38+var_25]
  080352D6  2621              MOVS    R1, #0x26 ; '&'
  080352D8  04A8              ADD     R0, SP, #0x38+var_28
  080352DA  05F0D7F8          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  080352DE  4620              MOVS    R0, #0x46 ; 'F'
  080352E0  8DF81000          STRB.W  R0, [SP,#0x38+var_28]
  080352E4  3720              MOVS    R0, #0x37 ; '7'
  080352E6  8DF81100          STRB.W  R0, [SP,#0x38+var_27]
  080352EA  3C20              MOVS    R0, #0x3C ; '<'
  080352EC  8DF81200          STRB.W  R0, [SP,#0x38+var_26]
  080352F0  0C20              MOVS    R0, #0xC
  080352F2  8DF81300          STRB.W  R0, [SP,#0x38+var_25]
  080352F6  0320              MOVS    R0, #3
  080352F8  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  080352FC  0120              MOVS    R0, #1
  080352FE  8DF81D00          STRB.W  R0, [SP,#0x38+var_1B]
  08035302  0020              MOVS    R0, #0
  08035304  8DF81E00          STRB.W  R0, [SP,#0x38+var_1A]
  08035308  0721              MOVS    R1, #7
  0803530A  04F12900          ADD.W   R0, R4, #0x29 ; ')'
  0803530E  FAF70BFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08035312  8DF81C00          STRB.W  R0, [SP,#0x38+var_1C]
  08035316  04F22900          ADDW    R0, R4, #0x29 ; ')'
  0803531A  0690              STR     R0, [SP,#0x38+var_20]
  0803531C  0122              MOVS    R2, #1
  0803531E  05A9              ADD     R1, SP, #0x38+var_24
  08035320  04A8              ADD     R0, SP, #0x38+var_28
  08035322  05F057F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08035326  0620              MOVS    R0, #6
  08035328  0290              STR     R0, [SP,#0x38+var_30]
  0803532A  0220              MOVS    R0, #2
  0803532C  0190              STR     R0, [SP,#0x38+var_34]
  0803532E  0096              STR     R6, [SP,#0x38+var_38]
  08035330  1823              MOVS    R3, #0x18
  08035332  2622              MOVS    R2, #0x26 ; '&'
  08035334  3121              MOVS    R1, #0x31 ; '1'
  08035336  9F20              MOVS    R0, #0x9F
  08035338  06F0D1FE          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  0803533C  0520              MOVS    R0, #5
  0803533E  0290              STR     R0, [SP,#0x38+var_30]
  08035340  0620              MOVS    R0, #6
  08035342  0190              STR     R0, [SP,#0x38+var_34]
  08035344  0748              LDR     R0, =unk_804BDCC  ; XREF OUT: 0x08035364:off_8035364, 0x0804BDCC:unk_804BDCC
  08035346  0090              STR     R0, [SP,#0x38+var_38]
  08035348  1823              MOVS    R3, #0x18
  0803534A  1F22              MOVS    R2, #0x1F
  0803534C  6521              MOVS    R1, #0x65 ; 'e'
  0803534E  A620              MOVS    R0, #0xA6
  08035350  06F0C5FE          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  08035354  687A              LDRB    R0, [R5,#(byte_20001074 - 0x2000106B)]  ; XREF OUT: 0x20001074:byte_20001074
  08035356  00F04CBD          B.W     loc_8035DF2  ; XREF OUT: 0x08035DF2:loc_8035DF2
off_803535C:
  ; XREF IN: 0x080345BE(Data_Read)
  0803535C  98D30408          DCD unk_804D398  ; XREF OUT: 0x0804D398:unk_804D398
off_8035360:
  ; XREF IN: 0x080345F0(Data_Read), 0x08034B6C(Data_Read), 0x08034EE4(Data_Read), 0x08035084(Data_Read), 0x0803521E(Data_Read)
  08035360  44100020          DCD unk_20001044  ; XREF OUT: 0x20001044:unk_20001044
off_8035364:
  ; XREF IN: 0x080346DC(Data_Read), 0x08034D1E(Data_Read), 0x08035344(Data_Read)
  08035364  CCBD0408          DCD unk_804BDCC  ; XREF OUT: 0x0804BDCC:unk_804BDCC
loc_8035368:
  ; XREF IN: 0x0804077C(Data_Offset)
  08035368  F0B5              PUSH    {R4-R7,LR}
  0803536A  89B0              SUB     SP, SP, #0x24 ; '$'
  0803536C  0DF11102          ADD.W   R2, SP, #0x70+var_5F
  08035370  0021              MOVS    R1, #0
  08035372  04A8              ADD     R0, SP, #0x70+var_60
  08035374  0BF097F8          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08035378  DFF8144C          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x08035F90:off_8035F90, 0x20001044:unk_20001044
  0803537C  04F22705          ADDW    R5, R4, #0x27 ; '''
  08035380  6978              LDRB    R1, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08035382  94F82720          LDRB.W  R2, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  08035386  9DF81100          LDRB.W  R0, [SP,#0x70+var_5F]
  0803538A  DFF8A868          LDR.W   R6, =unk_80559A4  ; XREF OUT: 0x08035C34:off_8035C34, 0x080559A4:unk_80559A4
  0803538E  02EB0123          ADD.W   R3, R2, R1,LSL#8
  08035392  4FF48277          MOV.W   R7, #0x104
  08035396  9BB2              UXTH    R3, R3
  08035398  BB42              CMP     R3, R7
  0803539A  0FD3              BCC     loc_80353BC  ; XREF OUT: 0x080353BC:loc_80353BC
  0803539C  42F26601          MOVW    R1, #(byte_8057A0A - 0x80559A4)  ; XREF OUT: 0x08057A0A:byte_8057A0A
  080353A0  895D              LDRB    R1, [R1,R6]; byte_8057A0A  ; XREF OUT: 0x08057A0A:byte_8057A0A
  080353A2  0191              STR     R1, [SP,#0x70+var_6C]
  080353A4  0021              MOVS    R1, #0
  080353A6  0091              STR     R1, [SP,#0x70+var_70]
  080353A8  0023              MOVS    R3, #0
  080353AA  0A46              MOV     R2, R1
  080353AC  9DF81010          LDRB.W  R1, [SP,#0x70+var_60]
  080353B0  42F26C07          MOVW    R7, #0x206C
  080353B4  06EBC000          ADD.W   R0, R6, R0,LSL#3
  080353B8  3858              LDR     R0, [R7,R0]
  080353BA  0EE0              B       loc_80353DA  ; XREF OUT: 0x080353DA:loc_80353DA
loc_80353BC:
  ; XREF IN: 0x0803539A(Code_Near_Jump)
  080353BC  02EB0121          ADD.W   R1, R2, R1,LSL#8
  080353C0  06EB4116          ADD.W   R6, R6, R1,LSL#5
  080353C4  B179              LDRB    R1, [R6,#6]
  080353C6  0191              STR     R1, [SP,#0x70+var_6C]
  080353C8  0021              MOVS    R1, #0
  080353CA  0091              STR     R1, [SP,#0x70+var_70]
  080353CC  0023              MOVS    R3, #0
  080353CE  0A46              MOV     R2, R1
  080353D0  9DF81010          LDRB.W  R1, [SP,#0x70+var_60]
  080353D4  06EBC000          ADD.W   R0, R6, R0,LSL#3
  080353D8  C068              LDR     R0, [R0,#0xC]
loc_80353DA:
  ; XREF IN: 0x080353BA(Code_Near_Jump)
  080353DA  0AF0EFFE          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  080353DE  7222              MOVS    R2, #0x72 ; 'r'
  080353E0  0E21              MOVS    R1, #0xE
  080353E2  0020              MOVS    R0, #0
  080353E4  F9F789FE          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  080353E8  C622              MOVS    R2, #0xC6
  080353EA  7F21              MOVS    R1, #0x7F
  080353EC  0120              MOVS    R0, #1
  080353EE  F9F75DFD          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  080353F2  7222              MOVS    R2, #0x72 ; 'r'
  080353F4  0E21              MOVS    R1, #0xE
  080353F6  C720              MOVS    R0, #0xC7
  080353F8  F9F77FFE          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  080353FC  0320              MOVS    R0, #3
  080353FE  8DF81400          STRB.W  R0, [SP,#0x70+var_5C]
  08035402  0120              MOVS    R0, #1
  08035404  8DF81D00          STRB.W  R0, [SP,#0x70+var_53]
  08035408  0020              MOVS    R0, #0
  0803540A  8DF81E00          STRB.W  R0, [SP,#0x70+var_52]
  0803540E  DFF87C6B          LDR.W   R6, =unk_804CEF4  ; XREF OUT: 0x08035F8C:off_8035F8C, 0x0804CEF4:unk_804CEF4
  08035412  0620              MOVS    R0, #6
  08035414  0290              STR     R0, [SP,#0x70+var_68]
  08035416  0220              MOVS    R0, #2
  08035418  0190              STR     R0, [SP,#0x70+var_6C]
  0803541A  0096              STR     R6, [SP,#0x70+var_70]
  0803541C  1823              MOVS    R3, #0x18
  0803541E  2622              MOVS    R2, #0x26 ; '&'
  08035420  3121              MOVS    R1, #0x31 ; '1'
  08035422  2620              MOVS    R0, #0x26 ; '&'
  08035424  06F05BFE          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  08035428  2620              MOVS    R0, #0x26 ; '&'
  0803542A  8DF80C00          STRB.W  R0, [SP,#0x70+var_64]
  0803542E  1B20              MOVS    R0, #0x1B
  08035430  8DF80D00          STRB.W  R0, [SP,#0x70+var_63]
  08035434  2620              MOVS    R0, #0x26 ; '&'
  08035436  8DF80E00          STRB.W  R0, [SP,#0x70+var_62]
  0803543A  1020              MOVS    R0, #0x10
  0803543C  8DF80F00          STRB.W  R0, [SP,#0x70+var_61]
  08035440  2621              MOVS    R1, #0x26 ; '&'
  08035442  03A8              ADD     R0, SP, #0x70+var_64
  08035444  05F022F8          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08035448  2720              MOVS    R0, #0x27 ; '''
  0803544A  8DF80C00          STRB.W  R0, [SP,#0x70+var_64]
  0803544E  1D20              MOVS    R0, #0x1D
  08035450  8DF80D00          STRB.W  R0, [SP,#0x70+var_63]
  08035454  2420              MOVS    R0, #0x24 ; '$'
  08035456  8DF80E00          STRB.W  R0, [SP,#0x70+var_62]
  0803545A  0C20              MOVS    R0, #0xC
  0803545C  8DF80F00          STRB.W  R0, [SP,#0x70+var_61]
  08035460  0421              MOVS    R1, #4
  08035462  04F12A00          ADD.W   R0, R4, #0x2A ; '*'
  08035466  FAF75FFC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803546A  8DF81C00          STRB.W  R0, [SP,#0x70+var_54]
  0803546E  04F22A00          ADDW    R0, R4, #0x2A ; '*'
  08035472  0690              STR     R0, [SP,#0x70+var_58]
  08035474  0122              MOVS    R2, #1
  08035476  05A9              ADD     R1, SP, #0x70+var_5C
  08035478  03A8              ADD     R0, SP, #0x70+var_64
  0803547A  05F0ABF8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803547E  4C20              MOVS    R0, #0x4C ; 'L'
  08035480  8DF80C00          STRB.W  R0, [SP,#0x70+var_64]
  08035484  1D20              MOVS    R0, #0x1D
  08035486  8DF80D00          STRB.W  R0, [SP,#0x70+var_63]
  0803548A  0E20              MOVS    R0, #0xE
  0803548C  8DF80E00          STRB.W  R0, [SP,#0x70+var_62]
  08035490  0C20              MOVS    R0, #0xC
  08035492  8DF80F00          STRB.W  R0, [SP,#0x70+var_61]
  08035496  0221              MOVS    R1, #2
  08035498  04F13200          ADD.W   R0, R4, #0x32 ; '2'
  0803549C  FAF744FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080354A0  8DF81C00          STRB.W  R0, [SP,#0x70+var_54]
  080354A4  04F23200          ADDW    R0, R4, #0x32 ; '2'
  080354A8  0690              STR     R0, [SP,#0x70+var_58]
  080354AA  0122              MOVS    R2, #1
  080354AC  05A9              ADD     R1, SP, #0x70+var_5C
  080354AE  03A8              ADD     R0, SP, #0x70+var_64
  080354B0  05F090F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080354B4  0620              MOVS    R0, #6
  080354B6  0290              STR     R0, [SP,#0x70+var_68]
  080354B8  0220              MOVS    R0, #2
  080354BA  0190              STR     R0, [SP,#0x70+var_6C]
  080354BC  06F10800          ADD.W   R0, R6, #8
  080354C0  0090              STR     R0, [SP,#0x70+var_70]
  080354C2  1823              MOVS    R3, #0x18
  080354C4  2622              MOVS    R2, #0x26 ; '&'
  080354C6  4B21              MOVS    R1, #0x4B ; 'K'
  080354C8  1046              MOV     R0, R2
  080354CA  06F008FE          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  080354CE  0620              MOVS    R0, #6
  080354D0  0290              STR     R0, [SP,#0x70+var_68]
  080354D2  0220              MOVS    R0, #2
  080354D4  0190              STR     R0, [SP,#0x70+var_6C]
  080354D6  0096              STR     R6, [SP,#0x70+var_70]
  080354D8  1823              MOVS    R3, #0x18
  080354DA  2622              MOVS    R2, #0x26 ; '&'
  080354DC  3121              MOVS    R1, #0x31 ; '1'
  080354DE  5A20              MOVS    R0, #0x5A ; 'Z'
  080354E0  06F0FDFD          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  080354E4  5A20              MOVS    R0, #0x5A ; 'Z'
  080354E6  8DF80C00          STRB.W  R0, [SP,#0x70+var_64]
  080354EA  1B20              MOVS    R0, #0x1B
  080354EC  8DF80D00          STRB.W  R0, [SP,#0x70+var_63]
  080354F0  2620              MOVS    R0, #0x26 ; '&'
  080354F2  8DF80E00          STRB.W  R0, [SP,#0x70+var_62]
  080354F6  1020              MOVS    R0, #0x10
  080354F8  8DF80F00          STRB.W  R0, [SP,#0x70+var_61]
  080354FC  2621              MOVS    R1, #0x26 ; '&'
  080354FE  03A8              ADD     R0, SP, #0x70+var_64
  08035500  04F0C4FF          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08035504  5B20              MOVS    R0, #0x5B ; '['
  08035506  8DF80C00          STRB.W  R0, [SP,#0x70+var_64]
  0803550A  1D20              MOVS    R0, #0x1D
  0803550C  8DF80D00          STRB.W  R0, [SP,#0x70+var_63]
  08035510  2420              MOVS    R0, #0x24 ; '$'
  08035512  8DF80E00          STRB.W  R0, [SP,#0x70+var_62]
  08035516  0C20              MOVS    R0, #0xC
  08035518  8DF80F00          STRB.W  R0, [SP,#0x70+var_61]
  0803551C  0421              MOVS    R1, #4
  0803551E  04F12E00          ADD.W   R0, R4, #0x2E ; '.'
  08035522  FAF701FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08035526  8DF81C00          STRB.W  R0, [SP,#0x70+var_54]
  0803552A  04F22E00          ADDW    R0, R4, #0x2E ; '.'
  0803552E  0690              STR     R0, [SP,#0x70+var_58]
  08035530  0122              MOVS    R2, #1
  08035532  05A9              ADD     R1, SP, #0x70+var_5C
  08035534  03A8              ADD     R0, SP, #0x70+var_64
  08035536  05F04DF8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803553A  8020              MOVS    R0, #0x80
  0803553C  8DF80C00          STRB.W  R0, [SP,#0x70+var_64]
  08035540  1D20              MOVS    R0, #0x1D
  08035542  8DF80D00          STRB.W  R0, [SP,#0x70+var_63]
  08035546  0E20              MOVS    R0, #0xE
  08035548  8DF80E00          STRB.W  R0, [SP,#0x70+var_62]
  0803554C  0C20              MOVS    R0, #0xC
  0803554E  8DF80F00          STRB.W  R0, [SP,#0x70+var_61]
  08035552  0221              MOVS    R1, #2
  08035554  04F13400          ADD.W   R0, R4, #0x34 ; '4'
  08035558  FAF7E6FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803555C  8DF81C00          STRB.W  R0, [SP,#0x70+var_54]
  08035560  04F23400          ADDW    R0, R4, #0x34 ; '4'
  08035564  0690              STR     R0, [SP,#0x70+var_58]
  08035566  0122              MOVS    R2, #1
  08035568  05A9              ADD     R1, SP, #0x70+var_5C
  0803556A  03A8              ADD     R0, SP, #0x70+var_64
  0803556C  05F032F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08035570  0620              MOVS    R0, #6
  08035572  0290              STR     R0, [SP,#0x70+var_68]
  08035574  0220              MOVS    R0, #2
  08035576  0190              STR     R0, [SP,#0x70+var_6C]
  08035578  06F10800          ADD.W   R0, R6, #8
  0803557C  0090              STR     R0, [SP,#0x70+var_70]
  0803557E  1823              MOVS    R3, #0x18
  08035580  2622              MOVS    R2, #0x26 ; '&'
  08035582  4B21              MOVS    R1, #0x4B ; 'K'
  08035584  5A20              MOVS    R0, #0x5A ; 'Z'
  08035586  06F0AAFD          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  0803558A  A878              LDRB    R0, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  0803558C  C8B1              CBZ     R0, loc_80355C2  ; XREF OUT: 0x080355C2:loc_80355C2
  0803558E  A620              MOVS    R0, #0xA6
  08035590  8DF80C00          STRB.W  R0, [SP,#0x70+var_64]
  08035594  4B20              MOVS    R0, #0x4B ; 'K'
  08035596  8DF80D00          STRB.W  R0, [SP,#0x70+var_63]
  0803559A  1F20              MOVS    R0, #0x1F
  0803559C  8DF80E00          STRB.W  R0, [SP,#0x70+var_62]
  080355A0  1820              MOVS    R0, #0x18
  080355A2  8DF80F00          STRB.W  R0, [SP,#0x70+var_61]
  080355A6  0320              MOVS    R0, #3
  080355A8  8DF81C00          STRB.W  R0, [SP,#0x70+var_54]
  080355AC  48A0              ADR     R0, loc_80356D0  ; XREF OUT: 0x080356D0:loc_80356D0
  080355AE  0690              STR     R0, [SP,#0x70+var_58]
  080355B0  0020              MOVS    R0, #0
  080355B2  0190              STR     R0, [SP,#0x70+var_6C]
  080355B4  0090              STR     R0, [SP,#0x70+var_70]
  080355B6  0023              MOVS    R3, #0
  080355B8  05AA              ADD     R2, SP, #0x70+var_5C
  080355BA  2A21              MOVS    R1, #0x2A ; '*'
  080355BC  03A8              ADD     R0, SP, #0x70+var_64
  080355BE  05F06CFA          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
loc_80355C2:
  ; XREF IN: 0x0803558C(Code_Near_Jump)
  080355C2  0520              MOVS    R0, #5
  080355C4  0290              STR     R0, [SP,#0x70+var_68]
  080355C6  0620              MOVS    R0, #6
  080355C8  0190              STR     R0, [SP,#0x70+var_6C]
  080355CA  DFF8C00D          LDR.W   R0, =unk_804BDCC  ; XREF OUT: 0x0803638C:off_803638C, 0x0804BDCC:unk_804BDCC
  080355CE  0090              STR     R0, [SP,#0x70+var_70]
  080355D0  1823              MOVS    R3, #0x18
  080355D2  1F22              MOVS    R2, #0x1F
  080355D4  6521              MOVS    R1, #0x65 ; 'e'
  080355D6  A620              MOVS    R0, #0xA6
  080355D8  06F081FD          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  080355DC  287C              LDRB    R0, [R5,#(byte_2000107B - 0x2000106B)]  ; XREF OUT: 0x2000107B:byte_2000107B
  080355DE  0528              CMP     R0, #5
  080355E0  1CBF              ITT NE
  080355E2  E87B              LDRBNE  R0, [R5,#(byte_2000107A - 0x2000106B)]  ; XREF OUT: 0x2000107A:byte_2000107A
  080355E4  0128              CMPNE   R0, #1
  080355E6  07D1              BNE     loc_80355F8  ; XREF OUT: 0x080355F8:loc_80355F8
  080355E8  0120              MOVS    R0, #1
  080355EA  0090              STR     R0, [SP,#0x70+var_70]
  080355EC  0E23              MOVS    R3, #0xE
  080355EE  2422              MOVS    R2, #0x24 ; '$'
  080355F0  1C21              MOVS    R1, #0x1C
  080355F2  2720              MOVS    R0, #0x27 ; '''
  080355F4  FAF7F8FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_80355F8:
  ; XREF IN: 0x080355E6(Code_Near_Jump)
  080355F8  287C              LDRB    R0, [R5,#(byte_2000107B - 0x2000106B)]  ; XREF OUT: 0x2000107B:byte_2000107B
  080355FA  0628              CMP     R0, #6
  080355FC  1CBF              ITT NE
  080355FE  E87B              LDRBNE  R0, [R5,#(byte_2000107A - 0x2000106B)]  ; XREF OUT: 0x2000107A:byte_2000107A
  08035600  0228              CMPNE   R0, #2
  08035602  07D1              BNE     loc_8035614  ; XREF OUT: 0x08035614:loc_8035614
  08035604  0120              MOVS    R0, #1
  08035606  0090              STR     R0, [SP,#0x70+var_70]
  08035608  0E23              MOVS    R3, #0xE
  0803560A  2422              MOVS    R2, #0x24 ; '$'
  0803560C  1C21              MOVS    R1, #0x1C
  0803560E  5B20              MOVS    R0, #0x5B ; '['
  08035610  FAF7EAFA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8035614:
  ; XREF IN: 0x08035602(Code_Near_Jump)
  08035614  287C              LDRB    R0, [R5,#(byte_2000107B - 0x2000106B)]  ; XREF OUT: 0x2000107B:byte_2000107B
  08035616  0128              CMP     R0, #1
  08035618  0BD1              BNE     loc_8035632  ; XREF OUT: 0x08035632:loc_8035632
  0803561A  0090              STR     R0, [SP,#0x70+var_70]
  0803561C  1423              MOVS    R3, #0x14
  0803561E  2222              MOVS    R2, #0x22 ; '"'
  08035620  3321              MOVS    R1, #0x33 ; '3'
  08035622  2820              MOVS    R0, #0x28 ; '('
  08035624  FAF7E0FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08035628  1823              MOVS    R3, #0x18
  0803562A  2622              MOVS    R2, #0x26 ; '&'
  0803562C  3121              MOVS    R1, #0x31 ; '1'
  0803562E  2620              MOVS    R0, #0x26 ; '&'
  08035630  4AE0              B       loc_80356C8  ; XREF OUT: 0x080356C8:loc_80356C8
loc_8035632:
  ; XREF IN: 0x08035618(Code_Near_Jump)
  08035632  0228              CMP     R0, #2
  08035634  0CD1              BNE     loc_8035650  ; XREF OUT: 0x08035650:loc_8035650
  08035636  0120              MOVS    R0, #1
  08035638  0090              STR     R0, [SP,#0x70+var_70]
  0803563A  1423              MOVS    R3, #0x14
  0803563C  2222              MOVS    R2, #0x22 ; '"'
  0803563E  3321              MOVS    R1, #0x33 ; '3'
  08035640  5C20              MOVS    R0, #0x5C ; '\'
  08035642  FAF7D1FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08035646  1823              MOVS    R3, #0x18
  08035648  2622              MOVS    R2, #0x26 ; '&'
  0803564A  3121              MOVS    R1, #0x31 ; '1'
  0803564C  5A20              MOVS    R0, #0x5A ; 'Z'
  0803564E  3BE0              B       loc_80356C8  ; XREF OUT: 0x080356C8:loc_80356C8
loc_8035650:
  ; XREF IN: 0x08035634(Code_Near_Jump)
  08035650  0328              CMP     R0, #3
  08035652  0CD1              BNE     loc_803566E  ; XREF OUT: 0x0803566E:loc_803566E
  08035654  0120              MOVS    R0, #1
  08035656  0090              STR     R0, [SP,#0x70+var_70]
  08035658  1423              MOVS    R3, #0x14
  0803565A  2222              MOVS    R2, #0x22 ; '"'
  0803565C  4D21              MOVS    R1, #0x4D ; 'M'
  0803565E  2820              MOVS    R0, #0x28 ; '('
  08035660  FAF7C2FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08035664  1823              MOVS    R3, #0x18
  08035666  2622              MOVS    R2, #0x26 ; '&'
  08035668  4B21              MOVS    R1, #0x4B ; 'K'
  0803566A  2620              MOVS    R0, #0x26 ; '&'
  0803566C  2CE0              B       loc_80356C8  ; XREF OUT: 0x080356C8:loc_80356C8
loc_803566E:
  ; XREF IN: 0x08035652(Code_Near_Jump)
  0803566E  0428              CMP     R0, #4
  08035670  0CD1              BNE     loc_803568C  ; XREF OUT: 0x0803568C:loc_803568C
  08035672  0120              MOVS    R0, #1
  08035674  0090              STR     R0, [SP,#0x70+var_70]
  08035676  1423              MOVS    R3, #0x14
  08035678  2222              MOVS    R2, #0x22 ; '"'
  0803567A  4D21              MOVS    R1, #0x4D ; 'M'
  0803567C  5C20              MOVS    R0, #0x5C ; '\'
  0803567E  FAF7B3FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08035682  1823              MOVS    R3, #0x18
  08035684  2622              MOVS    R2, #0x26 ; '&'
  08035686  4B21              MOVS    R1, #0x4B ; 'K'
  08035688  5A20              MOVS    R0, #0x5A ; 'Z'
  0803568A  1DE0              B       loc_80356C8  ; XREF OUT: 0x080356C8:loc_80356C8
loc_803568C:
  ; XREF IN: 0x08035670(Code_Near_Jump)
  0803568C  0728              CMP     R0, #7
  0803568E  0DD1              BNE     loc_80356AC  ; XREF OUT: 0x080356AC:loc_80356AC
  08035690  A878              LDRB    R0, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08035692  D8B1              CBZ     R0, loc_80356CC  ; XREF OUT: 0x080356CC:loc_80356CC
  08035694  0120              MOVS    R0, #1
  08035696  0090              STR     R0, [SP,#0x70+var_70]
  08035698  1423              MOVS    R3, #0x14
  0803569A  1B22              MOVS    R2, #0x1B
  0803569C  4D21              MOVS    R1, #0x4D ; 'M'
  0803569E  A820              MOVS    R0, #0xA8
  080356A0  FAF7A2FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080356A4  1823              MOVS    R3, #0x18
  080356A6  1F22              MOVS    R2, #0x1F
  080356A8  4B21              MOVS    R1, #0x4B ; 'K'
  080356AA  0CE0              B       loc_80356C6  ; XREF OUT: 0x080356C6:loc_80356C6
loc_80356AC:
  ; XREF IN: 0x0803568E(Code_Near_Jump)
  080356AC  0828              CMP     R0, #8
  080356AE  0DD1              BNE     loc_80356CC  ; XREF OUT: 0x080356CC:loc_80356CC
  080356B0  0120              MOVS    R0, #1
  080356B2  0090              STR     R0, [SP,#0x70+var_70]
  080356B4  1423              MOVS    R3, #0x14
  080356B6  1B22              MOVS    R2, #0x1B
  080356B8  6721              MOVS    R1, #0x67 ; 'g'
  080356BA  A820              MOVS    R0, #0xA8
  080356BC  FAF794FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080356C0  1823              MOVS    R3, #0x18
  080356C2  1F22              MOVS    R2, #0x1F
  080356C4  6521              MOVS    R1, #0x65 ; 'e'
loc_80356C6:
  ; XREF IN: 0x080356AA(Code_Near_Jump)
  080356C6  A620              MOVS    R0, #0xA6
loc_80356C8:
  ; XREF IN: 0x08035630(Code_Near_Jump), 0x0803564E(Code_Near_Jump), 0x0803566C(Code_Near_Jump), 0x0803568A(Code_Near_Jump)
  080356C8  F9F79BFC          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_80356CC:
  ; XREF IN: 0x08035692(Code_Near_Jump), 0x080356AE(Code_Near_Jump)
  080356CC  09B0              ADD     SP, SP, #0x24 ; '$'
  080356CE  F0BD              POP     {R4-R7,PC}
loc_80356D0:
  ; XREF IN: 0x080355AC(Data_Offset)
  080356D0  5345              CMP     R3, R10
  080356D2  5400              LSLS    R4, R2, #1
off_80356D4:
  ; XREF IN: 0x08034C72(Data_Read), 0x08034C86(Data_Read)
  080356D4  BCBC0408          DCD unk_804BCBC  ; XREF OUT: 0x0804BCBC:unk_804BCBC
loc_80356D8:
  ; XREF IN: 0x08040784(Data_Offset)
  080356D8  F0B5              PUSH    {R4-R7,LR}
  080356DA  89B0              SUB     SP, SP, #0x24 ; '$'
  080356DC  0DF11D02          ADD.W   R2, SP, #0x84+var_68+1
  080356E0  0021              MOVS    R1, #0
  080356E2  07A8              ADD     R0, SP, #0x84+var_68
  080356E4  0AF0DFFE          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  080356E8  DFF8A448          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x08035F90:off_8035F90, 0x20001044:unk_20001044
  080356EC  04F22705          ADDW    R5, R4, #0x27 ; '''
  080356F0  6978              LDRB    R1, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  080356F2  94F82720          LDRB.W  R2, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  080356F6  9DF81D00          LDRB.W  R0, [SP,#0x84+var_68+1]
  080356FA  DFF83865          LDR.W   R6, =unk_80559A4  ; XREF OUT: 0x08035C34:off_8035C34, 0x080559A4:unk_80559A4
  080356FE  02EB0123          ADD.W   R3, R2, R1,LSL#8
  08035702  4FF48277          MOV.W   R7, #0x104
  08035706  9BB2              UXTH    R3, R3
  08035708  BB42              CMP     R3, R7
  0803570A  0FD3              BCC     loc_803572C  ; XREF OUT: 0x0803572C:loc_803572C
  0803570C  42F26601          MOVW    R1, #(byte_8057A0A - 0x80559A4)  ; XREF OUT: 0x08057A0A:byte_8057A0A
  08035710  895D              LDRB    R1, [R1,R6]; byte_8057A0A  ; XREF OUT: 0x08057A0A:byte_8057A0A
  08035712  0191              STR     R1, [SP,#0x84+var_80]
  08035714  0021              MOVS    R1, #0
  08035716  0091              STR     R1, [SP,#0x84+var_84]
  08035718  0023              MOVS    R3, #0
  0803571A  0A46              MOV     R2, R1
  0803571C  9DF81C10          LDRB.W  R1, [SP,#0x84+var_68]
  08035720  42F26C07          MOVW    R7, #0x206C
  08035724  06EBC000          ADD.W   R0, R6, R0,LSL#3
  08035728  3858              LDR     R0, [R7,R0]
  0803572A  0EE0              B       loc_803574A  ; XREF OUT: 0x0803574A:loc_803574A
loc_803572C:
  ; XREF IN: 0x0803570A(Code_Near_Jump)
  0803572C  02EB0121          ADD.W   R1, R2, R1,LSL#8
  08035730  06EB4116          ADD.W   R6, R6, R1,LSL#5
  08035734  B179              LDRB    R1, [R6,#6]
  08035736  0191              STR     R1, [SP,#0x84+var_80]
  08035738  0021              MOVS    R1, #0
  0803573A  0091              STR     R1, [SP,#0x84+var_84]
  0803573C  0023              MOVS    R3, #0
  0803573E  0A46              MOV     R2, R1
  08035740  9DF81C10          LDRB.W  R1, [SP,#0x84+var_68]
  08035744  06EBC000          ADD.W   R0, R6, R0,LSL#3
  08035748  C068              LDR     R0, [R0,#0xC]
loc_803574A:
  ; XREF IN: 0x0803572A(Code_Near_Jump)
  0803574A  0AF037FD          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  0803574E  7222              MOVS    R2, #0x72 ; 'r'
  08035750  0E21              MOVS    R1, #0xE
  08035752  0020              MOVS    R0, #0
  08035754  F9F7D1FC          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08035758  C622              MOVS    R2, #0xC6
  0803575A  7F21              MOVS    R1, #0x7F
  0803575C  0120              MOVS    R0, #1
  0803575E  F9F7A5FB          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08035762  7222              MOVS    R2, #0x72 ; 'r'
  08035764  0E21              MOVS    R1, #0xE
  08035766  C720              MOVS    R0, #0xC7
  08035768  F9F7C7FC          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803576C  0320              MOVS    R0, #3
  0803576E  8DF81000          STRB.W  R0, [SP,#0x84+var_74]
  08035772  0120              MOVS    R0, #1
  08035774  8DF81900          STRB.W  R0, [SP,#0x84+var_6C+1]
  08035778  0020              MOVS    R0, #0
  0803577A  8DF81A00          STRB.W  R0, [SP,#0x84+var_6C+2]
  0803577E  DFF80C68          LDR.W   R6, =unk_804CEF4  ; XREF OUT: 0x08035F8C:off_8035F8C, 0x0804CEF4:unk_804CEF4
  08035782  0620              MOVS    R0, #6
  08035784  0290              STR     R0, [SP,#0x84+var_7C]
  08035786  0220              MOVS    R0, #2
  08035788  0190              STR     R0, [SP,#0x84+var_80]
  0803578A  0096              STR     R6, [SP,#0x84+var_84]
  0803578C  1823              MOVS    R3, #0x18
  0803578E  2622              MOVS    R2, #0x26 ; '&'
  08035790  3121              MOVS    R1, #0x31 ; '1'
  08035792  0C20              MOVS    R0, #0xC
  08035794  06F0A3FC          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  08035798  0C20              MOVS    R0, #0xC
  0803579A  8DF80C00          STRB.W  R0, [SP,#0x84+var_78]
  0803579E  1B20              MOVS    R0, #0x1B
  080357A0  8DF80D00          STRB.W  R0, [SP,#0x84+var_77]
  080357A4  2620              MOVS    R0, #0x26 ; '&'
  080357A6  8DF80E00          STRB.W  R0, [SP,#0x84+var_76]
  080357AA  1020              MOVS    R0, #0x10
  080357AC  8DF80F00          STRB.W  R0, [SP,#0x84+var_75]
  080357B0  2621              MOVS    R1, #0x26 ; '&'
  080357B2  03A8              ADD     R0, SP, #0x84+var_78
  080357B4  04F06AFE          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  080357B8  0D20              MOVS    R0, #0xD
  080357BA  8DF80C00          STRB.W  R0, [SP,#0x84+var_78]
  080357BE  1D20              MOVS    R0, #0x1D
  080357C0  8DF80D00          STRB.W  R0, [SP,#0x84+var_77]
  080357C4  2420              MOVS    R0, #0x24 ; '$'
  080357C6  8DF80E00          STRB.W  R0, [SP,#0x84+var_76]
  080357CA  0C20              MOVS    R0, #0xC
  080357CC  8DF80F00          STRB.W  R0, [SP,#0x84+var_75]
  080357D0  0421              MOVS    R1, #4
  080357D2  04F12B00          ADD.W   R0, R4, #0x2B ; '+'
  080357D6  FAF7A7FA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080357DA  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  080357DE  04F22B00          ADDW    R0, R4, #0x2B ; '+'
  080357E2  0590              STR     R0, [SP,#0x84+var_70]
  080357E4  0122              MOVS    R2, #1
  080357E6  04A9              ADD     R1, SP, #0x84+var_74
  080357E8  03A8              ADD     R0, SP, #0x84+var_78
  080357EA  04F0F3FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080357EE  3220              MOVS    R0, #0x32 ; '2'
  080357F0  8DF80C00          STRB.W  R0, [SP,#0x84+var_78]
  080357F4  1D20              MOVS    R0, #0x1D
  080357F6  8DF80D00          STRB.W  R0, [SP,#0x84+var_77]
  080357FA  0E20              MOVS    R0, #0xE
  080357FC  8DF80E00          STRB.W  R0, [SP,#0x84+var_76]
  08035800  0C20              MOVS    R0, #0xC
  08035802  8DF80F00          STRB.W  R0, [SP,#0x84+var_75]
  08035806  0221              MOVS    R1, #2
  08035808  04F13300          ADD.W   R0, R4, #0x33 ; '3'
  0803580C  FAF78CFA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08035810  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  08035814  04F23300          ADDW    R0, R4, #0x33 ; '3'
  08035818  0590              STR     R0, [SP,#0x84+var_70]
  0803581A  0122              MOVS    R2, #1
  0803581C  04A9              ADD     R1, SP, #0x84+var_74
  0803581E  03A8              ADD     R0, SP, #0x84+var_78
  08035820  04F0D8FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08035824  0620              MOVS    R0, #6
  08035826  0290              STR     R0, [SP,#0x84+var_7C]
  08035828  0220              MOVS    R0, #2
  0803582A  0190              STR     R0, [SP,#0x84+var_80]
  0803582C  06F10800          ADD.W   R0, R6, #8
  08035830  0090              STR     R0, [SP,#0x84+var_84]
  08035832  1823              MOVS    R3, #0x18
  08035834  2622              MOVS    R2, #0x26 ; '&'
  08035836  4B21              MOVS    R1, #0x4B ; 'K'
  08035838  0C20              MOVS    R0, #0xC
  0803583A  06F050FC          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  0803583E  0620              MOVS    R0, #6
  08035840  0290              STR     R0, [SP,#0x84+var_7C]
  08035842  0220              MOVS    R0, #2
  08035844  0190              STR     R0, [SP,#0x84+var_80]
  08035846  0096              STR     R6, [SP,#0x84+var_84]
  08035848  1823              MOVS    R3, #0x18
  0803584A  2622              MOVS    R2, #0x26 ; '&'
  0803584C  3121              MOVS    R1, #0x31 ; '1'
  0803584E  4020              MOVS    R0, #0x40 ; '@'
  08035850  06F045FC          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  08035854  4020              MOVS    R0, #0x40 ; '@'
  08035856  8DF80C00          STRB.W  R0, [SP,#0x84+var_78]
  0803585A  1B20              MOVS    R0, #0x1B
  0803585C  8DF80D00          STRB.W  R0, [SP,#0x84+var_77]
  08035860  2620              MOVS    R0, #0x26 ; '&'
  08035862  8DF80E00          STRB.W  R0, [SP,#0x84+var_76]
  08035866  1020              MOVS    R0, #0x10
  08035868  8DF80F00          STRB.W  R0, [SP,#0x84+var_75]
  0803586C  2621              MOVS    R1, #0x26 ; '&'
  0803586E  03A8              ADD     R0, SP, #0x84+var_78
  08035870  04F00CFE          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08035874  4120              MOVS    R0, #0x41 ; 'A'
  08035876  8DF80C00          STRB.W  R0, [SP,#0x84+var_78]
  0803587A  1D20              MOVS    R0, #0x1D
  0803587C  8DF80D00          STRB.W  R0, [SP,#0x84+var_77]
  08035880  2420              MOVS    R0, #0x24 ; '$'
  08035882  8DF80E00          STRB.W  R0, [SP,#0x84+var_76]
  08035886  0C20              MOVS    R0, #0xC
  08035888  8DF80F00          STRB.W  R0, [SP,#0x84+var_75]
  0803588C  0221              MOVS    R1, #2
  0803588E  04F12F00          ADD.W   R0, R4, #0x2F ; '/'
  08035892  FAF749FA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08035896  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  0803589A  04F22F00          ADDW    R0, R4, #0x2F ; '/'
  0803589E  0590              STR     R0, [SP,#0x84+var_70]
  080358A0  0122              MOVS    R2, #1
  080358A2  04A9              ADD     R1, SP, #0x84+var_74
  080358A4  03A8              ADD     R0, SP, #0x84+var_78
  080358A6  04F095FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080358AA  6620              MOVS    R0, #0x66 ; 'f'
  080358AC  8DF80C00          STRB.W  R0, [SP,#0x84+var_78]
  080358B0  1D20              MOVS    R0, #0x1D
  080358B2  8DF80D00          STRB.W  R0, [SP,#0x84+var_77]
  080358B6  0E20              MOVS    R0, #0xE
  080358B8  8DF80E00          STRB.W  R0, [SP,#0x84+var_76]
  080358BC  0C20              MOVS    R0, #0xC
  080358BE  8DF80F00          STRB.W  R0, [SP,#0x84+var_75]
  080358C2  0221              MOVS    R1, #2
  080358C4  04F13500          ADD.W   R0, R4, #0x35 ; '5'
  080358C8  FAF72EFA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080358CC  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  080358D0  04F23500          ADDW    R0, R4, #0x35 ; '5'
  080358D4  0590              STR     R0, [SP,#0x84+var_70]
  080358D6  0122              MOVS    R2, #1
  080358D8  04A9              ADD     R1, SP, #0x84+var_74
  080358DA  03A8              ADD     R0, SP, #0x84+var_78
  080358DC  04F07AFE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080358E0  0620              MOVS    R0, #6
  080358E2  0290              STR     R0, [SP,#0x84+var_7C]
  080358E4  0220              MOVS    R0, #2
  080358E6  0190              STR     R0, [SP,#0x84+var_80]
  080358E8  06F10800          ADD.W   R0, R6, #8
  080358EC  0090              STR     R0, [SP,#0x84+var_84]
  080358EE  1823              MOVS    R3, #0x18
  080358F0  2622              MOVS    R2, #0x26 ; '&'
  080358F2  4B21              MOVS    R1, #0x4B ; 'K'
  080358F4  4020              MOVS    R0, #0x40 ; '@'
  080358F6  06F0F2FB          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  080358FA  0620              MOVS    R0, #6
  080358FC  0290              STR     R0, [SP,#0x84+var_7C]
  080358FE  0220              MOVS    R0, #2
  08035900  0190              STR     R0, [SP,#0x84+var_80]
  08035902  0096              STR     R6, [SP,#0x84+var_84]
  08035904  1823              MOVS    R3, #0x18
  08035906  2622              MOVS    R2, #0x26 ; '&'
  08035908  3121              MOVS    R1, #0x31 ; '1'
  0803590A  7420              MOVS    R0, #0x74 ; 't'
  0803590C  06F0E7FB          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  08035910  7420              MOVS    R0, #0x74 ; 't'
  08035912  8DF80C00          STRB.W  R0, [SP,#0x84+var_78]
  08035916  1B20              MOVS    R0, #0x1B
  08035918  8DF80D00          STRB.W  R0, [SP,#0x84+var_77]
  0803591C  2620              MOVS    R0, #0x26 ; '&'
  0803591E  8DF80E00          STRB.W  R0, [SP,#0x84+var_76]
  08035922  1020              MOVS    R0, #0x10
  08035924  8DF80F00          STRB.W  R0, [SP,#0x84+var_75]
  08035928  2621              MOVS    R1, #0x26 ; '&'
  0803592A  03A8              ADD     R0, SP, #0x84+var_78
  0803592C  04F0AEFD          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08035930  7520              MOVS    R0, #0x75 ; 'u'
  08035932  8DF80C00          STRB.W  R0, [SP,#0x84+var_78]
  08035936  1D20              MOVS    R0, #0x1D
  08035938  8DF80D00          STRB.W  R0, [SP,#0x84+var_77]
  0803593C  2420              MOVS    R0, #0x24 ; '$'
  0803593E  8DF80E00          STRB.W  R0, [SP,#0x84+var_76]
  08035942  0C20              MOVS    R0, #0xC
  08035944  8DF80F00          STRB.W  R0, [SP,#0x84+var_75]
  08035948  0221              MOVS    R1, #2
  0803594A  04F13100          ADD.W   R0, R4, #0x31 ; '1'
  0803594E  FAF7EBF9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08035952  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  08035956  04F23100          ADDW    R0, R4, #0x31 ; '1'
  0803595A  0590              STR     R0, [SP,#0x84+var_70]
  0803595C  0122              MOVS    R2, #1
  0803595E  04A9              ADD     R1, SP, #0x84+var_74
  08035960  03A8              ADD     R0, SP, #0x84+var_78
  08035962  04F037FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08035966  0620              MOVS    R0, #6
  08035968  0290              STR     R0, [SP,#0x84+var_7C]
  0803596A  0220              MOVS    R0, #2
  0803596C  0190              STR     R0, [SP,#0x84+var_80]
  0803596E  06F10800          ADD.W   R0, R6, #8
  08035972  0090              STR     R0, [SP,#0x84+var_84]
  08035974  1823              MOVS    R3, #0x18
  08035976  2622              MOVS    R2, #0x26 ; '&'
  08035978  4B21              MOVS    R1, #0x4B ; 'K'
  0803597A  7420              MOVS    R0, #0x74 ; 't'
  0803597C  06F0AFFB          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  08035980  9B20              MOVS    R0, #0x9B
  08035982  8DF80C00          STRB.W  R0, [SP,#0x84+var_78]
  08035986  1D20              MOVS    R0, #0x1D
  08035988  8DF80D00          STRB.W  R0, [SP,#0x84+var_77]
  0803598C  2320              MOVS    R0, #0x23 ; '#'
  0803598E  8DF80E00          STRB.W  R0, [SP,#0x84+var_76]
  08035992  9DF81C00          LDRB.W  R0, [SP,#0x84+var_68]
  08035996  8DF81000          STRB.W  R0, [SP,#0x84+var_74]
  0803599A  0020              MOVS    R0, #0
  0803599C  8DF81900          STRB.W  R0, [SP,#0x84+var_6C+1]
  080359A0  287C              LDRB    R0, [R5,#(byte_2000107B - 0x2000106B)]  ; XREF OUT: 0x2000107B:byte_2000107B
  080359A2  9DF81010          LDRB.W  R1, [SP,#0x84+var_74]
  080359A6  0729              CMP     R1, #7
  080359A8  32D1              BNE     loc_8035A10  ; XREF OUT: 0x08035A10:loc_8035A10
  080359AA  401E              SUBS    R0, R0, #1; switch 7 cases
  080359AC  0628              CMP     R0, #6
  080359AE  67D8              BHI     def_80359B0; jumptable 080359B0 default case  ; XREF OUT: 0x08035A80:def_80359B0
  080359B0  DFE800F0          TBB.W   [PC,R0]; switch jump  ; XREF OUT: 0x080359BC:loc_80359BC, 0x080359C8:loc_80359C8, 0x080359D4:loc_80359D4, 0x080359E0:loc_80359E0
jpt_80359B0:
  080359B4  04                DCB 4; jump table for switch statement
  080359B5  0A                DCB 0xA
  080359B6  10                DCB 0x10
  080359B7  16                DCB 0x16
  080359B8  1C                DCB 0x1C
  080359B9  22                DCB 0x22
  080359BA  28                DCB 0x28
  080359BB  00                ALIGN 2
loc_80359BC:
  ; XREF IN: 0x080359B0(Code_Near_Jump)
  080359BC  0420              MOVS    R0, #4; jumptable 080359B0 case 1
  080359BE  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  080359C2  0FF27420          ADR.W   R0, unk_8035C38  ; XREF OUT: 0x08035C38:unk_8035C38
  080359C6  55E0              B       loc_8035A74  ; XREF OUT: 0x08035A74:loc_8035A74
loc_80359C8:
  ; XREF IN: 0x080359B0(Code_Near_Jump)
  080359C8  0420              MOVS    R0, #4; jumptable 080359B0 case 2
  080359CA  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  080359CE  0FF27020          ADR.W   R0, unk_8035C40  ; XREF OUT: 0x08035C40:unk_8035C40
  080359D2  4FE0              B       loc_8035A74  ; XREF OUT: 0x08035A74:loc_8035A74
loc_80359D4:
  ; XREF IN: 0x080359B0(Code_Near_Jump)
  080359D4  0420              MOVS    R0, #4; jumptable 080359B0 case 3
  080359D6  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  080359DA  0FF26C20          ADR.W   R0, unk_8035C48  ; XREF OUT: 0x08035C48:unk_8035C48
  080359DE  49E0              B       loc_8035A74  ; XREF OUT: 0x08035A74:loc_8035A74
loc_80359E0:
  ; XREF IN: 0x080359B0(Code_Near_Jump)
  080359E0  0420              MOVS    R0, #4; jumptable 080359B0 case 4
  080359E2  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  080359E6  0FF26820          ADR.W   R0, unk_8035C50  ; XREF OUT: 0x08035C50:unk_8035C50
  080359EA  43E0              B       loc_8035A74  ; XREF OUT: 0x08035A74:loc_8035A74
loc_80359EC:
  ; XREF IN: 0x080359B0(Code_Near_Jump)
  080359EC  0420              MOVS    R0, #4; jumptable 080359B0 case 5
  080359EE  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  080359F2  0FF26420          ADR.W   R0, unk_8035C58  ; XREF OUT: 0x08035C58:unk_8035C58
  080359F6  3DE0              B       loc_8035A74  ; XREF OUT: 0x08035A74:loc_8035A74
loc_80359F8:
  ; XREF IN: 0x080359B0(Code_Near_Jump)
  080359F8  0420              MOVS    R0, #4; jumptable 080359B0 case 6
  080359FA  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  080359FE  0FF26020          ADR.W   R0, unk_8035C60  ; XREF OUT: 0x08035C60:unk_8035C60
  08035A02  37E0              B       loc_8035A74  ; XREF OUT: 0x08035A74:loc_8035A74
loc_8035A04:
  ; XREF IN: 0x080359B0(Code_Near_Jump)
  08035A04  0420              MOVS    R0, #4; jumptable 080359B0 case 7
  08035A06  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  08035A0A  0FF25C20          ADR.W   R0, unk_8035C68  ; XREF OUT: 0x08035C68:unk_8035C68
  08035A0E  31E0              B       loc_8035A74  ; XREF OUT: 0x08035A74:loc_8035A74
loc_8035A10:
  ; XREF IN: 0x080359A8(Code_Near_Jump)
  08035A10  401E              SUBS    R0, R0, #1; switch 7 cases
  08035A12  0628              CMP     R0, #6
  08035A14  34D8              BHI     def_80359B0; jumptable 080359B0 default case  ; XREF OUT: 0x08035A80:def_80359B0
  08035A16  DFE800F0          TBB.W   [PC,R0]; switch jump  ; XREF OUT: 0x08035A22:loc_8035A22, 0x08035A2E:loc_8035A2E, 0x08035A3A:loc_8035A3A, 0x08035A46:loc_8035A46
jpt_8035A16:
  08035A1A  04                DCB 4; jump table for switch statement
  08035A1B  0A                DCB 0xA
  08035A1C  10                DCB 0x10
  08035A1D  16                DCB 0x16
  08035A1E  1C                DCB 0x1C
  08035A1F  22                DCB 0x22
  08035A20  28                DCB 0x28
  08035A21  00                ALIGN 2
loc_8035A22:
  ; XREF IN: 0x08035A16(Code_Near_Jump)
  08035A22  0520              MOVS    R0, #5; jumptable 08035A16 case 1
  08035A24  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  08035A28  0FF24420          ADR.W   R0, loc_8035C70  ; XREF OUT: 0x08035C70:loc_8035C70
  08035A2C  22E0              B       loc_8035A74  ; XREF OUT: 0x08035A74:loc_8035A74
loc_8035A2E:
  ; XREF IN: 0x08035A16(Code_Near_Jump)
  08035A2E  0520              MOVS    R0, #5; jumptable 08035A16 case 2
  08035A30  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  08035A34  0FF24020          ADR.W   R0, loc_8035C78  ; XREF OUT: 0x08035C78:loc_8035C78
  08035A38  1CE0              B       loc_8035A74  ; XREF OUT: 0x08035A74:loc_8035A74
loc_8035A3A:
  ; XREF IN: 0x08035A16(Code_Near_Jump)
  08035A3A  0520              MOVS    R0, #5; jumptable 08035A16 case 3
  08035A3C  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  08035A40  0FF23C20          ADR.W   R0, loc_8035C80  ; XREF OUT: 0x08035C80:loc_8035C80
  08035A44  16E0              B       loc_8035A74  ; XREF OUT: 0x08035A74:loc_8035A74
loc_8035A46:
  ; XREF IN: 0x08035A16(Code_Near_Jump)
  08035A46  0520              MOVS    R0, #5; jumptable 08035A16 case 4
  08035A48  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  08035A4C  0FF23820          ADR.W   R0, loc_8035C88  ; XREF OUT: 0x08035C88:loc_8035C88
  08035A50  10E0              B       loc_8035A74  ; XREF OUT: 0x08035A74:loc_8035A74
loc_8035A52:
  ; XREF IN: 0x08035A16(Code_Near_Jump)
  08035A52  0520              MOVS    R0, #5; jumptable 08035A16 case 5
  08035A54  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  08035A58  0FF23420          ADR.W   R0, loc_8035C90  ; XREF OUT: 0x08035C90:loc_8035C90
  08035A5C  0AE0              B       loc_8035A74  ; XREF OUT: 0x08035A74:loc_8035A74
loc_8035A5E:
  ; XREF IN: 0x08035A16(Code_Near_Jump)
  08035A5E  0520              MOVS    R0, #5; jumptable 08035A16 case 6
  08035A60  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  08035A64  0FF23020          ADR.W   R0, loc_8035C98  ; XREF OUT: 0x08035C98:loc_8035C98
  08035A68  04E0              B       loc_8035A74  ; XREF OUT: 0x08035A74:loc_8035A74
loc_8035A6A:
  ; XREF IN: 0x08035A16(Code_Near_Jump)
  08035A6A  0520              MOVS    R0, #5; jumptable 08035A16 case 7
  08035A6C  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  08035A70  0FF22C20          ADR.W   R0, loc_8035CA0  ; XREF OUT: 0x08035CA0:loc_8035CA0
loc_8035A74:
  ; XREF IN: 0x080359C6(Code_Near_Jump), 0x080359D2(Code_Near_Jump), 0x080359DE(Code_Near_Jump), 0x080359EA(Code_Near_Jump), 0x080359F6(Code_Near_Jump), 0x08035A02(Code_Near_Jump), 0x08035A0E(Code_Near_Jump), 0x08035A2C(Code_Near_Jump), ... (+5)
  08035A74  0590              STR     R0, [SP,#0x84+var_70]
  08035A76  0122              MOVS    R2, #1
  08035A78  04A9              ADD     R1, SP, #0x84+var_74
  08035A7A  03A8              ADD     R0, SP, #0x84+var_78
  08035A7C  04F0AAFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
def_80359B0:
  ; XREF IN: 0x080359AE(Code_Near_Jump), 0x08035A14(Code_Near_Jump)
  08035A80  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]; jumptable 080359B0 default case  ; XREF OUT: 0x2000106E:byte_2000106E
  08035A82  F8B1              CBZ     R0, loc_8035AC4  ; XREF OUT: 0x08035AC4:loc_8035AC4
  08035A84  A620              MOVS    R0, #0xA6
  08035A86  8DF80C00          STRB.W  R0, [SP,#0x84+var_78]
  08035A8A  4B20              MOVS    R0, #0x4B ; 'K'
  08035A8C  8DF80D00          STRB.W  R0, [SP,#0x84+var_77]
  08035A90  1F20              MOVS    R0, #0x1F
  08035A92  8DF80E00          STRB.W  R0, [SP,#0x84+var_76]
  08035A96  1820              MOVS    R0, #0x18
  08035A98  8DF80F00          STRB.W  R0, [SP,#0x84+var_75]
  08035A9C  0320              MOVS    R0, #3
  08035A9E  8DF81000          STRB.W  R0, [SP,#0x84+var_74]
  08035AA2  0120              MOVS    R0, #1
  08035AA4  8DF81900          STRB.W  R0, [SP,#0x84+var_6C+1]
  08035AA8  0320              MOVS    R0, #3
  08035AAA  8DF81800          STRB.W  R0, [SP,#0x84+var_6C]
  08035AAE  60A0              ADR     R0, loc_8035C30  ; XREF OUT: 0x08035C30:loc_8035C30
  08035AB0  0590              STR     R0, [SP,#0x84+var_70]
  08035AB2  0020              MOVS    R0, #0
  08035AB4  0190              STR     R0, [SP,#0x84+var_80]
  08035AB6  0090              STR     R0, [SP,#0x84+var_84]
  08035AB8  0023              MOVS    R3, #0
  08035ABA  04AA              ADD     R2, SP, #0x84+var_74
  08035ABC  2A21              MOVS    R1, #0x2A ; '*'
  08035ABE  03A8              ADD     R0, SP, #0x84+var_78
  08035AC0  04F0EBFF          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
loc_8035AC4:
  ; XREF IN: 0x08035A82(Code_Near_Jump)
  08035AC4  0520              MOVS    R0, #5
  08035AC6  0290              STR     R0, [SP,#0x84+var_7C]
  08035AC8  0620              MOVS    R0, #6
  08035ACA  0190              STR     R0, [SP,#0x84+var_80]
  08035ACC  DFF8BC08          LDR.W   R0, =unk_804BDCC  ; XREF OUT: 0x0803638C:off_803638C, 0x0804BDCC:unk_804BDCC
  08035AD0  0090              STR     R0, [SP,#0x84+var_84]
  08035AD2  1823              MOVS    R3, #0x18
  08035AD4  1F22              MOVS    R2, #0x1F
  08035AD6  6521              MOVS    R1, #0x65 ; 'e'
  08035AD8  A620              MOVS    R0, #0xA6
  08035ADA  06F000FB          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  08035ADE  A87C              LDRB    R0, [R5,#(byte_2000107D - 0x2000106B)]  ; XREF OUT: 0x2000107D:byte_2000107D
  08035AE0  0728              CMP     R0, #7
  08035AE2  1CBF              ITT NE
  08035AE4  687C              LDRBNE  R0, [R5,#(byte_2000107C - 0x2000106B)]  ; XREF OUT: 0x2000107C:byte_2000107C
  08035AE6  0128              CMPNE   R0, #1
  08035AE8  07D1              BNE     loc_8035AFA  ; XREF OUT: 0x08035AFA:loc_8035AFA
  08035AEA  0120              MOVS    R0, #1
  08035AEC  0090              STR     R0, [SP,#0x84+var_84]
  08035AEE  0E23              MOVS    R3, #0xE
  08035AF0  2422              MOVS    R2, #0x24 ; '$'
  08035AF2  1C21              MOVS    R1, #0x1C
  08035AF4  0D20              MOVS    R0, #0xD
  08035AF6  FAF777F8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8035AFA:
  ; XREF IN: 0x08035AE8(Code_Near_Jump)
  08035AFA  A87C              LDRB    R0, [R5,#(byte_2000107D - 0x2000106B)]  ; XREF OUT: 0x2000107D:byte_2000107D
  08035AFC  0828              CMP     R0, #8
  08035AFE  1CBF              ITT NE
  08035B00  687C              LDRBNE  R0, [R5,#(byte_2000107C - 0x2000106B)]  ; XREF OUT: 0x2000107C:byte_2000107C
  08035B02  0228              CMPNE   R0, #2
  08035B04  07D1              BNE     loc_8035B16  ; XREF OUT: 0x08035B16:loc_8035B16
  08035B06  0120              MOVS    R0, #1
  08035B08  0090              STR     R0, [SP,#0x84+var_84]
  08035B0A  0E23              MOVS    R3, #0xE
  08035B0C  2422              MOVS    R2, #0x24 ; '$'
  08035B0E  1C21              MOVS    R1, #0x1C
  08035B10  4120              MOVS    R0, #0x41 ; 'A'
  08035B12  FAF769F8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8035B16:
  ; XREF IN: 0x08035B04(Code_Near_Jump)
  08035B16  A87C              LDRB    R0, [R5,#(byte_2000107D - 0x2000106B)]  ; XREF OUT: 0x2000107D:byte_2000107D
  08035B18  0928              CMP     R0, #9
  08035B1A  1CBF              ITT NE
  08035B1C  687C              LDRBNE  R0, [R5,#(byte_2000107C - 0x2000106B)]  ; XREF OUT: 0x2000107C:byte_2000107C
  08035B1E  0328              CMPNE   R0, #3
  08035B20  07D1              BNE     loc_8035B32  ; XREF OUT: 0x08035B32:loc_8035B32
  08035B22  0120              MOVS    R0, #1
  08035B24  0090              STR     R0, [SP,#0x84+var_84]
  08035B26  0E23              MOVS    R3, #0xE
  08035B28  2422              MOVS    R2, #0x24 ; '$'
  08035B2A  1C21              MOVS    R1, #0x1C
  08035B2C  7520              MOVS    R0, #0x75 ; 'u'
  08035B2E  FAF75BF8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8035B32:
  ; XREF IN: 0x08035B20(Code_Near_Jump)
  08035B32  A87C              LDRB    R0, [R5,#(byte_2000107D - 0x2000106B)]  ; XREF OUT: 0x2000107D:byte_2000107D
  08035B34  0128              CMP     R0, #1
  08035B36  0BD1              BNE     loc_8035B50  ; XREF OUT: 0x08035B50:loc_8035B50
  08035B38  0090              STR     R0, [SP,#0x84+var_84]
  08035B3A  1423              MOVS    R3, #0x14
  08035B3C  2222              MOVS    R2, #0x22 ; '"'
  08035B3E  3321              MOVS    R1, #0x33 ; '3'
  08035B40  0E20              MOVS    R0, #0xE
  08035B42  FAF751F8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08035B46  1823              MOVS    R3, #0x18
  08035B48  2622              MOVS    R2, #0x26 ; '&'
  08035B4A  3121              MOVS    R1, #0x31 ; '1'
  08035B4C  0C20              MOVS    R0, #0xC
  08035B4E  68E0              B       loc_8035C22  ; XREF OUT: 0x08035C22:loc_8035C22
loc_8035B50:
  ; XREF IN: 0x08035B36(Code_Near_Jump)
  08035B50  0228              CMP     R0, #2
  08035B52  0CD1              BNE     loc_8035B6E  ; XREF OUT: 0x08035B6E:loc_8035B6E
  08035B54  0120              MOVS    R0, #1
  08035B56  0090              STR     R0, [SP,#0x84+var_84]
  08035B58  1423              MOVS    R3, #0x14
  08035B5A  2222              MOVS    R2, #0x22 ; '"'
  08035B5C  3321              MOVS    R1, #0x33 ; '3'
  08035B5E  4220              MOVS    R0, #0x42 ; 'B'
  08035B60  FAF742F8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08035B64  1823              MOVS    R3, #0x18
  08035B66  2622              MOVS    R2, #0x26 ; '&'
  08035B68  3121              MOVS    R1, #0x31 ; '1'
  08035B6A  4020              MOVS    R0, #0x40 ; '@'
  08035B6C  59E0              B       loc_8035C22  ; XREF OUT: 0x08035C22:loc_8035C22
loc_8035B6E:
  ; XREF IN: 0x08035B52(Code_Near_Jump)
  08035B6E  0328              CMP     R0, #3
  08035B70  0CD1              BNE     loc_8035B8C  ; XREF OUT: 0x08035B8C:loc_8035B8C
  08035B72  0120              MOVS    R0, #1
  08035B74  0090              STR     R0, [SP,#0x84+var_84]
  08035B76  1423              MOVS    R3, #0x14
  08035B78  2222              MOVS    R2, #0x22 ; '"'
  08035B7A  3321              MOVS    R1, #0x33 ; '3'
  08035B7C  7620              MOVS    R0, #0x76 ; 'v'
  08035B7E  FAF733F8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08035B82  1823              MOVS    R3, #0x18
  08035B84  2622              MOVS    R2, #0x26 ; '&'
  08035B86  3121              MOVS    R1, #0x31 ; '1'
  08035B88  7420              MOVS    R0, #0x74 ; 't'
  08035B8A  4AE0              B       loc_8035C22  ; XREF OUT: 0x08035C22:loc_8035C22
loc_8035B8C:
  ; XREF IN: 0x08035B70(Code_Near_Jump)
  08035B8C  0428              CMP     R0, #4
  08035B8E  0CD1              BNE     loc_8035BAA  ; XREF OUT: 0x08035BAA:loc_8035BAA
  08035B90  0120              MOVS    R0, #1
  08035B92  0090              STR     R0, [SP,#0x84+var_84]
  08035B94  1423              MOVS    R3, #0x14
  08035B96  2222              MOVS    R2, #0x22 ; '"'
  08035B98  4D21              MOVS    R1, #0x4D ; 'M'
  08035B9A  0E20              MOVS    R0, #0xE
  08035B9C  FAF724F8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08035BA0  1823              MOVS    R3, #0x18
  08035BA2  2622              MOVS    R2, #0x26 ; '&'
  08035BA4  4B21              MOVS    R1, #0x4B ; 'K'
  08035BA6  0C20              MOVS    R0, #0xC
  08035BA8  3BE0              B       loc_8035C22  ; XREF OUT: 0x08035C22:loc_8035C22
loc_8035BAA:
  ; XREF IN: 0x08035B8E(Code_Near_Jump)
  08035BAA  0528              CMP     R0, #5
  08035BAC  0CD1              BNE     loc_8035BC8  ; XREF OUT: 0x08035BC8:loc_8035BC8
  08035BAE  0120              MOVS    R0, #1
  08035BB0  0090              STR     R0, [SP,#0x84+var_84]
  08035BB2  1423              MOVS    R3, #0x14
  08035BB4  2222              MOVS    R2, #0x22 ; '"'
  08035BB6  4D21              MOVS    R1, #0x4D ; 'M'
  08035BB8  4220              MOVS    R0, #0x42 ; 'B'
  08035BBA  FAF715F8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08035BBE  1823              MOVS    R3, #0x18
  08035BC0  2622              MOVS    R2, #0x26 ; '&'
  08035BC2  4B21              MOVS    R1, #0x4B ; 'K'
  08035BC4  4020              MOVS    R0, #0x40 ; '@'
  08035BC6  2CE0              B       loc_8035C22  ; XREF OUT: 0x08035C22:loc_8035C22
loc_8035BC8:
  ; XREF IN: 0x08035BAC(Code_Near_Jump)
  08035BC8  0628              CMP     R0, #6
  08035BCA  0CD1              BNE     loc_8035BE6  ; XREF OUT: 0x08035BE6:loc_8035BE6
  08035BCC  0120              MOVS    R0, #1
  08035BCE  0090              STR     R0, [SP,#0x84+var_84]
  08035BD0  1423              MOVS    R3, #0x14
  08035BD2  2222              MOVS    R2, #0x22 ; '"'
  08035BD4  4D21              MOVS    R1, #0x4D ; 'M'
  08035BD6  7620              MOVS    R0, #0x76 ; 'v'
  08035BD8  FAF706F8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08035BDC  1823              MOVS    R3, #0x18
  08035BDE  2622              MOVS    R2, #0x26 ; '&'
  08035BE0  4B21              MOVS    R1, #0x4B ; 'K'
  08035BE2  7420              MOVS    R0, #0x74 ; 't'
  08035BE4  1DE0              B       loc_8035C22  ; XREF OUT: 0x08035C22:loc_8035C22
loc_8035BE6:
  ; XREF IN: 0x08035BCA(Code_Near_Jump)
  08035BE6  0A28              CMP     R0, #0xA
  08035BE8  0DD1              BNE     loc_8035C06  ; XREF OUT: 0x08035C06:loc_8035C06
  08035BEA  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08035BEC  D8B1              CBZ     R0, loc_8035C26  ; XREF OUT: 0x08035C26:loc_8035C26
  08035BEE  0120              MOVS    R0, #1
  08035BF0  0090              STR     R0, [SP,#0x84+var_84]
  08035BF2  1423              MOVS    R3, #0x14
  08035BF4  1B22              MOVS    R2, #0x1B
  08035BF6  4D21              MOVS    R1, #0x4D ; 'M'
  08035BF8  A820              MOVS    R0, #0xA8
  08035BFA  F9F7F5FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08035BFE  1823              MOVS    R3, #0x18
  08035C00  1F22              MOVS    R2, #0x1F
  08035C02  4B21              MOVS    R1, #0x4B ; 'K'
  08035C04  0CE0              B       loc_8035C20  ; XREF OUT: 0x08035C20:loc_8035C20
loc_8035C06:
  ; XREF IN: 0x08035BE8(Code_Near_Jump)
  08035C06  0B28              CMP     R0, #0xB
  08035C08  0DD1              BNE     loc_8035C26  ; XREF OUT: 0x08035C26:loc_8035C26
  08035C0A  0120              MOVS    R0, #1
  08035C0C  0090              STR     R0, [SP,#0x84+var_84]
  08035C0E  1423              MOVS    R3, #0x14
  08035C10  1B22              MOVS    R2, #0x1B
  08035C12  6721              MOVS    R1, #0x67 ; 'g'
  08035C14  A820              MOVS    R0, #0xA8
  08035C16  F9F7E7FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08035C1A  1823              MOVS    R3, #0x18
  08035C1C  1F22              MOVS    R2, #0x1F
  08035C1E  6521              MOVS    R1, #0x65 ; 'e'
loc_8035C20:
  ; XREF IN: 0x08035C04(Code_Near_Jump)
  08035C20  A620              MOVS    R0, #0xA6
loc_8035C22:
  ; XREF IN: 0x08035B4E(Code_Near_Jump), 0x08035B6C(Code_Near_Jump), 0x08035B8A(Code_Near_Jump), 0x08035BA8(Code_Near_Jump), 0x08035BC6(Code_Near_Jump), 0x08035BE4(Code_Near_Jump)
  08035C22  F9F7EEF9          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_8035C26:
  ; XREF IN: 0x08035BEC(Code_Near_Jump), 0x08035C08(Code_Near_Jump)
  08035C26  09B0              ADD     SP, SP, #0x24 ; '$'
  08035C28  F0BD              POP     {R4-R7,PC}
off_8035C2C:
  ; XREF IN: 0x08034F06(Data_Read)
  08035C2C  5CB70508          DCD unk_805B75C  ; XREF OUT: 0x0805B75C:unk_805B75C
loc_8035C30:
  ; XREF IN: 0x08035AAE(Data_Offset)
  08035C30  5345              CMP     R3, R10
  08035C32  5400              LSLS    R4, R2, #1
off_8035C34:
  ; XREF IN: 0x080350A4(Data_Read), 0x0803522E(Data_Read), 0x0803538A(Data_Read), 0x080356FA(Data_Read)
  08035C34  A4590508          DCD unk_80559A4  ; XREF OUT: 0x080559A4:unk_80559A4
loc_8035C70:
  ; XREF IN: 0x08035A28(Data_Offset)
  08035C70  2853              STRH    R0, [R5,R4]
  08035C72  756E              LDR     R5, [R6,#0x64]
  08035C74  2900              MOVS    R1, R5
  08035C76  0000              MOVS    R0, R0
loc_8035C78:
  ; XREF IN: 0x08035A34(Data_Offset)
  08035C78  284D              LDR     R5, =unk_2000210E  ; XREF OUT: 0x08035D1C:off_8035D1C, 0x2000210E:unk_2000210E
  08035C7A  6F6E              LDR     R7, [R5,#(dword_20002172 - 0x2000210E)]  ; XREF OUT: 0x20002172:dword_20002172
  08035C7C  2900              MOVS    R1, R5
  08035C7E  0000              MOVS    R0, R0
loc_8035C80:
  ; XREF IN: 0x08035A40(Data_Offset)
  08035C80  2854              STRB    R0, [R5,R0]
  08035C82  7565              STR     R5, [R6,#0x54]
  08035C84  2900              MOVS    R1, R5
  08035C86  0000              MOVS    R0, R0
loc_8035C88:
  ; XREF IN: 0x08035A4C(Data_Offset)
  08035C88  2857              LDRSB   R0, [R5,R4]
  08035C8A  6564              STR     R5, [R4,#0x44]
  08035C8C  2900              MOVS    R1, R5
  08035C8E  0000              MOVS    R0, R0
loc_8035C90:
  ; XREF IN: 0x08035A58(Data_Offset)
  08035C90  2854              STRB    R0, [R5,R0]
  08035C92  6875              STRB    R0, [R5,#(byte_20002123 - 0x2000210E)]  ; XREF OUT: 0x20002123:byte_20002123
  08035C94  2900              MOVS    R1, R5
  08035C96  0000              MOVS    R0, R0
loc_8035C98:
  ; XREF IN: 0x08035A64(Data_Offset)
  08035C98  2846              MOV     R0, R5
  08035C9A  7269              LDR     R2, [R6,#0x14]
  08035C9C  2900              MOVS    R1, R5
  08035C9E  0000              MOVS    R0, R0
loc_8035CA0:
  ; XREF IN: 0x08035A70(Data_Offset)
  08035CA0  2853              STRH    R0, [R5,R4]
  08035CA2  6174              STRB    R1, [R4,#0x11]
  08035CA4  2900              MOVS    R1, R5
  08035CA6  0000              MOVS    R0, R0
loc_8035CA8:
  ; XREF IN: 0x0804078C(Data_Offset)
  08035CA8  F0B5              PUSH    {R4-R7,LR}
  08035CAA  89B0              SUB     SP, SP, #0x24 ; '$'
  08035CAC  0DF10D02          ADD.W   R2, SP, #0x98+var_8B
  08035CB0  0021              MOVS    R1, #0
  08035CB2  03A8              ADD     R0, SP, #0x98+var_8C
  08035CB4  0AF0F7FB          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08035CB8  B54C              LDR     R4, =unk_20001044  ; XREF OUT: 0x08035F90:off_8035F90, 0x20001044:unk_20001044
  08035CBA  04F22705          ADDW    R5, R4, #0x27 ; '''
  08035CBE  6978              LDRB    R1, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08035CC0  94F82720          LDRB.W  R2, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  08035CC4  9DF80D00          LDRB.W  R0, [SP,#0x98+var_8B]
  08035CC8  B24E              LDR     R6, =unk_80559A4  ; XREF OUT: 0x08035F94:off_8035F94, 0x080559A4:unk_80559A4
  08035CCA  02EB0123          ADD.W   R3, R2, R1,LSL#8
  08035CCE  4FF48277          MOV.W   R7, #0x104
  08035CD2  9BB2              UXTH    R3, R3
  08035CD4  BB42              CMP     R3, R7
  08035CD6  0FD3              BCC     loc_8035CF8  ; XREF OUT: 0x08035CF8:loc_8035CF8
  08035CD8  42F26601          MOVW    R1, #(byte_8057A0A - 0x80559A4)  ; XREF OUT: 0x08057A0A:byte_8057A0A
  08035CDC  895D              LDRB    R1, [R1,R6]; byte_8057A0A  ; XREF OUT: 0x08057A0A:byte_8057A0A
  08035CDE  0191              STR     R1, [SP,#0x98+var_94]
  08035CE0  0021              MOVS    R1, #0
  08035CE2  0091              STR     R1, [SP,#0x98+var_98]
  08035CE4  0023              MOVS    R3, #0
  08035CE6  0A46              MOV     R2, R1
  08035CE8  9DF80C10          LDRB.W  R1, [SP,#0x98+var_8C]
  08035CEC  42F26C07          MOVW    R7, #0x206C
  08035CF0  06EBC000          ADD.W   R0, R6, R0,LSL#3
  08035CF4  3858              LDR     R0, [R7,R0]
  08035CF6  0EE0              B       loc_8035D16  ; XREF OUT: 0x08035D16:loc_8035D16
loc_8035CF8:
  ; XREF IN: 0x08035CD6(Code_Near_Jump)
  08035CF8  02EB0121          ADD.W   R1, R2, R1,LSL#8
  08035CFC  06EB4116          ADD.W   R6, R6, R1,LSL#5
  08035D00  B179              LDRB    R1, [R6,#6]
  08035D02  0191              STR     R1, [SP,#0x98+var_94]
  08035D04  0021              MOVS    R1, #0
  08035D06  0091              STR     R1, [SP,#0x98+var_98]
  08035D08  0023              MOVS    R3, #0
  08035D0A  0A46              MOV     R2, R1
  08035D0C  9DF80C10          LDRB.W  R1, [SP,#0x98+var_8C]
  08035D10  06EBC000          ADD.W   R0, R6, R0,LSL#3
  08035D14  C068              LDR     R0, [R0,#0xC]
loc_8035D16:
  ; XREF IN: 0x08035CF6(Code_Near_Jump)
  08035D16  0AF051FA          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  08035D1A  7222              MOVS    R2, #0x72 ; 'r'
off_8035D1C:
  ; XREF IN: 0x08035C78(Data_Read)
  08035D1C  0E210020          DCD unk_2000210E  ; XREF OUT: 0x2000210E:unk_2000210E
loc_8035DF2:
  ; XREF IN: 0x08035356(Code_Near_Jump)
  08035DF2  0228              CMP     R0, #2
  08035DF4  0CD1              BNE     loc_8035E10  ; XREF OUT: 0x08035E10:loc_8035E10
  08035DF6  0120              MOVS    R0, #1
  08035DF8  0090              STR     R0, [SP,#0x38+var_38]
  08035DFA  1423              MOVS    R3, #0x14
  08035DFC  2222              MOVS    R2, #0x22 ; '"'
  08035DFE  3321              MOVS    R1, #0x33 ; '3'
  08035E00  0520              MOVS    R0, #5
  08035E02  F9F7F1FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08035E06  1823              MOVS    R3, #0x18
  08035E08  2622              MOVS    R2, #0x26 ; '&'
  08035E0A  3121              MOVS    R1, #0x31 ; '1'
  08035E0C  0320              MOVS    R0, #3
  08035E0E  1BE0              B       loc_8035E48  ; XREF OUT: 0x08035E48:loc_8035E48
loc_8035E10:
  ; XREF IN: 0x08035DF4(Code_Near_Jump)
  08035E10  0128              CMP     R0, #1
  08035E12  0BD1              BNE     loc_8035E2C  ; XREF OUT: 0x08035E2C:loc_8035E2C
  08035E14  0090              STR     R0, [SP,#0x38+var_38]
  08035E16  1423              MOVS    R3, #0x14
  08035E18  2222              MOVS    R2, #0x22 ; '"'
  08035E1A  3321              MOVS    R1, #0x33 ; '3'
  08035E1C  A120              MOVS    R0, #0xA1
  08035E1E  F9F7E3FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08035E22  1823              MOVS    R3, #0x18
  08035E24  2622              MOVS    R2, #0x26 ; '&'
  08035E26  3121              MOVS    R1, #0x31 ; '1'
  08035E28  9F20              MOVS    R0, #0x9F
  08035E2A  0DE0              B       loc_8035E48  ; XREF OUT: 0x08035E48:loc_8035E48
loc_8035E2C:
  ; XREF IN: 0x08035E12(Code_Near_Jump)
  08035E2C  0428              CMP     R0, #4
  08035E2E  0DD1              BNE     loc_8035E4C  ; XREF OUT: 0x08035E4C:loc_8035E4C
  08035E30  0120              MOVS    R0, #1
  08035E32  0090              STR     R0, [SP,#0x38+var_38]
  08035E34  1423              MOVS    R3, #0x14
  08035E36  1B22              MOVS    R2, #0x1B
  08035E38  6721              MOVS    R1, #0x67 ; 'g'
  08035E3A  A820              MOVS    R0, #0xA8
  08035E3C  F9F7D4FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08035E40  1823              MOVS    R3, #0x18
  08035E42  1F22              MOVS    R2, #0x1F
  08035E44  6521              MOVS    R1, #0x65 ; 'e'
  08035E46  A620              MOVS    R0, #0xA6
loc_8035E48:
  ; XREF IN: 0x08035E0E(Code_Near_Jump), 0x08035E2A(Code_Near_Jump)
  08035E48  F9F7DBF8          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_8035E4C:
  ; XREF IN: 0x08035E2E(Code_Near_Jump)
  08035E4C  09B0              ADD     SP, SP, #0x24 ; '$'
  08035E4E  F0BD              POP     {R4-R7,PC}
