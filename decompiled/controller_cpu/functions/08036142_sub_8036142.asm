; ============================================================================
; Function: sub_8036142
; Address:  0x08036142 - 0x08039CB4 (size=15218 bytes, chunks=1)
; Callers (2):
;   <- 0x08031C48 (sub_8031BA6) [Code_Near_Call]
;   <- 0x08031C4C (sub_8031BA6) [Code_Near_Call]
; Callees (41):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x080401BC (sub_80401BC) [Code_Near_Call]
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x08040120 (sub_8040120) [Code_Near_Call]
;   -> 0x0803C0DE (sub_803C0DE) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x0803BD58 (sub_803BD58) [Code_Near_Call]
;   -> 0x08040234 (sub_8040234) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F002 (sub_802F002) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0802FBA8 (sub_802FBA8) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0802F47E (sub_802F47E) [Code_Near_Call]
;   -> 0x0803AA9A (sub_803AA9A) [Code_Near_Call]
;   -> 0x08004F70 (sub_8004F70) [Code_Near_Call]
;   -> 0x0803060C (sub_803060C) [Code_Near_Call]
;   -> 0x08004BA0 (sub_8004BA0) [Code_Near_Call]
;   -> 0x08030650 (sub_8030650) [Code_Near_Call]
;   -> 0x0803A2E0 (sub_803A2E0) [Code_Near_Call]
;   -> 0x08040ECC (sub_8040ECC) [Code_Near_Call]
;   -> 0x08040EF8 (sub_8040EF8) [Code_Near_Call]
;   -> 0x08040F64 (sub_8040F64) [Code_Near_Call]
;   -> 0x0803C078 (sub_803C078) [Code_Near_Call]
;   -> 0x080310E4 (sub_80310E4) [Code_Near_Call]
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
;   -> 0x0803B280 (sub_803B280) [Code_Near_Call]
;   -> 0x0803F40C (sub_803F40C) [Code_Near_Call]
;   -> 0x08030648 (sub_8030648) [Code_Near_Call]
;   -> 0x080306A8 (sub_8030688) [Code_Near_Call]
;   -> 0x080306FE (sub_80306FE) [Code_Near_Call]
;   -> 0x0802E7BC (sub_802E7BC) [Code_Near_Call]
;   -> 0x080400F0 (sub_80400F0) [Code_Near_Call]
;   -> 0x0803E570 (sub_803E570) [Code_Near_Call]
;   -> 0x0803A6F0 (sub_803A6F0) [Code_Near_Call]
; Strings referenced (6):
;   0x080670F4: '123A456B789C*'
;   0x08037794: 'AB12'
;   0x0803779C: 'ab12'
;   0x08038014: 'Push'
;   0x080387FC: 'DST:'
;   0x080397E4: 'GAIN'
; ============================================================================

sub_8036142:
  ; XREF IN: 0x08040794(Data_Offset)
  08036142  2DE9F04F          PUSH.W  {R4-R11,LR}
  08036146  91B0              SUB     SP, SP, #0x44
  08036148  08A8              ADD     R0, SP, #0x68+var_48
  0803614A  0FF24421          ADR.W   R1, loc_8036390  ; XREF OUT: 0x08036390:loc_8036390
  0803614E  B1E8FC50          LDM.W   R1!, {R2-R7,R12,LR}  ; XREF OUT: 0x08036390:loc_8036390
  08036152  A0E8FC50          STM.W   R0!, {R2-R7,R12,LR}
  08036156  0DF11102          ADD.W   R2, SP, #0x68+var_57
  0803615A  0021              MOVS    R1, #0
  0803615C  04A8              ADD     R0, SP, #0x68+var_58
  0803615E  0AF0A2F9          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08036162  DFF85C08          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x080369C0:off_80369C0, 0x20001044:unk_20001044
  08036166  00F22704          ADDW    R4, R0, #0x27 ; '''
  0803616A  6178              LDRB    R1, [R4,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  0803616C  90F82720          LDRB.W  R2, [R0,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  08036170  9DF81100          LDRB.W  R0, [SP,#0x68+var_57]
  08036174  DFF84458          LDR.W   R5, =unk_80559A4  ; XREF OUT: 0x080369BC:off_80369BC, 0x080559A4:unk_80559A4
  08036178  02EB0123          ADD.W   R3, R2, R1,LSL#8
  0803617C  4FF48276          MOV.W   R6, #0x104
  08036180  9BB2              UXTH    R3, R3
  08036182  B342              CMP     R3, R6
  08036184  0FD3              BCC     loc_80361A6  ; XREF OUT: 0x080361A6:loc_80361A6
  08036186  42F26601          MOVW    R1, #(byte_8057A0A - 0x80559A4)  ; XREF OUT: 0x08057A0A:byte_8057A0A
  0803618A  495D              LDRB    R1, [R1,R5]; byte_8057A0A  ; XREF OUT: 0x08057A0A:byte_8057A0A
  0803618C  0191              STR     R1, [SP,#0x68+var_64]
  0803618E  0021              MOVS    R1, #0
  08036190  0091              STR     R1, [SP,#0x68+var_68]
  08036192  0023              MOVS    R3, #0
  08036194  0A46              MOV     R2, R1
  08036196  9DF81010          LDRB.W  R1, [SP,#0x68+var_58]
  0803619A  42F26C06          MOVW    R6, #0x206C
  0803619E  05EBC000          ADD.W   R0, R5, R0,LSL#3
  080361A2  3058              LDR     R0, [R6,R0]
  080361A4  0EE0              B       loc_80361C4  ; XREF OUT: 0x080361C4:loc_80361C4
loc_80361A6:
  ; XREF IN: 0x08036184(Code_Near_Jump)
  080361A6  02EB0121          ADD.W   R1, R2, R1,LSL#8
  080361AA  05EB4115          ADD.W   R5, R5, R1,LSL#5
  080361AE  A979              LDRB    R1, [R5,#6]
  080361B0  0191              STR     R1, [SP,#0x68+var_64]
  080361B2  0021              MOVS    R1, #0
  080361B4  0091              STR     R1, [SP,#0x68+var_68]
  080361B6  0023              MOVS    R3, #0
  080361B8  0A46              MOV     R2, R1
  080361BA  9DF81010          LDRB.W  R1, [SP,#0x68+var_58]
  080361BE  05EBC000          ADD.W   R0, R5, R0,LSL#3
  080361C2  C068              LDR     R0, [R0,#0xC]
loc_80361C4:
  ; XREF IN: 0x080361A4(Code_Near_Jump)
  080361C4  09F0FAFF          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  080361C8  7122              MOVS    R2, #0x71 ; 'q'
  080361CA  0F21              MOVS    R1, #0xF
  080361CC  0020              MOVS    R0, #0
  080361CE  F8F794FF          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  080361D2  7122              MOVS    R2, #0x71 ; 'q'
  080361D4  0F21              MOVS    R1, #0xF
  080361D6  5420              MOVS    R0, #0x54 ; 'T'
  080361D8  F8F78FFF          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  080361DC  7122              MOVS    R2, #0x71 ; 'q'
  080361DE  0F21              MOVS    R1, #0xF
  080361E0  A820              MOVS    R0, #0xA8
  080361E2  F8F78AFF          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  080361E6  A922              MOVS    R2, #0xA9
  080361E8  0F21              MOVS    R1, #0xF
  080361EA  0020              MOVS    R0, #0
  080361EC  F8F75EFE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  080361F0  A922              MOVS    R2, #0xA9
  080361F2  2B21              MOVS    R1, #0x2B ; '+'
  080361F4  0020              MOVS    R0, #0
  080361F6  F8F759FE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  080361FA  A922              MOVS    R2, #0xA9
  080361FC  4721              MOVS    R1, #0x47 ; 'G'
  080361FE  0020              MOVS    R0, #0
  08036200  F8F754FE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08036204  A922              MOVS    R2, #0xA9
  08036206  6321              MOVS    R1, #0x63 ; 'c'
  08036208  0020              MOVS    R0, #0
  0803620A  F8F74FFE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803620E  A922              MOVS    R2, #0xA9
  08036210  7F21              MOVS    R1, #0x7F
  08036212  0020              MOVS    R0, #0
  08036214  F8F74AFE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08036218  08AD              ADD     R5, SP, #0x68+var_48
  0803621A  1826              MOVS    R6, #0x18
  0803621C  0427              MOVS    R7, #4
loc_803621E:
  ; XREF IN: 0x08036294(Code_Near_Jump)
  0803621E  A846              MOV     R8, R5
  08036220  4FF01C09          MOV.W   R9, #0x1C
  08036224  4FF0020A          MOV.W   R10, #2
loc_8036228:
  ; XREF IN: 0x0803628C(Code_Near_Jump)
  08036228  D8F800B0          LDR.W   R11, [R8]
  0803622C  BBF1000F          CMP.W   R11, #0
  08036230  26D0              BEQ     loc_8036280  ; XREF OUT: 0x08036280:loc_8036280
  08036232  8DF80C90          STRB.W  R9, [SP,#0x68+var_5C]
  08036236  8DF80D60          STRB.W  R6, [SP,#0x68+var_5B]
  0803623A  0C20              MOVS    R0, #0xC
  0803623C  8DF80F00          STRB.W  R0, [SP,#0x68+var_59]
  08036240  0320              MOVS    R0, #3
  08036242  8DF81400          STRB.W  R0, [SP,#0x68+var_54]
  08036246  0020              MOVS    R0, #0
  08036248  8DF81D00          STRB.W  R0, [SP,#0x68+var_4B]
  0803624C  8DF81E00          STRB.W  R0, [SP,#0x68+var_4A]
  08036250  5846              MOV     R0, R11
  08036252  FAF763FA          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08036256  8DF81C00          STRB.W  R0, [SP,#0x68+var_4C]
  0803625A  CDF818B0          STR.W   R11, [SP,#0x68+var_50]
  0803625E  0020              MOVS    R0, #0
  08036260  0090              STR     R0, [SP,#0x68+var_68]
  08036262  0023              MOVS    R3, #0
  08036264  9DF81C20          LDRB.W  R2, [SP,#0x68+var_4C]
  08036268  5946              MOV     R1, R11
  0803626A  9DF81400          LDRB.W  R0, [SP,#0x68+var_54]
  0803626E  F9F78BFD          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08036272  8DF80E00          STRB.W  R0, [SP,#0x68+var_5A]
  08036276  0022              MOVS    R2, #0
  08036278  05A9              ADD     R1, SP, #0x68+var_54
  0803627A  03A8              ADD     R0, SP, #0x68+var_5C
  0803627C  04F0AAF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_8036280:
  ; XREF IN: 0x08036230(Code_Near_Jump)
  08036280  09F15409          ADD.W   R9, R9, #0x54 ; 'T'
  08036284  08F10408          ADD.W   R8, R8, #4
  08036288  BAF1010A          SUBS.W  R10, R10, #1
  0803628C  CCD1              BNE     loc_8036228  ; XREF OUT: 0x08036228:loc_8036228
  0803628E  1C36              ADDS    R6, #0x1C
  08036290  0835              ADDS    R5, #8
  08036292  7F1E              SUBS    R7, R7, #1
  08036294  C3D1              BNE     loc_803621E  ; XREF OUT: 0x0803621E:loc_803621E
  08036296  0520              MOVS    R0, #5
  08036298  8DF80C00          STRB.W  R0, [SP,#0x68+var_5C]
  0803629C  1420              MOVS    R0, #0x14
  0803629E  8DF80D00          STRB.W  R0, [SP,#0x68+var_5B]
  080362A2  1320              MOVS    R0, #0x13
  080362A4  8DF80E00          STRB.W  R0, [SP,#0x68+var_5A]
  080362A8  8DF80F00          STRB.W  R0, [SP,#0x68+var_59]
  080362AC  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  080362AE  0128              CMP     R0, #1
  080362B0  0CBF              ITE EQ
  080362B2  0122              MOVEQ   R2, #1
  080362B4  0022              MOVNE   R2, #0
  080362B6  A078              LDRB    R0, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  080362B8  C109              LSRS    R1, R0, #7
  080362BA  03A8              ADD     R0, SP, #0x68+var_5C
  080362BC  09F030FF          BL      sub_8040120  ; XREF OUT: 0x08040120:sub_8040120
  080362C0  5920              MOVS    R0, #0x59 ; 'Y'
  080362C2  8DF80C00          STRB.W  R0, [SP,#0x68+var_5C]
  080362C6  1420              MOVS    R0, #0x14
  080362C8  8DF80D00          STRB.W  R0, [SP,#0x68+var_5B]
  080362CC  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  080362CE  0528              CMP     R0, #5
  080362D0  0CBF              ITE EQ
  080362D2  0122              MOVEQ   R2, #1
  080362D4  0022              MOVNE   R2, #0
  080362D6  A078              LDRB    R0, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  080362D8  C0F3C001          UBFX.W  R1, R0, #3, #1
  080362DC  03A8              ADD     R0, SP, #0x68+var_5C
  080362DE  09F01FFF          BL      sub_8040120  ; XREF OUT: 0x08040120:sub_8040120
  080362E2  0520              MOVS    R0, #5
  080362E4  8DF80C00          STRB.W  R0, [SP,#0x68+var_5C]
  080362E8  3020              MOVS    R0, #0x30 ; '0'
  080362EA  8DF80D00          STRB.W  R0, [SP,#0x68+var_5B]
  080362EE  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  080362F0  0228              CMP     R0, #2
  080362F2  0CBF              ITE EQ
  080362F4  0122              MOVEQ   R2, #1
  080362F6  0022              MOVNE   R2, #0
  080362F8  A078              LDRB    R0, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  080362FA  C0F38011          UBFX.W  R1, R0, #6, #1
  080362FE  03A8              ADD     R0, SP, #0x68+var_5C
  08036300  09F00EFF          BL      sub_8040120  ; XREF OUT: 0x08040120:sub_8040120
  08036304  5920              MOVS    R0, #0x59 ; 'Y'
  08036306  8DF80C00          STRB.W  R0, [SP,#0x68+var_5C]
  0803630A  3020              MOVS    R0, #0x30 ; '0'
  0803630C  8DF80D00          STRB.W  R0, [SP,#0x68+var_5B]
  08036310  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08036312  0628              CMP     R0, #6
  08036314  0CBF              ITE EQ
  08036316  0122              MOVEQ   R2, #1
  08036318  0022              MOVNE   R2, #0
  0803631A  A078              LDRB    R0, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  0803631C  C0F38001          UBFX.W  R1, R0, #2, #1
  08036320  03A8              ADD     R0, SP, #0x68+var_5C
  08036322  09F0FDFE          BL      sub_8040120  ; XREF OUT: 0x08040120:sub_8040120
  08036326  0520              MOVS    R0, #5
  08036328  8DF80C00          STRB.W  R0, [SP,#0x68+var_5C]
  0803632C  4C20              MOVS    R0, #0x4C ; 'L'
  0803632E  8DF80D00          STRB.W  R0, [SP,#0x68+var_5B]
  08036332  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08036334  0328              CMP     R0, #3
  08036336  0CBF              ITE EQ
  08036338  0122              MOVEQ   R2, #1
  0803633A  0022              MOVNE   R2, #0
  0803633C  A078              LDRB    R0, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  0803633E  C0F34011          UBFX.W  R1, R0, #5, #1
  08036342  03A8              ADD     R0, SP, #0x68+var_5C
  08036344  09F0ECFE          BL      sub_8040120  ; XREF OUT: 0x08040120:sub_8040120
  08036348  0520              MOVS    R0, #5
  0803634A  8DF80C00          STRB.W  R0, [SP,#0x68+var_5C]
  0803634E  6820              MOVS    R0, #0x68 ; 'h'
  08036350  8DF80D00          STRB.W  R0, [SP,#0x68+var_5B]
  08036354  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08036356  0428              CMP     R0, #4
  08036358  0CBF              ITE EQ
  0803635A  0122              MOVEQ   R2, #1
  0803635C  0022              MOVNE   R2, #0
  0803635E  A078              LDRB    R0, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08036360  C0F30011          UBFX.W  R1, R0, #4, #1
  08036364  03A8              ADD     R0, SP, #0x68+var_5C
  08036366  09F0DBFE          BL      sub_8040120  ; XREF OUT: 0x08040120:sub_8040120
  0803636A  0420              MOVS    R0, #4
  0803636C  0290              STR     R0, [SP,#0x68+var_60]
  0803636E  0520              MOVS    R0, #5
  08036370  0190              STR     R0, [SP,#0x68+var_64]
  08036372  DFF85006          LDR.W   R0, =unk_804BDCC  ; XREF OUT: 0x080369C4:off_80369C4, 0x0804BDCC:unk_804BDCC
  08036376  0090              STR     R0, [SP,#0x68+var_68]
  08036378  1723              MOVS    R3, #0x17
  0803637A  1D22              MOVS    R2, #0x1D
  0803637C  6921              MOVS    R1, #0x69 ; 'i'
  0803637E  AB20              MOVS    R0, #0xAB
  08036380  05F0ADFE          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  08036384  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08036386  0728              CMP     R0, #7
  08036388  03F082BC          B.W     loc_8039C90  ; XREF OUT: 0x08039C90:loc_8039C90
off_803638C:
  ; XREF IN: 0x080355CA(Data_Read), 0x08035ACC(Data_Read)
  0803638C  CCBD0408          DCD unk_804BDCC  ; XREF OUT: 0x0804BDCC:unk_804BDCC
loc_8036390:
  ; XREF IN: 0x0803614A(Data_Offset), 0x0803614E(Data_Offset)
  08036390  DC70              STRB    R4, [R3,#3]
  08036392  0608              LSRS    R6, R0, #0x20 ; ' '
  08036394  E070              STRB    R0, [R4,#3]
  08036396  0608              LSRS    R6, R0, #0x20 ; ' '
  08036398  E470              STRB    R4, [R4,#3]
  0803639A  0608              LSRS    R6, R0, #0x20 ; ' '
  0803639C  E870              STRB    R0, [R5,#3]
  0803639E  0608              LSRS    R6, R0, #0x20 ; ' '
  080363A0  EC70              STRB    R4, [R5,#3]
  080363A2  0608              LSRS    R6, R0, #0x20 ; ' '
  080363A4  0000              MOVS    R0, R0
  080363A6  0000              MOVS    R0, R0
  080363A8  F070              STRB    R0, [R6,#3]
  080363AA  0608              LSRS    R6, R0, #0x20 ; ' '
  080363AC  0000              MOVS    R0, R0
  080363AE  0000              MOVS    R0, R0
loc_80363B0:
  ; XREF IN: 0x0804079C(Data_Offset)
  080363B0  F0B5              PUSH    {R4-R7,LR}
  080363B2  89B0              SUB     SP, SP, #0x24 ; '$'
  080363B4  02AA              ADD     R2, SP, #0xA0+var_98
  080363B6  0021              MOVS    R1, #0
  080363B8  0DF10900          ADD.W   R0, SP, #0xA0+var_97
  080363BC  0AF073F8          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  080363C0  DFF8FC05          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x080369C0:off_80369C0, 0x20001044:unk_20001044
  080363C4  00F22704          ADDW    R4, R0, #0x27 ; '''
  080363C8  6179              LDRB    R1, [R4,#(byte_20001070 - 0x2000106B)]  ; XREF OUT: 0x20001070:byte_20001070
  080363CA  2279              LDRB    R2, [R4,#(byte_2000106F - 0x2000106B)]  ; XREF OUT: 0x2000106F:byte_2000106F
  080363CC  02EB0123          ADD.W   R3, R2, R1,LSL#8
  080363D0  E178              LDRB    R1, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  080363D2  A278              LDRB    R2, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  080363D4  02EB0121          ADD.W   R1, R2, R1,LSL#8
  080363D8  6278              LDRB    R2, [R4,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  080363DA  90F82760          LDRB.W  R6, [R0,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  080363DE  9DF80800          LDRB.W  R0, [SP,#0xA0+var_98]
  080363E2  DFF8D855          LDR.W   R5, =unk_80559A4  ; XREF OUT: 0x080369BC:off_80369BC, 0x080559A4:unk_80559A4
  080363E6  06EB0227          ADD.W   R7, R6, R2,LSL#8
  080363EA  4FF4827C          MOV.W   R12, #0x104
  080363EE  BFB2              UXTH    R7, R7
  080363F0  6745              CMP     R7, R12
  080363F2  0FD3              BCC     loc_8036414  ; XREF OUT: 0x08036414:loc_8036414
  080363F4  42F26602          MOVW    R2, #(byte_8057A0A - 0x80559A4)  ; XREF OUT: 0x08057A0A:byte_8057A0A
  080363F8  525D              LDRB    R2, [R2,R5]; byte_8057A0A  ; XREF OUT: 0x08057A0A:byte_8057A0A
  080363FA  0192              STR     R2, [SP,#0xA0+var_9C]
  080363FC  89B2              UXTH    R1, R1
  080363FE  0091              STR     R1, [SP,#0xA0+var_A0]
  08036400  9BB2              UXTH    R3, R3
  08036402  0122              MOVS    R2, #1
  08036404  9DF80910          LDRB.W  R1, [SP,#0xA0+var_97]
  08036408  42F26C06          MOVW    R6, #0x206C
  0803640C  05EBC000          ADD.W   R0, R5, R0,LSL#3
  08036410  3058              LDR     R0, [R6,R0]
  08036412  0EE0              B       loc_8036432  ; XREF OUT: 0x08036432:loc_8036432
loc_8036414:
  ; XREF IN: 0x080363F2(Code_Near_Jump)
  08036414  06EB0222          ADD.W   R2, R6, R2,LSL#8
  08036418  05EB4215          ADD.W   R5, R5, R2,LSL#5
  0803641C  AA79              LDRB    R2, [R5,#6]
  0803641E  0192              STR     R2, [SP,#0xA0+var_9C]
  08036420  89B2              UXTH    R1, R1
  08036422  0091              STR     R1, [SP,#0xA0+var_A0]
  08036424  9BB2              UXTH    R3, R3
  08036426  0122              MOVS    R2, #1
  08036428  9DF80910          LDRB.W  R1, [SP,#0xA0+var_97]
  0803642C  05EBC000          ADD.W   R0, R5, R0,LSL#3
  08036430  C068              LDR     R0, [R0,#0xC]
loc_8036432:
  ; XREF IN: 0x08036412(Code_Near_Jump)
  08036432  09F0C3FE          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  08036436  1022              MOVS    R2, #0x10
  08036438  2146              MOV     R1, R4
  0803643A  04A8              ADD     R0, SP, #0xA0+var_90
  0803643C  FAF724F9          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08036440  0020              MOVS    R0, #0
  08036442  8DF80C00          STRB.W  R0, [SP,#0xA0+var_94]
  08036446  0F20              MOVS    R0, #0xF
  08036448  8DF80D00          STRB.W  R0, [SP,#0xA0+var_93]
  0803644C  A520              MOVS    R0, #0xA5
  0803644E  8DF80E00          STRB.W  R0, [SP,#0xA0+var_92]
  08036452  7120              MOVS    R0, #0x71 ; 'q'
  08036454  8DF80F00          STRB.W  R0, [SP,#0xA0+var_91]
  08036458  04AB              ADD     R3, SP, #0xA0+var_90
  0803645A  9DF80820          LDRB.W  R2, [SP,#0xA0+var_98]
  0803645E  0721              MOVS    R1, #7
  08036460  03A8              ADD     R0, SP, #0xA0+var_94
  08036462  05F079FC          BL      sub_803BD58  ; XREF OUT: 0x0803BD58:sub_803BD58
  08036466  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08036468  A178              LDRB    R1, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  0803646A  01EB0021          ADD.W   R1, R1, R0,LSL#8
  0803646E  89B2              UXTH    R1, R1
  08036470  6079              LDRB    R0, [R4,#(byte_20001070 - 0x2000106B)]  ; XREF OUT: 0x20001070:byte_20001070
  08036472  2279              LDRB    R2, [R4,#(byte_2000106F - 0x2000106B)]  ; XREF OUT: 0x2000106F:byte_2000106F
  08036474  02EB0020          ADD.W   R0, R2, R0,LSL#8
  08036478  80B2              UXTH    R0, R0
  0803647A  09F0DBFE          BL      sub_8040234  ; XREF OUT: 0x08040234:sub_8040234
  0803647E  E07B              LDRB    R0, [R4,#(byte_2000107A - 0x2000106B)]  ; XREF OUT: 0x2000107A:byte_2000107A
  08036480  0128              CMP     R0, #1
  08036482  1CBF              ITT NE
  08036484  A07B              LDRBNE  R0, [R4,#(byte_20001079 - 0x2000106B)]  ; XREF OUT: 0x20001079:byte_20001079
  08036486  0128              CMPNE   R0, #1
  08036488  07D1              BNE     loc_803649A  ; XREF OUT: 0x0803649A:loc_803649A
  0803648A  0120              MOVS    R0, #1
  0803648C  0090              STR     R0, [SP,#0xA0+var_A0]
  0803648E  1B23              MOVS    R3, #0x1B
  08036490  9E22              MOVS    R2, #0x9E
  08036492  1021              MOVS    R1, #0x10
  08036494  0620              MOVS    R0, #6
  08036496  F9F7A7FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_803649A:
  ; XREF IN: 0x08036488(Code_Near_Jump)
  0803649A  E07B              LDRB    R0, [R4,#(byte_2000107A - 0x2000106B)]  ; XREF OUT: 0x2000107A:byte_2000107A
  0803649C  0228              CMP     R0, #2
  0803649E  1CBF              ITT NE
  080364A0  A07B              LDRBNE  R0, [R4,#(byte_20001079 - 0x2000106B)]  ; XREF OUT: 0x20001079:byte_20001079
  080364A2  0228              CMPNE   R0, #2
  080364A4  07D1              BNE     loc_80364B6  ; XREF OUT: 0x080364B6:loc_80364B6
  080364A6  0120              MOVS    R0, #1
  080364A8  0090              STR     R0, [SP,#0xA0+var_A0]
  080364AA  1B23              MOVS    R3, #0x1B
  080364AC  9E22              MOVS    R2, #0x9E
  080364AE  2C21              MOVS    R1, #0x2C ; ','
  080364B0  0620              MOVS    R0, #6
  080364B2  F9F799FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_80364B6:
  ; XREF IN: 0x080364A4(Code_Near_Jump)
  080364B6  E07B              LDRB    R0, [R4,#(byte_2000107A - 0x2000106B)]  ; XREF OUT: 0x2000107A:byte_2000107A
  080364B8  0328              CMP     R0, #3
  080364BA  1CBF              ITT NE
  080364BC  A07B              LDRBNE  R0, [R4,#(byte_20001079 - 0x2000106B)]  ; XREF OUT: 0x20001079:byte_20001079
  080364BE  0328              CMPNE   R0, #3
  080364C0  07D1              BNE     loc_80364D2  ; XREF OUT: 0x080364D2:loc_80364D2
  080364C2  0120              MOVS    R0, #1
  080364C4  0090              STR     R0, [SP,#0xA0+var_A0]
  080364C6  1B23              MOVS    R3, #0x1B
  080364C8  9E22              MOVS    R2, #0x9E
  080364CA  4821              MOVS    R1, #0x48 ; 'H'
  080364CC  0620              MOVS    R0, #6
  080364CE  F9F78BFB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_80364D2:
  ; XREF IN: 0x080364C0(Code_Near_Jump)
  080364D2  E07B              LDRB    R0, [R4,#(byte_2000107A - 0x2000106B)]  ; XREF OUT: 0x2000107A:byte_2000107A
  080364D4  0428              CMP     R0, #4
  080364D6  1CBF              ITT NE
  080364D8  A07B              LDRBNE  R0, [R4,#(byte_20001079 - 0x2000106B)]  ; XREF OUT: 0x20001079:byte_20001079
  080364DA  0428              CMPNE   R0, #4
  080364DC  07D1              BNE     loc_80364EE  ; XREF OUT: 0x080364EE:loc_80364EE
  080364DE  0120              MOVS    R0, #1
  080364E0  0090              STR     R0, [SP,#0xA0+var_A0]
  080364E2  1B23              MOVS    R3, #0x1B
  080364E4  9E22              MOVS    R2, #0x9E
  080364E6  6421              MOVS    R1, #0x64 ; 'd'
  080364E8  0620              MOVS    R0, #6
  080364EA  F9F77DFB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_80364EE:
  ; XREF IN: 0x080364DC(Code_Near_Jump)
  080364EE  E07B              LDRB    R0, [R4,#(byte_2000107A - 0x2000106B)]  ; XREF OUT: 0x2000107A:byte_2000107A
  080364F0  0528              CMP     R0, #5
  080364F2  0BD1              BNE     loc_803650C  ; XREF OUT: 0x0803650C:loc_803650C
  080364F4  0120              MOVS    R0, #1
  080364F6  0090              STR     R0, [SP,#0xA0+var_A0]
  080364F8  2323              MOVS    R3, #0x23 ; '#'
  080364FA  1922              MOVS    R2, #0x19
  080364FC  1121              MOVS    R1, #0x11
  080364FE  AD20              MOVS    R0, #0xAD
  08036500  F9F772FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08036504  2723              MOVS    R3, #0x27 ; '''
  08036506  1D22              MOVS    R2, #0x1D
  08036508  0F21              MOVS    R1, #0xF
  0803650A  1AE0              B       loc_8036542  ; XREF OUT: 0x08036542:loc_8036542
loc_803650C:
  ; XREF IN: 0x080364F2(Code_Near_Jump)
  0803650C  0628              CMP     R0, #6
  0803650E  0BD1              BNE     loc_8036528  ; XREF OUT: 0x08036528:loc_8036528
  08036510  0120              MOVS    R0, #1
  08036512  0090              STR     R0, [SP,#0xA0+var_A0]
  08036514  2323              MOVS    R3, #0x23 ; '#'
  08036516  1922              MOVS    R2, #0x19
  08036518  3D21              MOVS    R1, #0x3D ; '='
  0803651A  AD20              MOVS    R0, #0xAD
  0803651C  F9F764FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08036520  2723              MOVS    R3, #0x27 ; '''
  08036522  1D22              MOVS    R2, #0x1D
  08036524  3B21              MOVS    R1, #0x3B ; ';'
  08036526  0CE0              B       loc_8036542  ; XREF OUT: 0x08036542:loc_8036542
loc_8036528:
  ; XREF IN: 0x0803650E(Code_Near_Jump)
  08036528  0728              CMP     R0, #7
  0803652A  0DD1              BNE     loc_8036548  ; XREF OUT: 0x08036548:loc_8036548
  0803652C  0120              MOVS    R0, #1
  0803652E  0090              STR     R0, [SP,#0xA0+var_A0]
  08036530  1323              MOVS    R3, #0x13
  08036532  1922              MOVS    R2, #0x19
  08036534  6B21              MOVS    R1, #0x6B ; 'k'
  08036536  AD20              MOVS    R0, #0xAD
  08036538  F9F756FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803653C  1723              MOVS    R3, #0x17
  0803653E  1D22              MOVS    R2, #0x1D
  08036540  6921              MOVS    R1, #0x69 ; 'i'
loc_8036542:
  ; XREF IN: 0x0803650A(Code_Near_Jump), 0x08036526(Code_Near_Jump)
  08036542  AB20              MOVS    R0, #0xAB
  08036544  F8F75DFD          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_8036548:
  ; XREF IN: 0x0803652A(Code_Near_Jump)
  08036548  09B0              ADD     SP, SP, #0x24 ; '$'
  0803654A  F0BD              POP     {R4-R7,PC}
loc_803654C:
  ; XREF IN: 0x080407A4(Data_Offset)
  0803654C  F0B5              PUSH    {R4-R7,LR}
  0803654E  89B0              SUB     SP, SP, #0x24 ; '$'
  08036550  04AA              ADD     R2, SP, #0xB4+var_A4
  08036552  0021              MOVS    R1, #0
  08036554  0DF11100          ADD.W   R0, SP, #0xB4+var_A3
  08036558  09F0A5FF          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0803655C  DFF86044          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x080369C0:off_80369C0, 0x20001044:unk_20001044
  08036560  04F22705          ADDW    R5, R4, #0x27 ; '''
  08036564  6978              LDRB    R1, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08036566  94F82720          LDRB.W  R2, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  0803656A  9DF81000          LDRB.W  R0, [SP,#0xB4+var_A4]
  0803656E  DFF84C64          LDR.W   R6, =unk_80559A4  ; XREF OUT: 0x080369BC:off_80369BC, 0x080559A4:unk_80559A4
  08036572  02EB0123          ADD.W   R3, R2, R1,LSL#8
  08036576  4FF48277          MOV.W   R7, #0x104
  0803657A  9BB2              UXTH    R3, R3
  0803657C  BB42              CMP     R3, R7
  0803657E  0FD3              BCC     loc_80365A0  ; XREF OUT: 0x080365A0:loc_80365A0
  08036580  42F26601          MOVW    R1, #(byte_8057A0A - 0x80559A4)  ; XREF OUT: 0x08057A0A:byte_8057A0A
  08036584  895D              LDRB    R1, [R1,R6]; byte_8057A0A  ; XREF OUT: 0x08057A0A:byte_8057A0A
  08036586  0191              STR     R1, [SP,#0xB4+var_B0]
  08036588  0021              MOVS    R1, #0
  0803658A  0091              STR     R1, [SP,#0xB4+var_B4]
  0803658C  0023              MOVS    R3, #0
  0803658E  0A46              MOV     R2, R1
  08036590  9DF81110          LDRB.W  R1, [SP,#0xB4+var_A3]
  08036594  42F26C07          MOVW    R7, #0x206C
  08036598  06EBC000          ADD.W   R0, R6, R0,LSL#3
  0803659C  3858              LDR     R0, [R7,R0]
  0803659E  0EE0              B       loc_80365BE  ; XREF OUT: 0x080365BE:loc_80365BE
loc_80365A0:
  ; XREF IN: 0x0803657E(Code_Near_Jump)
  080365A0  02EB0121          ADD.W   R1, R2, R1,LSL#8
  080365A4  06EB4116          ADD.W   R6, R6, R1,LSL#5
  080365A8  B179              LDRB    R1, [R6,#6]
  080365AA  0191              STR     R1, [SP,#0xB4+var_B0]
  080365AC  0021              MOVS    R1, #0
  080365AE  0091              STR     R1, [SP,#0xB4+var_B4]
  080365B0  0023              MOVS    R3, #0
  080365B2  0A46              MOV     R2, R1
  080365B4  9DF81110          LDRB.W  R1, [SP,#0xB4+var_A3]
  080365B8  06EBC000          ADD.W   R0, R6, R0,LSL#3
  080365BC  C068              LDR     R0, [R0,#0xC]
loc_80365BE:
  ; XREF IN: 0x0803659E(Code_Near_Jump)
  080365BE  09F0FDFD          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  080365C2  7222              MOVS    R2, #0x72 ; 'r'
  080365C4  0E21              MOVS    R1, #0xE
  080365C6  0020              MOVS    R0, #0
  080365C8  F8F797FD          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  080365CC  C622              MOVS    R2, #0xC6
  080365CE  7F21              MOVS    R1, #0x7F
  080365D0  0120              MOVS    R0, #1
  080365D2  F8F76BFC          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  080365D6  7222              MOVS    R2, #0x72 ; 'r'
  080365D8  0E21              MOVS    R1, #0xE
  080365DA  C720              MOVS    R0, #0xC7
  080365DC  F8F78DFD          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  080365E0  DFF8E463          LDR.W   R6, =unk_804CEF4  ; XREF OUT: 0x080369C8:off_80369C8, 0x0804CEF4:unk_804CEF4
  080365E4  0620              MOVS    R0, #6
  080365E6  0290              STR     R0, [SP,#0xB4+var_AC]
  080365E8  0220              MOVS    R0, #2
  080365EA  0190              STR     R0, [SP,#0xB4+var_B0]
  080365EC  0096              STR     R6, [SP,#0xB4+var_B4]
  080365EE  1823              MOVS    R3, #0x18
  080365F0  2622              MOVS    R2, #0x26 ; '&'
  080365F2  3121              MOVS    R1, #0x31 ; '1'
  080365F4  3E20              MOVS    R0, #0x3E ; '>'
  080365F6  05F072FD          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  080365FA  3E20              MOVS    R0, #0x3E ; '>'
  080365FC  8DF80C00          STRB.W  R0, [SP,#0xB4+var_A8]
  08036600  1B20              MOVS    R0, #0x1B
  08036602  8DF80D00          STRB.W  R0, [SP,#0xB4+var_A7]
  08036606  2620              MOVS    R0, #0x26 ; '&'
  08036608  8DF80E00          STRB.W  R0, [SP,#0xB4+var_A6]
  0803660C  1020              MOVS    R0, #0x10
  0803660E  8DF80F00          STRB.W  R0, [SP,#0xB4+var_A5]
  08036612  2621              MOVS    R1, #0x26 ; '&'
  08036614  03A8              ADD     R0, SP, #0xB4+var_A8
  08036616  03F039FF          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0803661A  3F20              MOVS    R0, #0x3F ; '?'
  0803661C  8DF80C00          STRB.W  R0, [SP,#0xB4+var_A8]
  08036620  1D20              MOVS    R0, #0x1D
  08036622  8DF80D00          STRB.W  R0, [SP,#0xB4+var_A7]
  08036626  2420              MOVS    R0, #0x24 ; '$'
  08036628  8DF80E00          STRB.W  R0, [SP,#0xB4+var_A6]
  0803662C  0C20              MOVS    R0, #0xC
  0803662E  8DF80F00          STRB.W  R0, [SP,#0xB4+var_A5]
  08036632  0720              MOVS    R0, #7
  08036634  8DF81400          STRB.W  R0, [SP,#0xB4+var_A0]
  08036638  0120              MOVS    R0, #1
  0803663A  8DF81D00          STRB.W  R0, [SP,#0xB4+var_97]
  0803663E  0020              MOVS    R0, #0
  08036640  8DF81E00          STRB.W  R0, [SP,#0xB4+var_96]
  08036644  0121              MOVS    R1, #1
  08036646  04F12900          ADD.W   R0, R4, #0x29 ; ')'
  0803664A  F9F76DFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803664E  8DF81C00          STRB.W  R0, [SP,#0xB4+var_98]
  08036652  04F22900          ADDW    R0, R4, #0x29 ; ')'
  08036656  0690              STR     R0, [SP,#0xB4+var_9C]
  08036658  0022              MOVS    R2, #0
  0803665A  05A9              ADD     R1, SP, #0xB4+var_A0
  0803665C  03A8              ADD     R0, SP, #0xB4+var_A8
  0803665E  03F0B9FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08036662  0620              MOVS    R0, #6
  08036664  0290              STR     R0, [SP,#0xB4+var_AC]
  08036666  0220              MOVS    R0, #2
  08036668  0190              STR     R0, [SP,#0xB4+var_B0]
  0803666A  06F10800          ADD.W   R0, R6, #8
  0803666E  0090              STR     R0, [SP,#0xB4+var_B4]
  08036670  1823              MOVS    R3, #0x18
  08036672  2622              MOVS    R2, #0x26 ; '&'
  08036674  4B21              MOVS    R1, #0x4B ; 'K'
  08036676  3E20              MOVS    R0, #0x3E ; '>'
  08036678  05F031FD          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  0803667C  0620              MOVS    R0, #6
  0803667E  0290              STR     R0, [SP,#0xB4+var_AC]
  08036680  0220              MOVS    R0, #2
  08036682  0190              STR     R0, [SP,#0xB4+var_B0]
  08036684  0096              STR     R6, [SP,#0xB4+var_B4]
  08036686  1823              MOVS    R3, #0x18
  08036688  2622              MOVS    R2, #0x26 ; '&'
  0803668A  3121              MOVS    R1, #0x31 ; '1'
  0803668C  7220              MOVS    R0, #0x72 ; 'r'
  0803668E  05F026FD          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  08036692  7220              MOVS    R0, #0x72 ; 'r'
  08036694  8DF80C00          STRB.W  R0, [SP,#0xB4+var_A8]
  08036698  1B20              MOVS    R0, #0x1B
  0803669A  8DF80D00          STRB.W  R0, [SP,#0xB4+var_A7]
  0803669E  2620              MOVS    R0, #0x26 ; '&'
  080366A0  8DF80E00          STRB.W  R0, [SP,#0xB4+var_A6]
  080366A4  1020              MOVS    R0, #0x10
  080366A6  8DF80F00          STRB.W  R0, [SP,#0xB4+var_A5]
  080366AA  2621              MOVS    R1, #0x26 ; '&'
  080366AC  03A8              ADD     R0, SP, #0xB4+var_A8
  080366AE  03F0EDFE          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  080366B2  7320              MOVS    R0, #0x73 ; 's'
  080366B4  8DF80C00          STRB.W  R0, [SP,#0xB4+var_A8]
  080366B8  1D20              MOVS    R0, #0x1D
  080366BA  8DF80D00          STRB.W  R0, [SP,#0xB4+var_A7]
  080366BE  2420              MOVS    R0, #0x24 ; '$'
  080366C0  8DF80E00          STRB.W  R0, [SP,#0xB4+var_A6]
  080366C4  0C20              MOVS    R0, #0xC
  080366C6  8DF80F00          STRB.W  R0, [SP,#0xB4+var_A5]
  080366CA  0720              MOVS    R0, #7
  080366CC  8DF81400          STRB.W  R0, [SP,#0xB4+var_A0]
  080366D0  0120              MOVS    R0, #1
  080366D2  8DF81D00          STRB.W  R0, [SP,#0xB4+var_97]
  080366D6  0020              MOVS    R0, #0
  080366D8  8DF81E00          STRB.W  R0, [SP,#0xB4+var_96]
  080366DC  0121              MOVS    R1, #1
  080366DE  04F12A00          ADD.W   R0, R4, #0x2A ; '*'
  080366E2  F9F721FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080366E6  8DF81C00          STRB.W  R0, [SP,#0xB4+var_98]
  080366EA  04F22A00          ADDW    R0, R4, #0x2A ; '*'
  080366EE  0690              STR     R0, [SP,#0xB4+var_9C]
  080366F0  0022              MOVS    R2, #0
  080366F2  05A9              ADD     R1, SP, #0xB4+var_A0
  080366F4  03A8              ADD     R0, SP, #0xB4+var_A8
  080366F6  03F06DFF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080366FA  0620              MOVS    R0, #6
  080366FC  0290              STR     R0, [SP,#0xB4+var_AC]
  080366FE  0220              MOVS    R0, #2
  08036700  0190              STR     R0, [SP,#0xB4+var_B0]
  08036702  06F10800          ADD.W   R0, R6, #8
  08036706  0090              STR     R0, [SP,#0xB4+var_B4]
  08036708  1823              MOVS    R3, #0x18
  0803670A  2622              MOVS    R2, #0x26 ; '&'
  0803670C  4B21              MOVS    R1, #0x4B ; 'K'
  0803670E  7220              MOVS    R0, #0x72 ; 'r'
  08036710  05F0E5FC          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  08036714  1920              MOVS    R0, #0x19
  08036716  8DF80C00          STRB.W  R0, [SP,#0xB4+var_A8]
  0803671A  5120              MOVS    R0, #0x51 ; 'Q'
  0803671C  8DF80D00          STRB.W  R0, [SP,#0xB4+var_A7]
  08036720  0620              MOVS    R0, #6
  08036722  8DF80E00          STRB.W  R0, [SP,#0xB4+var_A6]
  08036726  0C20              MOVS    R0, #0xC
  08036728  8DF80F00          STRB.W  R0, [SP,#0xB4+var_A5]
  0803672C  0720              MOVS    R0, #7
  0803672E  8DF81400          STRB.W  R0, [SP,#0xB4+var_A0]
  08036732  0020              MOVS    R0, #0
  08036734  8DF81D00          STRB.W  R0, [SP,#0xB4+var_97]
  08036738  8DF81E00          STRB.W  R0, [SP,#0xB4+var_96]
  0803673C  0121              MOVS    R1, #1
  0803673E  04F12900          ADD.W   R0, R4, #0x29 ; ')'
  08036742  F9F7F1FA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08036746  8DF81C00          STRB.W  R0, [SP,#0xB4+var_98]
  0803674A  04F22900          ADDW    R0, R4, #0x29 ; ')'
  0803674E  0690              STR     R0, [SP,#0xB4+var_9C]
  08036750  0022              MOVS    R2, #0
  08036752  05A9              ADD     R1, SP, #0xB4+var_A0
  08036754  03A8              ADD     R0, SP, #0xB4+var_A8
  08036756  03F03DFF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803675A  2020              MOVS    R0, #0x20 ; ' '
  0803675C  8DF80C00          STRB.W  R0, [SP,#0xB4+var_A8]
  08036760  5120              MOVS    R0, #0x51 ; 'Q'
  08036762  8DF80D00          STRB.W  R0, [SP,#0xB4+var_A7]
  08036766  0620              MOVS    R0, #6
  08036768  8DF80E00          STRB.W  R0, [SP,#0xB4+var_A6]
  0803676C  0C20              MOVS    R0, #0xC
  0803676E  8DF80F00          STRB.W  R0, [SP,#0xB4+var_A5]
  08036772  0720              MOVS    R0, #7
  08036774  8DF81400          STRB.W  R0, [SP,#0xB4+var_A0]
  08036778  0020              MOVS    R0, #0
  0803677A  8DF81D00          STRB.W  R0, [SP,#0xB4+var_97]
  0803677E  8DF81E00          STRB.W  R0, [SP,#0xB4+var_96]
  08036782  0121              MOVS    R1, #1
  08036784  04F12A00          ADD.W   R0, R4, #0x2A ; '*'
  08036788  F9F7CEFA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803678C  8DF81C00          STRB.W  R0, [SP,#0xB4+var_98]
  08036790  04F22A00          ADDW    R0, R4, #0x2A ; '*'
  08036794  0690              STR     R0, [SP,#0xB4+var_9C]
  08036796  0022              MOVS    R2, #0
  08036798  05A9              ADD     R1, SP, #0xB4+var_A0
  0803679A  03A8              ADD     R0, SP, #0xB4+var_A8
  0803679C  03F01AFF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080367A0  04F12900          ADD.W   R0, R4, #0x29 ; ')'
  080367A4  F9F700FA          BL      sub_802FBA8  ; XREF OUT: 0x0802FBA8:sub_802FBA8
  080367A8  0646              MOV     R6, R0
  080367AA  0E20              MOVS    R0, #0xE
  080367AC  8DF80C00          STRB.W  R0, [SP,#0xB4+var_A8]
  080367B0  6B20              MOVS    R0, #0x6B ; 'k'
  080367B2  8DF80D00          STRB.W  R0, [SP,#0xB4+var_A7]
  080367B6  9020              MOVS    R0, #0x90
  080367B8  8DF80E00          STRB.W  R0, [SP,#0xB4+var_A6]
  080367BC  0C20              MOVS    R0, #0xC
  080367BE  8DF80F00          STRB.W  R0, [SP,#0xB4+var_A5]
  080367C2  04AA              ADD     R2, SP, #0xB4+var_A4
  080367C4  0021              MOVS    R1, #0
  080367C6  05A8              ADD     R0, SP, #0xB4+var_A0
  080367C8  09F06DFE          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  080367CC  9DF81400          LDRB.W  R0, [SP,#0xB4+var_A0]
  080367D0  0328              CMP     R0, #3
  080367D2  06D1              BNE     loc_80367E2  ; XREF OUT: 0x080367E2:loc_80367E2
  080367D4  7068              LDR     R0, [R6,#4]
  080367D6  F9F7A1FF          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080367DA  8DF81C00          STRB.W  R0, [SP,#0xB4+var_98]
  080367DE  7068              LDR     R0, [R6,#4]
  080367E0  0AE0              B       loc_80367F8  ; XREF OUT: 0x080367F8:loc_80367F8
loc_80367E2:
  ; XREF IN: 0x080367D2(Code_Near_Jump)
  080367E2  3078              LDRB    R0, [R6]
  080367E4  10B1              CBZ     R0, loc_80367EC  ; XREF OUT: 0x080367EC:loc_80367EC
  080367E6  0620              MOVS    R0, #6
  080367E8  8DF81400          STRB.W  R0, [SP,#0xB4+var_A0]
loc_80367EC:
  ; XREF IN: 0x080367E4(Code_Near_Jump)
  080367EC  B068              LDR     R0, [R6,#8]
  080367EE  F9F795FF          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080367F2  8DF81C00          STRB.W  R0, [SP,#0xB4+var_98]
  080367F6  B068              LDR     R0, [R6,#8]
loc_80367F8:
  ; XREF IN: 0x080367E0(Code_Near_Jump)
  080367F8  0690              STR     R0, [SP,#0xB4+var_9C]
  080367FA  0020              MOVS    R0, #0
  080367FC  0090              STR     R0, [SP,#0xB4+var_B4]
  080367FE  0023              MOVS    R3, #0
  08036800  9DF81C20          LDRB.W  R2, [SP,#0xB4+var_98]
  08036804  0699              LDR     R1, [SP,#0xB4+var_9C]
  08036806  9DF81400          LDRB.W  R0, [SP,#0xB4+var_A0]
  0803680A  F9F7BDFA          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803680E  2328              CMP     R0, #0x23 ; '#'
  08036810  0BD2              BCS     loc_803682A  ; XREF OUT: 0x0803682A:loc_803682A
  08036812  2220              MOVS    R0, #0x22 ; '"'
  08036814  8DF80E00          STRB.W  R0, [SP,#0xB4+var_A6]
  08036818  0120              MOVS    R0, #1
  0803681A  8DF81D00          STRB.W  R0, [SP,#0xB4+var_97]
  0803681E  0022              MOVS    R2, #0
  08036820  05A9              ADD     R1, SP, #0xB4+var_A0
  08036822  03A8              ADD     R0, SP, #0xB4+var_A8
  08036824  03F0D6FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08036828  19E0              B       loc_803685E  ; XREF OUT: 0x0803685E:loc_803685E
loc_803682A:
  ; XREF IN: 0x08036810(Code_Near_Jump)
  0803682A  0020              MOVS    R0, #0
  0803682C  8DF81D00          STRB.W  R0, [SP,#0xB4+var_97]
  08036830  0DF11200          ADD.W   R0, SP, #0xB4+var_A2
  08036834  0190              STR     R0, [SP,#0xB4+var_B0]
  08036836  0DF11300          ADD.W   R0, SP, #0xB4+var_A1
  0803683A  0090              STR     R0, [SP,#0xB4+var_B4]
  0803683C  9DF80E30          LDRB.W  R3, [SP,#0xB4+var_A6]
  08036840  05AA              ADD     R2, SP, #0xB4+var_A0
  08036842  0021              MOVS    R1, #0
  08036844  0020              MOVS    R0, #0
  08036846  07F055FE          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803684A  9DF81200          LDRB.W  R0, [SP,#0xB4+var_A2]
  0803684E  0090              STR     R0, [SP,#0xB4+var_B4]
  08036850  9DF81330          LDRB.W  R3, [SP,#0xB4+var_A1]
  08036854  0022              MOVS    R2, #0
  08036856  05A9              ADD     R1, SP, #0xB4+var_A0
  08036858  03A8              ADD     R0, SP, #0xB4+var_A8
  0803685A  03F000FF          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_803685E:
  ; XREF IN: 0x08036828(Code_Near_Jump)
  0803685E  0020              MOVS    R0, #0
  08036860  0090              STR     R0, [SP,#0xB4+var_B4]
  08036862  0023              MOVS    R3, #0
  08036864  04F12902          ADD.W   R2, R4, #0x29 ; ')'
  08036868  2C21              MOVS    R1, #0x2C ; ','
  0803686A  0E20              MOVS    R0, #0xE
  0803686C  F8F707FE          BL      sub_802F47E  ; XREF OUT: 0x0802F47E:sub_802F47E
  08036870  A620              MOVS    R0, #0xA6
  08036872  8DF80C00          STRB.W  R0, [SP,#0xB4+var_A8]
  08036876  4B20              MOVS    R0, #0x4B ; 'K'
  08036878  8DF80D00          STRB.W  R0, [SP,#0xB4+var_A7]
  0803687C  1F20              MOVS    R0, #0x1F
  0803687E  8DF80E00          STRB.W  R0, [SP,#0xB4+var_A6]
  08036882  1820              MOVS    R0, #0x18
  08036884  8DF80F00          STRB.W  R0, [SP,#0xB4+var_A5]
  08036888  0320              MOVS    R0, #3
  0803688A  8DF81400          STRB.W  R0, [SP,#0xB4+var_A0]
  0803688E  0120              MOVS    R0, #1
  08036890  8DF81D00          STRB.W  R0, [SP,#0xB4+var_97]
  08036894  0320              MOVS    R0, #3
  08036896  8DF81C00          STRB.W  R0, [SP,#0xB4+var_98]
  0803689A  47A0              ADR     R0, loc_80369B8  ; XREF OUT: 0x080369B8:loc_80369B8
  0803689C  0690              STR     R0, [SP,#0xB4+var_9C]
  0803689E  0020              MOVS    R0, #0
  080368A0  0190              STR     R0, [SP,#0xB4+var_B0]
  080368A2  0090              STR     R0, [SP,#0xB4+var_B4]
  080368A4  0346              MOV     R3, R0
  080368A6  05AA              ADD     R2, SP, #0xB4+var_A0
  080368A8  2A21              MOVS    R1, #0x2A ; '*'
  080368AA  03A8              ADD     R0, SP, #0xB4+var_A8
  080368AC  04F0F5F8          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  080368B0  0520              MOVS    R0, #5
  080368B2  0290              STR     R0, [SP,#0xB4+var_AC]
  080368B4  0620              MOVS    R0, #6
  080368B6  0190              STR     R0, [SP,#0xB4+var_B0]
  080368B8  4248              LDR     R0, =unk_804BDCC  ; XREF OUT: 0x080369C4:off_80369C4, 0x0804BDCC:unk_804BDCC
  080368BA  0090              STR     R0, [SP,#0xB4+var_B4]
  080368BC  1823              MOVS    R3, #0x18
  080368BE  1F22              MOVS    R2, #0x1F
  080368C0  6521              MOVS    R1, #0x65 ; 'e'
  080368C2  A620              MOVS    R0, #0xA6
  080368C4  05F00BFC          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  080368C8  6879              LDRB    R0, [R5,#(byte_20001070 - 0x2000106B)]  ; XREF OUT: 0x20001070:byte_20001070
  080368CA  0528              CMP     R0, #5
  080368CC  1CBF              ITT NE
  080368CE  2879              LDRBNE  R0, [R5,#(byte_2000106F - 0x2000106B)]  ; XREF OUT: 0x2000106F:byte_2000106F
  080368D0  0128              CMPNE   R0, #1
  080368D2  07D1              BNE     loc_80368E4  ; XREF OUT: 0x080368E4:loc_80368E4
  080368D4  0120              MOVS    R0, #1
  080368D6  0090              STR     R0, [SP,#0xB4+var_B4]
  080368D8  0E23              MOVS    R3, #0xE
  080368DA  2422              MOVS    R2, #0x24 ; '$'
  080368DC  1C21              MOVS    R1, #0x1C
  080368DE  3F20              MOVS    R0, #0x3F ; '?'
  080368E0  F9F782F9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_80368E4:
  ; XREF IN: 0x080368D2(Code_Near_Jump)
  080368E4  6879              LDRB    R0, [R5,#(byte_20001070 - 0x2000106B)]  ; XREF OUT: 0x20001070:byte_20001070
  080368E6  0628              CMP     R0, #6
  080368E8  1CBF              ITT NE
  080368EA  2879              LDRBNE  R0, [R5,#(byte_2000106F - 0x2000106B)]  ; XREF OUT: 0x2000106F:byte_2000106F
  080368EC  0228              CMPNE   R0, #2
  080368EE  07D1              BNE     loc_8036900  ; XREF OUT: 0x08036900:loc_8036900
  080368F0  0120              MOVS    R0, #1
  080368F2  0090              STR     R0, [SP,#0xB4+var_B4]
  080368F4  0E23              MOVS    R3, #0xE
  080368F6  2422              MOVS    R2, #0x24 ; '$'
  080368F8  1C21              MOVS    R1, #0x1C
  080368FA  7320              MOVS    R0, #0x73 ; 's'
  080368FC  F9F774F9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8036900:
  ; XREF IN: 0x080368EE(Code_Near_Jump)
  08036900  6879              LDRB    R0, [R5,#(byte_20001070 - 0x2000106B)]  ; XREF OUT: 0x20001070:byte_20001070
  08036902  0128              CMP     R0, #1
  08036904  0BD1              BNE     loc_803691E  ; XREF OUT: 0x0803691E:loc_803691E
  08036906  0090              STR     R0, [SP,#0xB4+var_B4]
  08036908  1423              MOVS    R3, #0x14
  0803690A  2222              MOVS    R2, #0x22 ; '"'
  0803690C  3321              MOVS    R1, #0x33 ; '3'
  0803690E  4020              MOVS    R0, #0x40 ; '@'
  08036910  F9F76AF9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08036914  1823              MOVS    R3, #0x18
  08036916  2622              MOVS    R2, #0x26 ; '&'
  08036918  3121              MOVS    R1, #0x31 ; '1'
  0803691A  3E20              MOVS    R0, #0x3E ; '>'
  0803691C  48E0              B       loc_80369B0  ; XREF OUT: 0x080369B0:loc_80369B0
loc_803691E:
  ; XREF IN: 0x08036904(Code_Near_Jump)
  0803691E  0228              CMP     R0, #2
  08036920  0CD1              BNE     loc_803693C  ; XREF OUT: 0x0803693C:loc_803693C
  08036922  0120              MOVS    R0, #1
  08036924  0090              STR     R0, [SP,#0xB4+var_B4]
  08036926  1423              MOVS    R3, #0x14
  08036928  2222              MOVS    R2, #0x22 ; '"'
  0803692A  3321              MOVS    R1, #0x33 ; '3'
  0803692C  7420              MOVS    R0, #0x74 ; 't'
  0803692E  F9F75BF9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08036932  1823              MOVS    R3, #0x18
  08036934  2622              MOVS    R2, #0x26 ; '&'
  08036936  3121              MOVS    R1, #0x31 ; '1'
  08036938  7220              MOVS    R0, #0x72 ; 'r'
  0803693A  39E0              B       loc_80369B0  ; XREF OUT: 0x080369B0:loc_80369B0
loc_803693C:
  ; XREF IN: 0x08036920(Code_Near_Jump)
  0803693C  0328              CMP     R0, #3
  0803693E  0CD1              BNE     loc_803695A  ; XREF OUT: 0x0803695A:loc_803695A
  08036940  0120              MOVS    R0, #1
  08036942  0090              STR     R0, [SP,#0xB4+var_B4]
  08036944  1423              MOVS    R3, #0x14
  08036946  2222              MOVS    R2, #0x22 ; '"'
  08036948  4D21              MOVS    R1, #0x4D ; 'M'
  0803694A  4020              MOVS    R0, #0x40 ; '@'
  0803694C  F9F74CF9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08036950  1823              MOVS    R3, #0x18
  08036952  2622              MOVS    R2, #0x26 ; '&'
  08036954  4B21              MOVS    R1, #0x4B ; 'K'
  08036956  3E20              MOVS    R0, #0x3E ; '>'
  08036958  2AE0              B       loc_80369B0  ; XREF OUT: 0x080369B0:loc_80369B0
loc_803695A:
  ; XREF IN: 0x0803693E(Code_Near_Jump)
  0803695A  0428              CMP     R0, #4
  0803695C  0CD1              BNE     loc_8036978  ; XREF OUT: 0x08036978:loc_8036978
  0803695E  0120              MOVS    R0, #1
  08036960  0090              STR     R0, [SP,#0xB4+var_B4]
  08036962  1423              MOVS    R3, #0x14
  08036964  2222              MOVS    R2, #0x22 ; '"'
  08036966  4D21              MOVS    R1, #0x4D ; 'M'
  08036968  7420              MOVS    R0, #0x74 ; 't'
  0803696A  F9F73DF9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803696E  1823              MOVS    R3, #0x18
  08036970  2622              MOVS    R2, #0x26 ; '&'
  08036972  4B21              MOVS    R1, #0x4B ; 'K'
  08036974  7220              MOVS    R0, #0x72 ; 'r'
  08036976  1BE0              B       loc_80369B0  ; XREF OUT: 0x080369B0:loc_80369B0
loc_8036978:
  ; XREF IN: 0x0803695C(Code_Near_Jump)
  08036978  0728              CMP     R0, #7
  0803697A  0BD1              BNE     loc_8036994  ; XREF OUT: 0x08036994:loc_8036994
  0803697C  0120              MOVS    R0, #1
  0803697E  0090              STR     R0, [SP,#0xB4+var_B4]
  08036980  1423              MOVS    R3, #0x14
  08036982  1B22              MOVS    R2, #0x1B
  08036984  4D21              MOVS    R1, #0x4D ; 'M'
  08036986  A820              MOVS    R0, #0xA8
  08036988  F9F72EF9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803698C  1823              MOVS    R3, #0x18
  0803698E  1F22              MOVS    R2, #0x1F
  08036990  4B21              MOVS    R1, #0x4B ; 'K'
  08036992  0CE0              B       loc_80369AE  ; XREF OUT: 0x080369AE:loc_80369AE
loc_8036994:
  ; XREF IN: 0x0803697A(Code_Near_Jump)
  08036994  0828              CMP     R0, #8
  08036996  0DD1              BNE     loc_80369B4  ; XREF OUT: 0x080369B4:loc_80369B4
  08036998  0120              MOVS    R0, #1
  0803699A  0090              STR     R0, [SP,#0xB4+var_B4]
  0803699C  1423              MOVS    R3, #0x14
  0803699E  1B22              MOVS    R2, #0x1B
  080369A0  6721              MOVS    R1, #0x67 ; 'g'
  080369A2  A820              MOVS    R0, #0xA8
  080369A4  F9F720F9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080369A8  1823              MOVS    R3, #0x18
  080369AA  1F22              MOVS    R2, #0x1F
  080369AC  6521              MOVS    R1, #0x65 ; 'e'
loc_80369AE:
  ; XREF IN: 0x08036992(Code_Near_Jump)
  080369AE  A620              MOVS    R0, #0xA6
loc_80369B0:
  ; XREF IN: 0x0803691C(Code_Near_Jump), 0x0803693A(Code_Near_Jump), 0x08036958(Code_Near_Jump), 0x08036976(Code_Near_Jump)
  080369B0  F8F727FB          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_80369B4:
  ; XREF IN: 0x08036996(Code_Near_Jump)
  080369B4  09B0              ADD     SP, SP, #0x24 ; '$'
  080369B6  F0BD              POP     {R4-R7,PC}
loc_80369B8:
  ; XREF IN: 0x0803689A(Data_Offset)
  080369B8  5345              CMP     R3, R10
  080369BA  5400              LSLS    R4, R2, #1
off_80369BC:
  ; XREF IN: 0x08035E80(Data_Read), 0x08035FCA(Data_Read), 0x08036174(Data_Read), 0x080363E2(Data_Read), 0x0803656E(Data_Read)
  080369BC  A4590508          DCD unk_80559A4  ; XREF OUT: 0x080559A4:unk_80559A4
off_80369C0:
  ; XREF IN: 0x08035FA8(Data_Read), 0x08036162(Data_Read), 0x080363C0(Data_Read), 0x0803655C(Data_Read)
  080369C0  44100020          DCD unk_20001044  ; XREF OUT: 0x20001044:unk_20001044
off_80369C4:
  ; XREF IN: 0x08036372(Data_Read), 0x080368B8(Data_Read)
  080369C4  CCBD0408          DCD unk_804BDCC  ; XREF OUT: 0x0804BDCC:unk_804BDCC
off_80369C8:
  ; XREF IN: 0x080365E0(Data_Read)
  080369C8  F4CE0408          DCD unk_804CEF4  ; XREF OUT: 0x0804CEF4:unk_804CEF4
loc_80369CC:
  ; XREF IN: 0x080407C4(Data_Offset)
  080369CC  2DE9F04F          PUSH.W  {R4-R11,LR}
  080369D0  BFB0              SUB     SP, SP, #0xFC
  080369D2  2A24              MOVS    R4, #0x2A ; '*'
  080369D4  0020              MOVS    R0, #0
  080369D6  ADF80C00          STRH.W  R0, [SP,#0x1B0+var_1A4]
  080369DA  36A8              ADD     R0, SP, #0x1B0+var_D8
  080369DC  DFF8901D          LDR.W   R1, =a123a456b789c; "123A456B789C*"  ; XREF OUT: 0x08037770:off_8037770, 0x080670F4:a123a456b789c
  080369E0  B1E8EC51          LDM.W   R1!, {R2,R3,R5-R8,R12,LR}; "123A456B789C*"  ; XREF OUT: 0x080670F4:a123a456b789c
  080369E4  A0E8EC51          STM.W   R0!, {R2,R3,R5-R8,R12,LR}
  080369E8  0EA8              ADD     R0, SP, #0x1B0+var_178
  080369EA  DFF88C1D          LDR.W   R1, =unk_8067114  ; XREF OUT: 0x08037778:off_8037778, 0x08067114:unk_8067114
  080369EE  6CC9              LDM     R1!, {R2,R3,R5,R6}  ; XREF OUT: 0x08067114:unk_8067114
  080369F0  6CC0              STM     R0!, {R2,R3,R5,R6}
  080369F2  0DF10F02          ADD.W   R2, SP, #0x1B0+var_1A1
  080369F6  0021              MOVS    R1, #0
  080369F8  0DF10E00          ADD.W   R0, SP, #0x1B0+var_1A2
  080369FC  09F053FD          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08036A00  DFF87C5D          LDR.W   R5, =unk_20001044  ; XREF OUT: 0x08037780:off_8037780, 0x20001044:unk_20001044
  08036A04  05F22700          ADDW    R0, R5, #0x27 ; '''
  08036A08  0990              STR     R0, [SP,#0x1B0+var_18C]
  08036A0A  4178              LDRB    R1, [R0,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08036A0C  95F82720          LDRB.W  R2, [R5,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  08036A10  9DF80F00          LDRB.W  R0, [SP,#0x1B0+var_1A1]
  08036A14  DFF86C6D          LDR.W   R6, =unk_805B75C  ; XREF OUT: 0x08037784:off_8037784, 0x0805B75C:unk_805B75C
  08036A18  02EB0123          ADD.W   R3, R2, R1,LSL#8
  08036A1C  9BB2              UXTH    R3, R3
  08036A1E  AD2B              CMP     R3, #0xAD
  08036A20  0DD3              BCC     loc_8036A3E  ; XREF OUT: 0x08036A3E:loc_8036A3E
  08036A22  96F8711D          LDRB.W  R1, [R6,#(byte_805C4CD - 0x805B75C)]  ; XREF OUT: 0x0805C4CD:byte_805C4CD
  08036A26  0191              STR     R1, [SP,#0x1B0+var_1AC]
  08036A28  0021              MOVS    R1, #0
  08036A2A  0091              STR     R1, [SP,#0x1B0+var_1B0]
  08036A2C  0023              MOVS    R3, #0
  08036A2E  0A46              MOV     R2, R1
  08036A30  9DF80E10          LDRB.W  R1, [SP,#0x1B0+var_1A2]
  08036A34  06EBC000          ADD.W   R0, R6, R0,LSL#3
  08036A38  D0F8740D          LDR.W   R0, [R0,#0xD74]
  08036A3C  10E0              B       loc_8036A60  ; XREF OUT: 0x08036A60:loc_8036A60
loc_8036A3E:
  ; XREF IN: 0x08036A20(Code_Near_Jump)
  08036A3E  02EB0121          ADD.W   R1, R2, R1,LSL#8
  08036A42  01EB8102          ADD.W   R2, R1, R1,LSL#2
  08036A46  06EB8206          ADD.W   R6, R6, R2,LSL#2
  08036A4A  7178              LDRB    R1, [R6,#1]
  08036A4C  0191              STR     R1, [SP,#0x1B0+var_1AC]
  08036A4E  0021              MOVS    R1, #0
  08036A50  0091              STR     R1, [SP,#0x1B0+var_1B0]
  08036A52  0023              MOVS    R3, #0
  08036A54  0A46              MOV     R2, R1
  08036A56  9DF80E10          LDRB.W  R1, [SP,#0x1B0+var_1A2]
  08036A5A  06EBC000          ADD.W   R0, R6, R0,LSL#3
  08036A5E  4068              LDR     R0, [R0,#4]
loc_8036A60:
  ; XREF IN: 0x08036A3C(Code_Near_Jump)
  08036A60  09F0ACFB          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  08036A64  0E20              MOVS    R0, #0xE
  08036A66  8DF81300          STRB.W  R0, [SP,#0x1B0+var_19E+1]
  08036A6A  1422              MOVS    R2, #0x14
  08036A6C  0E21              MOVS    R1, #0xE
  08036A6E  0020              MOVS    R0, #0
  08036A70  F8F743FB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08036A74  1422              MOVS    R2, #0x14
  08036A76  9DF81310          LDRB.W  R1, [SP,#0x1B0+var_19E+1]
  08036A7A  C720              MOVS    R0, #0xC7
  08036A7C  F8F73DFB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08036A80  05F2D506          ADDW    R6, R5, #0xD5
  08036A84  307C              LDRB    R0, [R6,#(byte_20001129 - 0x20001119)]  ; XREF OUT: 0x20001129:byte_20001129
  08036A86  1228              CMP     R0, #0x12
  08036A88  08BF              IT EQ
  08036A8A  2924              MOVEQ   R4, #0x29 ; ')'
  08036A8C  0220              MOVS    R0, #2
  08036A8E  8DF81000          STRB.W  R0, [SP,#0x1B0+var_1A0]
  08036A92  0F20              MOVS    R0, #0xF
  08036A94  8DF81100          STRB.W  R0, [SP,#0x1B0+var_19F]
  08036A98  1B20              MOVS    R0, #0x1B
  08036A9A  8DF81200          STRB.W  R0, [SP,#0x1B0+var_19E]
  08036A9E  1220              MOVS    R0, #0x12
  08036AA0  8DF81300          STRB.W  R0, [SP,#0x1B0+var_19E+1]
  08036AA4  0720              MOVS    R0, #7
  08036AA6  8DF81400          STRB.W  R0, [SP,#0x1B0+var_19C]
  08036AAA  0120              MOVS    R0, #1
  08036AAC  8DF81D00          STRB.W  R0, [SP,#0x1B0+var_193]
  08036AB0  0020              MOVS    R0, #0
  08036AB2  8DF81E00          STRB.W  R0, [SP,#0x1B0+var_192]
  08036AB6  8DF81C00          STRB.W  R0, [SP,#0x1B0+var_194]
  08036ABA  8CA0              ADR     R0, unk_8036CEC  ; XREF OUT: 0x08036CEC:unk_8036CEC
  08036ABC  0690              STR     R0, [SP,#0x1B0+var_198]
  08036ABE  0020              MOVS    R0, #0
  08036AC0  0190              STR     R0, [SP,#0x1B0+var_1AC]
  08036AC2  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08036AC4  0023              MOVS    R3, #0
  08036AC6  05AA              ADD     R2, SP, #0x1B0+var_19C
  08036AC8  2146              MOV     R1, R4
  08036ACA  04A8              ADD     R0, SP, #0x1B0+var_1A0
  08036ACC  03F0E5FF          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  08036AD0  87A4              ADR     R4, unk_8036CF0  ; XREF OUT: 0x08036CF0:unk_8036CF0
  08036AD2  0221              MOVS    R1, #2
  08036AD4  2046              MOV     R0, R4
  08036AD6  F9F727F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08036ADA  0246              MOV     R2, R0
  08036ADC  8DF81C20          STRB.W  R2, [SP,#0x1B0+var_194]
  08036AE0  0694              STR     R4, [SP,#0x1B0+var_198]
  08036AE2  0020              MOVS    R0, #0
  08036AE4  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08036AE6  0346              MOV     R3, R0
  08036AE8  0699              LDR     R1, [SP,#0x1B0+var_198]
  08036AEA  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08036AEE  F9F74BF9          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08036AF2  9DF81010          LDRB.W  R1, [SP,#0x1B0+var_1A0]
  08036AF6  9DF81220          LDRB.W  R2, [SP,#0x1B0+var_19E]
  08036AFA  01EB5201          ADD.W   R1, R1, R2,LSR#1
  08036AFE  C0B2              UXTB    R0, R0
  08036B00  A1EB5000          SUB.W   R0, R1, R0,LSR#1
  08036B04  8DF80C00          STRB.W  R0, [SP,#0x1B0+var_1A4]
  08036B08  0120              MOVS    R0, #1
  08036B0A  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08036B0C  9DF81430          LDRB.W  R3, [SP,#0x1B0+var_19C]
  08036B10  9DF91120          LDRSB.W R2, [SP,#0x1B0+var_19F]
  08036B14  03A9              ADD     R1, SP, #0x1B0+var_1A4
  08036B16  0698              LDR     R0, [SP,#0x1B0+var_198]
  08036B18  CEF72AFA          BL      sub_8004F70  ; XREF OUT: 0x08004F70:sub_8004F70
  08036B1C  0020              MOVS    R0, #0
  08036B1E  8DF81D00          STRB.W  R0, [SP,#0x1B0+var_193]
  08036B22  0998              LDR     R0, [SP,#0x1B0+var_18C]
  08036B24  4079              LDRB    R0, [R0,#(byte_20001070 - 0x2000106B)]  ; XREF OUT: 0x20001070:byte_20001070
  08036B26  0006              LSLS    R0, R0, #0x18
  08036B28  4CBF              ITE MI
  08036B2A  0320              MOVMI   R0, #3
  08036B2C  0720              MOVPL   R0, #7
  08036B2E  8DF81400          STRB.W  R0, [SP,#0x1B0+var_19C]
  08036B32  0998              LDR     R0, [SP,#0x1B0+var_18C]
  08036B34  0479              LDRB    R4, [R0,#(byte_2000106F - 0x2000106B)]  ; XREF OUT: 0x2000106F:byte_2000106F
  08036B36  2022              MOVS    R2, #0x20 ; ' '
  08036B38  4621              MOVS    R1, #0x46 ; 'F'
  08036B3A  12A8              ADD     R0, SP, #0x1B0+var_168
  08036B3C  F9F766FD          BL      sub_803060C  ; XREF OUT: 0x0803060C:sub_803060C
  08036B40  0998              LDR     R0, [SP,#0x1B0+var_18C]
  08036B42  8078              LDRB    R0, [R0,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08036B44  0128              CMP     R0, #1
  08036B46  40F08A80          BNE.W   loc_8036C5E  ; XREF OUT: 0x08036C5E:loc_8036C5E
  08036B4A  1E20              MOVS    R0, #0x1E
  08036B4C  8DF81000          STRB.W  R0, [SP,#0x1B0+var_1A0]
  08036B50  1220              MOVS    R0, #0x12
  08036B52  8DF81100          STRB.W  R0, [SP,#0x1B0+var_19F]
  08036B56  8A20              MOVS    R0, #0x8A
  08036B58  8DF81200          STRB.W  R0, [SP,#0x1B0+var_19E]
  08036B5C  0C20              MOVS    R0, #0xC
  08036B5E  8DF81300          STRB.W  R0, [SP,#0x1B0+var_19E+1]
  08036B62  4622              MOVS    R2, #0x46 ; 'F'
  08036B64  05F12E01          ADD.W   R1, R5, #0x2E ; '.'
  08036B68  12A8              ADD     R0, SP, #0x1B0+var_168
  08036B6A  F9F78DFD          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08036B6E  4FF00009          MOV.W   R9, #0
  08036B72  2F46              MOV     R7, R5
  08036B74  0DF14808          ADD.W   R8, SP, #0x1B0+var_168
  08036B78  DFF850AE          LDR.W   R10, =unk_20001C00  ; XREF OUT: 0x080379CC:off_80379CC, 0x20001C00:unk_20001C00
  08036B7C  95F87400          LDRB.W  R0, [R5,#(byte_200010B8 - 0x20001044)]  ; XREF OUT: 0x200010B8:byte_200010B8
  08036B80  0128              CMP     R0, #1
  08036B82  52DB              BLT     loc_8036C2A  ; XREF OUT: 0x08036C2A:loc_8036C2A
loc_8036B84:
  ; XREF IN: 0x08036C28(Code_Near_Jump)
  08036B84  0020              MOVS    R0, #0
  08036B86  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08036B88  0023              MOVS    R3, #0
  08036B8A  0122              MOVS    R2, #1
  08036B8C  07F12E01          ADD.W   R1, R7, #0x2E ; '.'
  08036B90  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08036B94  F9F7F8F8          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08036B98  8346              MOV     R11, R0
  08036B9A  98F80000          LDRB.W  R0, [R8]
  08036B9E  8DF80800          STRB.W  R0, [SP,#0x1B0+var_1A8]
  08036BA2  DFF82C0E          LDR.W   R0, =byte_20001F72  ; XREF OUT: 0x080379D0:off_80379D0, 0x20001F72:byte_20001F72
  08036BA6  4078              LDRB    R0, [R0,#(byte_20001F73 - 0x20001F72)]  ; XREF OUT: 0x20001F73:byte_20001F73
  08036BA8  201A              SUBS    R0, R4, R0
  08036BAA  8145              CMP     R9, R0
  08036BAC  20D1              BNE     loc_8036BF0  ; XREF OUT: 0x08036BF0:loc_8036BF0
  08036BAE  0998              LDR     R0, [SP,#0x1B0+var_18C]
  08036BB0  C078              LDRB    R0, [R0,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08036BB2  0128              CMP     R0, #1
  08036BB4  02D0              BEQ     loc_8036BBC  ; XREF OUT: 0x08036BBC:loc_8036BBC
  08036BB6  0228              CMP     R0, #2
  08036BB8  0AD0              BEQ     loc_8036BD0  ; XREF OUT: 0x08036BD0:loc_8036BD0
  08036BBA  19E0              B       loc_8036BF0  ; XREF OUT: 0x08036BF0:loc_8036BF0
loc_8036BBC:
  ; XREF IN: 0x08036BB4(Code_Near_Jump)
  08036BBC  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08036BBE  0223              MOVS    R3, #2
  08036BC0  5FFA8BF2          UXTB.W  R2, R11
  08036BC4  9DF81100          LDRB.W  R0, [SP,#0x1B0+var_19F]
  08036BC8  9DF81310          LDRB.W  R1, [SP,#0x1B0+var_19E+1]
  08036BCC  0918              ADDS    R1, R1, R0
  08036BCE  0AE0              B       loc_8036BE6  ; XREF OUT: 0x08036BE6:loc_8036BE6
loc_8036BD0:
  ; XREF IN: 0x08036BB8(Code_Near_Jump)
  08036BD0  0020              MOVS    R0, #0
  08036BD2  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08036BD4  9DF81300          LDRB.W  R0, [SP,#0x1B0+var_19E+1]
  08036BD8  831C              ADDS    R3, R0, #2
  08036BDA  DBB2              UXTB    R3, R3
  08036BDC  5FFA8BF2          UXTB.W  R2, R11
  08036BE0  9DF81100          LDRB.W  R0, [SP,#0x1B0+var_19F]
  08036BE4  411E              SUBS    R1, R0, #1
loc_8036BE6:
  ; XREF IN: 0x08036BCE(Code_Near_Jump)
  08036BE6  C9B2              UXTB    R1, R1
  08036BE8  9DF81000          LDRB.W  R0, [SP,#0x1B0+var_1A0]
  08036BEC  F8F7FCFF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8036BF0:
  ; XREF IN: 0x08036BAC(Code_Near_Jump), 0x08036BBA(Code_Near_Jump)
  08036BF0  0020              MOVS    R0, #0
  08036BF2  0190              STR     R0, [SP,#0x1B0+var_1AC]
  08036BF4  9DF91100          LDRSB.W R0, [SP,#0x1B0+var_19F]
  08036BF8  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08036BFA  04AB              ADD     R3, SP, #0x1B0+var_1A0
  08036BFC  0122              MOVS    R2, #1
  08036BFE  02A9              ADD     R1, SP, #0x1B0+var_1A8
  08036C00  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08036C04  CDF7CCFF          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  08036C08  9DF80800          LDRB.W  R0, [SP,#0x1B0+var_1A8]
  08036C0C  0AF8010B          STRB.W  R0, [R10],#1
  08036C10  0AF801BB          STRB.W  R11, [R10],#1
  08036C14  09F10100          ADD.W   R0, R9, #1
  08036C18  5FFA80F9          UXTB.W  R9, R0
  08036C1C  08F10108          ADD.W   R8, R8, #1
  08036C20  7F1C              ADDS    R7, R7, #1
  08036C22  95F87400          LDRB.W  R0, [R5,#(byte_200010B8 - 0x20001044)]  ; XREF OUT: 0x200010B8:byte_200010B8
  08036C26  8145              CMP     R9, R0
  08036C28  ACDB              BLT     loc_8036B84  ; XREF OUT: 0x08036B84:loc_8036B84
loc_8036C2A:
  ; XREF IN: 0x08036B82(Code_Near_Jump)
  08036C2A  0998              LDR     R0, [SP,#0x1B0+var_18C]
  08036C2C  8079              LDRB    R0, [R0,#(byte_20001071 - 0x2000106B)]  ; XREF OUT: 0x20001071:byte_20001071
  08036C2E  0006              LSLS    R0, R0, #0x18
  08036C30  04D5              BPL     loc_8036C3C  ; XREF OUT: 0x08036C3C:loc_8036C3C
  08036C32  4222              MOVS    R2, #0x42 ; 'B'
  08036C34  1E21              MOVS    R1, #0x1E
  08036C36  1E20              MOVS    R0, #0x1E
  08036C38  F8F738F9          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
loc_8036C3C:
  ; XREF IN: 0x08036C30(Code_Near_Jump)
  08036C3C  0998              LDR     R0, [SP,#0x1B0+var_18C]
  08036C3E  8079              LDRB    R0, [R0,#(byte_20001071 - 0x2000106B)]  ; XREF OUT: 0x20001071:byte_20001071
  08036C40  4006              LSLS    R0, R0, #0x19
  08036C42  04D5              BPL     loc_8036C4E  ; XREF OUT: 0x08036C4E:loc_8036C4E
  08036C44  4222              MOVS    R2, #0x42 ; 'B'
  08036C46  1E21              MOVS    R1, #0x1E
  08036C48  6620              MOVS    R0, #0x66 ; 'f'
  08036C4A  F8F72FF9          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
loc_8036C4E:
  ; XREF IN: 0x08036C42(Code_Near_Jump)
  08036C4E  DFF8807D          LDR.W   R7, =byte_20001F72  ; XREF OUT: 0x080379D0:off_80379D0, 0x20001F72:byte_20001F72
  08036C52  0020              MOVS    R0, #0
  08036C54  7870              STRB    R0, [R7,#(byte_20001F73 - 0x20001F72)]  ; XREF OUT: 0x20001F73:byte_20001F73
  08036C56  09F10100          ADD.W   R0, R9, #1
  08036C5A  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F72:byte_20001F72
  08036C5C  C0E1              B       loc_8036FE0  ; XREF OUT: 0x08036FE0:loc_8036FE0
loc_8036C5E:
  ; XREF IN: 0x08036B46(Code_Near_Jump)
  08036C5E  0028              CMP     R0, #0
  08036C60  18BF              IT NE
  08036C62  0228              CMPNE   R0, #2
  08036C64  40F0BC81          BNE.W   loc_8036FE0  ; XREF OUT: 0x08036FE0:loc_8036FE0
  08036C68  2220              MOVS    R0, #0x22 ; '"'
  08036C6A  8DF81000          STRB.W  R0, [SP,#0x1B0+var_1A0]
  08036C6E  1220              MOVS    R0, #0x12
  08036C70  8DF81100          STRB.W  R0, [SP,#0x1B0+var_19F]
  08036C74  8420              MOVS    R0, #0x84
  08036C76  8DF81200          STRB.W  R0, [SP,#0x1B0+var_19E]
  08036C7A  0C20              MOVS    R0, #0xC
  08036C7C  8DF81300          STRB.W  R0, [SP,#0x1B0+var_19E+1]
  08036C80  DFF84C7D          LDR.W   R7, =byte_20001F72  ; XREF OUT: 0x080379D0:off_80379D0, 0x20001F72:byte_20001F72
  08036C84  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001F72:byte_20001F72
  08036C86  80B9              CBNZ    R0, loc_8036CAA  ; XREF OUT: 0x08036CAA:loc_8036CAA
  08036C88  0DF10D00          ADD.W   R0, SP, #0x1B0+var_1A4+1
  08036C8C  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08036C8E  8423              MOVS    R3, #0x84
  08036C90  95F87420          LDRB.W  R2, [R5,#(byte_200010B8 - 0x20001044)]  ; XREF OUT: 0x200010B8:byte_200010B8
  08036C94  7878              LDRB    R0, [R7,#(byte_20001F73 - 0x20001F72)]  ; XREF OUT: 0x20001F73:byte_20001F73
  08036C96  4019              ADDS    R0, R0, R5
  08036C98  00F12E01          ADD.W   R1, R0, #0x2E ; '.'
  08036C9C  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08036CA0  F9F772F8          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08036CA4  9DF80D00          LDRB.W  R0, [SP,#0x1B0+var_1A4+1]
  08036CA8  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F72:byte_20001F72
loc_8036CAA:
  ; XREF IN: 0x08036C86(Code_Near_Jump)
  08036CAA  7878              LDRB    R0, [R7,#(byte_20001F73 - 0x20001F72)]  ; XREF OUT: 0x20001F73:byte_20001F73
  08036CAC  3978              LDRB    R1, [R7]  ; XREF OUT: 0x20001F72:byte_20001F72
  08036CAE  0918              ADDS    R1, R1, R0
  08036CB0  491E              SUBS    R1, R1, #1
  08036CB2  8C42              CMP     R4, R1
  08036CB4  78DB              BLT     loc_8036DA8  ; XREF OUT: 0x08036DA8:loc_8036DA8
  08036CB6  95F87420          LDRB.W  R2, [R5,#(byte_200010B8 - 0x20001044)]  ; XREF OUT: 0x200010B8:byte_200010B8
  08036CBA  9442              CMP     R4, R2
  08036CBC  58DA              BGE     loc_8036D70  ; XREF OUT: 0x08036D70:loc_8036D70
  08036CBE  4FF00009          MOV.W   R9, #0
  08036CC2  2022              MOVS    R2, #0x20 ; ' '
  08036CC4  4621              MOVS    R1, #0x46 ; 'F'
  08036CC6  24A8              ADD     R0, SP, #0x1B0+var_120
  08036CC8  F9F7A0FC          BL      sub_803060C  ; XREF OUT: 0x0803060C:sub_803060C
  08036CCC  452C              CMP     R4, #0x45 ; 'E'
  08036CCE  28BF              IT CS
  08036CD0  C846              MOVCS   R8, R9
  08036CD2  11D2              BCS     loc_8036CF8  ; XREF OUT: 0x08036CF8:loc_8036CF8
  08036CD4  6019              ADDS    R0, R4, R5
  08036CD6  2F30              ADDS    R0, #0x2F ; '/'
  08036CD8  F9F7BAFC          BL      sub_8030650  ; XREF OUT: 0x08030650:sub_8030650
  08036CDC  0128              CMP     R0, #1
  08036CDE  14BF              ITE NE
  08036CE0  4FF00108          MOVNE.W R8, #1
  08036CE4  4FF00208          MOVEQ.W R8, #2
  08036CE8  06E0              B       loc_8036CF8  ; XREF OUT: 0x08036CF8:loc_8036CF8
loc_8036CF4:
  ; XREF IN: 0x08036D40(Code_Near_Jump)
  08036CF4  9DF80490          LDRB.W  R9, [SP,#0x1B0+var_1AC]
loc_8036CF8:
  ; XREF IN: 0x08036CD2(Code_Near_Jump), 0x08036CE8(Code_Near_Jump)
  08036CF8  08EB040A          ADD.W   R10, R8, R4
  08036CFC  AAEB0900          SUB.W   R0, R10, R9
  08036D00  5FFA80FB          UXTB.W  R11, R0
  08036D04  0BEB0500          ADD.W   R0, R11, R5
  08036D08  90F82E00          LDRB.W  R0, [R0,#0x2E]
  08036D0C  24A9              ADD     R1, SP, #0x1B0+var_120
  08036D0E  09F80100          STRB.W  R0, [R9,R1]
  08036D12  09F10100          ADD.W   R0, R9, #1
  08036D16  8DF80400          STRB.W  R0, [SP,#0x1B0+var_1AC]
  08036D1A  0020              MOVS    R0, #0
  08036D1C  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08036D1E  0023              MOVS    R3, #0
  08036D20  9DF80420          LDRB.W  R2, [SP,#0x1B0+var_1AC]
  08036D24  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08036D28  F9F72EF8          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08036D2C  C0B2              UXTB    R0, R0
  08036D2E  8528              CMP     R0, #0x85
  08036D30  24BF              ITT CS
  08036D32  A9F10100          SUBCS.W R0, R9, #1
  08036D36  5FFA80F9          UXTBCS.W R9, R0
  08036D3A  02D2              BCS     loc_8036D42  ; XREF OUT: 0x08036D42:loc_8036D42
  08036D3C  BBF1010F          CMP.W   R11, #1
  08036D40  D8DA              BGE     loc_8036CF4  ; XREF OUT: 0x08036CF4:loc_8036CF4
loc_8036D42:
  ; XREF IN: 0x08036D3A(Code_Near_Jump)
  08036D42  09F10100          ADD.W   R0, R9, #1
  08036D46  AAEB0901          SUB.W   R1, R10, R9
  08036D4A  7970              STRB    R1, [R7,#(byte_20001F73 - 0x20001F72)]  ; XREF OUT: 0x20001F73:byte_20001F73
  08036D4C  C0B2              UXTB    R0, R0
  08036D4E  0028              CMP     R0, #0
  08036D50  00F03B81          BEQ.W   loc_8036FCA  ; XREF OUT: 0x08036FCA:loc_8036FCA
  08036D54  12A9              ADD     R1, SP, #0x1B0+var_168
  08036D56  421E              SUBS    R2, R0, #1
  08036D58  0346              MOV     R3, R0
loc_8036D5A:
  ; XREF IN: 0x08036D6C(Code_Near_Jump)
  08036D5A  D2B2              UXTB    R2, R2
  08036D5C  0DF1900C          ADD.W   R12, SP, #0x1B0+var_120
  08036D60  12F80CC0          LDRB.W  R12, [R2,R12]
  08036D64  01F801CB          STRB.W  R12, [R1],#1
  08036D68  521E              SUBS    R2, R2, #1
  08036D6A  5B1E              SUBS    R3, R3, #1
  08036D6C  F5D1              BNE     loc_8036D5A  ; XREF OUT: 0x08036D5A:loc_8036D5A
  08036D6E  2CE1              B       loc_8036FCA  ; XREF OUT: 0x08036FCA:loc_8036FCA
loc_8036D70:
  ; XREF IN: 0x08036CBC(Code_Near_Jump)
  08036D70  0DF10D01          ADD.W   R1, SP, #0x1B0+var_1A4+1
  08036D74  0091              STR     R1, [SP,#0x1B0+var_1B0]
  08036D76  8423              MOVS    R3, #0x84
  08036D78  4019              ADDS    R0, R0, R5
  08036D7A  00F12E01          ADD.W   R1, R0, #0x2E ; '.'
  08036D7E  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08036D82  F9F701F8          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08036D86  9DF80D00          LDRB.W  R0, [SP,#0x1B0+var_1A4+1]
  08036D8A  0028              CMP     R0, #0
  08036D8C  00F01D81          BEQ.W   loc_8036FCA  ; XREF OUT: 0x08036FCA:loc_8036FCA
  08036D90  12A9              ADD     R1, SP, #0x1B0+var_168
  08036D92  7A78              LDRB    R2, [R7,#(byte_20001F73 - 0x20001F72)]  ; XREF OUT: 0x20001F73:byte_20001F73
  08036D94  5219              ADDS    R2, R2, R5
  08036D96  0346              MOV     R3, R0
loc_8036D98:
  ; XREF IN: 0x08036DA4(Code_Near_Jump)
  08036D98  92F82EC0          LDRB.W  R12, [R2,#0x2E]
  08036D9C  01F801CB          STRB.W  R12, [R1],#1
  08036DA0  521C              ADDS    R2, R2, #1
  08036DA2  5B1E              SUBS    R3, R3, #1
  08036DA4  F8D1              BNE     loc_8036D98  ; XREF OUT: 0x08036D98:loc_8036D98
  08036DA6  10E1              B       loc_8036FCA  ; XREF OUT: 0x08036FCA:loc_8036FCA
loc_8036DA8:
  ; XREF IN: 0x08036CB4(Code_Near_Jump)
  08036DA8  A042              CMP     R0, R4
  08036DAA  C0F2EB80          BLT.W   loc_8036F84  ; XREF OUT: 0x08036F84:loc_8036F84
  08036DAE  012C              CMP     R4, #1
  08036DB0  C0F2CB80          BLT.W   loc_8036F4A  ; XREF OUT: 0x08036F4A:loc_8036F4A
  08036DB4  022C              CMP     R4, #2
  08036DB6  08DB              BLT     loc_8036DCA  ; XREF OUT: 0x08036DCA:loc_8036DCA
  08036DB8  6019              ADDS    R0, R4, R5
  08036DBA  2C30              ADDS    R0, #0x2C ; ','
  08036DBC  F9F748FC          BL      sub_8030650  ; XREF OUT: 0x08030650:sub_8030650
  08036DC0  0128              CMP     R0, #1
  08036DC2  08BF              IT EQ
  08036DC4  4FF00208          MOVEQ.W R8, #2
  08036DC8  01D0              BEQ     loc_8036DCE  ; XREF OUT: 0x08036DCE:loc_8036DCE
loc_8036DCA:
  ; XREF IN: 0x08036DB6(Code_Near_Jump)
  08036DCA  4FF00108          MOV.W   R8, #1
loc_8036DCE:
  ; XREF IN: 0x08036DC8(Code_Near_Jump)
  08036DCE  A4EB0800          SUB.W   R0, R4, R8
  08036DD2  7870              STRB    R0, [R7,#(byte_20001F73 - 0x20001F72)]  ; XREF OUT: 0x20001F73:byte_20001F73
  08036DD4  0DF10D01          ADD.W   R1, SP, #0x1B0+var_1A4+1
  08036DD8  0091              STR     R1, [SP,#0x1B0+var_1B0]
  08036DDA  8423              MOVS    R3, #0x84
  08036DDC  3978              LDRB    R1, [R7]  ; XREF OUT: 0x20001F72:byte_20001F72
  08036DDE  08EB0102          ADD.W   R2, R8, R1
  08036DE2  D2B2              UXTB    R2, R2
  08036DE4  C0B2              UXTB    R0, R0
  08036DE6  4019              ADDS    R0, R0, R5
  08036DE8  00F12E01          ADD.W   R1, R0, #0x2E ; '.'
  08036DEC  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08036DF0  F8F7CAFF          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08036DF4  9DF80D00          LDRB.W  R0, [SP,#0x1B0+var_1A4+1]
  08036DF8  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F72:byte_20001F72
  08036DFA  0021              MOVS    R1, #0
  08036DFC  12AA              ADD     R2, SP, #0x1B0+var_168
  08036DFE  7B78              LDRB    R3, [R7,#(byte_20001F73 - 0x20001F72)]  ; XREF OUT: 0x20001F73:byte_20001F73
  08036E00  5C19              ADDS    R4, R3, R5
  08036E02  02E0              B       loc_8036E0A  ; XREF OUT: 0x08036E0A:loc_8036E0A
loc_8036E04:
  ; XREF IN: 0x08036E22(Code_Near_Jump)
  08036E04  491C              ADDS    R1, R1, #1
  08036E06  641C              ADDS    R4, R4, #1
  08036E08  5B1C              ADDS    R3, R3, #1
loc_8036E0A:
  ; XREF IN: 0x08036E02(Code_Near_Jump)
  08036E0A  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001F72:byte_20001F72
  08036E0C  8142              CMP     R1, R0
  08036E0E  09DA              BGE     loc_8036E24  ; XREF OUT: 0x08036E24:loc_8036E24
  08036E10  94F82EC0          LDRB.W  R12, [R4,#0x2E]
  08036E14  02F801CB          STRB.W  R12, [R2],#1
  08036E18  95F874C0          LDRB.W  R12, [R5,#(byte_200010B8 - 0x20001044)]  ; XREF OUT: 0x200010B8:byte_200010B8
  08036E1C  ACF1010C          SUB.W   R12, R12, #1
  08036E20  6345              CMP     R3, R12
  08036E22  EFDB              BLT     loc_8036E04  ; XREF OUT: 0x08036E04:loc_8036E04
loc_8036E24:
  ; XREF IN: 0x08036E0E(Code_Near_Jump)
  08036E24  4FF00009          MOV.W   R9, #0
  08036E28  12AC              ADD     R4, SP, #0x1B0+var_168
  08036E2A  DFF8A0AB          LDR.W   R10, =unk_20001C00  ; XREF OUT: 0x080379CC:off_80379CC, 0x20001C00:unk_20001C00
  08036E2E  88B3              CBZ     R0, loc_8036E94  ; XREF OUT: 0x08036E94:loc_8036E94
loc_8036E30:
  ; XREF IN: 0x08036E92(Code_Near_Jump)
  08036E30  2046              MOV     R0, R4
  08036E32  F9F70DFC          BL      sub_8030650  ; XREF OUT: 0x08030650:sub_8030650
  08036E36  0128              CMP     R0, #1
  08036E38  14D1              BNE     loc_8036E64  ; XREF OUT: 0x08036E64:loc_8036E64
  08036E3A  0020              MOVS    R0, #0
  08036E3C  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08036E3E  0023              MOVS    R3, #0
  08036E40  0222              MOVS    R2, #2
  08036E42  2146              MOV     R1, R4
  08036E44  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08036E48  F8F79EFF          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08036E4C  8AF80100          STRB.W  R0, [R10,#1]
  08036E50  2078              LDRB    R0, [R4]
  08036E52  8AF80000          STRB.W  R0, [R10]
  08036E56  0020              MOVS    R0, #0
  08036E58  8AF80300          STRB.W  R0, [R10,#3]
  08036E5C  6078              LDRB    R0, [R4,#1]
  08036E5E  8AF80200          STRB.W  R0, [R10,#2]
  08036E62  0DE0              B       loc_8036E80  ; XREF OUT: 0x08036E80:loc_8036E80
loc_8036E64:
  ; XREF IN: 0x08036E38(Code_Near_Jump)
  08036E64  0020              MOVS    R0, #0
  08036E66  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08036E68  0023              MOVS    R3, #0
  08036E6A  0122              MOVS    R2, #1
  08036E6C  2146              MOV     R1, R4
  08036E6E  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08036E72  F8F789FF          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08036E76  8AF80100          STRB.W  R0, [R10,#1]
  08036E7A  2078              LDRB    R0, [R4]
  08036E7C  8AF80000          STRB.W  R0, [R10]
loc_8036E80:
  ; XREF IN: 0x08036E62(Code_Near_Jump)
  08036E80  09F10100          ADD.W   R0, R9, #1
  08036E84  5FFA80F9          UXTB.W  R9, R0
  08036E88  0AF1020A          ADD.W   R10, R10, #2
  08036E8C  641C              ADDS    R4, R4, #1
  08036E8E  3978              LDRB    R1, [R7]  ; XREF OUT: 0x20001F72:byte_20001F72
  08036E90  8945              CMP     R9, R1
  08036E92  CDD3              BCC     loc_8036E30  ; XREF OUT: 0x08036E30:loc_8036E30
loc_8036E94:
  ; XREF IN: 0x08036E2E(Code_Near_Jump)
  08036E94  0020              MOVS    R0, #0
  08036E96  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08036E98  0023              MOVS    R3, #0
  08036E9A  4246              MOV     R2, R8
  08036E9C  12A9              ADD     R1, SP, #0x1B0+var_168
  08036E9E  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08036EA2  F8F771FF          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08036EA6  C4B2              UXTB    R4, R0
  08036EA8  12A8              ADD     R0, SP, #0x1B0+var_168
  08036EAA  08EB0007          ADD.W   R7, R8, R0
  08036EAE  3846              MOV     R0, R7
  08036EB0  F9F7CEFB          BL      sub_8030650  ; XREF OUT: 0x08030650:sub_8030650
  08036EB4  0128              CMP     R0, #1
  08036EB6  0CBF              ITE EQ
  08036EB8  4FF00208          MOVEQ.W R8, #2
  08036EBC  4FF00108          MOVNE.W R8, #1
  08036EC0  0020              MOVS    R0, #0
  08036EC2  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08036EC4  0023              MOVS    R3, #0
  08036EC6  4246              MOV     R2, R8
  08036EC8  3946              MOV     R1, R7
  08036ECA  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08036ECE  F8F75BFF          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08036ED2  0146              MOV     R1, R0
  08036ED4  0998              LDR     R0, [SP,#0x1B0+var_18C]
  08036ED6  C078              LDRB    R0, [R0,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08036ED8  0128              CMP     R0, #1
  08036EDA  02D0              BEQ     loc_8036EE2  ; XREF OUT: 0x08036EE2:loc_8036EE2
  08036EDC  0228              CMP     R0, #2
  08036EDE  09D0              BEQ     loc_8036EF4  ; XREF OUT: 0x08036EF4:loc_8036EF4
  08036EE0  19E0              B       loc_8036F16  ; XREF OUT: 0x08036F16:loc_8036F16
loc_8036EE2:
  ; XREF IN: 0x08036EDA(Code_Near_Jump)
  08036EE2  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08036EE4  0223              MOVS    R3, #2
  08036EE6  CAB2              UXTB    R2, R1
  08036EE8  9DF81100          LDRB.W  R0, [SP,#0x1B0+var_19F]
  08036EEC  9DF81310          LDRB.W  R1, [SP,#0x1B0+var_19E+1]
  08036EF0  0918              ADDS    R1, R1, R0
  08036EF2  09E0              B       loc_8036F08  ; XREF OUT: 0x08036F08:loc_8036F08
loc_8036EF4:
  ; XREF IN: 0x08036EDE(Code_Near_Jump)
  08036EF4  0020              MOVS    R0, #0
  08036EF6  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08036EF8  9DF81300          LDRB.W  R0, [SP,#0x1B0+var_19E+1]
  08036EFC  831C              ADDS    R3, R0, #2
  08036EFE  DBB2              UXTB    R3, R3
  08036F00  CAB2              UXTB    R2, R1
  08036F02  9DF81100          LDRB.W  R0, [SP,#0x1B0+var_19F]
  08036F06  411E              SUBS    R1, R0, #1
loc_8036F08:
  ; XREF IN: 0x08036EF2(Code_Near_Jump)
  08036F08  C9B2              UXTB    R1, R1
  08036F0A  9DF81000          LDRB.W  R0, [SP,#0x1B0+var_1A0]
  08036F0E  2018              ADDS    R0, R4, R0
  08036F10  C0B2              UXTB    R0, R0
  08036F12  F8F769FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8036F16:
  ; XREF IN: 0x08036EE0(Code_Near_Jump)
  08036F16  0DF10D00          ADD.W   R0, SP, #0x1B0+var_1A4+1
  08036F1A  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08036F1C  8423              MOVS    R3, #0x84
  08036F1E  09F10102          ADD.W   R2, R9, #1
  08036F22  D2B2              UXTB    R2, R2
  08036F24  12A9              ADD     R1, SP, #0x1B0+var_168
  08036F26  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08036F2A  F8F72DFF          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08036F2E  0020              MOVS    R0, #0
  08036F30  0190              STR     R0, [SP,#0x1B0+var_1AC]
  08036F32  9DF91100          LDRSB.W R0, [SP,#0x1B0+var_19F]
  08036F36  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08036F38  04AB              ADD     R3, SP, #0x1B0+var_1A0
  08036F3A  9DF80D20          LDRB.W  R2, [SP,#0x1B0+var_1A4+1]
  08036F3E  12A9              ADD     R1, SP, #0x1B0+var_168
  08036F40  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08036F44  CDF72CFE          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  08036F48  4AE0              B       loc_8036FE0  ; XREF OUT: 0x08036FE0:loc_8036FE0
loc_8036F4A:
  ; XREF IN: 0x08036DB0(Code_Near_Jump)
  08036F4A  0020              MOVS    R0, #0
  08036F4C  7870              STRB    R0, [R7,#(byte_20001F73 - 0x20001F72)]  ; XREF OUT: 0x20001F73:byte_20001F73
  08036F4E  0DF10D00          ADD.W   R0, SP, #0x1B0+var_1A4+1
  08036F52  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08036F54  8423              MOVS    R3, #0x84
  08036F56  95F87420          LDRB.W  R2, [R5,#(byte_200010B8 - 0x20001044)]  ; XREF OUT: 0x200010B8:byte_200010B8
  08036F5A  05F12E01          ADD.W   R1, R5, #0x2E ; '.'
  08036F5E  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08036F62  F8F711FF          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08036F66  9DF80D00          LDRB.W  R0, [SP,#0x1B0+var_1A4+1]
  08036F6A  70B3              CBZ     R0, loc_8036FCA  ; XREF OUT: 0x08036FCA:loc_8036FCA
  08036F6C  12A9              ADD     R1, SP, #0x1B0+var_168
  08036F6E  7A78              LDRB    R2, [R7,#(byte_20001F73 - 0x20001F72)]  ; XREF OUT: 0x20001F73:byte_20001F73
  08036F70  5219              ADDS    R2, R2, R5
  08036F72  0346              MOV     R3, R0
loc_8036F74:
  ; XREF IN: 0x08036F80(Code_Near_Jump)
  08036F74  92F82EC0          LDRB.W  R12, [R2,#0x2E]
  08036F78  01F801CB          STRB.W  R12, [R1],#1
  08036F7C  521C              ADDS    R2, R2, #1
  08036F7E  5B1E              SUBS    R3, R3, #1
  08036F80  F8D1              BNE     loc_8036F74  ; XREF OUT: 0x08036F74:loc_8036F74
  08036F82  22E0              B       loc_8036FCA  ; XREF OUT: 0x08036FCA:loc_8036FCA
loc_8036F84:
  ; XREF IN: 0x08036DAA(Code_Near_Jump)
  08036F84  0DF10D01          ADD.W   R1, SP, #0x1B0+var_1A4+1
  08036F88  0091              STR     R1, [SP,#0x1B0+var_1B0]
  08036F8A  8423              MOVS    R3, #0x84
  08036F8C  95F87420          LDRB.W  R2, [R5,#(byte_200010B8 - 0x20001044)]  ; XREF OUT: 0x200010B8:byte_200010B8
  08036F90  4019              ADDS    R0, R0, R5
  08036F92  00F12E01          ADD.W   R1, R0, #0x2E ; '.'
  08036F96  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08036F9A  F8F7F5FE          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08036F9E  9DF80D00          LDRB.W  R0, [SP,#0x1B0+var_1A4+1]
  08036FA2  4FF00009          MOV.W   R9, #0
  08036FA6  12A9              ADD     R1, SP, #0x1B0+var_168
  08036FA8  7A78              LDRB    R2, [R7,#(byte_20001F73 - 0x20001F72)]  ; XREF OUT: 0x20001F73:byte_20001F73
  08036FAA  5319              ADDS    R3, R2, R5
  08036FAC  03E0              B       loc_8036FB6  ; XREF OUT: 0x08036FB6:loc_8036FB6
loc_8036FAE:
  ; XREF IN: 0x08036FC4(Code_Near_Jump)
  08036FAE  09F10109          ADD.W   R9, R9, #1
  08036FB2  521C              ADDS    R2, R2, #1
  08036FB4  5B1C              ADDS    R3, R3, #1
loc_8036FB6:
  ; XREF IN: 0x08036FAC(Code_Near_Jump)
  08036FB6  8145              CMP     R9, R0
  08036FB8  07DA              BGE     loc_8036FCA  ; XREF OUT: 0x08036FCA:loc_8036FCA
  08036FBA  93F82EE0          LDRB.W  LR, [R3,#0x2E]
  08036FBE  01F801EB          STRB.W  LR, [R1],#1
  08036FC2  452A              CMP     R2, #0x45 ; 'E'
  08036FC4  F3D1              BNE     loc_8036FAE  ; XREF OUT: 0x08036FAE:loc_8036FAE
  08036FC6  09F10100          ADD.W   R0, R9, #1
loc_8036FCA:
  ; XREF IN: 0x08036D50(Code_Near_Jump), 0x08036D6E(Code_Near_Jump), 0x08036D8C(Code_Near_Jump), 0x08036DA6(Code_Near_Jump), 0x08036F6A(Code_Near_Jump), 0x08036F82(Code_Near_Jump), 0x08036FB8(Code_Near_Jump)
  08036FCA  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F72:byte_20001F72
  08036FCC  7878              LDRB    R0, [R7,#(byte_20001F73 - 0x20001F72)]  ; XREF OUT: 0x20001F73:byte_20001F73
  08036FCE  0190              STR     R0, [SP,#0x1B0+var_1AC]
  08036FD0  0094              STR     R4, [SP,#0x1B0+var_1B0]
  08036FD2  3B78              LDRB    R3, [R7]  ; XREF OUT: 0x20001F72:byte_20001F72
  08036FD4  12AA              ADD     R2, SP, #0x1B0+var_168
  08036FD6  9DF81410          LDRB.W  R1, [SP,#0x1B0+var_19C]
  08036FDA  04A8              ADD     R0, SP, #0x1B0+var_1A0
  08036FDC  03F080F9          BL      sub_803A2E0  ; XREF OUT: 0x0803A2E0:sub_803A2E0
loc_8036FE0:
  ; XREF IN: 0x08036C5C(Code_Near_Jump), 0x08036C64(Code_Near_Jump), 0x08036F48(Code_Near_Jump)
  08036FE0  307C              LDRB    R0, [R6,#(byte_20001129 - 0x20001119)]  ; XREF OUT: 0x20001129:byte_20001129
  08036FE2  1328              CMP     R0, #0x13
  08036FE4  0CBF              ITE EQ
  08036FE6  2924              MOVEQ   R4, #0x29 ; ')'
  08036FE8  2A24              MOVNE   R4, #0x2A ; '*'
  08036FEA  AB20              MOVS    R0, #0xAB
  08036FEC  8DF81000          STRB.W  R0, [SP,#0x1B0+var_1A0]
  08036FF0  0F20              MOVS    R0, #0xF
  08036FF2  8DF81100          STRB.W  R0, [SP,#0x1B0+var_19F]
  08036FF6  1B20              MOVS    R0, #0x1B
  08036FF8  8DF81200          STRB.W  R0, [SP,#0x1B0+var_19E]
  08036FFC  1220              MOVS    R0, #0x12
  08036FFE  8DF81300          STRB.W  R0, [SP,#0x1B0+var_19E+1]
  08037002  0720              MOVS    R0, #7
  08037004  8DF81400          STRB.W  R0, [SP,#0x1B0+var_19C]
  08037008  0120              MOVS    R0, #1
  0803700A  8DF81D00          STRB.W  R0, [SP,#0x1B0+var_193]
  0803700E  0020              MOVS    R0, #0
  08037010  8DF81C00          STRB.W  R0, [SP,#0x1B0+var_194]
  08037014  CDA0              ADR     R0, unk_803734C  ; XREF OUT: 0x0803734C:unk_803734C
  08037016  0690              STR     R0, [SP,#0x1B0+var_198]
  08037018  0020              MOVS    R0, #0
  0803701A  0190              STR     R0, [SP,#0x1B0+var_1AC]
  0803701C  0090              STR     R0, [SP,#0x1B0+var_1B0]
  0803701E  0023              MOVS    R3, #0
  08037020  05AA              ADD     R2, SP, #0x1B0+var_19C
  08037022  2146              MOV     R1, R4
  08037024  04A8              ADD     R0, SP, #0x1B0+var_1A0
  08037026  03F038FD          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  0803702A  C9A4              ADR     R4, unk_8037350  ; XREF OUT: 0x08037350:unk_8037350
  0803702C  0221              MOVS    R1, #2
  0803702E  2046              MOV     R0, R4
  08037030  F8F77AFE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08037034  8DF81C00          STRB.W  R0, [SP,#0x1B0+var_194]
  08037038  0694              STR     R4, [SP,#0x1B0+var_198]
  0803703A  0021              MOVS    R1, #0
  0803703C  0091              STR     R1, [SP,#0x1B0+var_1B0]
  0803703E  0B46              MOV     R3, R1
  08037040  0246              MOV     R2, R0
  08037042  0699              LDR     R1, [SP,#0x1B0+var_198]
  08037044  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08037048  F8F79EFE          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803704C  9DF81010          LDRB.W  R1, [SP,#0x1B0+var_1A0]
  08037050  9DF81220          LDRB.W  R2, [SP,#0x1B0+var_19E]
  08037054  01EB5201          ADD.W   R1, R1, R2,LSR#1
  08037058  C0B2              UXTB    R0, R0
  0803705A  A1EB5000          SUB.W   R0, R1, R0,LSR#1
  0803705E  8DF80C00          STRB.W  R0, [SP,#0x1B0+var_1A4]
  08037062  0120              MOVS    R0, #1
  08037064  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08037066  9DF81430          LDRB.W  R3, [SP,#0x1B0+var_19C]
  0803706A  9DF91120          LDRSB.W R2, [SP,#0x1B0+var_19F]
  0803706E  03A9              ADD     R1, SP, #0x1B0+var_1A4
  08037070  0698              LDR     R0, [SP,#0x1B0+var_198]
  08037072  CDF77DFF          BL      sub_8004F70  ; XREF OUT: 0x08004F70:sub_8004F70
  08037076  0998              LDR     R0, [SP,#0x1B0+var_18C]
  08037078  4079              LDRB    R0, [R0,#(byte_20001070 - 0x2000106B)]  ; XREF OUT: 0x20001070:byte_20001070
  0803707A  4006              LSLS    R0, R0, #0x19
  0803707C  4CBF              ITE MI
  0803707E  0320              MOVMI   R0, #3
  08037080  0720              MOVPL   R0, #7
  08037082  8DF80800          STRB.W  R0, [SP,#0x1B0+var_1A8]
  08037086  0998              LDR     R0, [SP,#0x1B0+var_18C]
  08037088  8078              LDRB    R0, [R0,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  0803708A  0228              CMP     R0, #2
  0803708C  00F09B81          BEQ.W   loc_80373C6  ; XREF OUT: 0x080373C6:loc_80373C6
  08037090  3220              MOVS    R0, #0x32 ; '2'
  08037092  8DF81200          STRB.W  R0, [SP,#0x1B0+var_19E]
  08037096  1820              MOVS    R0, #0x18
  08037098  8DF81300          STRB.W  R0, [SP,#0x1B0+var_19E+1]
  0803709C  0027              MOVS    R7, #0
  0803709E  4FF0010A          MOV.W   R10, #1
  080370A2  2C46              MOV     R4, R5
  080370A4  0FF2E068          ADR.W   R8, loc_8037788  ; XREF OUT: 0x08037788:loc_8037788
loc_80370A8:
  ; XREF IN: 0x080373C4(Code_Near_Jump)
  080370A8  9DF81300          LDRB.W  R0, [SP,#0x1B0+var_19E+1]
  080370AC  411E              SUBS    R1, R0, #1
  080370AE  7943              MULS    R1, R7
  080370B0  2231              ADDS    R1, #0x22 ; '"'
  080370B2  8DF81110          STRB.W  R1, [SP,#0x1B0+var_19F]
  080370B6  032F              CMP     R7, #3
  080370B8  04BF              ITT EQ
  080370BA  401C              ADDEQ   R0, R0, #1
  080370BC  8DF81300          STRBEQ.W R0, [SP,#0x1B0+var_19E+1]
  080370C0  4FF00009          MOV.W   R9, #0
loc_80370C4:
  ; XREF IN: 0x080373BA(Code_Near_Jump)
  080370C4  9DF81200          LDRB.W  R0, [SP,#0x1B0+var_19E]
  080370C8  401E              SUBS    R0, R0, #1
  080370CA  09FB00F0          MUL.W   R0, R9, R0
  080370CE  8DF81000          STRB.W  R0, [SP,#0x1B0+var_1A0]
  080370D2  9DF81000          LDRB.W  R0, [SP,#0x1B0+var_1A0]
  080370D6  401C              ADDS    R0, R0, #1
  080370D8  8DF82000          STRB.W  R0, [SP,#0x1B0+var_190]
  080370DC  9DF81100          LDRB.W  R0, [SP,#0x1B0+var_19F]
  080370E0  801D              ADDS    R0, R0, #6
  080370E2  8DF82100          STRB.W  R0, [SP,#0x1B0+var_18F]
  080370E6  3020              MOVS    R0, #0x30 ; '0'
  080370E8  8DF82200          STRB.W  R0, [SP,#0x1B0+var_18E]
  080370EC  0C20              MOVS    R0, #0xC
  080370EE  8DF82300          STRB.W  R0, [SP,#0x1B0+var_18D]
  080370F2  0120              MOVS    R0, #1
  080370F4  8DF81D00          STRB.W  R0, [SP,#0x1B0+var_193]
  080370F8  04F2750B          ADDW    R11, R4, #0x75 ; 'u'
  080370FC  0422              MOVS    R2, #4
  080370FE  5946              MOV     R1, R11
  08037100  0FF29060          ADR.W   R0, aAb12; "AB12"  ; XREF OUT: 0x08037794:aAb12
  08037104  09F0E2FE          BL      sub_8040ECC  ; XREF OUT: 0x08040ECC:sub_8040ECC
  08037108  F8B9              CBNZ    R0, loc_803714A  ; XREF OUT: 0x0803714A:loc_803714A
  0803710A  2621              MOVS    R1, #0x26 ; '&'
  0803710C  04A8              ADD     R0, SP, #0x1B0+var_1A0
  0803710E  03F0BDF9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08037112  2022              MOVS    R2, #0x20 ; ' '
  08037114  0921              MOVS    R1, #9
  08037116  0AA8              ADD     R0, SP, #0x1B0+var_188
  08037118  F9F778FA          BL      sub_803060C  ; XREF OUT: 0x0803060C:sub_803060C
  0803711C  0922              MOVS    R2, #9
  0803711E  4146              MOV     R1, R8
  08037120  0AA8              ADD     R0, SP, #0x1B0+var_188
  08037122  09F0E9FE          BL      sub_8040EF8  ; XREF OUT: 0x08040EF8:sub_8040EF8
  08037126  0720              MOVS    R0, #7
  08037128  8DF81400          STRB.W  R0, [SP,#0x1B0+var_19C]
  0803712C  0921              MOVS    R1, #9
  0803712E  4046              MOV     R0, R8
  08037130  09F018FF          BL      sub_8040F64  ; XREF OUT: 0x08040F64:sub_8040F64
  08037134  8DF81C00          STRB.W  R0, [SP,#0x1B0+var_194]
  08037138  CDF81880          STR.W   R8, [SP,#0x1B0+var_198]
  0803713C  0020              MOVS    R0, #0
  0803713E  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08037140  0023              MOVS    R3, #0
  08037142  9DF81C20          LDRB.W  R2, [SP,#0x1B0+var_194]
  08037146  4146              MOV     R1, R8
  08037148  2BE0              B       loc_80371A2  ; XREF OUT: 0x080371A2:loc_80371A2
loc_803714A:
  ; XREF IN: 0x08037108(Code_Near_Jump)
  0803714A  0422              MOVS    R2, #4
  0803714C  5946              MOV     R1, R11
  0803714E  0FF24C60          ADR.W   R0, aAb12_0; "ab12"  ; XREF OUT: 0x0803779C:aAb12_0
  08037152  09F0BBFE          BL      sub_8040ECC  ; XREF OUT: 0x08040ECC:sub_8040ECC
  08037156  0028              CMP     R0, #0
  08037158  40F0DE80          BNE.W   loc_8037318  ; XREF OUT: 0x08037318:loc_8037318
  0803715C  2621              MOVS    R1, #0x26 ; '&'
  0803715E  04A8              ADD     R0, SP, #0x1B0+var_1A0
  08037160  03F094F9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08037164  2022              MOVS    R2, #0x20 ; ' '
  08037166  0921              MOVS    R1, #9
  08037168  0AA8              ADD     R0, SP, #0x1B0+var_188
  0803716A  F9F74FFA          BL      sub_803060C  ; XREF OUT: 0x0803060C:sub_803060C
  0803716E  0922              MOVS    R2, #9
  08037170  0FF23061          ADR.W   R1, loc_80377A4  ; XREF OUT: 0x080377A4:loc_80377A4
  08037174  0AA8              ADD     R0, SP, #0x1B0+var_188
  08037176  09F0BFFE          BL      sub_8040EF8  ; XREF OUT: 0x08040EF8:sub_8040EF8
  0803717A  0720              MOVS    R0, #7
  0803717C  8DF81400          STRB.W  R0, [SP,#0x1B0+var_19C]
  08037180  0921              MOVS    R1, #9
  08037182  0FF22060          ADR.W   R0, loc_80377A4  ; XREF OUT: 0x080377A4:loc_80377A4
  08037186  09F0EDFE          BL      sub_8040F64  ; XREF OUT: 0x08040F64:sub_8040F64
  0803718A  8DF81C00          STRB.W  R0, [SP,#0x1B0+var_194]
  0803718E  0FF21460          ADR.W   R0, loc_80377A4  ; XREF OUT: 0x080377A4:loc_80377A4
  08037192  0690              STR     R0, [SP,#0x1B0+var_198]
  08037194  0020              MOVS    R0, #0
  08037196  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08037198  0023              MOVS    R3, #0
  0803719A  9DF81C20          LDRB.W  R2, [SP,#0x1B0+var_194]
  0803719E  0FF20461          ADR.W   R1, loc_80377A4  ; XREF OUT: 0x080377A4:loc_80377A4
loc_80371A2:
  ; XREF IN: 0x08037148(Code_Near_Jump)
  080371A2  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  080371A6  F8F7EFFD          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  080371AA  0221              MOVS    R1, #2
  080371AC  8DF81C10          STRB.W  R1, [SP,#0x1B0+var_194]
  080371B0  0AA9              ADD     R1, SP, #0x1B0+var_188
  080371B2  0691              STR     R1, [SP,#0x1B0+var_198]
  080371B4  9DF82010          LDRB.W  R1, [SP,#0x1B0+var_190]
  080371B8  9DF82220          LDRB.W  R2, [SP,#0x1B0+var_18E]
  080371BC  01EB5201          ADD.W   R1, R1, R2,LSR#1
  080371C0  C0B2              UXTB    R0, R0
  080371C2  A1EB5000          SUB.W   R0, R1, R0,LSR#1
  080371C6  8DF80C00          STRB.W  R0, [SP,#0x1B0+var_1A4]
  080371CA  9DF80C00          LDRB.W  R0, [SP,#0x1B0+var_1A4]
  080371CE  8DF82000          STRB.W  R0, [SP,#0x1B0+var_190]
  080371D2  0020              MOVS    R0, #0
  080371D4  0190              STR     R0, [SP,#0x1B0+var_1AC]
  080371D6  9DF92100          LDRSB.W R0, [SP,#0x1B0+var_18F]
  080371DA  0090              STR     R0, [SP,#0x1B0+var_1B0]
  080371DC  08AB              ADD     R3, SP, #0x1B0+var_190
  080371DE  9DF81C20          LDRB.W  R2, [SP,#0x1B0+var_194]
  080371E2  0699              LDR     R1, [SP,#0x1B0+var_198]
  080371E4  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  080371E8  CDF7DAFC          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  080371EC  0120              MOVS    R0, #1
  080371EE  8DF81C00          STRB.W  R0, [SP,#0x1B0+var_194]
  080371F2  0DF12A00          ADD.W   R0, SP, #0x1B0+var_186
  080371F6  0690              STR     R0, [SP,#0x1B0+var_198]
  080371F8  0020              MOVS    R0, #0
  080371FA  0090              STR     R0, [SP,#0x1B0+var_1B0]
  080371FC  0023              MOVS    R3, #0
  080371FE  0122              MOVS    R2, #1
  08037200  0DF12A01          ADD.W   R1, SP, #0x1B0+var_186
  08037204  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08037208  F8F7BEFD          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803720C  9DF80C10          LDRB.W  R1, [SP,#0x1B0+var_1A4]
  08037210  4018              ADDS    R0, R0, R1
  08037212  8DF80C00          STRB.W  R0, [SP,#0x1B0+var_1A4]
  08037216  9DF80C00          LDRB.W  R0, [SP,#0x1B0+var_1A4]
  0803721A  8DF82000          STRB.W  R0, [SP,#0x1B0+var_190]
  0803721E  0020              MOVS    R0, #0
  08037220  0190              STR     R0, [SP,#0x1B0+var_1AC]
  08037222  9DF92100          LDRSB.W R0, [SP,#0x1B0+var_18F]
  08037226  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08037228  08AB              ADD     R3, SP, #0x1B0+var_190
  0803722A  9DF81C20          LDRB.W  R2, [SP,#0x1B0+var_194]
  0803722E  0699              LDR     R1, [SP,#0x1B0+var_198]
  08037230  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08037234  CDF7B4FC          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  08037238  0220              MOVS    R0, #2
  0803723A  8DF81C00          STRB.W  R0, [SP,#0x1B0+var_194]
  0803723E  0DF12B00          ADD.W   R0, SP, #0x1B0+var_185
  08037242  0690              STR     R0, [SP,#0x1B0+var_198]
  08037244  0020              MOVS    R0, #0
  08037246  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08037248  0346              MOV     R3, R0
  0803724A  0222              MOVS    R2, #2
  0803724C  0DF12B01          ADD.W   R1, SP, #0x1B0+var_185
  08037250  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08037254  F8F798FD          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08037258  9DF80C10          LDRB.W  R1, [SP,#0x1B0+var_1A4]
  0803725C  4018              ADDS    R0, R0, R1
  0803725E  8DF80C00          STRB.W  R0, [SP,#0x1B0+var_1A4]
  08037262  9DF80C00          LDRB.W  R0, [SP,#0x1B0+var_1A4]
  08037266  8DF82000          STRB.W  R0, [SP,#0x1B0+var_190]
  0803726A  0020              MOVS    R0, #0
  0803726C  0090              STR     R0, [SP,#0x1B0+var_1B0]
  0803726E  9DF81430          LDRB.W  R3, [SP,#0x1B0+var_19C]
  08037272  9DF92120          LDRSB.W R2, [SP,#0x1B0+var_18F]
  08037276  08A9              ADD     R1, SP, #0x1B0+var_190
  08037278  0698              LDR     R0, [SP,#0x1B0+var_198]
  0803727A  CDF779FE          BL      sub_8004F70  ; XREF OUT: 0x08004F70:sub_8004F70
  0803727E  0120              MOVS    R0, #1
  08037280  8DF81C00          STRB.W  R0, [SP,#0x1B0+var_194]
  08037284  0DF12D00          ADD.W   R0, SP, #0x1B0+var_183
  08037288  0690              STR     R0, [SP,#0x1B0+var_198]
  0803728A  0020              MOVS    R0, #0
  0803728C  0090              STR     R0, [SP,#0x1B0+var_1B0]
  0803728E  0346              MOV     R3, R0
  08037290  0122              MOVS    R2, #1
  08037292  0DF12D01          ADD.W   R1, SP, #0x1B0+var_183
  08037296  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  0803729A  F8F775FD          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803729E  9DF80C10          LDRB.W  R1, [SP,#0x1B0+var_1A4]
  080372A2  4018              ADDS    R0, R0, R1
  080372A4  8DF80C00          STRB.W  R0, [SP,#0x1B0+var_1A4]
  080372A8  9DF80C00          LDRB.W  R0, [SP,#0x1B0+var_1A4]
  080372AC  8DF82000          STRB.W  R0, [SP,#0x1B0+var_190]
  080372B0  0020              MOVS    R0, #0
  080372B2  0190              STR     R0, [SP,#0x1B0+var_1AC]
  080372B4  9DF92100          LDRSB.W R0, [SP,#0x1B0+var_18F]
  080372B8  0090              STR     R0, [SP,#0x1B0+var_1B0]
  080372BA  08AB              ADD     R3, SP, #0x1B0+var_190
  080372BC  9DF81C20          LDRB.W  R2, [SP,#0x1B0+var_194]
  080372C0  0699              LDR     R1, [SP,#0x1B0+var_198]
  080372C2  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  080372C6  CDF76BFC          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  080372CA  0220              MOVS    R0, #2
  080372CC  8DF81C00          STRB.W  R0, [SP,#0x1B0+var_194]
  080372D0  0DF12E00          ADD.W   R0, SP, #0x1B0+var_182
  080372D4  0690              STR     R0, [SP,#0x1B0+var_198]
  080372D6  0020              MOVS    R0, #0
  080372D8  0090              STR     R0, [SP,#0x1B0+var_1B0]
  080372DA  0346              MOV     R3, R0
  080372DC  0222              MOVS    R2, #2
  080372DE  0DF12E01          ADD.W   R1, SP, #0x1B0+var_182
  080372E2  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  080372E6  F8F74FFD          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  080372EA  9DF80C10          LDRB.W  R1, [SP,#0x1B0+var_1A4]
  080372EE  4018              ADDS    R0, R0, R1
  080372F0  8DF80C00          STRB.W  R0, [SP,#0x1B0+var_1A4]
  080372F4  9DF80C00          LDRB.W  R0, [SP,#0x1B0+var_1A4]
  080372F8  8DF82000          STRB.W  R0, [SP,#0x1B0+var_190]
  080372FC  0020              MOVS    R0, #0
  080372FE  0190              STR     R0, [SP,#0x1B0+var_1AC]
  08037300  9DF92100          LDRSB.W R0, [SP,#0x1B0+var_18F]
  08037304  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08037306  08AB              ADD     R3, SP, #0x1B0+var_190
  08037308  9DF81C20          LDRB.W  R2, [SP,#0x1B0+var_194]
  0803730C  0699              LDR     R1, [SP,#0x1B0+var_198]
  0803730E  9DF81400          LDRB.W  R0, [SP,#0x1B0+var_19C]
  08037312  CDF745FC          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  08037316  32E0              B       loc_803737E  ; XREF OUT: 0x0803737E:loc_803737E
loc_8037318:
  ; XREF IN: 0x08037158(Code_Near_Jump)
  08037318  0222              MOVS    R2, #2
  0803731A  5946              MOV     R1, R11
  0803731C  B6A0              ADR     R0, unk_80375F8  ; XREF OUT: 0x080375F8:unk_80375F8
  0803731E  09F0D5FD          BL      sub_8040ECC  ; XREF OUT: 0x08040ECC:sub_8040ECC
  08037322  B8B9              CBNZ    R0, loc_8037354  ; XREF OUT: 0x08037354:loc_8037354
  08037324  DFF8DC0C          LDR.W   R0, =unk_804CE64  ; XREF OUT: 0x08038004:off_8038004, 0x0804CE64:unk_804CE64
  08037328  0D90              STR     R0, [SP,#0x1B0+var_17C]
  0803732A  2621              MOVS    R1, #0x26 ; '&'
  0803732C  04A8              ADD     R0, SP, #0x1B0+var_1A0
  0803732E  03F0ADF8          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08037332  0023              MOVS    R3, #0
  08037334  0D9A              LDR     R2, [SP,#0x1B0+var_17C]
  08037336  9DF81100          LDRB.W  R0, [SP,#0x1B0+var_19F]
  0803733A  C11D              ADDS    R1, R0, #7
  0803733C  C9B2              UXTB    R1, R1
  0803733E  9DF81000          LDRB.W  R0, [SP,#0x1B0+var_1A0]
  08037342  1430              ADDS    R0, #0x14
  08037344  C0B2              UXTB    R0, R0
  08037346  04F097FE          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  0803734A  18E0              B       loc_803737E  ; XREF OUT: 0x0803737E:loc_803737E
loc_8037354:
  ; XREF IN: 0x08037322(Code_Near_Jump)
  08037354  9DF80800          LDRB.W  R0, [SP,#0x1B0+var_1A8]
  08037358  8DF81400          STRB.W  R0, [SP,#0x1B0+var_19C]
  0803735C  0821              MOVS    R1, #8
  0803735E  5846              MOV     R0, R11
  08037360  F8F7E2FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08037364  8DF81C00          STRB.W  R0, [SP,#0x1B0+var_194]
  08037368  CDF818B0          STR.W   R11, [SP,#0x1B0+var_198]
  0803736C  2621              MOVS    R1, #0x26 ; '&'
  0803736E  04A8              ADD     R0, SP, #0x1B0+var_1A0
  08037370  03F08CF8          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08037374  0022              MOVS    R2, #0
  08037376  05A9              ADD     R1, SP, #0x1B0+var_19C
  08037378  08A8              ADD     R0, SP, #0x1B0+var_190
  0803737A  03F02BF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_803737E:
  ; XREF IN: 0x08037316(Code_Near_Jump), 0x0803734A(Code_Near_Jump)
  0803737E  307C              LDRB    R0, [R6,#(byte_20001129 - 0x20001119)]  ; XREF OUT: 0x20001129:byte_20001129
  08037380  8245              CMP     R10, R0
  08037382  13D1              BNE     loc_80373AC  ; XREF OUT: 0x080373AC:loc_80373AC
  08037384  0120              MOVS    R0, #1
  08037386  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08037388  9DF81300          LDRB.W  R0, [SP,#0x1B0+var_19E+1]
  0803738C  831E              SUBS    R3, R0, #2
  0803738E  DBB2              UXTB    R3, R3
  08037390  9DF81200          LDRB.W  R0, [SP,#0x1B0+var_19E]
  08037394  821E              SUBS    R2, R0, #2
  08037396  D2B2              UXTB    R2, R2
  08037398  9DF81100          LDRB.W  R0, [SP,#0x1B0+var_19F]
  0803739C  411C              ADDS    R1, R0, #1
  0803739E  C9B2              UXTB    R1, R1
  080373A0  9DF81000          LDRB.W  R0, [SP,#0x1B0+var_1A0]
  080373A4  401C              ADDS    R0, R0, #1
  080373A6  C0B2              UXTB    R0, R0
  080373A8  F8F71EFC          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_80373AC:
  ; XREF IN: 0x08037382(Code_Near_Jump)
  080373AC  09F10109          ADD.W   R9, R9, #1
  080373B0  0834              ADDS    R4, #8
  080373B2  0AF1010A          ADD.W   R10, R10, #1
  080373B6  B9F1030F          CMP.W   R9, #3
  080373BA  FFF683AE          BLT.W   loc_80370C4  ; XREF OUT: 0x080370C4:loc_80370C4
  080373BE  7F1C              ADDS    R7, R7, #1
  080373C0  042F              CMP     R7, #4
  080373C2  6BDA              BGE     loc_803749C  ; XREF OUT: 0x0803749C:loc_803749C
  080373C4  70E6              B       loc_80370A8  ; XREF OUT: 0x080370A8:loc_80370A8
loc_80373C6:
  ; XREF IN: 0x0803708C(Code_Near_Jump)
  080373C6  0027              MOVS    R7, #0
  080373C8  0DF13808          ADD.W   R8, SP, #0x1B0+var_178
  080373CC  0DF1D80A          ADD.W   R10, SP, #0x1B0+var_D8
  080373D0  2224              MOVS    R4, #0x22 ; '"'
loc_80373D2:
  ; XREF IN: 0x0803749A(Code_Near_Jump)
  080373D2  1820              MOVS    R0, #0x18
  080373D4  8DF81300          STRB.W  R0, [SP,#0x1B0+var_19E+1]
  080373D8  8DF81140          STRB.W  R4, [SP,#0x1B0+var_19F]
  080373DC  032F              CMP     R7, #3
  080373DE  04BF              ITT EQ
  080373E0  1920              MOVEQ   R0, #0x19
  080373E2  8DF81300          STRBEQ.W R0, [SP,#0x1B0+var_19E+1]
  080373E6  4FF00009          MOV.W   R9, #0
loc_80373EA:
  ; XREF IN: 0x08037492(Code_Near_Jump)
  080373EA  9DF81200          LDRB.W  R0, [SP,#0x1B0+var_19E]
  080373EE  401E              SUBS    R0, R0, #1
  080373F0  09FB00F0          MUL.W   R0, R9, R0
  080373F4  8DF81000          STRB.W  R0, [SP,#0x1B0+var_1A0]
  080373F8  B9F1030F          CMP.W   R9, #3
  080373FC  0CBF              ITE EQ
  080373FE  2520              MOVEQ   R0, #0x25 ; '%'
  08037400  2620              MOVNE   R0, #0x26 ; '&'
  08037402  8DF81200          STRB.W  R0, [SP,#0x1B0+var_19E]
  08037406  9DF81000          LDRB.W  R0, [SP,#0x1B0+var_1A0]
  0803740A  401C              ADDS    R0, R0, #1
  0803740C  8DF82000          STRB.W  R0, [SP,#0x1B0+var_190]
  08037410  9DF81100          LDRB.W  R0, [SP,#0x1B0+var_19F]
  08037414  801D              ADDS    R0, R0, #6
  08037416  8DF82100          STRB.W  R0, [SP,#0x1B0+var_18F]
  0803741A  9DF81200          LDRB.W  R0, [SP,#0x1B0+var_19E]
  0803741E  801E              SUBS    R0, R0, #2
  08037420  8DF82200          STRB.W  R0, [SP,#0x1B0+var_18E]
  08037424  0C20              MOVS    R0, #0xC
  08037426  8DF82300          STRB.W  R0, [SP,#0x1B0+var_18D]
  0803742A  0320              MOVS    R0, #3
  0803742C  8DF81400          STRB.W  R0, [SP,#0x1B0+var_19C]
  08037430  0120              MOVS    R0, #1
  08037432  8DF81D00          STRB.W  R0, [SP,#0x1B0+var_193]
  08037436  8DF81C00          STRB.W  R0, [SP,#0x1B0+var_194]
  0803743A  CDF818A0          STR.W   R10, [SP,#0x1B0+var_198]
  0803743E  2621              MOVS    R1, #0x26 ; '&'
  08037440  04A8              ADD     R0, SP, #0x1B0+var_1A0
  08037442  03F023F8          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08037446  0022              MOVS    R2, #0
  08037448  05A9              ADD     R1, SP, #0x1B0+var_19C
  0803744A  08A8              ADD     R0, SP, #0x1B0+var_190
  0803744C  03F0C2F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08037450  98F80000          LDRB.W  R0, [R8]
  08037454  317C              LDRB    R1, [R6,#(byte_20001129 - 0x20001119)]  ; XREF OUT: 0x20001129:byte_20001129
  08037456  8842              CMP     R0, R1
  08037458  13D1              BNE     loc_8037482  ; XREF OUT: 0x08037482:loc_8037482
  0803745A  0120              MOVS    R0, #1
  0803745C  0090              STR     R0, [SP,#0x1B0+var_1B0]
  0803745E  9DF81300          LDRB.W  R0, [SP,#0x1B0+var_19E+1]
  08037462  831E              SUBS    R3, R0, #2
  08037464  DBB2              UXTB    R3, R3
  08037466  9DF81200          LDRB.W  R0, [SP,#0x1B0+var_19E]
  0803746A  821E              SUBS    R2, R0, #2
  0803746C  D2B2              UXTB    R2, R2
  0803746E  9DF81100          LDRB.W  R0, [SP,#0x1B0+var_19F]
  08037472  411C              ADDS    R1, R0, #1
  08037474  C9B2              UXTB    R1, R1
  08037476  9DF81000          LDRB.W  R0, [SP,#0x1B0+var_1A0]
  0803747A  401C              ADDS    R0, R0, #1
  0803747C  C0B2              UXTB    R0, R0
  0803747E  F8F7B3FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_8037482:
  ; XREF IN: 0x08037458(Code_Near_Jump)
  08037482  09F10109          ADD.W   R9, R9, #1
  08037486  0AF1020A          ADD.W   R10, R10, #2
  0803748A  08F10108          ADD.W   R8, R8, #1
  0803748E  B9F1040F          CMP.W   R9, #4
  08037492  AADB              BLT     loc_80373EA  ; XREF OUT: 0x080373EA:loc_80373EA
  08037494  7F1C              ADDS    R7, R7, #1
  08037496  1734              ADDS    R4, #0x17
  08037498  042F              CMP     R7, #4
  0803749A  9ADB              BLT     loc_80373D2  ; XREF OUT: 0x080373D2:loc_80373D2
loc_803749C:
  ; XREF IN: 0x080373C2(Code_Near_Jump)
  0803749C  9320              MOVS    R0, #0x93
  0803749E  8DF81000          STRB.W  R0, [SP,#0x1B0+var_1A0]
  080374A2  2220              MOVS    R0, #0x22 ; '"'
  080374A4  8DF81100          STRB.W  R0, [SP,#0x1B0+var_19F]
  080374A8  3520              MOVS    R0, #0x35 ; '5'
  080374AA  8DF81200          STRB.W  R0, [SP,#0x1B0+var_19E]
  080374AE  5E20              MOVS    R0, #0x5E ; '^'
  080374B0  8DF81300          STRB.W  R0, [SP,#0x1B0+var_19E+1]
  080374B4  2621              MOVS    R1, #0x26 ; '&'
  080374B6  04A8              ADD     R0, SP, #0x1B0+var_1A0
  080374B8  02F0E8FF          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  080374BC  0020              MOVS    R0, #0
  080374BE  8DF81E00          STRB.W  R0, [SP,#0x1B0+var_192]
  080374C2  95F8D500          LDRB.W  R0, [R5,#(byte_20001119 - 0x20001044)]  ; XREF OUT: 0x20001119:byte_20001119
  080374C6  0006              LSLS    R0, R0, #0x18
  080374C8  7DD5              BPL     loc_80375C6  ; XREF OUT: 0x080375C6:loc_80375C6
  080374CA  0120              MOVS    R0, #1
  080374CC  8DF81D00          STRB.W  R0, [SP,#0x1B0+var_193]
  080374D0  05F2D607          ADDW    R7, R5, #0xD6
  080374D4  0322              MOVS    R2, #3
  080374D6  3946              MOV     R1, R7
  080374D8  A6A0              ADR     R0, loc_8037774  ; XREF OUT: 0x08037774:loc_8037774
  080374DA  F9F703FE          BL      sub_80310E4  ; XREF OUT: 0x080310E4:sub_80310E4
  080374DE  08B9              CBNZ    R0, loc_80374E4  ; XREF OUT: 0x080374E4:loc_80374E4
  080374E0  0320              MOVS    R0, #3
  080374E2  0CE0              B       loc_80374FE  ; XREF OUT: 0x080374FE:loc_80374FE
loc_80374E4:
  ; XREF IN: 0x080374DE(Code_Near_Jump)
  080374E4  0322              MOVS    R2, #3
  080374E6  3946              MOV     R1, R7
  080374E8  A4A0              ADR     R0, loc_803777C  ; XREF OUT: 0x0803777C:loc_803777C
  080374EA  F9F7FBFD          BL      sub_80310E4  ; XREF OUT: 0x080310E4:sub_80310E4
  080374EE  08B9              CBNZ    R0, loc_80374F4  ; XREF OUT: 0x080374F4:loc_80374F4
  080374F0  0320              MOVS    R0, #3
  080374F2  04E0              B       loc_80374FE  ; XREF OUT: 0x080374FE:loc_80374FE
loc_80374F4:
  ; XREF IN: 0x080374EE(Code_Near_Jump)
  080374F4  707B              LDRB    R0, [R6,#(byte_20001126 - 0x20001119)]  ; XREF OUT: 0x20001126:byte_20001126
  080374F6  0028              CMP     R0, #0
  080374F8  14BF              ITE NE
  080374FA  0320              MOVNE   R0, #3
  080374FC  0720              MOVEQ   R0, #7
loc_80374FE:
  ; XREF IN: 0x080374E2(Code_Near_Jump), 0x080374F2(Code_Near_Jump)
  080374FE  8DF81400          STRB.W  R0, [SP,#0x1B0+var_19C]
  08037502  95F8D500          LDRB.W  R0, [R5,#(byte_20001119 - 0x20001044)]  ; XREF OUT: 0x20001119:byte_20001119
  08037506  8006              LSLS    R0, R0, #0x1A
  08037508  27D5              BPL     loc_803755A  ; XREF OUT: 0x0803755A:loc_803755A
  0803750A  9320              MOVS    R0, #0x93
  0803750C  8DF81000          STRB.W  R0, [SP,#0x1B0+var_1A0]
  08037510  2220              MOVS    R0, #0x22 ; '"'
  08037512  8DF81100          STRB.W  R0, [SP,#0x1B0+var_19F]
  08037516  3520              MOVS    R0, #0x35 ; '5'
  08037518  8DF81200          STRB.W  R0, [SP,#0x1B0+var_19E]
  0803751C  1820              MOVS    R0, #0x18
  0803751E  8DF81300          STRB.W  R0, [SP,#0x1B0+var_19E+1]
  08037522  0621              MOVS    R1, #6
  08037524  3846              MOV     R0, R7
  08037526  F8F7FFFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803752A  8DF81C00          STRB.W  R0, [SP,#0x1B0+var_194]
  0803752E  0697              STR     R7, [SP,#0x1B0+var_198]
  08037530  0020              MOVS    R0, #0
  08037532  0190              STR     R0, [SP,#0x1B0+var_1AC]
  08037534  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08037536  0023              MOVS    R3, #0
  08037538  05AA              ADD     R2, SP, #0x1B0+var_19C
  0803753A  2621              MOVS    R1, #0x26 ; '&'
  0803753C  04A8              ADD     R0, SP, #0x1B0+var_1A0
  0803753E  03F0ACFA          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  08037542  307C              LDRB    R0, [R6,#(byte_20001129 - 0x20001119)]  ; XREF OUT: 0x20001129:byte_20001129
  08037544  1428              CMP     R0, #0x14
  08037546  3ED1              BNE     loc_80375C6  ; XREF OUT: 0x080375C6:loc_80375C6
  08037548  0120              MOVS    R0, #1
  0803754A  0090              STR     R0, [SP,#0x1B0+var_1B0]
  0803754C  1623              MOVS    R3, #0x16
  0803754E  3322              MOVS    R2, #0x33 ; '3'
  08037550  2321              MOVS    R1, #0x23 ; '#'
  08037552  9420              MOVS    R0, #0x94
  08037554  F8F748FB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08037558  35E0              B       loc_80375C6  ; XREF OUT: 0x080375C6:loc_80375C6
loc_803755A:
  ; XREF IN: 0x08037508(Code_Near_Jump)
  0803755A  307C              LDRB    R0, [R6,#(byte_20001129 - 0x20001119)]  ; XREF OUT: 0x20001129:byte_20001129
  0803755C  1428              CMP     R0, #0x14
  0803755E  0CBF              ITE EQ
  08037560  2924              MOVEQ   R4, #0x29 ; ')'
  08037562  2A24              MOVNE   R4, #0x2A ; '*'
  08037564  9620              MOVS    R0, #0x96
  08037566  8DF81000          STRB.W  R0, [SP,#0x1B0+var_1A0]
  0803756A  2420              MOVS    R0, #0x24 ; '$'
  0803756C  8DF81100          STRB.W  R0, [SP,#0x1B0+var_19F]
  08037570  2F20              MOVS    R0, #0x2F ; '/'
  08037572  8DF81200          STRB.W  R0, [SP,#0x1B0+var_19E]
  08037576  1520              MOVS    R0, #0x15
  08037578  8DF81300          STRB.W  R0, [SP,#0x1B0+var_19E+1]
  0803757C  0621              MOVS    R1, #6
  0803757E  3846              MOV     R0, R7
  08037580  F8F7D2FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08037584  0246              MOV     R2, R0
  08037586  05F1D601          ADD.W   R1, R5, #0xD6
  0803758A  CCA0              ADR     R0, unk_80378BC  ; XREF OUT: 0x080378BC:unk_80378BC
  0803758C  09F09EFC          BL      sub_8040ECC  ; XREF OUT: 0x08040ECC:sub_8040ECC
  08037590  48B9              CBNZ    R0, loc_80375A6  ; XREF OUT: 0x080375A6:loc_80375A6
  08037592  DFF8980D          LDR.W   R0, =unk_804CDE4  ; XREF OUT: 0x0803832C:off_803832C, 0x0804CDE4:unk_804CDE4
  08037596  0D90              STR     R0, [SP,#0x1B0+var_17C]
  08037598  0520              MOVS    R0, #5
  0803759A  0190              STR     R0, [SP,#0x1B0+var_1AC]
  0803759C  0220              MOVS    R0, #2
  0803759E  0090              STR     R0, [SP,#0x1B0+var_1B0]
  080375A0  0DAB              ADD     R3, SP, #0x1B0+var_17C
  080375A2  0022              MOVS    R2, #0
  080375A4  0BE0              B       loc_80375BE  ; XREF OUT: 0x080375BE:loc_80375BE
loc_80375A6:
  ; XREF IN: 0x08037590(Code_Near_Jump)
  080375A6  0621              MOVS    R1, #6
  080375A8  3846              MOV     R0, R7
  080375AA  F8F7BDFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080375AE  8DF81C00          STRB.W  R0, [SP,#0x1B0+var_194]
  080375B2  0697              STR     R7, [SP,#0x1B0+var_198]
  080375B4  0020              MOVS    R0, #0
  080375B6  0190              STR     R0, [SP,#0x1B0+var_1AC]
  080375B8  0090              STR     R0, [SP,#0x1B0+var_1B0]
  080375BA  0023              MOVS    R3, #0
  080375BC  05AA              ADD     R2, SP, #0x1B0+var_19C
loc_80375BE:
  ; XREF IN: 0x080375A4(Code_Near_Jump)
  080375BE  2146              MOV     R1, R4
  080375C0  04A8              ADD     R0, SP, #0x1B0+var_1A0
  080375C2  03F06AFA          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
loc_80375C6:
  ; XREF IN: 0x080374C8(Code_Near_Jump), 0x08037546(Code_Near_Jump), 0x08037558(Code_Near_Jump)
  080375C6  95F8D500          LDRB.W  R0, [R5,#(byte_20001119 - 0x20001044)]  ; XREF OUT: 0x20001119:byte_20001119
  080375CA  4006              LSLS    R0, R0, #0x19
  080375CC  40F17F80          BPL.W   loc_80376CE  ; XREF OUT: 0x080376CE:loc_80376CE
  080375D0  0120              MOVS    R0, #1
  080375D2  8DF81D00          STRB.W  R0, [SP,#0x1B0+var_193]
  080375D6  05F2DC07          ADDW    R7, R5, #0xDC
  080375DA  0322              MOVS    R2, #3
  080375DC  3946              MOV     R1, R7
  080375DE  65A0              ADR     R0, loc_8037774  ; XREF OUT: 0x08037774:loc_8037774
  080375E0  F9F780FD          BL      sub_80310E4  ; XREF OUT: 0x080310E4:sub_80310E4
  080375E4  70B1              CBZ     R0, loc_8037604  ; XREF OUT: 0x08037604:loc_8037604
  080375E6  0322              MOVS    R2, #3
  080375E8  3946              MOV     R1, R7
  080375EA  64A0              ADR     R0, loc_803777C  ; XREF OUT: 0x0803777C:loc_803777C
  080375EC  F9F77AFD          BL      sub_80310E4  ; XREF OUT: 0x080310E4:sub_80310E4
  080375F0  20B9              CBNZ    R0, loc_80375FC  ; XREF OUT: 0x080375FC:loc_80375FC
  080375F2  0320              MOVS    R0, #3
  080375F4  07E0              B       loc_8037606  ; XREF OUT: 0x08037606:loc_8037606
loc_80375FC:
  ; XREF IN: 0x080375F0(Code_Near_Jump)
  080375FC  B07B              LDRB    R0, [R6,#(byte_20001127 - 0x20001119)]  ; XREF OUT: 0x20001127:byte_20001127
  080375FE  08B1              CBZ     R0, loc_8037604  ; XREF OUT: 0x08037604:loc_8037604
  08037600  0320              MOVS    R0, #3
  08037602  00E0              B       loc_8037606  ; XREF OUT: 0x08037606:loc_8037606
loc_8037604:
  ; XREF IN: 0x080375E4(Code_Near_Jump), 0x080375FE(Code_Near_Jump)
  08037604  0720              MOVS    R0, #7
loc_8037606:
  ; XREF IN: 0x080375F4(Code_Near_Jump), 0x08037602(Code_Near_Jump)
  08037606  8DF81400          STRB.W  R0, [SP,#0x1B0+var_19C]
  0803760A  95F8D500          LDRB.W  R0, [R5,#(byte_20001119 - 0x20001044)]  ; XREF OUT: 0x20001119:byte_20001119
  0803760E  C006              LSLS    R0, R0, #0x1B
  08037610  27D5              BPL     loc_8037662  ; XREF OUT: 0x08037662:loc_8037662
  08037612  9320              MOVS    R0, #0x93
  08037614  8DF81000          STRB.W  R0, [SP,#0x1B0+var_1A0]
  08037618  3920              MOVS    R0, #0x39 ; '9'
  0803761A  8DF81100          STRB.W  R0, [SP,#0x1B0+var_19F]
  0803761E  3520              MOVS    R0, #0x35 ; '5'
  08037620  8DF81200          STRB.W  R0, [SP,#0x1B0+var_19E]
  08037624  1820              MOVS    R0, #0x18
  08037626  8DF81300          STRB.W  R0, [SP,#0x1B0+var_19E+1]
  0803762A  0621              MOVS    R1, #6
  0803762C  3846              MOV     R0, R7
  0803762E  F8F77BFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08037632  8DF81C00          STRB.W  R0, [SP,#0x1B0+var_194]
  08037636  0697              STR     R7, [SP,#0x1B0+var_198]
  08037638  0020              MOVS    R0, #0
  0803763A  0190              STR     R0, [SP,#0x1B0+var_1AC]
  0803763C  0090              STR     R0, [SP,#0x1B0+var_1B0]
  0803763E  0023              MOVS    R3, #0
  08037640  05AA              ADD     R2, SP, #0x1B0+var_19C
  08037642  2621              MOVS    R1, #0x26 ; '&'
  08037644  04A8              ADD     R0, SP, #0x1B0+var_1A0
  08037646  03F028FA          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  0803764A  307C              LDRB    R0, [R6,#(byte_20001129 - 0x20001119)]  ; XREF OUT: 0x20001129:byte_20001129
  0803764C  1528              CMP     R0, #0x15
  0803764E  3ED1              BNE     loc_80376CE  ; XREF OUT: 0x080376CE:loc_80376CE
  08037650  0120              MOVS    R0, #1
  08037652  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08037654  1623              MOVS    R3, #0x16
  08037656  3322              MOVS    R2, #0x33 ; '3'
  08037658  3A21              MOVS    R1, #0x3A ; ':'
  0803765A  9420              MOVS    R0, #0x94
  0803765C  F8F7C4FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08037660  35E0              B       loc_80376CE  ; XREF OUT: 0x080376CE:loc_80376CE
loc_8037662:
  ; XREF IN: 0x08037610(Code_Near_Jump)
  08037662  307C              LDRB    R0, [R6,#(byte_20001129 - 0x20001119)]  ; XREF OUT: 0x20001129:byte_20001129
  08037664  1528              CMP     R0, #0x15
  08037666  0CBF              ITE EQ
  08037668  2924              MOVEQ   R4, #0x29 ; ')'
  0803766A  2A24              MOVNE   R4, #0x2A ; '*'
  0803766C  9620              MOVS    R0, #0x96
  0803766E  8DF81000          STRB.W  R0, [SP,#0x1B0+var_1A0]
  08037672  3B20              MOVS    R0, #0x3B ; ';'
  08037674  8DF81100          STRB.W  R0, [SP,#0x1B0+var_19F]
  08037678  2F20              MOVS    R0, #0x2F ; '/'
  0803767A  8DF81200          STRB.W  R0, [SP,#0x1B0+var_19E]
  0803767E  1520              MOVS    R0, #0x15
  08037680  8DF81300          STRB.W  R0, [SP,#0x1B0+var_19E+1]
  08037684  0621              MOVS    R1, #6
  08037686  3846              MOV     R0, R7
  08037688  F8F74EFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803768C  8DF81C00          STRB.W  R0, [SP,#0x1B0+var_194]
  08037690  0697              STR     R7, [SP,#0x1B0+var_198]
  08037692  0020              MOVS    R0, #0
  08037694  0190              STR     R0, [SP,#0x1B0+var_1AC]
  08037696  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08037698  0023              MOVS    R3, #0
  0803769A  05AA              ADD     R2, SP, #0x1B0+var_19C
  0803769C  2146              MOV     R1, R4
  0803769E  04A8              ADD     R0, SP, #0x1B0+var_1A0
  080376A0  03F0FBF9          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  080376A4  95F8D500          LDRB.W  R0, [R5,#(byte_20001119 - 0x20001044)]  ; XREF OUT: 0x20001119:byte_20001119
  080376A8  0007              LSLS    R0, R0, #0x1C
  080376AA  10D5              BPL     loc_80376CE  ; XREF OUT: 0x080376CE:loc_80376CE
  080376AC  9820              MOVS    R0, #0x98
  080376AE  8DF81000          STRB.W  R0, [SP,#0x1B0+var_1A0]
  080376B2  4020              MOVS    R0, #0x40 ; '@'
  080376B4  8DF81100          STRB.W  R0, [SP,#0x1B0+var_19F]
  080376B8  0020              MOVS    R0, #0
  080376BA  ADF81200          STRH.W  R0, [SP,#0x1B0+var_19E]
  080376BE  DFF8700C          LDR.W   R0, =unk_804CE44  ; XREF OUT: 0x08038330:off_8038330, 0x0804CE44:unk_804CE44
  080376C2  0D90              STR     R0, [SP,#0x1B0+var_17C]
  080376C4  0022              MOVS    R2, #0
  080376C6  0DA9              ADD     R1, SP, #0x1B0+var_17C
  080376C8  04A8              ADD     R0, SP, #0x1B0+var_1A0
  080376CA  03F03EF8          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_80376CE:
  ; XREF IN: 0x080375CC(Code_Near_Jump), 0x0803764E(Code_Near_Jump), 0x08037660(Code_Near_Jump), 0x080376AA(Code_Near_Jump)
  080376CE  307C              LDRB    R0, [R6,#(byte_20001129 - 0x20001119)]  ; XREF OUT: 0x20001129:byte_20001129
  080376D0  1628              CMP     R0, #0x16
  080376D2  0CBF              ITE EQ
  080376D4  2921              MOVEQ   R1, #0x29 ; ')'
  080376D6  2A21              MOVNE   R1, #0x2A ; '*'
  080376D8  0998              LDR     R0, [SP,#0x1B0+var_18C]
  080376DA  8078              LDRB    R0, [R0,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  080376DC  0228              CMP     R0, #2
  080376DE  06D1              BNE     loc_80376EE  ; XREF OUT: 0x080376EE:loc_80376EE
  080376E0  F07B              LDRB    R0, [R6,#(byte_20001128 - 0x20001119)]  ; XREF OUT: 0x20001128:byte_20001128
  080376E2  20B1              CBZ     R0, loc_80376EE  ; XREF OUT: 0x080376EE:loc_80376EE
  080376E4  0220              MOVS    R0, #2
  080376E6  8DF81C00          STRB.W  R0, [SP,#0x1B0+var_194]
  080376EA  BAA0              ADR     R0, unk_80379D4  ; XREF OUT: 0x080379D4:unk_80379D4
  080376EC  03E0              B       loc_80376F6  ; XREF OUT: 0x080376F6:loc_80376F6
loc_80376EE:
  ; XREF IN: 0x080376DE(Code_Near_Jump), 0x080376E2(Code_Near_Jump)
  080376EE  0320              MOVS    R0, #3
  080376F0  8DF81C00          STRB.W  R0, [SP,#0x1B0+var_194]
  080376F4  B8A0              ADR     R0, loc_80379D8  ; XREF OUT: 0x080379D8:loc_80379D8
loc_80376F6:
  ; XREF IN: 0x080376EC(Code_Near_Jump)
  080376F6  0690              STR     R0, [SP,#0x1B0+var_198]
  080376F8  9620              MOVS    R0, #0x96
  080376FA  8DF81000          STRB.W  R0, [SP,#0x1B0+var_1A0]
  080376FE  5220              MOVS    R0, #0x52 ; 'R'
  08037700  8DF81100          STRB.W  R0, [SP,#0x1B0+var_19F]
  08037704  2F20              MOVS    R0, #0x2F ; '/'
  08037706  8DF81200          STRB.W  R0, [SP,#0x1B0+var_19E]
  0803770A  1520              MOVS    R0, #0x15
  0803770C  8DF81300          STRB.W  R0, [SP,#0x1B0+var_19E+1]
  08037710  0320              MOVS    R0, #3
  08037712  8DF81400          STRB.W  R0, [SP,#0x1B0+var_19C]
  08037716  0120              MOVS    R0, #1
  08037718  8DF81D00          STRB.W  R0, [SP,#0x1B0+var_193]
  0803771C  0020              MOVS    R0, #0
  0803771E  0190              STR     R0, [SP,#0x1B0+var_1AC]
  08037720  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08037722  0023              MOVS    R3, #0
  08037724  05AA              ADD     R2, SP, #0x1B0+var_19C
  08037726  04A8              ADD     R0, SP, #0x1B0+var_1A0
  08037728  03F0B7F9          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  0803772C  0420              MOVS    R0, #4
  0803772E  0290              STR     R0, [SP,#0x1B0+var_1A8]
  08037730  0D20              MOVS    R0, #0xD
  08037732  0190              STR     R0, [SP,#0x1B0+var_1AC]
  08037734  DFF8000C          LDR.W   R0, =unk_804BDCC  ; XREF OUT: 0x08038338:off_8038338, 0x0804BDCC:unk_804BDCC
  08037738  0090              STR     R0, [SP,#0x1B0+var_1B0]
  0803773A  1523              MOVS    R3, #0x15
  0803773C  2F22              MOVS    R2, #0x2F ; '/'
  0803773E  6921              MOVS    R1, #0x69 ; 'i'
  08037740  9620              MOVS    R0, #0x96
  08037742  04F0CCFC          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  08037746  307C              LDRB    R0, [R6,#(byte_20001129 - 0x20001119)]  ; XREF OUT: 0x20001129:byte_20001129
  08037748  1728              CMP     R0, #0x17
  0803774A  0DD1              BNE     loc_8037768  ; XREF OUT: 0x08037768:loc_8037768
  0803774C  0120              MOVS    R0, #1
  0803774E  0090              STR     R0, [SP,#0x1B0+var_1B0]
  08037750  1123              MOVS    R3, #0x11
  08037752  2B22              MOVS    R2, #0x2B ; '+'
  08037754  6B21              MOVS    R1, #0x6B ; 'k'
  08037756  9820              MOVS    R0, #0x98
  08037758  F8F746FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803775C  1523              MOVS    R3, #0x15
  0803775E  2F22              MOVS    R2, #0x2F ; '/'
  08037760  6921              MOVS    R1, #0x69 ; 'i'
  08037762  9620              MOVS    R0, #0x96
  08037764  F7F74DFC          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_8037768:
  ; XREF IN: 0x0803774A(Code_Near_Jump)
  08037768  3FB0              ADD     SP, SP, #0xFC
  0803776A  BDE8F08F          POP.W   {R4-R11,PC}
off_8037770:
  ; XREF IN: 0x080369DC(Data_Read)
  08037770  F4700608          DCD a123a456b789c  ; XREF OUT: 0x080670F4:a123a456b789c
loc_8037774:
  ; XREF IN: 0x080374D8(Data_Offset), 0x080375DE(Data_Offset)
  08037774  2B2F              CMP     R7, #0x2B ; '+'
  08037776  2D00              MOVS    R5, R5
off_8037778:
  ; XREF IN: 0x080369EA(Data_Read)
  08037778  14710608          DCD unk_8067114  ; XREF OUT: 0x08067114:unk_8067114
loc_803777C:
  ; XREF IN: 0x080374E8(Data_Offset), 0x080375EA(Data_Offset)
  0803777C  434C              LDR     R4, =0x2327F9AD  ; XREF OUT: 0x0803788C:dword_803788C
  0803777E  5200              LSLS    R2, R2, #1
off_8037780:
  ; XREF IN: 0x08036A00(Data_Read)
  08037780  44100020          DCD unk_20001044  ; XREF OUT: 0x20001044:unk_20001044
off_8037784:
  ; XREF IN: 0x08036A14(Data_Read)
  08037784  5CB70508          DCD unk_805B75C  ; XREF OUT: 0x0805B75C:unk_805B75C
loc_8037788:
  ; XREF IN: 0x080370A4(Data_Offset)
  08037788  4142              NEGS    R1, R0
  0803778A  1781              STRH    R7, [R2,#8]
  0803778C  CC17              ASRS    R4, R1, #0x1F
  0803778E  3132              ADDS    R2, #0x31 ; '1'
  08037790  0000              MOVS    R0, R0
  08037792  0000              MOVS    R0, R0
aAb12:
  ; XREF IN: 0x08037100(Data_Offset)
  08037794  4142313200        DCB "AB12",0
aAb12_0:
  ; XREF IN: 0x0803714E(Data_Offset)
  0803779C  6162313200        DCB "ab12",0
loc_80377A4:
  ; XREF IN: 0x08037170(Data_Offset), 0x08037182(Data_Offset), 0x0803718E(Data_Offset), 0x0803719E(Data_Offset)
  080377A4  6162              STR     R1, [R4,#0x24]
  080377A6  1781              STRH    R7, [R2,#8]
  080377A8  CC17              ASRS    R4, R1, #0x1F
  080377AA  3132              ADDS    R2, #0x31 ; '1'
  080377AC  0000              MOVS    R0, R0
  080377AE  0000              MOVS    R0, R0
loc_80377B0:
  ; XREF IN: 0x080407CC(Data_Offset)
  080377B0  F0B5              PUSH    {R4-R7,LR}
  080377B2  99B0              SUB     SP, SP, #0x64 ; 'd'
  080377B4  02AA              ADD     R2, SP, #0x12C+var_124
  080377B6  0021              MOVS    R1, #0
  080377B8  0DF10900          ADD.W   R0, SP, #0x12C+var_123
  080377BC  08F073FE          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  080377C0  DFF8784B          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x0803833C:off_803833C, 0x20001044:unk_20001044
  080377C4  04F22705          ADDW    R5, R4, #0x27 ; '''
  080377C8  EB78              LDRB    R3, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  080377CA  A978              LDRB    R1, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  080377CC  6A78              LDRB    R2, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  080377CE  94F82760          LDRB.W  R6, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  080377D2  9DF80800          LDRB.W  R0, [SP,#0x12C+var_124]
  080377D6  DFF8687B          LDR.W   R7, =unk_805B75C  ; XREF OUT: 0x08038340:off_8038340, 0x0805B75C:unk_805B75C
  080377DA  06EB022C          ADD.W   R12, R6, R2,LSL#8
  080377DE  1FFA8CFC          UXTH.W  R12, R12
  080377E2  BCF1AD0F          CMP.W   R12, #0xAD
  080377E6  0BD3              BCC     loc_8037800  ; XREF OUT: 0x08037800:loc_8037800
  080377E8  97F8712D          LDRB.W  R2, [R7,#(byte_805C4CD - 0x805B75C)]  ; XREF OUT: 0x0805C4CD:byte_805C4CD
  080377EC  0192              STR     R2, [SP,#0x12C+var_128]
  080377EE  0091              STR     R1, [SP,#0x12C+var_12C]
  080377F0  0122              MOVS    R2, #1
  080377F2  9DF80910          LDRB.W  R1, [SP,#0x12C+var_123]
  080377F6  07EBC000          ADD.W   R0, R7, R0,LSL#3
  080377FA  D0F8740D          LDR.W   R0, [R0,#0xD74]
  080377FE  0EE0              B       loc_803781E  ; XREF OUT: 0x0803781E:loc_803781E
loc_8037800:
  ; XREF IN: 0x080377E6(Code_Near_Jump)
  08037800  06EB0222          ADD.W   R2, R6, R2,LSL#8
  08037804  02EB8206          ADD.W   R6, R2, R2,LSL#2
  08037808  07EB8606          ADD.W   R6, R7, R6,LSL#2
  0803780C  7278              LDRB    R2, [R6,#1]
  0803780E  0192              STR     R2, [SP,#0x12C+var_128]
  08037810  0091              STR     R1, [SP,#0x12C+var_12C]
  08037812  0122              MOVS    R2, #1
  08037814  9DF80910          LDRB.W  R1, [SP,#0x12C+var_123]
  08037818  06EBC000          ADD.W   R0, R6, R0,LSL#3
  0803781C  4068              LDR     R0, [R0,#4]
loc_803781E:
  ; XREF IN: 0x080377FE(Code_Near_Jump)
  0803781E  08F0CDFC          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  08037822  4F22              MOVS    R2, #0x4F ; 'O'
  08037824  2946              MOV     R1, R5
  08037826  04A8              ADD     R0, SP, #0x12C+var_11C
  08037828  F8F72EFF          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  0803782C  0020              MOVS    R0, #0
  0803782E  8DF80C00          STRB.W  R0, [SP,#0x12C+var_120]
  08037832  0F20              MOVS    R0, #0xF
  08037834  8DF80D00          STRB.W  R0, [SP,#0x12C+var_11F]
  08037838  A520              MOVS    R0, #0xA5
  0803783A  8DF80E00          STRB.W  R0, [SP,#0x12C+var_11E]
  0803783E  7120              MOVS    R0, #0x71 ; 'q'
  08037840  8DF80F00          STRB.W  R0, [SP,#0x12C+var_11D]
  08037844  04AB              ADD     R3, SP, #0x12C+var_11C
  08037846  9DF80820          LDRB.W  R2, [SP,#0x12C+var_124]
  0803784A  0421              MOVS    R1, #4
  0803784C  03A8              ADD     R0, SP, #0x12C+var_120
  0803784E  04F083FA          BL      sub_803BD58  ; XREF OUT: 0x0803BD58:sub_803BD58
  08037852  A978              LDRB    R1, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08037854  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08037856  08F0EDFC          BL      sub_8040234  ; XREF OUT: 0x08040234:sub_8040234
  0803785A  94F87500          LDRB.W  R0, [R4,#(byte_200010B9 - 0x20001044)]  ; XREF OUT: 0x200010B9:byte_200010B9
  0803785E  0228              CMP     R0, #2
  08037860  0BD1              BNE     loc_803787A  ; XREF OUT: 0x0803787A:loc_803787A
  08037862  0120              MOVS    R0, #1
  08037864  0090              STR     R0, [SP,#0x12C+var_12C]
  08037866  2323              MOVS    R3, #0x23 ; '#'
  08037868  1922              MOVS    R2, #0x19
  0803786A  1121              MOVS    R1, #0x11
  0803786C  AD20              MOVS    R0, #0xAD
  0803786E  F8F7BBF9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08037872  2723              MOVS    R3, #0x27 ; '''
  08037874  1D22              MOVS    R2, #0x1D
  08037876  0F21              MOVS    R1, #0xF
  08037878  1AE0              B       loc_80378B0  ; XREF OUT: 0x080378B0:loc_80378B0
loc_803787A:
  ; XREF IN: 0x08037860(Code_Near_Jump)
  0803787A  0328              CMP     R0, #3
  0803787C  0BD1              BNE     loc_8037896  ; XREF OUT: 0x08037896:loc_8037896
  0803787E  0120              MOVS    R0, #1
  08037880  0090              STR     R0, [SP,#0x12C+var_12C]
  08037882  2323              MOVS    R3, #0x23 ; '#'
  08037884  1922              MOVS    R2, #0x19
  08037886  3D21              MOVS    R1, #0x3D ; '='
  08037888  AD20              MOVS    R0, #0xAD
dword_803788C:
  ; XREF IN: 0x0803777C(Data_Read)
  0803788C  ADF92723          DCD 0x2327F9AD
loc_8037896:
  ; XREF IN: 0x0803787C(Code_Near_Jump)
  08037896  0428              CMP     R0, #4
  08037898  0DD1              BNE     loc_80378B6  ; XREF OUT: 0x080378B6:loc_80378B6
  0803789A  0120              MOVS    R0, #1
  0803789C  0090              STR     R0, [SP,#0x12C+var_12C]
  0803789E  1323              MOVS    R3, #0x13
  080378A0  1922              MOVS    R2, #0x19
  080378A2  6B21              MOVS    R1, #0x6B ; 'k'
  080378A4  AD20              MOVS    R0, #0xAD
  080378A6  F8F79FF9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080378AA  1723              MOVS    R3, #0x17
  080378AC  1D22              MOVS    R2, #0x1D
  080378AE  6921              MOVS    R1, #0x69 ; 'i'
loc_80378B0:
  ; XREF IN: 0x08037878(Code_Near_Jump)
  080378B0  AB20              MOVS    R0, #0xAB
  080378B2  F7F7A6FB          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_80378B6:
  ; XREF IN: 0x08037898(Code_Near_Jump)
  080378B6  19B0              ADD     SP, SP, #0x64 ; 'd'
  080378B8  F0BD              POP     {R4-R7,PC}
loc_80378C0:
  ; XREF IN: 0x080407D4(Data_Offset)
  080378C0  F0B5              PUSH    {R4-R7,LR}
  080378C2  97B0              SUB     SP, SP, #0x5C ; '\'
  080378C4  02AA              ADD     R2, SP, #0x138+var_130
  080378C6  0021              MOVS    R1, #0
  080378C8  0DF10900          ADD.W   R0, SP, #0x138+var_12F
  080378CC  08F0EBFD          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  080378D0  DFF8684A          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x0803833C:off_803833C, 0x20001044:unk_20001044
  080378D4  04F22705          ADDW    R5, R4, #0x27 ; '''
  080378D8  EB78              LDRB    R3, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  080378DA  A978              LDRB    R1, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  080378DC  6A78              LDRB    R2, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  080378DE  94F82760          LDRB.W  R6, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  080378E2  9DF80800          LDRB.W  R0, [SP,#0x138+var_130]
  080378E6  DFF8587A          LDR.W   R7, =unk_805B75C  ; XREF OUT: 0x08038340:off_8038340, 0x0805B75C:unk_805B75C
  080378EA  06EB022C          ADD.W   R12, R6, R2,LSL#8
  080378EE  1FFA8CFC          UXTH.W  R12, R12
  080378F2  BCF1AD0F          CMP.W   R12, #0xAD
  080378F6  0BD3              BCC     loc_8037910  ; XREF OUT: 0x08037910:loc_8037910
  080378F8  97F8712D          LDRB.W  R2, [R7,#(byte_805C4CD - 0x805B75C)]  ; XREF OUT: 0x0805C4CD:byte_805C4CD
  080378FC  0192              STR     R2, [SP,#0x138+var_134]
  080378FE  0091              STR     R1, [SP,#0x138+var_138]
  08037900  0122              MOVS    R2, #1
  08037902  9DF80910          LDRB.W  R1, [SP,#0x138+var_12F]
  08037906  07EBC000          ADD.W   R0, R7, R0,LSL#3
  0803790A  D0F8740D          LDR.W   R0, [R0,#0xD74]
  0803790E  0EE0              B       loc_803792E  ; XREF OUT: 0x0803792E:loc_803792E
loc_8037910:
  ; XREF IN: 0x080378F6(Code_Near_Jump)
  08037910  06EB0222          ADD.W   R2, R6, R2,LSL#8
  08037914  02EB8206          ADD.W   R6, R2, R2,LSL#2
  08037918  07EB8606          ADD.W   R6, R7, R6,LSL#2
  0803791C  7278              LDRB    R2, [R6,#1]
  0803791E  0192              STR     R2, [SP,#0x138+var_134]
  08037920  0091              STR     R1, [SP,#0x138+var_138]
  08037922  0122              MOVS    R2, #1
  08037924  9DF80910          LDRB.W  R1, [SP,#0x138+var_12F]
  08037928  06EBC000          ADD.W   R0, R6, R0,LSL#3
  0803792C  4068              LDR     R0, [R0,#4]
loc_803792E:
  ; XREF IN: 0x0803790E(Code_Near_Jump)
  0803792E  08F045FC          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  08037932  4C22              MOVS    R2, #0x4C ; 'L'
  08037934  2946              MOV     R1, R5
  08037936  04A8              ADD     R0, SP, #0x138+var_128
  08037938  F8F7A6FE          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  0803793C  0020              MOVS    R0, #0
  0803793E  8DF80C00          STRB.W  R0, [SP,#0x138+var_12C]
  08037942  0F20              MOVS    R0, #0xF
  08037944  8DF80D00          STRB.W  R0, [SP,#0x138+var_12C+1]
  08037948  A520              MOVS    R0, #0xA5
  0803794A  8DF80E00          STRB.W  R0, [SP,#0x138+var_12C+2]
  0803794E  7120              MOVS    R0, #0x71 ; 'q'
  08037950  8DF80F00          STRB.W  R0, [SP,#0x138+var_12C+3]
  08037954  04AB              ADD     R3, SP, #0x138+var_128
  08037956  9DF80820          LDRB.W  R2, [SP,#0x138+var_130]
  0803795A  0521              MOVS    R1, #5
  0803795C  03A8              ADD     R0, SP, #0x138+var_12C
  0803795E  04F0FBF9          BL      sub_803BD58  ; XREF OUT: 0x0803BD58:sub_803BD58
  08037962  A978              LDRB    R1, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08037964  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08037966  08F065FC          BL      sub_8040234  ; XREF OUT: 0x08040234:sub_8040234
  0803796A  94F87200          LDRB.W  R0, [R4,#(byte_200010B6 - 0x20001044)]  ; XREF OUT: 0x200010B6:byte_200010B6
  0803796E  0228              CMP     R0, #2
  08037970  0BD1              BNE     loc_803798A  ; XREF OUT: 0x0803798A:loc_803798A
  08037972  0120              MOVS    R0, #1
  08037974  0090              STR     R0, [SP,#0x138+var_138]
  08037976  2323              MOVS    R3, #0x23 ; '#'
  08037978  1922              MOVS    R2, #0x19
  0803797A  1121              MOVS    R1, #0x11
  0803797C  AD20              MOVS    R0, #0xAD
  0803797E  F8F733F9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08037982  2723              MOVS    R3, #0x27 ; '''
  08037984  1D22              MOVS    R2, #0x1D
  08037986  0F21              MOVS    R1, #0xF
  08037988  1AE0              B       loc_80379C0  ; XREF OUT: 0x080379C0:loc_80379C0
loc_803798A:
  ; XREF IN: 0x08037970(Code_Near_Jump)
  0803798A  0328              CMP     R0, #3
  0803798C  0BD1              BNE     loc_80379A6  ; XREF OUT: 0x080379A6:loc_80379A6
  0803798E  0120              MOVS    R0, #1
  08037990  0090              STR     R0, [SP,#0x138+var_138]
  08037992  2323              MOVS    R3, #0x23 ; '#'
  08037994  1922              MOVS    R2, #0x19
  08037996  3D21              MOVS    R1, #0x3D ; '='
  08037998  AD20              MOVS    R0, #0xAD
  0803799A  F8F725F9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803799E  2723              MOVS    R3, #0x27 ; '''
  080379A0  1D22              MOVS    R2, #0x1D
  080379A2  3B21              MOVS    R1, #0x3B ; ';'
  080379A4  0CE0              B       loc_80379C0  ; XREF OUT: 0x080379C0:loc_80379C0
loc_80379A6:
  ; XREF IN: 0x0803798C(Code_Near_Jump)
  080379A6  0428              CMP     R0, #4
  080379A8  0DD1              BNE     loc_80379C6  ; XREF OUT: 0x080379C6:loc_80379C6
  080379AA  0120              MOVS    R0, #1
  080379AC  0090              STR     R0, [SP,#0x138+var_138]
  080379AE  1323              MOVS    R3, #0x13
  080379B0  1922              MOVS    R2, #0x19
  080379B2  6B21              MOVS    R1, #0x6B ; 'k'
  080379B4  AD20              MOVS    R0, #0xAD
  080379B6  F8F717F9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080379BA  1723              MOVS    R3, #0x17
  080379BC  1D22              MOVS    R2, #0x1D
  080379BE  6921              MOVS    R1, #0x69 ; 'i'
loc_80379C0:
  ; XREF IN: 0x08037988(Code_Near_Jump), 0x080379A4(Code_Near_Jump)
  080379C0  AB20              MOVS    R0, #0xAB
  080379C2  F7F71EFB          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_80379C6:
  ; XREF IN: 0x080379A8(Code_Near_Jump)
  080379C6  17B0              ADD     SP, SP, #0x5C ; '\'
  080379C8  F0BD              POP     {R4-R7,PC}
off_80379CC:
  ; XREF IN: 0x08036B78(Data_Read), 0x08036E2A(Data_Read)
  080379CC  001C0020          DCD unk_20001C00  ; XREF OUT: 0x20001C00:unk_20001C00
off_80379D0:
  ; XREF IN: 0x08036BA2(Data_Read), 0x08036C4E(Data_Read), 0x08036C80(Data_Read)
  080379D0  721F0020          DCD byte_20001F72  ; XREF OUT: 0x20001F72:byte_20001F72
loc_80379D8:
  ; XREF IN: 0x080376F4(Data_Offset)
  080379D8  454E              LDR     R6, =0x280200C6  ; XREF OUT: 0x08037AF0:dword_8037AF0
  080379DA  5400              LSLS    R4, R2, #1
loc_80379DC:
  ; XREF IN: 0x080407DC(Data_Offset)
  080379DC  70B5              PUSH    {R4-R6,LR}
  080379DE  B0B0              SUB     SP, SP, #0xC0
  080379E0  02AA              ADD     R2, SP, #0x1AC+var_1A4
  080379E2  0021              MOVS    R1, #0
  080379E4  0DF10900          ADD.W   R0, SP, #0x1AC+var_1A4+1
  080379E8  08F05DFD          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  080379EC  DFF84C49          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x0803833C:off_803833C, 0x20001044:unk_20001044
  080379F0  04F22705          ADDW    R5, R4, #0x27 ; '''
  080379F4  6978              LDRB    R1, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  080379F6  94F82720          LDRB.W  R2, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  080379FA  9DF80800          LDRB.W  R0, [SP,#0x1AC+var_1A4]
  080379FE  DFF84069          LDR.W   R6, =unk_805B75C  ; XREF OUT: 0x08038340:off_8038340, 0x0805B75C:unk_805B75C
  08037A02  02EB0123          ADD.W   R3, R2, R1,LSL#8
  08037A06  9BB2              UXTH    R3, R3
  08037A08  AD2B              CMP     R3, #0xAD
  08037A0A  0DD3              BCC     loc_8037A28  ; XREF OUT: 0x08037A28:loc_8037A28
  08037A0C  96F8711D          LDRB.W  R1, [R6,#(byte_805C4CD - 0x805B75C)]  ; XREF OUT: 0x0805C4CD:byte_805C4CD
  08037A10  0191              STR     R1, [SP,#0x1AC+var_1A8]
  08037A12  0021              MOVS    R1, #0
  08037A14  0091              STR     R1, [SP,#0x1AC+var_1AC]
  08037A16  0023              MOVS    R3, #0
  08037A18  0A46              MOV     R2, R1
  08037A1A  9DF80910          LDRB.W  R1, [SP,#0x1AC+var_1A4+1]
  08037A1E  06EBC000          ADD.W   R0, R6, R0,LSL#3
  08037A22  D0F8740D          LDR.W   R0, [R0,#0xD74]
  08037A26  10E0              B       loc_8037A4A  ; XREF OUT: 0x08037A4A:loc_8037A4A
loc_8037A28:
  ; XREF IN: 0x08037A0A(Code_Near_Jump)
  08037A28  02EB0121          ADD.W   R1, R2, R1,LSL#8
  08037A2C  01EB8102          ADD.W   R2, R1, R1,LSL#2
  08037A30  06EB8206          ADD.W   R6, R6, R2,LSL#2
  08037A34  7178              LDRB    R1, [R6,#1]
  08037A36  0191              STR     R1, [SP,#0x1AC+var_1A8]
  08037A38  0021              MOVS    R1, #0
  08037A3A  0091              STR     R1, [SP,#0x1AC+var_1AC]
  08037A3C  0023              MOVS    R3, #0
  08037A3E  0A46              MOV     R2, R1
  08037A40  9DF80910          LDRB.W  R1, [SP,#0x1AC+var_1A4+1]
  08037A44  06EBC000          ADD.W   R0, R6, R0,LSL#3
  08037A48  4068              LDR     R0, [R0,#4]
loc_8037A4A:
  ; XREF IN: 0x08037A26(Code_Near_Jump)
  08037A4A  08F0B7FB          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  08037A4E  A120              MOVS    R0, #0xA1
  08037A50  8DF80C00          STRB.W  R0, [SP,#0x1AC+var_1A0]
  08037A54  0420              MOVS    R0, #4
  08037A56  8DF80D00          STRB.W  R0, [SP,#0x1AC+var_19F]
  08037A5A  1B20              MOVS    R0, #0x1B
  08037A5C  8DF80E00          STRB.W  R0, [SP,#0x1AC+var_19E]
  08037A60  0A20              MOVS    R0, #0xA
  08037A62  8DF80F00          STRB.W  R0, [SP,#0x1AC+var_19E+1]
  08037A66  0220              MOVS    R0, #2
  08037A68  8DF81000          STRB.W  R0, [SP,#0x1AC+var_19C]
  08037A6C  0020              MOVS    R0, #0
  08037A6E  8DF81900          STRB.W  R0, [SP,#0x1AC+var_193]
  08037A72  8DF81A00          STRB.W  R0, [SP,#0x1AC+var_192]
  08037A76  0421              MOVS    R1, #4
  08037A78  04F12900          ADD.W   R0, R4, #0x29 ; ')'
  08037A7C  F8F754F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08037A80  8DF81800          STRB.W  R0, [SP,#0x1AC+var_194]
  08037A84  04F22900          ADDW    R0, R4, #0x29 ; ')'
  08037A88  0590              STR     R0, [SP,#0x1AC+var_198]
  08037A8A  0123              MOVS    R3, #1
  08037A8C  AA79              LDRB    R2, [R5,#(byte_20001071 - 0x2000106B)]  ; XREF OUT: 0x20001071:byte_20001071
  08037A8E  04A9              ADD     R1, SP, #0x1AC+var_19C
  08037A90  03A8              ADD     R0, SP, #0x1AC+var_1A0
  08037A92  03F0F5FB          BL      sub_803B280  ; XREF OUT: 0x0803B280:sub_803B280
  08037A96  0020              MOVS    R0, #0
  08037A98  8DF80C00          STRB.W  R0, [SP,#0x1AC+var_1A0]
  08037A9C  0F20              MOVS    R0, #0xF
  08037A9E  8DF80D00          STRB.W  R0, [SP,#0x1AC+var_19F]
  08037AA2  A520              MOVS    R0, #0xA5
  08037AA4  8DF80E00          STRB.W  R0, [SP,#0x1AC+var_19E]
  08037AA8  7120              MOVS    R0, #0x71 ; 'q'
  08037AAA  8DF80F00          STRB.W  R0, [SP,#0x1AC+var_19E+1]
  08037AAE  2621              MOVS    R1, #0x26 ; '&'
  08037AB0  03A8              ADD     R0, SP, #0x1AC+var_1A0
  08037AB2  02F0EBFC          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08037AB6  A022              MOVS    R2, #0xA0
  08037AB8  2946              MOV     R1, R5
  08037ABA  07A8              ADD     R0, SP, #0x1AC+var_190
  08037ABC  F8F7E4FD          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08037AC0  0020              MOVS    R0, #0
  08037AC2  8DF80C00          STRB.W  R0, [SP,#0x1AC+var_1A0]
  08037AC6  0F20              MOVS    R0, #0xF
  08037AC8  8DF80D00          STRB.W  R0, [SP,#0x1AC+var_19F]
  08037ACC  A520              MOVS    R0, #0xA5
  08037ACE  8DF80E00          STRB.W  R0, [SP,#0x1AC+var_19E]
  08037AD2  7120              MOVS    R0, #0x71 ; 'q'
  08037AD4  8DF80F00          STRB.W  R0, [SP,#0x1AC+var_19E+1]
  08037AD8  07AB              ADD     R3, SP, #0x1AC+var_190
  08037ADA  9DF80820          LDRB.W  R2, [SP,#0x1AC+var_1A4]
  08037ADE  0621              MOVS    R1, #6
  08037AE0  03A8              ADD     R0, SP, #0x1AC+var_1A0
  08037AE2  04F039F9          BL      sub_803BD58  ; XREF OUT: 0x0803BD58:sub_803BD58
  08037AE6  E979              LDRB    R1, [R5,#(byte_20001072 - 0x2000106B)]  ; XREF OUT: 0x20001072:byte_20001072
  08037AE8  287A              LDRB    R0, [R5,#(byte_20001073 - 0x2000106B)]  ; XREF OUT: 0x20001073:byte_20001073
  08037AEA  08F0A3FB          BL      sub_8040234  ; XREF OUT: 0x08040234:sub_8040234
dword_8037AF0:
  ; XREF IN: 0x080379D8(Data_Read)
  08037AF0  C6000228          DCD 0x280200C6
loc_8037B4E:
  ; XREF IN: 0x080407E4(Data_Offset)
  08037B4E  70B5              PUSH    {R4-R6,LR}
  08037B50  88B0              SUB     SP, SP, #0x20 ; ' '
  08037B52  0DF10902          ADD.W   R2, SP, #0x1DC+var_1D3
  08037B56  0021              MOVS    R1, #0
  08037B58  02A8              ADD     R0, SP, #0x1DC+var_1D4
  08037B5A  08F0A4FC          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08037B5E  DFF8DC47          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x0803833C:off_803833C, 0x20001044:unk_20001044
  08037B62  04F22705          ADDW    R5, R4, #0x27 ; '''
  08037B66  6978              LDRB    R1, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08037B68  94F82720          LDRB.W  R2, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  08037B6C  9DF80900          LDRB.W  R0, [SP,#0x1DC+var_1D3]
  08037B70  DFF8C86D          LDR.W   R6, =unk_805B75C  ; XREF OUT: 0x0803893C:off_803893C, 0x0805B75C:unk_805B75C
  08037B74  02EB0123          ADD.W   R3, R2, R1,LSL#8
  08037B78  9BB2              UXTH    R3, R3
  08037B7A  AD2B              CMP     R3, #0xAD
  08037B7C  0DD3              BCC     loc_8037B9A  ; XREF OUT: 0x08037B9A:loc_8037B9A
  08037B7E  96F8711D          LDRB.W  R1, [R6,#(byte_805C4CD - 0x805B75C)]  ; XREF OUT: 0x0805C4CD:byte_805C4CD
  08037B82  0191              STR     R1, [SP,#0x1DC+var_1D8]
  08037B84  0021              MOVS    R1, #0
  08037B86  0091              STR     R1, [SP,#0x1DC+var_1DC]
  08037B88  0023              MOVS    R3, #0
  08037B8A  0A46              MOV     R2, R1
  08037B8C  9DF80810          LDRB.W  R1, [SP,#0x1DC+var_1D4]
  08037B90  06EBC000          ADD.W   R0, R6, R0,LSL#3
  08037B94  D0F8740D          LDR.W   R0, [R0,#0xD74]
  08037B98  10E0              B       loc_8037BBC  ; XREF OUT: 0x08037BBC:loc_8037BBC
loc_8037B9A:
  ; XREF IN: 0x08037B7C(Code_Near_Jump)
  08037B9A  02EB0121          ADD.W   R1, R2, R1,LSL#8
  08037B9E  01EB8102          ADD.W   R2, R1, R1,LSL#2
  08037BA2  06EB8206          ADD.W   R6, R6, R2,LSL#2
  08037BA6  7178              LDRB    R1, [R6,#1]
  08037BA8  0191              STR     R1, [SP,#0x1DC+var_1D8]
  08037BAA  0021              MOVS    R1, #0
  08037BAC  0091              STR     R1, [SP,#0x1DC+var_1DC]
  08037BAE  0023              MOVS    R3, #0
  08037BB0  0A46              MOV     R2, R1
  08037BB2  9DF80810          LDRB.W  R1, [SP,#0x1DC+var_1D4]
  08037BB6  06EBC000          ADD.W   R0, R6, R0,LSL#3
  08037BBA  4068              LDR     R0, [R0,#4]
loc_8037BBC:
  ; XREF IN: 0x08037B98(Code_Near_Jump)
  08037BBC  08F0FEFA          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  08037BC0  A120              MOVS    R0, #0xA1
  08037BC2  8DF80C00          STRB.W  R0, [SP,#0x1DC+var_1D0]
  08037BC6  0420              MOVS    R0, #4
  08037BC8  8DF80D00          STRB.W  R0, [SP,#0x1DC+var_1CF]
  08037BCC  1B20              MOVS    R0, #0x1B
  08037BCE  8DF80E00          STRB.W  R0, [SP,#0x1DC+var_1CE]
  08037BD2  0A20              MOVS    R0, #0xA
  08037BD4  8DF80F00          STRB.W  R0, [SP,#0x1DC+var_1CD]
  08037BD8  0220              MOVS    R0, #2
  08037BDA  8DF81400          STRB.W  R0, [SP,#0x1DC+var_1C8]
  08037BDE  0020              MOVS    R0, #0
  08037BE0  8DF81D00          STRB.W  R0, [SP,#0x1DC+var_1BF]
  08037BE4  8DF81E00          STRB.W  R0, [SP,#0x1DC+var_1BE]
  08037BE8  0421              MOVS    R1, #4
  08037BEA  04F12900          ADD.W   R0, R4, #0x29 ; ')'
  08037BEE  F8F79BF8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08037BF2  8DF81C00          STRB.W  R0, [SP,#0x1DC+var_1C0]
  08037BF6  04F22900          ADDW    R0, R4, #0x29 ; ')'
  08037BFA  0690              STR     R0, [SP,#0x1DC+var_1C4]
  08037BFC  0123              MOVS    R3, #1
  08037BFE  AA79              LDRB    R2, [R5,#(byte_20001071 - 0x2000106B)]  ; XREF OUT: 0x20001071:byte_20001071
  08037C00  05A9              ADD     R1, SP, #0x1DC+var_1C8
  08037C02  03A8              ADD     R0, SP, #0x1DC+var_1D0
  08037C04  03F03CFB          BL      sub_803B280  ; XREF OUT: 0x0803B280:sub_803B280
  08037C08  0020              MOVS    R0, #0
  08037C0A  8DF80C00          STRB.W  R0, [SP,#0x1DC+var_1D0]
  08037C0E  0F20              MOVS    R0, #0xF
  08037C10  8DF80D00          STRB.W  R0, [SP,#0x1DC+var_1CF]
  08037C14  A520              MOVS    R0, #0xA5
  08037C16  8DF80E00          STRB.W  R0, [SP,#0x1DC+var_1CE]
  08037C1A  7120              MOVS    R0, #0x71 ; 'q'
  08037C1C  8DF80F00          STRB.W  R0, [SP,#0x1DC+var_1CD]
  08037C20  2621              MOVS    R1, #0x26 ; '&'
  08037C22  03A8              ADD     R0, SP, #0x1DC+var_1D0
  08037C24  02F032FC          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08037C28  0DF10902          ADD.W   R2, SP, #0x1DC+var_1D3
  08037C2C  02A9              ADD     R1, SP, #0x1DC+var_1D4
  08037C2E  0DF10A00          ADD.W   R0, SP, #0x1DC+var_1D2
  08037C32  08F038FC          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08037C36  0195              STR     R5, [SP,#0x1DC+var_1D8]
  08037C38  0DF10B00          ADD.W   R0, SP, #0x1DC+var_1D1
  08037C3C  0090              STR     R0, [SP,#0x1DC+var_1DC]
  08037C3E  04AB              ADD     R3, SP, #0x1DC+var_1CC
  08037C40  9DF80820          LDRB.W  R2, [SP,#0x1DC+var_1D4]
  08037C44  9DF80A10          LDRB.W  R1, [SP,#0x1DC+var_1D2]
  08037C48  E879              LDRB    R0, [R5,#(byte_20001072 - 0x2000106B)]  ; XREF OUT: 0x20001072:byte_20001072
  08037C4A  07F0DFFB          BL      sub_803F40C  ; XREF OUT: 0x0803F40C:sub_803F40C
  08037C4E  E979              LDRB    R1, [R5,#(byte_20001072 - 0x2000106B)]  ; XREF OUT: 0x20001072:byte_20001072
  08037C50  287A              LDRB    R0, [R5,#(byte_20001073 - 0x2000106B)]  ; XREF OUT: 0x20001073:byte_20001073
  08037C52  08F0EFFA          BL      sub_8040234  ; XREF OUT: 0x08040234:sub_8040234
  08037C56  94F87B00          LDRB.W  R0, [R4,#(byte_200010BF - 0x20001044)]  ; XREF OUT: 0x200010BF:byte_200010BF
  08037C5A  0228              CMP     R0, #2
  08037C5C  0BD1              BNE     loc_8037C76  ; XREF OUT: 0x08037C76:loc_8037C76
  08037C5E  0120              MOVS    R0, #1
  08037C60  0090              STR     R0, [SP,#0x1DC+var_1DC]
  08037C62  2323              MOVS    R3, #0x23 ; '#'
  08037C64  1922              MOVS    R2, #0x19
  08037C66  1121              MOVS    R1, #0x11
  08037C68  AD20              MOVS    R0, #0xAD
  08037C6A  F7F7BDFF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08037C6E  2723              MOVS    R3, #0x27 ; '''
  08037C70  1D22              MOVS    R2, #0x1D
  08037C72  0F21              MOVS    R1, #0xF
  08037C74  1AE0              B       loc_8037CAC  ; XREF OUT: 0x08037CAC:loc_8037CAC
loc_8037C76:
  ; XREF IN: 0x08037C5C(Code_Near_Jump)
  08037C76  0328              CMP     R0, #3
  08037C78  0BD1              BNE     loc_8037C92  ; XREF OUT: 0x08037C92:loc_8037C92
  08037C7A  0120              MOVS    R0, #1
  08037C7C  0090              STR     R0, [SP,#0x1DC+var_1DC]
  08037C7E  2323              MOVS    R3, #0x23 ; '#'
  08037C80  1922              MOVS    R2, #0x19
  08037C82  3D21              MOVS    R1, #0x3D ; '='
  08037C84  AD20              MOVS    R0, #0xAD
  08037C86  F7F7AFFF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08037C8A  2723              MOVS    R3, #0x27 ; '''
  08037C8C  1D22              MOVS    R2, #0x1D
  08037C8E  3B21              MOVS    R1, #0x3B ; ';'
  08037C90  0CE0              B       loc_8037CAC  ; XREF OUT: 0x08037CAC:loc_8037CAC
loc_8037C92:
  ; XREF IN: 0x08037C78(Code_Near_Jump)
  08037C92  0428              CMP     R0, #4
  08037C94  0DD1              BNE     loc_8037CB2  ; XREF OUT: 0x08037CB2:loc_8037CB2
  08037C96  0120              MOVS    R0, #1
  08037C98  0090              STR     R0, [SP,#0x1DC+var_1DC]
  08037C9A  1323              MOVS    R3, #0x13
  08037C9C  1922              MOVS    R2, #0x19
  08037C9E  6B21              MOVS    R1, #0x6B ; 'k'
  08037CA0  AD20              MOVS    R0, #0xAD
  08037CA2  F7F7A1FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08037CA6  1723              MOVS    R3, #0x17
  08037CA8  1D22              MOVS    R2, #0x1D
  08037CAA  6921              MOVS    R1, #0x69 ; 'i'
loc_8037CAC:
  ; XREF IN: 0x08037C74(Code_Near_Jump), 0x08037C90(Code_Near_Jump)
  08037CAC  AB20              MOVS    R0, #0xAB
  08037CAE  F7F7A8F9          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_8037CB2:
  ; XREF IN: 0x08037C94(Code_Near_Jump)
  08037CB2  08B0              ADD     SP, SP, #0x20 ; ' '
  08037CB4  70BD              POP     {R4-R6,PC}
loc_8037CB8:
  ; XREF IN: 0x080407EC(Data_Offset)
  08037CB8  70B5              PUSH    {R4-R6,LR}
  08037CBA  8AB0              SUB     SP, SP, #0x28 ; '('
  08037CBC  0DF10D02          ADD.W   R2, SP, #0x1F4+var_1E7
  08037CC0  0021              MOVS    R1, #0
  08037CC2  03A8              ADD     R0, SP, #0x1F4+var_1E8
  08037CC4  08F0EFFB          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08037CC8  DFF87006          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x0803833C:off_803833C, 0x20001044:unk_20001044
  08037CCC  00F22704          ADDW    R4, R0, #0x27 ; '''
  08037CD0  6178              LDRB    R1, [R4,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08037CD2  90F82720          LDRB.W  R2, [R0,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  08037CD6  9DF80D00          LDRB.W  R0, [SP,#0x1F4+var_1E7]
  08037CDA  DFF86456          LDR.W   R5, =unk_805B75C  ; XREF OUT: 0x08038340:off_8038340, 0x0805B75C:unk_805B75C
  08037CDE  02EB0123          ADD.W   R3, R2, R1,LSL#8
  08037CE2  9BB2              UXTH    R3, R3
  08037CE4  AD2B              CMP     R3, #0xAD
  08037CE6  0DD3              BCC     loc_8037D04  ; XREF OUT: 0x08037D04:loc_8037D04
  08037CE8  95F8711D          LDRB.W  R1, [R5,#(byte_805C4CD - 0x805B75C)]  ; XREF OUT: 0x0805C4CD:byte_805C4CD
  08037CEC  0191              STR     R1, [SP,#0x1F4+var_1F0]
  08037CEE  0021              MOVS    R1, #0
  08037CF0  0091              STR     R1, [SP,#0x1F4+var_1F4]
  08037CF2  0023              MOVS    R3, #0
  08037CF4  0A46              MOV     R2, R1
  08037CF6  9DF80C10          LDRB.W  R1, [SP,#0x1F4+var_1E8]
  08037CFA  05EBC000          ADD.W   R0, R5, R0,LSL#3
  08037CFE  D0F8740D          LDR.W   R0, [R0,#0xD74]
  08037D02  10E0              B       loc_8037D26  ; XREF OUT: 0x08037D26:loc_8037D26
loc_8037D04:
  ; XREF IN: 0x08037CE6(Code_Near_Jump)
  08037D04  02EB0121          ADD.W   R1, R2, R1,LSL#8
  08037D08  01EB8102          ADD.W   R2, R1, R1,LSL#2
  08037D0C  05EB8205          ADD.W   R5, R5, R2,LSL#2
  08037D10  6978              LDRB    R1, [R5,#1]
  08037D12  0191              STR     R1, [SP,#0x1F4+var_1F0]
  08037D14  0021              MOVS    R1, #0
  08037D16  0091              STR     R1, [SP,#0x1F4+var_1F4]
  08037D18  0023              MOVS    R3, #0
  08037D1A  0A46              MOV     R2, R1
  08037D1C  9DF80C10          LDRB.W  R1, [SP,#0x1F4+var_1E8]
  08037D20  05EBC000          ADD.W   R0, R5, R0,LSL#3
  08037D24  4068              LDR     R0, [R0,#4]
loc_8037D26:
  ; XREF IN: 0x08037D02(Code_Near_Jump)
  08037D26  08F049FA          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  08037D2A  7222              MOVS    R2, #0x72 ; 'r'
  08037D2C  0E21              MOVS    R1, #0xE
  08037D2E  0020              MOVS    R0, #0
  08037D30  F7F7E3F9          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08037D34  C622              MOVS    R2, #0xC6
  08037D36  7F21              MOVS    R1, #0x7F
  08037D38  0120              MOVS    R0, #1
  08037D3A  F7F7B7F8          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08037D3E  7222              MOVS    R2, #0x72 ; 'r'
  08037D40  0E21              MOVS    R1, #0xE
  08037D42  C720              MOVS    R0, #0xC7
  08037D44  F7F7D9F9          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08037D48  A078              LDRB    R0, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08037D4A  0628              CMP     R0, #6; switch 7 cases
  08037D4C  00F20D81          BHI.W   def_8037D50; jumptable 08037D50 default case  ; XREF OUT: 0x08037F6A:def_8037D50
  08037D50  DFE810F0          TBH.W   [PC,R0,LSL#1]; switch jump  ; XREF OUT: 0x08037D62:loc_8037D62, 0x08037E0E:loc_8037E0E, 0x08037E9E:loc_8037E9E, 0x08037EBA:loc_8037EBA
jpt_8037D50:
  08037D54  0700              DCW 7; jump table for switch statement
  08037D56  5D00              DCW 0x5D
  08037D58  A500              DCW 0xA5
  08037D5A  B300              DCW 0xB3
  08037D5C  C800              DCW 0xC8
  08037D5E  D600              DCW 0xD6
  08037D60  FB00              DCW 0xFB
loc_8037D62:
  ; XREF IN: 0x08037D50(Code_Near_Jump)
  08037D62  0023              MOVS    R3, #0; jumptable 08037D50 case 0
  08037D64  DFF8D82B          LDR.W   R2, =unk_8052644  ; XREF OUT: 0x08038940:off_8038940, 0x08052644:unk_8052644
  08037D68  1221              MOVS    R1, #0x12
  08037D6A  0520              MOVS    R0, #5
  08037D6C  04F084F9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  08037D70  DFF8D05B          LDR.W   R5, =unk_805232C  ; XREF OUT: 0x08038944:off_8038944, 0x0805232C:unk_805232C
  08037D74  0023              MOVS    R3, #0
  08037D76  2A46              MOV     R2, R5
  08037D78  3621              MOVS    R1, #0x36 ; '6'
  08037D7A  0C20              MOVS    R0, #0xC
  08037D7C  04F07CF9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  08037D80  0023              MOVS    R3, #0
  08037D82  05F10802          ADD.W   R2, R5, #8
  08037D86  3921              MOVS    R1, #0x39 ; '9'
  08037D88  7E20              MOVS    R0, #0x7E ; '~'
  08037D8A  04F075F9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  08037D8E  4720              MOVS    R0, #0x47 ; 'G'
  08037D90  8DF80800          STRB.W  R0, [SP,#0x1F4+var_1EC]
  08037D94  5D20              MOVS    R0, #0x5D ; ']'
  08037D96  8DF80900          STRB.W  R0, [SP,#0x1F4+var_1EB]
  08037D9A  3A20              MOVS    R0, #0x3A ; ':'
  08037D9C  8DF80A00          STRB.W  R0, [SP,#0x1F4+var_1EA]
  08037DA0  1820              MOVS    R0, #0x18
  08037DA2  8DF80B00          STRB.W  R0, [SP,#0x1F4+var_1E9]
  08037DA6  2A21              MOVS    R1, #0x2A ; '*'
  08037DA8  02A8              ADD     R0, SP, #0x1F4+var_1EC
  08037DAA  02F06FFB          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08037DAE  4920              MOVS    R0, #0x49 ; 'I'
  08037DB0  8DF80800          STRB.W  R0, [SP,#0x1F4+var_1EC]
  08037DB4  6320              MOVS    R0, #0x63 ; 'c'
  08037DB6  8DF80900          STRB.W  R0, [SP,#0x1F4+var_1EB]
  08037DBA  3620              MOVS    R0, #0x36 ; '6'
  08037DBC  8DF80A00          STRB.W  R0, [SP,#0x1F4+var_1EA]
  08037DC0  0C20              MOVS    R0, #0xC
  08037DC2  8DF80B00          STRB.W  R0, [SP,#0x1F4+var_1E9]
  08037DC6  0020              MOVS    R0, #0
  08037DC8  8DF81A00          STRB.W  R0, [SP,#0x1F4+var_1DC+2]
  08037DCC  0120              MOVS    R0, #1
  08037DCE  8DF81900          STRB.W  R0, [SP,#0x1F4+var_1DC+1]
  08037DD2  0320              MOVS    R0, #3
  08037DD4  8DF81000          STRB.W  R0, [SP,#0x1F4+var_1E4]
  08037DD8  8DF81800          STRB.W  R0, [SP,#0x1F4+var_1DC]
  08037DDC  88A0              ADR     R0, loc_8038000  ; XREF OUT: 0x08038000:loc_8038000
  08037DDE  0590              STR     R0, [SP,#0x1F4+var_1E0]
  08037DE0  0022              MOVS    R2, #0
  08037DE2  04A9              ADD     R1, SP, #0x1F4+var_1E4
  08037DE4  02A8              ADD     R0, SP, #0x1F4+var_1EC
  08037DE6  02F0F5FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08037DEA  6079              LDRB    R0, [R4,#(byte_20001070 - 0x2000106B)]  ; XREF OUT: 0x20001070:byte_20001070
  08037DEC  0128              CMP     R0, #1
  08037DEE  40F0BC80          BNE.W   def_8037D50; jumptable 08037D50 default case  ; XREF OUT: 0x08037F6A:def_8037D50
  08037DF2  0090              STR     R0, [SP,#0x1F4+var_1F4]
  08037DF4  1423              MOVS    R3, #0x14
  08037DF6  3622              MOVS    R2, #0x36 ; '6'
  08037DF8  5F21              MOVS    R1, #0x5F ; '_'
  08037DFA  4920              MOVS    R0, #0x49 ; 'I'
  08037DFC  F7F7F4FE          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08037E00  1823              MOVS    R3, #0x18
  08037E02  3A22              MOVS    R2, #0x3A ; ':'
  08037E04  5D21              MOVS    R1, #0x5D ; ']'
  08037E06  4720              MOVS    R0, #0x47 ; 'G'
  08037E08  F7F7FBF8          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
  08037E0C  ADE0              B       def_8037D50; jumptable 08037D50 default case  ; XREF OUT: 0x08037F6A:def_8037D50
loc_8037E0E:
  ; XREF IN: 0x08037D50(Code_Near_Jump)
  08037E0E  DFF8345B          LDR.W   R5, =unk_805232C; jumptable 08037D50 case 1  ; XREF OUT: 0x08038944:off_8038944, 0x0805232C:unk_805232C
  08037E12  0023              MOVS    R3, #0
  08037E14  05F12002          ADD.W   R2, R5, #0x20 ; ' '
  08037E18  2F21              MOVS    R1, #0x2F ; '/'
  08037E1A  0620              MOVS    R0, #6
  08037E1C  04F02CF9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  08037E20  0023              MOVS    R3, #0
  08037E22  2A46              MOV     R2, R5
  08037E24  3621              MOVS    R1, #0x36 ; '6'
  08037E26  7E20              MOVS    R0, #0x7E ; '~'
  08037E28  04F026F9          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  08037E2C  E578              LDRB    R5, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08037E2E  042D              CMP     R5, #4
  08037E30  A8BF              IT GE
  08037E32  0325              MOVGE   R5, #3
  08037E34  0B21              MOVS    R1, #0xB
  08037E36  07A8              ADD     R0, SP, #0x1F4+var_1D8
  08037E38  F8F706FC          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  08037E3C  0622              MOVS    R2, #6
  08037E3E  0FF2CC11          ADR.W   R1, loc_803800C  ; XREF OUT: 0x0803800C:loc_803800C
  08037E42  07A8              ADD     R0, SP, #0x1F4+var_1D8
  08037E44  F8F730FC          BL      loc_80306A8  ; XREF OUT: 0x080306A8:loc_80306A8
  08037E48  012D              CMP     R5, #1
  08037E4A  06DB              BLT     loc_8037E5A  ; XREF OUT: 0x08037E5A:loc_8037E5A
  08037E4C  6EA6              ADR     R6, unk_8038008  ; XREF OUT: 0x08038008:unk_8038008
loc_8037E4E:
  ; XREF IN: 0x08037E58(Code_Near_Jump)
  08037E4E  3146              MOV     R1, R6
  08037E50  07A8              ADD     R0, SP, #0x1F4+var_1D8
  08037E52  F8F754FC          BL      sub_80306FE  ; XREF OUT: 0x080306FE:sub_80306FE
  08037E56  6D1E              SUBS    R5, R5, #1
  08037E58  F9D1              BNE     loc_8037E4E  ; XREF OUT: 0x08037E4E:loc_8037E4E
loc_8037E5A:
  ; XREF IN: 0x08037E4A(Code_Near_Jump)
  08037E5A  4B20              MOVS    R0, #0x4B ; 'K'
  08037E5C  8DF80800          STRB.W  R0, [SP,#0x1F4+var_1EC]
  08037E60  6320              MOVS    R0, #0x63 ; 'c'
  08037E62  8DF80900          STRB.W  R0, [SP,#0x1F4+var_1EB]
  08037E66  3020              MOVS    R0, #0x30 ; '0'
  08037E68  8DF80A00          STRB.W  R0, [SP,#0x1F4+var_1EA]
  08037E6C  0C20              MOVS    R0, #0xC
  08037E6E  8DF80B00          STRB.W  R0, [SP,#0x1F4+var_1E9]
  08037E72  0020              MOVS    R0, #0
  08037E74  8DF81A00          STRB.W  R0, [SP,#0x1F4+var_1DC+2]
  08037E78  8DF81900          STRB.W  R0, [SP,#0x1F4+var_1DC+1]
  08037E7C  0320              MOVS    R0, #3
  08037E7E  8DF81000          STRB.W  R0, [SP,#0x1F4+var_1E4]
  08037E82  0B21              MOVS    R1, #0xB
  08037E84  07A8              ADD     R0, SP, #0x1F4+var_1D8
  08037E86  F7F74FFF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08037E8A  8DF81800          STRB.W  R0, [SP,#0x1F4+var_1DC]
  08037E8E  07A8              ADD     R0, SP, #0x1F4+var_1D8
  08037E90  0590              STR     R0, [SP,#0x1F4+var_1E0]
  08037E92  0022              MOVS    R2, #0
  08037E94  04A9              ADD     R1, SP, #0x1F4+var_1E4
  08037E96  02A8              ADD     R0, SP, #0x1F4+var_1EC
  08037E98  02F09CFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08037E9C  65E0              B       def_8037D50; jumptable 08037D50 default case  ; XREF OUT: 0x08037F6A:def_8037D50
loc_8037E9E:
  ; XREF IN: 0x08037D50(Code_Near_Jump)
  08037E9E  DFF8A45A          LDR.W   R5, =unk_805232C; jumptable 08037D50 case 2  ; XREF OUT: 0x08038944:off_8038944, 0x0805232C:unk_805232C
  08037EA2  0023              MOVS    R3, #0
  08037EA4  2A46              MOV     R2, R5
  08037EA6  3621              MOVS    R1, #0x36 ; '6'
  08037EA8  0C20              MOVS    R0, #0xC
  08037EAA  04F0E5F8          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  08037EAE  0023              MOVS    R3, #0
  08037EB0  05F11802          ADD.W   R2, R5, #0x18
  08037EB4  2D21              MOVS    R1, #0x2D ; '-'
  08037EB6  7E20              MOVS    R0, #0x7E ; '~'
  08037EB8  55E0              B       loc_8037F66  ; XREF OUT: 0x08037F66:loc_8037F66
loc_8037EBA:
  ; XREF IN: 0x08037D50(Code_Near_Jump)
  08037EBA  0023              MOVS    R3, #0; jumptable 08037D50 case 3
  08037EBC  DFF8802A          LDR.W   R2, =unk_8052644  ; XREF OUT: 0x08038940:off_8038940, 0x08052644:unk_8052644
  08037EC0  1221              MOVS    R1, #0x12
  08037EC2  0520              MOVS    R0, #5
  08037EC4  04F0D8F8          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  08037EC8  DFF8785A          LDR.W   R5, =unk_805232C  ; XREF OUT: 0x08038944:off_8038944, 0x0805232C:unk_805232C
  08037ECC  0023              MOVS    R3, #0
  08037ECE  2A46              MOV     R2, R5
  08037ED0  3621              MOVS    R1, #0x36 ; '6'
  08037ED2  0C20              MOVS    R0, #0xC
  08037ED4  04F0D0F8          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  08037ED8  0023              MOVS    R3, #0
  08037EDA  05F10802          ADD.W   R2, R5, #8
  08037EDE  3921              MOVS    R1, #0x39 ; '9'
  08037EE0  7E20              MOVS    R0, #0x7E ; '~'
  08037EE2  40E0              B       loc_8037F66  ; XREF OUT: 0x08037F66:loc_8037F66
loc_8037EE4:
  ; XREF IN: 0x08037D50(Code_Near_Jump)
  08037EE4  DFF85C5A          LDR.W   R5, =unk_805232C; jumptable 08037D50 case 4  ; XREF OUT: 0x08038944:off_8038944, 0x0805232C:unk_805232C
  08037EE8  0023              MOVS    R3, #0
  08037EEA  05F12002          ADD.W   R2, R5, #0x20 ; ' '
  08037EEE  2F21              MOVS    R1, #0x2F ; '/'
  08037EF0  0620              MOVS    R0, #6
  08037EF2  04F0C1F8          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  08037EF6  0023              MOVS    R3, #0
  08037EF8  2A46              MOV     R2, R5
  08037EFA  3621              MOVS    R1, #0x36 ; '6'
  08037EFC  7E20              MOVS    R0, #0x7E ; '~'
  08037EFE  32E0              B       loc_8037F66  ; XREF OUT: 0x08037F66:loc_8037F66
loc_8037F00:
  ; XREF IN: 0x08037D50(Code_Near_Jump)
  08037F00  3F20              MOVS    R0, #0x3F ; '?'; jumptable 08037D50 case 5
  08037F02  8DF80800          STRB.W  R0, [SP,#0x1F4+var_1EC]
  08037F06  3720              MOVS    R0, #0x37 ; '7'
  08037F08  8DF80900          STRB.W  R0, [SP,#0x1F4+var_1EB]
  08037F0C  1D20              MOVS    R0, #0x1D
  08037F0E  8DF80A00          STRB.W  R0, [SP,#0x1F4+var_1EA]
  08037F12  0C20              MOVS    R0, #0xC
  08037F14  8DF80B00          STRB.W  R0, [SP,#0x1F4+var_1E9]
  08037F18  0020              MOVS    R0, #0
  08037F1A  8DF81A00          STRB.W  R0, [SP,#0x1F4+var_1DC+2]
  08037F1E  8DF81900          STRB.W  R0, [SP,#0x1F4+var_1DC+1]
  08037F22  0320              MOVS    R0, #3
  08037F24  8DF81000          STRB.W  R0, [SP,#0x1F4+var_1E4]
  08037F28  0420              MOVS    R0, #4
  08037F2A  8DF81800          STRB.W  R0, [SP,#0x1F4+var_1DC]
  08037F2E  0FF2E400          ADR.W   R0, aPush; "Push"  ; XREF OUT: 0x08038014:aPush
  08037F32  0590              STR     R0, [SP,#0x1F4+var_1E0]
  08037F34  0022              MOVS    R2, #0
  08037F36  04A9              ADD     R1, SP, #0x1F4+var_1E4
  08037F38  02A8              ADD     R0, SP, #0x1F4+var_1EC
  08037F3A  02F04BFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08037F3E  0023              MOVS    R3, #0
  08037F40  DFF8042A          LDR.W   R2, =unk_80525E0  ; XREF OUT: 0x08038948:off_8038948, 0x080525E0:unk_80525E0
  08037F44  3421              MOVS    R1, #0x34 ; '4'
  08037F46  6220              MOVS    R0, #0x62 ; 'b'
  08037F48  0DE0              B       loc_8037F66  ; XREF OUT: 0x08037F66:loc_8037F66
loc_8037F4A:
  ; XREF IN: 0x08037D50(Code_Near_Jump)
  08037F4A  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]; jumptable 08037D50 case 6  ; XREF OUT: 0x2000106E:byte_2000106E
  08037F4C  30B1              CBZ     R0, loc_8037F5C  ; XREF OUT: 0x08037F5C:loc_8037F5C
  08037F4E  0023              MOVS    R3, #0
  08037F50  DFF8F829          LDR.W   R2, =unk_805258C  ; XREF OUT: 0x0803894C:off_803894C, 0x0805258C:unk_805258C
  08037F54  2721              MOVS    R1, #0x27 ; '''
  08037F56  2520              MOVS    R0, #0x25 ; '%'
  08037F58  04F08EF8          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8037F5C:
  ; XREF IN: 0x08037F4C(Code_Near_Jump)
  08037F5C  0023              MOVS    R3, #0
  08037F5E  DFF8F029          LDR.W   R2, =unk_805233C  ; XREF OUT: 0x08038950:off_8038950, 0x0805233C:unk_805233C
  08037F62  3E21              MOVS    R1, #0x3E ; '>'
  08037F64  5D20              MOVS    R0, #0x5D ; ']'
loc_8037F66:
  ; XREF IN: 0x08037EB8(Code_Near_Jump), 0x08037EE2(Code_Near_Jump), 0x08037EFE(Code_Near_Jump), 0x08037F48(Code_Near_Jump)
  08037F66  04F087F8          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
def_8037D50:
  ; XREF IN: 0x08037D4C(Code_Near_Jump), 0x08037DEE(Code_Near_Jump), 0x08037E0C(Code_Near_Jump), 0x08037E9C(Code_Near_Jump)
  08037F6A  A078              LDRB    R0, [R4,#(byte_2000106D - 0x2000106B)]; jumptable 08037D50 default case  ; XREF OUT: 0x2000106D:byte_2000106D
  08037F6C  0028              CMP     R0, #0
  08037F6E  18BF              IT NE
  08037F70  0128              CMPNE   R0, #1
  08037F72  04D0              BEQ     loc_8037F7E  ; XREF OUT: 0x08037F7E:loc_8037F7E
  08037F74  0228              CMP     R0, #2
  08037F76  1CBF              ITT NE
  08037F78  0328              CMPNE   R0, #3
  08037F7A  0428              CMPNE   R0, #4
  08037F7C  0CD1              BNE     loc_8037F98  ; XREF OUT: 0x08037F98:loc_8037F98
loc_8037F7E:
  ; XREF IN: 0x08037F72(Code_Near_Jump)
  08037F7E  2079              LDRB    R0, [R4,#(byte_2000106F - 0x2000106B)]  ; XREF OUT: 0x2000106F:byte_2000106F
  08037F80  0428              CMP     R0, #4
  08037F82  28BF              IT CS
  08037F84  0320              MOVCS   R0, #3
  08037F86  0023              MOVS    R3, #0
  08037F88  DFF8C819          LDR.W   R1, =unk_8052474  ; XREF OUT: 0x08038954:off_8038954, 0x08052474:unk_8052474
  08037F8C  01EBC002          ADD.W   R2, R1, R0,LSL#3
  08037F90  3B21              MOVS    R1, #0x3B ; ';'
  08037F92  5220              MOVS    R0, #0x52 ; 'R'
  08037F94  04F070F8          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8037F98:
  ; XREF IN: 0x08037F7C(Code_Near_Jump)
  08037F98  A078              LDRB    R0, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08037F9A  0228              CMP     R0, #2
  08037F9C  18BF              IT NE
  08037F9E  0328              CMPNE   R0, #3
  08037FA0  03D0              BEQ     loc_8037FAA  ; XREF OUT: 0x08037FAA:loc_8037FAA
  08037FA2  0428              CMP     R0, #4
  08037FA4  18BF              IT NE
  08037FA6  0528              CMPNE   R0, #5
  08037FA8  27D1              BNE     loc_8037FFA  ; XREF OUT: 0x08037FFA:loc_8037FFA
loc_8037FAA:
  ; XREF IN: 0x08037FA0(Code_Near_Jump)
  08037FAA  6622              MOVS    R2, #0x66 ; 'f'
  08037FAC  6621              MOVS    R1, #0x66 ; 'f'
  08037FAE  3120              MOVS    R0, #0x31 ; '1'
  08037FB0  F6F77CFF          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08037FB4  0622              MOVS    R2, #6
  08037FB6  6621              MOVS    R1, #0x66 ; 'f'
  08037FB8  3120              MOVS    R0, #0x31 ; '1'
  08037FBA  F7F79EF8          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08037FBE  6622              MOVS    R2, #0x66 ; 'f'
  08037FC0  6B21              MOVS    R1, #0x6B ; 'k'
  08037FC2  3120              MOVS    R0, #0x31 ; '1'
  08037FC4  F6F772FF          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08037FC8  0622              MOVS    R2, #6
  08037FCA  6621              MOVS    R1, #0x66 ; 'f'
  08037FCC  9620              MOVS    R0, #0x96
  08037FCE  F7F794F8          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08037FD2  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08037FD4  0146              MOV     R1, R0
  08037FD6  6528              CMP     R0, #0x65 ; 'e'
  08037FD8  28BF              IT CS
  08037FDA  6421              MOVCS   R1, #0x64 ; 'd'
  08037FDC  3220              MOVS    R0, #0x32 ; '2'
  08037FDE  8DF80800          STRB.W  R0, [SP,#0x1F4+var_1EC]
  08037FE2  6720              MOVS    R0, #0x67 ; 'g'
  08037FE4  8DF80900          STRB.W  R0, [SP,#0x1F4+var_1EB]
  08037FE8  8DF80A10          STRB.W  R1, [SP,#0x1F4+var_1EA]
  08037FEC  0420              MOVS    R0, #4
  08037FEE  8DF80B00          STRB.W  R0, [SP,#0x1F4+var_1E9]
  08037FF2  2521              MOVS    R1, #0x25 ; '%'
  08037FF4  02A8              ADD     R0, SP, #0x1F4+var_1EC
  08037FF6  02F049FA          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
loc_8037FFA:
  ; XREF IN: 0x08037FA8(Code_Near_Jump)
  08037FFA  0AB0              ADD     SP, SP, #0x28 ; '('
  08037FFC  70BD              POP     {R4-R6,PC}
loc_8038000:
  ; XREF IN: 0x08037DDC(Data_Offset)
  08038000  4F55              STRB    R7, [R1,R5]
  08038002  5400              LSLS    R4, R2, #1
off_8038004:
  ; XREF IN: 0x08037324(Data_Read)
  08038004  64CE0408          DCD unk_804CE64  ; XREF OUT: 0x0804CE64:unk_804CE64
loc_803800C:
  ; XREF IN: 0x08037E3E(Data_Offset)
  0803800C  5265              STR     R2, [R2,#0x54]
  0803800E  6164              STR     R1, [R4,#0x44]
  08038010  7900              LSLS    R1, R7, #1
  08038012  0000              MOVS    R0, R0
aPush:
  ; XREF IN: 0x08037F2E(Data_Offset)
  08038014  5075736800        DCB "Push",0
loc_803801C:
  ; XREF IN: 0x080407F4(Data_Offset)
  0803801C  F0B5              PUSH    {R4-R7,LR}
  0803801E  8DB0              SUB     SP, SP, #0x34 ; '4'
  08038020  03AA              ADD     R2, SP, #0x214+var_208
  08038022  0021              MOVS    R1, #0
  08038024  0DF10D00          ADD.W   R0, SP, #0x214+var_208+1
  08038028  08F03DFA          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0803802C  C34C              LDR     R4, =unk_20001044  ; XREF OUT: 0x0803833C:off_803833C, 0x20001044:unk_20001044
  0803802E  04F22705          ADDW    R5, R4, #0x27 ; '''
  08038032  EB78              LDRB    R3, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08038034  A978              LDRB    R1, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08038036  6A78              LDRB    R2, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08038038  94F82760          LDRB.W  R6, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  0803803C  9DF80C00          LDRB.W  R0, [SP,#0x214+var_208]
  08038040  BF4F              LDR     R7, =unk_805B75C  ; XREF OUT: 0x08038340:off_8038340, 0x0805B75C:unk_805B75C
  08038042  06EB022C          ADD.W   R12, R6, R2,LSL#8
  08038046  1FFA8CFC          UXTH.W  R12, R12
  0803804A  BCF1AD0F          CMP.W   R12, #0xAD
  0803804E  0BD3              BCC     loc_8038068  ; XREF OUT: 0x08038068:loc_8038068
  08038050  97F8712D          LDRB.W  R2, [R7,#(byte_805C4CD - 0x805B75C)]  ; XREF OUT: 0x0805C4CD:byte_805C4CD
  08038054  0192              STR     R2, [SP,#0x214+var_210]
  08038056  0091              STR     R1, [SP,#0x214+var_214]
  08038058  0122              MOVS    R2, #1
  0803805A  9DF80D10          LDRB.W  R1, [SP,#0x214+var_208+1]
  0803805E  07EBC000          ADD.W   R0, R7, R0,LSL#3
  08038062  D0F8740D          LDR.W   R0, [R0,#0xD74]
  08038066  0EE0              B       loc_8038086  ; XREF OUT: 0x08038086:loc_8038086
loc_8038068:
  ; XREF IN: 0x0803804E(Code_Near_Jump)
  08038068  06EB0222          ADD.W   R2, R6, R2,LSL#8
  0803806C  02EB8206          ADD.W   R6, R2, R2,LSL#2
  08038070  07EB8606          ADD.W   R6, R7, R6,LSL#2
  08038074  7278              LDRB    R2, [R6,#1]
  08038076  0192              STR     R2, [SP,#0x214+var_210]
  08038078  0091              STR     R1, [SP,#0x214+var_214]
  0803807A  0122              MOVS    R2, #1
  0803807C  9DF80D10          LDRB.W  R1, [SP,#0x214+var_208+1]
  08038080  06EBC000          ADD.W   R0, R6, R0,LSL#3
  08038084  4068              LDR     R0, [R0,#4]
loc_8038086:
  ; XREF IN: 0x08038066(Code_Near_Jump)
  08038086  08F099F8          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  0803808A  0020              MOVS    R0, #0
  0803808C  8DF80800          STRB.W  R0, [SP,#0x214+var_20C]
  08038090  0F20              MOVS    R0, #0xF
  08038092  8DF80900          STRB.W  R0, [SP,#0x214+var_20B]
  08038096  A520              MOVS    R0, #0xA5
  08038098  8DF80A00          STRB.W  R0, [SP,#0x214+var_20A]
  0803809C  7120              MOVS    R0, #0x71 ; 'q'
  0803809E  8DF80B00          STRB.W  R0, [SP,#0x214+var_209]
  080380A2  2621              MOVS    R1, #0x26 ; '&'
  080380A4  02A8              ADD     R0, SP, #0x214+var_20C
  080380A6  02F0F1F9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  080380AA  9DF80C00          LDRB.W  R0, [SP,#0x214+var_208]
  080380AE  40B9              CBNZ    R0, loc_80380C2  ; XREF OUT: 0x080380C2:loc_80380C2
  080380B0  0320              MOVS    R0, #3
  080380B2  8DF81000          STRB.W  R0, [SP,#0x214+var_204]
  080380B6  0B20              MOVS    R0, #0xB
  080380B8  8DF81800          STRB.W  R0, [SP,#0x214+var_1FC]
  080380BC  0FF28420          ADR.W   R0, loc_8038344  ; XREF OUT: 0x08038344:loc_8038344
  080380C0  07E0              B       loc_80380D2  ; XREF OUT: 0x080380D2:loc_80380D2
loc_80380C2:
  ; XREF IN: 0x080380AE(Code_Near_Jump)
  080380C2  0720              MOVS    R0, #7
  080380C4  8DF81000          STRB.W  R0, [SP,#0x214+var_204]
  080380C8  0920              MOVS    R0, #9
  080380CA  8DF81800          STRB.W  R0, [SP,#0x214+var_1FC]
  080380CE  0FF28020          ADR.W   R0, loc_8038350  ; XREF OUT: 0x08038350:loc_8038350
loc_80380D2:
  ; XREF IN: 0x080380C0(Code_Near_Jump)
  080380D2  0590              STR     R0, [SP,#0x214+var_200]
  080380D4  0520              MOVS    R0, #5
  080380D6  8DF80800          STRB.W  R0, [SP,#0x214+var_20C]
  080380DA  1220              MOVS    R0, #0x12
  080380DC  8DF80900          STRB.W  R0, [SP,#0x214+var_20B]
  080380E0  4020              MOVS    R0, #0x40 ; '@'
  080380E2  8DF80A00          STRB.W  R0, [SP,#0x214+var_20A]
  080380E6  0C20              MOVS    R0, #0xC
  080380E8  8DF80B00          STRB.W  R0, [SP,#0x214+var_209]
  080380EC  0020              MOVS    R0, #0
  080380EE  8DF81900          STRB.W  R0, [SP,#0x214+var_1FB]
  080380F2  8DF81A00          STRB.W  R0, [SP,#0x214+var_1FA]
  080380F6  0022              MOVS    R2, #0
  080380F8  04A9              ADD     R1, SP, #0x214+var_204
  080380FA  02A8              ADD     R0, SP, #0x214+var_20C
  080380FC  02F06AFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08038100  2020              MOVS    R0, #0x20 ; ' '
  08038102  8DF80800          STRB.W  R0, [SP,#0x214+var_20C]
  08038106  2320              MOVS    R0, #0x23 ; '#'
  08038108  8DF80900          STRB.W  R0, [SP,#0x214+var_20B]
  0803810C  6620              MOVS    R0, #0x66 ; 'f'
  0803810E  8DF80A00          STRB.W  R0, [SP,#0x214+var_20A]
  08038112  0720              MOVS    R0, #7
  08038114  8DF80B00          STRB.W  R0, [SP,#0x214+var_209]
  08038118  2621              MOVS    R1, #0x26 ; '&'
  0803811A  02A8              ADD     R0, SP, #0x214+var_20C
  0803811C  02F0B6F9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08038120  2879              LDRB    R0, [R5,#(byte_2000106F - 0x2000106B)]  ; XREF OUT: 0x2000106F:byte_2000106F
  08038122  8DF80A00          STRB.W  R0, [SP,#0x214+var_20A]
  08038126  6528              CMP     R0, #0x65 ; 'e'
  08038128  24BF              ITT CS
  0803812A  6420              MOVCS   R0, #0x64 ; 'd'
  0803812C  8DF80A00          STRBCS.W R0, [SP,#0x214+var_20A]
  08038130  2120              MOVS    R0, #0x21 ; '!'
  08038132  8DF80800          STRB.W  R0, [SP,#0x214+var_20C]
  08038136  2420              MOVS    R0, #0x24 ; '$'
  08038138  8DF80900          STRB.W  R0, [SP,#0x214+var_20B]
  0803813C  0520              MOVS    R0, #5
  0803813E  8DF80B00          STRB.W  R0, [SP,#0x214+var_209]
  08038142  2521              MOVS    R1, #0x25 ; '%'
  08038144  02A8              ADD     R0, SP, #0x214+var_20C
  08038146  02F0A1F9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0803814A  2020              MOVS    R0, #0x20 ; ' '
  0803814C  8DF80800          STRB.W  R0, [SP,#0x214+var_20C]
  08038150  2F20              MOVS    R0, #0x2F ; '/'
  08038152  8DF80900          STRB.W  R0, [SP,#0x214+var_20B]
  08038156  4B20              MOVS    R0, #0x4B ; 'K'
  08038158  8DF80A00          STRB.W  R0, [SP,#0x214+var_20A]
  0803815C  0C20              MOVS    R0, #0xC
  0803815E  8DF80B00          STRB.W  R0, [SP,#0x214+var_209]
  08038162  0020              MOVS    R0, #0
  08038164  8DF81900          STRB.W  R0, [SP,#0x214+var_1FB]
  08038168  8DF81A00          STRB.W  R0, [SP,#0x214+var_1FA]
  0803816C  0320              MOVS    R0, #3
  0803816E  8DF81000          STRB.W  R0, [SP,#0x214+var_204]
  08038172  0A21              MOVS    R1, #0xA
  08038174  04F12C00          ADD.W   R0, R4, #0x2C ; ','
  08038178  F7F7D6FD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803817C  8DF81800          STRB.W  R0, [SP,#0x214+var_1FC]
  08038180  04F22C00          ADDW    R0, R4, #0x2C ; ','
  08038184  0590              STR     R0, [SP,#0x214+var_200]
  08038186  0022              MOVS    R2, #0
  08038188  04A9              ADD     R1, SP, #0x214+var_204
  0803818A  02A8              ADD     R0, SP, #0x214+var_20C
  0803818C  02F022FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08038190  94F84B00          LDRB.W  R0, [R4,#(byte_2000108F - 0x20001044)]  ; XREF OUT: 0x2000108F:byte_2000108F
  08038194  0028              CMP     R0, #0
  08038196  47D0              BEQ     loc_8038228  ; XREF OUT: 0x08038228:loc_8038228
  08038198  2020              MOVS    R0, #0x20 ; ' '
  0803819A  8DF80800          STRB.W  R0, [SP,#0x214+var_20C]
  0803819E  3D20              MOVS    R0, #0x3D ; '='
  080381A0  8DF80900          STRB.W  R0, [SP,#0x214+var_20B]
  080381A4  6E20              MOVS    R0, #0x6E ; 'n'
  080381A6  8DF80A00          STRB.W  R0, [SP,#0x214+var_20A]
  080381AA  0C20              MOVS    R0, #0xC
  080381AC  8DF80B00          STRB.W  R0, [SP,#0x214+var_209]
  080381B0  0020              MOVS    R0, #0
  080381B2  8DF81900          STRB.W  R0, [SP,#0x214+var_1FB]
  080381B6  8DF81A00          STRB.W  R0, [SP,#0x214+var_1FA]
  080381BA  1521              MOVS    R1, #0x15
  080381BC  07A8              ADD     R0, SP, #0x214+var_1F8
  080381BE  F8F743FA          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  080381C2  9DF80C00          LDRB.W  R0, [SP,#0x214+var_208]
  080381C6  30B9              CBNZ    R0, loc_80381D6  ; XREF OUT: 0x080381D6:loc_80381D6
  080381C8  0320              MOVS    R0, #3
  080381CA  8DF81000          STRB.W  R0, [SP,#0x214+var_204]
  080381CE  0722              MOVS    R2, #7
  080381D0  0FF28811          ADR.W   R1, loc_803835C  ; XREF OUT: 0x0803835C:loc_803835C
  080381D4  05E0              B       loc_80381E2  ; XREF OUT: 0x080381E2:loc_80381E2
loc_80381D6:
  ; XREF IN: 0x080381C6(Code_Near_Jump)
  080381D6  0720              MOVS    R0, #7
  080381D8  8DF81000          STRB.W  R0, [SP,#0x214+var_204]
  080381DC  0822              MOVS    R2, #8
  080381DE  0FF28411          ADR.W   R1, loc_8038364  ; XREF OUT: 0x08038364:loc_8038364
loc_80381E2:
  ; XREF IN: 0x080381D4(Code_Near_Jump)
  080381E2  07A8              ADD     R0, SP, #0x214+var_1F8
  080381E4  08F088FE          BL      sub_8040EF8  ; XREF OUT: 0x08040EF8:sub_8040EF8
  080381E8  0B21              MOVS    R1, #0xB
  080381EA  04F14000          ADD.W   R0, R4, #0x40 ; '@'
  080381EE  F7F79BFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080381F2  0646              MOV     R6, R0
  080381F4  07A8              ADD     R0, SP, #0x214+var_1F8
  080381F6  F8F791FA          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080381FA  3246              MOV     R2, R6
  080381FC  04F14001          ADD.W   R1, R4, #0x40 ; '@'
  08038200  07AB              ADD     R3, SP, #0x214+var_1F8
  08038202  C018              ADDS    R0, R0, R3
  08038204  F8F740FA          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08038208  4AA1              ADR     R1, unk_8038334  ; XREF OUT: 0x08038334:unk_8038334
  0803820A  07A8              ADD     R0, SP, #0x214+var_1F8
  0803820C  F8F777FA          BL      sub_80306FE  ; XREF OUT: 0x080306FE:sub_80306FE
  08038210  07A8              ADD     R0, SP, #0x214+var_1F8
  08038212  F8F783FA          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08038216  8DF81800          STRB.W  R0, [SP,#0x214+var_1FC]
  0803821A  07A8              ADD     R0, SP, #0x214+var_1F8
  0803821C  0590              STR     R0, [SP,#0x214+var_200]
  0803821E  0022              MOVS    R2, #0
  08038220  04A9              ADD     R1, SP, #0x214+var_204
  08038222  02A8              ADD     R0, SP, #0x214+var_20C
  08038224  02F0D6F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_8038228:
  ; XREF IN: 0x08038196(Code_Near_Jump)
  08038228  9DF80C00          LDRB.W  R0, [SP,#0x214+var_208]
  0803822C  40B9              CBNZ    R0, loc_8038240  ; XREF OUT: 0x08038240:loc_8038240
  0803822E  0320              MOVS    R0, #3
  08038230  8DF81000          STRB.W  R0, [SP,#0x214+var_204]
  08038234  0920              MOVS    R0, #9
  08038236  8DF81800          STRB.W  R0, [SP,#0x214+var_1FC]
  0803823A  0FF23010          ADR.W   R0, loc_803836C  ; XREF OUT: 0x0803836C:loc_803836C
  0803823E  06E0              B       loc_803824E  ; XREF OUT: 0x0803824E:loc_803824E
loc_8038240:
  ; XREF IN: 0x0803822C(Code_Near_Jump)
  08038240  0720              MOVS    R0, #7
  08038242  8DF81000          STRB.W  R0, [SP,#0x214+var_204]
  08038246  8DF81800          STRB.W  R0, [SP,#0x214+var_1FC]
  0803824A  0FF22C10          ADR.W   R0, loc_8038378  ; XREF OUT: 0x08038378:loc_8038378
loc_803824E:
  ; XREF IN: 0x0803823E(Code_Near_Jump)
  0803824E  0590              STR     R0, [SP,#0x214+var_200]
  08038250  0520              MOVS    R0, #5
  08038252  8DF80800          STRB.W  R0, [SP,#0x214+var_20C]
  08038256  4E20              MOVS    R0, #0x4E ; 'N'
  08038258  8DF80900          STRB.W  R0, [SP,#0x214+var_20B]
  0803825C  3820              MOVS    R0, #0x38 ; '8'
  0803825E  8DF80A00          STRB.W  R0, [SP,#0x214+var_20A]
  08038262  0C20              MOVS    R0, #0xC
  08038264  8DF80B00          STRB.W  R0, [SP,#0x214+var_209]
  08038268  0020              MOVS    R0, #0
  0803826A  8DF81900          STRB.W  R0, [SP,#0x214+var_1FB]
  0803826E  8DF81A00          STRB.W  R0, [SP,#0x214+var_1FA]
  08038272  0022              MOVS    R2, #0
  08038274  04A9              ADD     R1, SP, #0x214+var_204
  08038276  02A8              ADD     R0, SP, #0x214+var_20C
  08038278  02F0ACF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803827C  2020              MOVS    R0, #0x20 ; ' '
  0803827E  8DF80800          STRB.W  R0, [SP,#0x214+var_20C]
  08038282  5C20              MOVS    R0, #0x5C ; '\'
  08038284  8DF80900          STRB.W  R0, [SP,#0x214+var_20B]
  08038288  4B20              MOVS    R0, #0x4B ; 'K'
  0803828A  8DF80A00          STRB.W  R0, [SP,#0x214+var_20A]
  0803828E  0C20              MOVS    R0, #0xC
  08038290  8DF80B00          STRB.W  R0, [SP,#0x214+var_209]
  08038294  0020              MOVS    R0, #0
  08038296  8DF81900          STRB.W  R0, [SP,#0x214+var_1FB]
  0803829A  8DF81A00          STRB.W  R0, [SP,#0x214+var_1FA]
  0803829E  0320              MOVS    R0, #3
  080382A0  8DF81000          STRB.W  R0, [SP,#0x214+var_204]
  080382A4  0A21              MOVS    R1, #0xA
  080382A6  04F13600          ADD.W   R0, R4, #0x36 ; '6'
  080382AA  F7F73DFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080382AE  8DF81800          STRB.W  R0, [SP,#0x214+var_1FC]
  080382B2  04F23600          ADDW    R0, R4, #0x36 ; '6'
  080382B6  0590              STR     R0, [SP,#0x214+var_200]
  080382B8  0022              MOVS    R2, #0
  080382BA  04A9              ADD     R1, SP, #0x214+var_204
  080382BC  02A8              ADD     R0, SP, #0x214+var_20C
  080382BE  02F089F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080382C2  A978              LDRB    R1, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  080382C4  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  080382C6  07F0B5FF          BL      sub_8040234  ; XREF OUT: 0x08040234:sub_8040234
  080382CA  04F14B00          ADD.W   R0, R4, #0x4B ; 'K'
  080382CE  4078              LDRB    R0, [R0,#(byte_20001090 - 0x2000108F)]  ; XREF OUT: 0x20001090:byte_20001090
  080382D0  0228              CMP     R0, #2
  080382D2  0BD1              BNE     loc_80382EC  ; XREF OUT: 0x080382EC:loc_80382EC
  080382D4  0120              MOVS    R0, #1
  080382D6  0090              STR     R0, [SP,#0x214+var_214]
  080382D8  2323              MOVS    R3, #0x23 ; '#'
  080382DA  1922              MOVS    R2, #0x19
  080382DC  1121              MOVS    R1, #0x11
  080382DE  AD20              MOVS    R0, #0xAD
  080382E0  F7F782FC          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080382E4  2723              MOVS    R3, #0x27 ; '''
  080382E6  1D22              MOVS    R2, #0x1D
  080382E8  0F21              MOVS    R1, #0xF
  080382EA  1AE0              B       loc_8038322  ; XREF OUT: 0x08038322:loc_8038322
loc_80382EC:
  ; XREF IN: 0x080382D2(Code_Near_Jump)
  080382EC  0328              CMP     R0, #3
  080382EE  0BD1              BNE     loc_8038308  ; XREF OUT: 0x08038308:loc_8038308
  080382F0  0120              MOVS    R0, #1
  080382F2  0090              STR     R0, [SP,#0x214+var_214]
  080382F4  2323              MOVS    R3, #0x23 ; '#'
  080382F6  1922              MOVS    R2, #0x19
  080382F8  3D21              MOVS    R1, #0x3D ; '='
  080382FA  AD20              MOVS    R0, #0xAD
  080382FC  F7F774FC          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08038300  2723              MOVS    R3, #0x27 ; '''
  08038302  1D22              MOVS    R2, #0x1D
  08038304  3B21              MOVS    R1, #0x3B ; ';'
  08038306  0CE0              B       loc_8038322  ; XREF OUT: 0x08038322:loc_8038322
loc_8038308:
  ; XREF IN: 0x080382EE(Code_Near_Jump)
  08038308  0428              CMP     R0, #4
  0803830A  0DD1              BNE     loc_8038328  ; XREF OUT: 0x08038328:loc_8038328
  0803830C  0120              MOVS    R0, #1
  0803830E  0090              STR     R0, [SP,#0x214+var_214]
  08038310  1323              MOVS    R3, #0x13
  08038312  1922              MOVS    R2, #0x19
  08038314  6B21              MOVS    R1, #0x6B ; 'k'
  08038316  AD20              MOVS    R0, #0xAD
  08038318  F7F766FC          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803831C  1723              MOVS    R3, #0x17
  0803831E  1D22              MOVS    R2, #0x1D
  08038320  6921              MOVS    R1, #0x69 ; 'i'
loc_8038322:
  ; XREF IN: 0x080382EA(Code_Near_Jump), 0x08038306(Code_Near_Jump)
  08038322  AB20              MOVS    R0, #0xAB
  08038324  F6F76DFE          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_8038328:
  ; XREF IN: 0x0803830A(Code_Near_Jump)
  08038328  0DB0              ADD     SP, SP, #0x34 ; '4'
  0803832A  F0BD              POP     {R4-R7,PC}
off_803832C:
  ; XREF IN: 0x08037592(Data_Read)
  0803832C  E4CD0408          DCD unk_804CDE4  ; XREF OUT: 0x0804CDE4:unk_804CDE4
off_8038330:
  ; XREF IN: 0x080376BE(Data_Read)
  08038330  44CE0408          DCD unk_804CE44  ; XREF OUT: 0x0804CE44:unk_804CE44
off_8038338:
  ; XREF IN: 0x08037734(Data_Read)
  08038338  CCBD0408          DCD unk_804BDCC  ; XREF OUT: 0x0804BDCC:unk_804BDCC
off_803833C:
  ; XREF IN: 0x080377C0(Data_Read), 0x080378D0(Data_Read), 0x080379EC(Data_Read), 0x08037B5E(Data_Read), 0x08037CC8(Data_Read), 0x0803802C(Data_Read)
  0803833C  44100020          DCD unk_20001044  ; XREF OUT: 0x20001044:unk_20001044
off_8038340:
  ; XREF IN: 0x080377D6(Data_Read), 0x080378E6(Data_Read), 0x080379FE(Data_Read), 0x08037CDA(Data_Read), 0x08038040(Data_Read)
  08038340  5CB70508          DCD unk_805B75C  ; XREF OUT: 0x0805B75C:unk_805B75C
loc_8038344:
  ; XREF IN: 0x080380BC(Data_Offset)
  08038344  4672              STRB    R6, [R0,#9]
  08038346  6565              STR     R5, [R4,#0x54]
  08038348  2073              STRB    R0, [R4,#0xC]
  0803834A  7061              STR     R0, [R6,#0x14]
  0803834C  6365              STR     R3, [R4,#0x54]
  0803834E  3A00              MOVS    R2, R7
loc_8038350:
  ; XREF IN: 0x080380CE(Data_Offset)
  08038350  8E63              STR     R6, [R1,#0x38]
  08038352  82E89765          STM.W   R2, {R0-R2,R4,R7,R8,R10,SP,LR}
  08038356  97CA              LDM     R2, {R0-R2,R4,R7}
  08038358  3A00              MOVS    R2, R7
  0803835A  0000              MOVS    R0, R0
loc_803835C:
  ; XREF IN: 0x080381D0(Data_Offset)
  0803835C  2852              STRH    R0, [R5,R0]
  0803835E  4543              MULS    R5, R0
  08038360  3A17              ASRS    R2, R7, #0x1C
  08038362  0000              MOVS    R0, R0
loc_8038364:
  ; XREF IN: 0x080381DE(Data_Offset)
  08038364  2898              LDR     R0, [SP,#0x1E0+var_140]
  08038366  5E89              LDRH    R6, [R3,#0xA]
  08038368  B93A              SUBS    R2, #0xB9
  0803836A  1700              MOVS    R7, R2
loc_803836C:
  ; XREF IN: 0x0803823A(Data_Offset)
  0803836C  4361              STR     R3, [R0,#0x14]
  0803836E  7061              STR     R0, [R6,#0x14]
  08038370  6369              LDR     R3, [R4,#0x14]
  08038372  7479              LDRB    R4, [R6,#5]
  08038374  3A00              MOVS    R2, R7
  08038376  0000              MOVS    R0, R0
loc_8038378:
  ; XREF IN: 0x0803824A(Data_Offset)
  08038378  9153              STRH    R1, [R2,R6]
  0803837A  9765              STR     R7, [R2,#0x58]
  0803837C  97CA              LDM     R2, {R0-R2,R4,R7}
  0803837E  3A00              MOVS    R2, R7
loc_8038380:
  ; XREF IN: 0x080407FC(Data_Offset)
  08038380  70B5              PUSH    {R4-R6,LR}
  08038382  8CB0              SUB     SP, SP, #0x30 ; '0'
  08038384  0DF11102          ADD.W   R2, SP, #0x220+var_210+1
  08038388  0021              MOVS    R1, #0
  0803838A  04A8              ADD     R0, SP, #0x220+var_210
  0803838C  08F08BF8          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08038390  DFF8444D          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x080390D8:off_80390D8, 0x20001044:unk_20001044
  08038394  04F22705          ADDW    R5, R4, #0x27 ; '''
  08038398  6978              LDRB    R1, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  0803839A  94F82720          LDRB.W  R2, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  0803839E  9DF81100          LDRB.W  R0, [SP,#0x220+var_210+1]
  080383A2  DFF89865          LDR.W   R6, =unk_805B75C  ; XREF OUT: 0x0803893C:off_803893C, 0x0805B75C:unk_805B75C
  080383A6  02EB0123          ADD.W   R3, R2, R1,LSL#8
  080383AA  9BB2              UXTH    R3, R3
  080383AC  AD2B              CMP     R3, #0xAD
  080383AE  0DD3              BCC     loc_80383CC  ; XREF OUT: 0x080383CC:loc_80383CC
  080383B0  96F8711D          LDRB.W  R1, [R6,#(byte_805C4CD - 0x805B75C)]  ; XREF OUT: 0x0805C4CD:byte_805C4CD
  080383B4  0191              STR     R1, [SP,#0x220+var_21C]
  080383B6  0021              MOVS    R1, #0
  080383B8  0091              STR     R1, [SP,#0x220+var_220]
  080383BA  0023              MOVS    R3, #0
  080383BC  0A46              MOV     R2, R1
  080383BE  9DF81010          LDRB.W  R1, [SP,#0x220+var_210]
  080383C2  06EBC000          ADD.W   R0, R6, R0,LSL#3
  080383C6  D0F8740D          LDR.W   R0, [R0,#0xD74]
  080383CA  10E0              B       loc_80383EE  ; XREF OUT: 0x080383EE:loc_80383EE
loc_80383CC:
  ; XREF IN: 0x080383AE(Code_Near_Jump)
  080383CC  02EB0121          ADD.W   R1, R2, R1,LSL#8
  080383D0  01EB8102          ADD.W   R2, R1, R1,LSL#2
  080383D4  06EB8206          ADD.W   R6, R6, R2,LSL#2
  080383D8  7178              LDRB    R1, [R6,#1]
  080383DA  0191              STR     R1, [SP,#0x220+var_21C]
  080383DC  0021              MOVS    R1, #0
  080383DE  0091              STR     R1, [SP,#0x220+var_220]
  080383E0  0023              MOVS    R3, #0
  080383E2  0A46              MOV     R2, R1
  080383E4  9DF81010          LDRB.W  R1, [SP,#0x220+var_210]
  080383E8  06EBC000          ADD.W   R0, R6, R0,LSL#3
  080383EC  4068              LDR     R0, [R0,#4]
loc_80383EE:
  ; XREF IN: 0x080383CA(Code_Near_Jump)
  080383EE  07F0E5FE          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  080383F2  7222              MOVS    R2, #0x72 ; 'r'
  080383F4  0E21              MOVS    R1, #0xE
  080383F6  0020              MOVS    R0, #0
  080383F8  F6F77FFE          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  080383FC  C622              MOVS    R2, #0xC6
  080383FE  7F21              MOVS    R1, #0x7F
  08038400  0120              MOVS    R0, #1
  08038402  F6F753FD          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08038406  7222              MOVS    R2, #0x72 ; 'r'
  08038408  0E21              MOVS    R1, #0xE
  0803840A  C720              MOVS    R0, #0xC7
  0803840C  F6F775FE          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08038410  0520              MOVS    R0, #5
  08038412  8DF80C00          STRB.W  R0, [SP,#0x220+var_214]
  08038416  1420              MOVS    R0, #0x14
  08038418  8DF80D00          STRB.W  R0, [SP,#0x220+var_214+1]
  0803841C  BA20              MOVS    R0, #0xBA
  0803841E  8DF80E00          STRB.W  R0, [SP,#0x220+var_214+2]
  08038422  0C20              MOVS    R0, #0xC
  08038424  8DF80F00          STRB.W  R0, [SP,#0x220+var_214+3]
  08038428  0020              MOVS    R0, #0
  0803842A  8DF81D00          STRB.W  R0, [SP,#0x220+var_203]
  0803842E  A87C              LDRB    R0, [R5,#(byte_2000107D - 0x2000106B)]  ; XREF OUT: 0x2000107D:byte_2000107D
  08038430  20B1              CBZ     R0, loc_803843C  ; XREF OUT: 0x0803843C:loc_803843C
  08038432  0DF11102          ADD.W   R2, SP, #0x220+var_210+1
  08038436  0021              MOVS    R1, #0
  08038438  04A8              ADD     R0, SP, #0x220+var_210
  0803843A  01E0              B       loc_8038440  ; XREF OUT: 0x08038440:loc_8038440
loc_803843C:
  ; XREF IN: 0x08038430(Code_Near_Jump)
  0803843C  0022              MOVS    R2, #0
  0803843E  04A9              ADD     R1, SP, #0x220+var_210
loc_8038440:
  ; XREF IN: 0x0803843A(Code_Near_Jump)
  08038440  08F031F8          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08038444  9DF81000          LDRB.W  R0, [SP,#0x220+var_210]
  08038448  8DF81400          STRB.W  R0, [SP,#0x220+var_20C]
  0803844C  1021              MOVS    R1, #0x10
  0803844E  04F12900          ADD.W   R0, R4, #0x29 ; ')'
  08038452  F7F769FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08038456  8DF81C00          STRB.W  R0, [SP,#0x220+var_204]
  0803845A  04F22900          ADDW    R0, R4, #0x29 ; ')'
  0803845E  0690              STR     R0, [SP,#0x220+var_208]
  08038460  0DF11200          ADD.W   R0, SP, #0x220+var_210+2
  08038464  0190              STR     R0, [SP,#0x220+var_21C]
  08038466  0DF11300          ADD.W   R0, SP, #0x220+var_210+3
  0803846A  0090              STR     R0, [SP,#0x220+var_220]
  0803846C  9DF80E30          LDRB.W  R3, [SP,#0x220+var_214+2]
  08038470  05AA              ADD     R2, SP, #0x220+var_20C
  08038472  0021              MOVS    R1, #0
  08038474  0020              MOVS    R0, #0
  08038476  06F03DF8          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803847A  9DF81200          LDRB.W  R0, [SP,#0x220+var_210+2]
  0803847E  0090              STR     R0, [SP,#0x220+var_220]
  08038480  9DF81330          LDRB.W  R3, [SP,#0x220+var_210+3]
  08038484  0022              MOVS    R2, #0
  08038486  05A9              ADD     R1, SP, #0x220+var_20C
  08038488  03A8              ADD     R0, SP, #0x220+var_214
  0803848A  02F0E8F8          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0803848E  0A20              MOVS    R0, #0xA
  08038490  8DF80C00          STRB.W  R0, [SP,#0x220+var_214]
  08038494  2420              MOVS    R0, #0x24 ; '$'
  08038496  8DF80D00          STRB.W  R0, [SP,#0x220+var_214+1]
  0803849A  3020              MOVS    R0, #0x30 ; '0'
  0803849C  8DF80E00          STRB.W  R0, [SP,#0x220+var_214+2]
  080384A0  0020              MOVS    R0, #0
  080384A2  8DF81D00          STRB.W  R0, [SP,#0x220+var_203]
  080384A6  0720              MOVS    R0, #7
  080384A8  8DF81400          STRB.W  R0, [SP,#0x220+var_20C]
  080384AC  0821              MOVS    R1, #8
  080384AE  04F13A00          ADD.W   R0, R4, #0x3A ; ':'
  080384B2  F7F739FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080384B6  8DF81C00          STRB.W  R0, [SP,#0x220+var_204]
  080384BA  04F23A00          ADDW    R0, R4, #0x3A ; ':'
  080384BE  0690              STR     R0, [SP,#0x220+var_208]
  080384C0  0022              MOVS    R2, #0
  080384C2  05A9              ADD     R1, SP, #0x220+var_20C
  080384C4  03A8              ADD     R0, SP, #0x220+var_214
  080384C6  02F085F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080384CA  4E20              MOVS    R0, #0x4E ; 'N'
  080384CC  8DF80C00          STRB.W  R0, [SP,#0x220+var_214]
  080384D0  2420              MOVS    R0, #0x24 ; '$'
  080384D2  8DF80D00          STRB.W  R0, [SP,#0x220+var_214+1]
  080384D6  5820              MOVS    R0, #0x58 ; 'X'
  080384D8  8DF80E00          STRB.W  R0, [SP,#0x220+var_214+2]
  080384DC  0020              MOVS    R0, #0
  080384DE  8DF81D00          STRB.W  R0, [SP,#0x220+var_203]
  080384E2  0320              MOVS    R0, #3
  080384E4  8DF81400          STRB.W  R0, [SP,#0x220+var_20C]
  080384E8  0821              MOVS    R1, #8
  080384EA  04F14200          ADD.W   R0, R4, #0x42 ; 'B'
  080384EE  F7F71BFC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080384F2  8DF81C00          STRB.W  R0, [SP,#0x220+var_204]
  080384F6  04F24200          ADDW    R0, R4, #0x42 ; 'B'
  080384FA  0690              STR     R0, [SP,#0x220+var_208]
  080384FC  0022              MOVS    R2, #0
  080384FE  05A9              ADD     R1, SP, #0x220+var_20C
  08038500  03A8              ADD     R0, SP, #0x220+var_214
  08038502  02F067F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08038506  0B20              MOVS    R0, #0xB
  08038508  8DF80C00          STRB.W  R0, [SP,#0x220+var_214]
  0803850C  3420              MOVS    R0, #0x34 ; '4'
  0803850E  8DF80D00          STRB.W  R0, [SP,#0x220+var_214+1]
  08038512  1E20              MOVS    R0, #0x1E
  08038514  8DF80E00          STRB.W  R0, [SP,#0x220+var_214+2]
  08038518  0A20              MOVS    R0, #0xA
  0803851A  8DF80F00          STRB.W  R0, [SP,#0x220+var_214+3]
  0803851E  0020              MOVS    R0, #0
  08038520  8DF81D00          STRB.W  R0, [SP,#0x220+var_203]
  08038524  0220              MOVS    R0, #2
  08038526  8DF81400          STRB.W  R0, [SP,#0x220+var_20C]
  0803852A  0521              MOVS    R1, #5
  0803852C  04F14A00          ADD.W   R0, R4, #0x4A ; 'J'
  08038530  F7F7FAFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08038534  8DF81C00          STRB.W  R0, [SP,#0x220+var_204]
  08038538  04F24A00          ADDW    R0, R4, #0x4A ; 'J'
  0803853C  0690              STR     R0, [SP,#0x220+var_208]
  0803853E  0022              MOVS    R2, #0
  08038540  05A9              ADD     R1, SP, #0x220+var_20C
  08038542  03A8              ADD     R0, SP, #0x220+var_214
  08038544  02F046F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08038548  0C20              MOVS    R0, #0xC
  0803854A  8DF80F00          STRB.W  R0, [SP,#0x220+var_214+3]
  0803854E  0320              MOVS    R0, #3
  08038550  8DF81400          STRB.W  R0, [SP,#0x220+var_20C]
  08038554  4620              MOVS    R0, #0x46 ; 'F'
  08038556  8DF80C00          STRB.W  R0, [SP,#0x220+var_214]
  0803855A  3420              MOVS    R0, #0x34 ; '4'
  0803855C  8DF80D00          STRB.W  R0, [SP,#0x220+var_214+1]
  08038560  2020              MOVS    R0, #0x20 ; ' '
  08038562  8DF80E00          STRB.W  R0, [SP,#0x220+var_214+2]
  08038566  0220              MOVS    R0, #2
  08038568  8DF81D00          STRB.W  R0, [SP,#0x220+var_203]
  0803856C  2022              MOVS    R2, #0x20 ; ' '
  0803856E  0C21              MOVS    R1, #0xC
  08038570  08A8              ADD     R0, SP, #0x220+var_200
  08038572  F8F74BF8          BL      sub_803060C  ; XREF OUT: 0x0803060C:sub_803060C
  08038576  0422              MOVS    R2, #4
  08038578  04F14F01          ADD.W   R1, R4, #0x4F ; 'O'
  0803857C  08A8              ADD     R0, SP, #0x220+var_200
  0803857E  F8F783F8          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08038582  0C21              MOVS    R1, #0xC
  08038584  08A8              ADD     R0, SP, #0x220+var_200
  08038586  F7F7CFFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803858A  8DF81C00          STRB.W  R0, [SP,#0x220+var_204]
  0803858E  08A8              ADD     R0, SP, #0x220+var_200
  08038590  0690              STR     R0, [SP,#0x220+var_208]
  08038592  0022              MOVS    R2, #0
  08038594  05A9              ADD     R1, SP, #0x220+var_20C
  08038596  03A8              ADD     R0, SP, #0x220+var_214
  08038598  02F01CF8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803859C  6620              MOVS    R0, #0x66 ; 'f'
  0803859E  8DF80C00          STRB.W  R0, [SP,#0x220+var_214]
  080385A2  3420              MOVS    R0, #0x34 ; '4'
  080385A4  8DF80D00          STRB.W  R0, [SP,#0x220+var_214+1]
  080385A8  3020              MOVS    R0, #0x30 ; '0'
  080385AA  8DF80E00          STRB.W  R0, [SP,#0x220+var_214+2]
  080385AE  0020              MOVS    R0, #0
  080385B0  8DF81D00          STRB.W  R0, [SP,#0x220+var_203]
  080385B4  2022              MOVS    R2, #0x20 ; ' '
  080385B6  0C21              MOVS    R1, #0xC
  080385B8  08A8              ADD     R0, SP, #0x220+var_200
  080385BA  F8F727F8          BL      sub_803060C  ; XREF OUT: 0x0803060C:sub_803060C
  080385BE  0722              MOVS    R2, #7
  080385C0  04F15301          ADD.W   R1, R4, #0x53 ; 'S'
  080385C4  08A8              ADD     R0, SP, #0x220+var_200
  080385C6  F8F75FF8          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  080385CA  0C21              MOVS    R1, #0xC
  080385CC  08A8              ADD     R0, SP, #0x220+var_200
  080385CE  F7F7ABFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080385D2  8DF81C00          STRB.W  R0, [SP,#0x220+var_204]
  080385D6  08A8              ADD     R0, SP, #0x220+var_200
  080385D8  0690              STR     R0, [SP,#0x220+var_208]
  080385DA  0022              MOVS    R2, #0
  080385DC  05A9              ADD     R1, SP, #0x220+var_20C
  080385DE  03A8              ADD     R0, SP, #0x220+var_214
  080385E0  01F0F8FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080385E4  9C20              MOVS    R0, #0x9C
  080385E6  8DF80C00          STRB.W  R0, [SP,#0x220+var_214]
  080385EA  3420              MOVS    R0, #0x34 ; '4'
  080385EC  8DF80D00          STRB.W  R0, [SP,#0x220+var_214+1]
  080385F0  2320              MOVS    R0, #0x23 ; '#'
  080385F2  8DF80E00          STRB.W  R0, [SP,#0x220+var_214+2]
  080385F6  0020              MOVS    R0, #0
  080385F8  8DF81D00          STRB.W  R0, [SP,#0x220+var_203]
  080385FC  0320              MOVS    R0, #3
  080385FE  8DF81400          STRB.W  R0, [SP,#0x220+var_20C]
  08038602  0421              MOVS    R1, #4
  08038604  04F15A00          ADD.W   R0, R4, #0x5A ; 'Z'
  08038608  F7F78EFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803860C  8DF81C00          STRB.W  R0, [SP,#0x220+var_204]
  08038610  04F25A00          ADDW    R0, R4, #0x5A ; 'Z'
  08038614  0690              STR     R0, [SP,#0x220+var_208]
  08038616  0022              MOVS    R2, #0
  08038618  05A9              ADD     R1, SP, #0x220+var_20C
  0803861A  03A8              ADD     R0, SP, #0x220+var_214
  0803861C  01F0DAFF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08038620  4E20              MOVS    R0, #0x4E ; 'N'
  08038622  8DF80C00          STRB.W  R0, [SP,#0x220+var_214]
  08038626  5220              MOVS    R0, #0x52 ; 'R'
  08038628  8DF80D00          STRB.W  R0, [SP,#0x220+var_214+1]
  0803862C  1E20              MOVS    R0, #0x1E
  0803862E  8DF80E00          STRB.W  R0, [SP,#0x220+var_214+2]
  08038632  0220              MOVS    R0, #2
  08038634  8DF81D00          STRB.W  R0, [SP,#0x220+var_203]
  08038638  9DF81100          LDRB.W  R0, [SP,#0x220+var_210+1]
  0803863C  0128              CMP     R0, #1
  0803863E  08D1              BNE     loc_8038652  ; XREF OUT: 0x08038652:loc_8038652
  08038640  0720              MOVS    R0, #7
  08038642  8DF81400          STRB.W  R0, [SP,#0x220+var_20C]
  08038646  0520              MOVS    R0, #5
  08038648  8DF81C00          STRB.W  R0, [SP,#0x220+var_204]
  0803864C  0FF2A410          ADR.W   R0, loc_80387F4  ; XREF OUT: 0x080387F4:loc_80387F4
  08038650  07E0              B       loc_8038662  ; XREF OUT: 0x08038662:loc_8038662
loc_8038652:
  ; XREF IN: 0x0803863E(Code_Near_Jump)
  08038652  0320              MOVS    R0, #3
  08038654  8DF81400          STRB.W  R0, [SP,#0x220+var_20C]
  08038658  0420              MOVS    R0, #4
  0803865A  8DF81C00          STRB.W  R0, [SP,#0x220+var_204]
  0803865E  0FF29C10          ADR.W   R0, aDst; "DST:"  ; XREF OUT: 0x080387FC:aDst
loc_8038662:
  ; XREF IN: 0x08038650(Code_Near_Jump)
  08038662  0690              STR     R0, [SP,#0x220+var_208]
  08038664  0022              MOVS    R2, #0
  08038666  05A9              ADD     R1, SP, #0x220+var_20C
  08038668  03A8              ADD     R0, SP, #0x220+var_214
  0803866A  01F0B3FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803866E  6E20              MOVS    R0, #0x6E ; 'n'
  08038670  8DF80C00          STRB.W  R0, [SP,#0x220+var_214]
  08038674  5220              MOVS    R0, #0x52 ; 'R'
  08038676  8DF80D00          STRB.W  R0, [SP,#0x220+var_214+1]
  0803867A  3A20              MOVS    R0, #0x3A ; ':'
  0803867C  8DF80E00          STRB.W  R0, [SP,#0x220+var_214+2]
  08038680  0020              MOVS    R0, #0
  08038682  8DF81D00          STRB.W  R0, [SP,#0x220+var_203]
  08038686  0320              MOVS    R0, #3
  08038688  8DF81400          STRB.W  R0, [SP,#0x220+var_20C]
  0803868C  0721              MOVS    R1, #7
  0803868E  04F16000          ADD.W   R0, R4, #0x60 ; '`'
  08038692  F7F749FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08038696  8DF81C00          STRB.W  R0, [SP,#0x220+var_204]
  0803869A  04F26000          ADDW    R0, R4, #0x60 ; '`'
  0803869E  0690              STR     R0, [SP,#0x220+var_208]
  080386A0  0022              MOVS    R2, #0
  080386A2  05A9              ADD     R1, SP, #0x220+var_20C
  080386A4  03A8              ADD     R0, SP, #0x220+var_214
  080386A6  01F095FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080386AA  4A20              MOVS    R0, #0x4A ; 'J'
  080386AC  8DF80C00          STRB.W  R0, [SP,#0x220+var_214]
  080386B0  6220              MOVS    R0, #0x62 ; 'b'
  080386B2  8DF80D00          STRB.W  R0, [SP,#0x220+var_214+1]
  080386B6  2220              MOVS    R0, #0x22 ; '"'
  080386B8  8DF80E00          STRB.W  R0, [SP,#0x220+var_214+2]
  080386BC  0220              MOVS    R0, #2
  080386BE  8DF81D00          STRB.W  R0, [SP,#0x220+var_203]
  080386C2  9DF81100          LDRB.W  R0, [SP,#0x220+var_210+1]
  080386C6  0128              CMP     R0, #1
  080386C8  08D1              BNE     loc_80386DC  ; XREF OUT: 0x080386DC:loc_80386DC
  080386CA  0720              MOVS    R0, #7
  080386CC  8DF81400          STRB.W  R0, [SP,#0x220+var_20C]
  080386D0  0520              MOVS    R0, #5
  080386D2  8DF81C00          STRB.W  R0, [SP,#0x220+var_204]
  080386D6  0FF22C10          ADR.W   R0, loc_8038804  ; XREF OUT: 0x08038804:loc_8038804
  080386DA  07E0              B       loc_80386EC  ; XREF OUT: 0x080386EC:loc_80386EC
loc_80386DC:
  ; XREF IN: 0x080386C8(Code_Near_Jump)
  080386DC  0320              MOVS    R0, #3
  080386DE  8DF81400          STRB.W  R0, [SP,#0x220+var_20C]
  080386E2  0520              MOVS    R0, #5
  080386E4  8DF81C00          STRB.W  R0, [SP,#0x220+var_204]
  080386E8  0FF22010          ADR.W   R0, loc_803880C  ; XREF OUT: 0x0803880C:loc_803880C
loc_80386EC:
  ; XREF IN: 0x080386DA(Code_Near_Jump)
  080386EC  0690              STR     R0, [SP,#0x220+var_208]
  080386EE  0022              MOVS    R2, #0
  080386F0  05A9              ADD     R1, SP, #0x220+var_20C
  080386F2  03A8              ADD     R0, SP, #0x220+var_214
  080386F4  01F06EFF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080386F8  6E20              MOVS    R0, #0x6E ; 'n'
  080386FA  8DF80C00          STRB.W  R0, [SP,#0x220+var_214]
  080386FE  6220              MOVS    R0, #0x62 ; 'b'
  08038700  8DF80D00          STRB.W  R0, [SP,#0x220+var_214+1]
  08038704  2420              MOVS    R0, #0x24 ; '$'
  08038706  8DF80E00          STRB.W  R0, [SP,#0x220+var_214+2]
  0803870A  0020              MOVS    R0, #0
  0803870C  8DF81D00          STRB.W  R0, [SP,#0x220+var_203]
  08038710  0320              MOVS    R0, #3
  08038712  8DF81400          STRB.W  R0, [SP,#0x220+var_20C]
  08038716  0521              MOVS    R1, #5
  08038718  04F16700          ADD.W   R0, R4, #0x67 ; 'g'
  0803871C  F7F704FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08038720  8DF81C00          STRB.W  R0, [SP,#0x220+var_204]
  08038724  04F26700          ADDW    R0, R4, #0x67 ; 'g'
  08038728  0690              STR     R0, [SP,#0x220+var_208]
  0803872A  0022              MOVS    R2, #0
  0803872C  05A9              ADD     R1, SP, #0x220+var_20C
  0803872E  03A8              ADD     R0, SP, #0x220+var_214
  08038730  01F050FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08038734  94F85E00          LDRB.W  R0, [R4,#(byte_200010A2 - 0x20001044)]  ; XREF OUT: 0x200010A2:byte_200010A2
  08038738  0106              LSLS    R1, R0, #0x18
  0803873A  39D5              BPL     loc_80387B0  ; XREF OUT: 0x080387B0:loc_80387B0
  0803873C  4106              LSLS    R1, R0, #0x19
  0803873E  26D5              BPL     loc_803878E  ; XREF OUT: 0x0803878E:loc_803878E
  08038740  C0F30111          UBFX.W  R1, R0, #4, #2
  08038744  19B3              CBZ     R1, loc_803878E  ; XREF OUT: 0x0803878E:loc_803878E
  08038746  0129              CMP     R1, #1
  08038748  0FD1              BNE     loc_803876A  ; XREF OUT: 0x0803876A:loc_803876A
  0803874A  04F25E01          ADDW    R1, R4, #0x5E ; '^'
  0803874E  4978              LDRB    R1, [R1,#(byte_200010A3 - 0x200010A2)]  ; XREF OUT: 0x200010A3:byte_200010A3
  08038750  0022              MOVS    R2, #0
  08038752  0192              STR     R2, [SP,#0x220+var_21C]
  08038754  C0F38010          UBFX.W  R0, R0, #6, #1
  08038758  0090              STR     R0, [SP,#0x220+var_220]
  0803875A  01F00F00          AND.W   R0, R1, #0xF
  0803875E  431C              ADDS    R3, R0, #1
  08038760  DBB2              UXTB    R3, R3
  08038762  0809              LSRS    R0, R1, #4
  08038764  421C              ADDS    R2, R0, #1
  08038766  D2B2              UXTB    R2, R2
  08038768  1EE0              B       loc_80387A8  ; XREF OUT: 0x080387A8:loc_80387A8
loc_803876A:
  ; XREF IN: 0x08038748(Code_Near_Jump)
  0803876A  0229              CMP     R1, #2
  0803876C  20D1              BNE     loc_80387B0  ; XREF OUT: 0x080387B0:loc_80387B0
  0803876E  04F25E01          ADDW    R1, R4, #0x5E ; '^'
  08038772  4978              LDRB    R1, [R1,#(byte_200010A3 - 0x200010A2)]  ; XREF OUT: 0x200010A3:byte_200010A3
  08038774  0122              MOVS    R2, #1
  08038776  0192              STR     R2, [SP,#0x220+var_21C]
  08038778  C0F38010          UBFX.W  R0, R0, #6, #1
  0803877C  0090              STR     R0, [SP,#0x220+var_220]
  0803877E  01F00F00          AND.W   R0, R1, #0xF
  08038782  431C              ADDS    R3, R0, #1
  08038784  DBB2              UXTB    R3, R3
  08038786  0809              LSRS    R0, R1, #4
  08038788  421C              ADDS    R2, R0, #1
  0803878A  D2B2              UXTB    R2, R2
  0803878C  0CE0              B       loc_80387A8  ; XREF OUT: 0x080387A8:loc_80387A8
loc_803878E:
  ; XREF IN: 0x0803873E(Code_Near_Jump), 0x08038744(Code_Near_Jump)
  0803878E  0021              MOVS    R1, #0
  08038790  0191              STR     R1, [SP,#0x220+var_21C]
  08038792  C0F38010          UBFX.W  R0, R0, #6, #1
  08038796  0090              STR     R0, [SP,#0x220+var_220]
  08038798  04F15E00          ADD.W   R0, R4, #0x5E ; '^'
  0803879C  4078              LDRB    R0, [R0,#(byte_200010A3 - 0x200010A2)]  ; XREF OUT: 0x200010A3:byte_200010A3
  0803879E  00F00F00          AND.W   R0, R0, #0xF
  080387A2  431C              ADDS    R3, R0, #1
  080387A4  DBB2              UXTB    R3, R3
  080387A6  0022              MOVS    R2, #0
loc_80387A8:
  ; XREF IN: 0x08038768(Code_Near_Jump), 0x0803878C(Code_Near_Jump)
  080387A8  4321              MOVS    R1, #0x43 ; 'C'
  080387AA  0720              MOVS    R0, #7
  080387AC  F6F706F8          BL      sub_802E7BC  ; XREF OUT: 0x0802E7BC:sub_802E7BC
loc_80387B0:
  ; XREF IN: 0x0803873A(Code_Near_Jump), 0x0803876C(Code_Near_Jump)
  080387B0  0520              MOVS    R0, #5
  080387B2  0290              STR     R0, [SP,#0x220+var_218]
  080387B4  0620              MOVS    R0, #6
  080387B6  0190              STR     R0, [SP,#0x220+var_21C]
  080387B8  DFF82009          LDR.W   R0, =unk_804BDCC  ; XREF OUT: 0x080390DC:off_80390DC, 0x0804BDCC:unk_804BDCC
  080387BC  0090              STR     R0, [SP,#0x220+var_220]
  080387BE  1823              MOVS    R3, #0x18
  080387C0  1F22              MOVS    R2, #0x1F
  080387C2  6521              MOVS    R1, #0x65 ; 'e'
  080387C4  A620              MOVS    R0, #0xA6
  080387C6  03F08AFC          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  080387CA  04F15E00          ADD.W   R0, R4, #0x5E ; '^'
  080387CE  807B              LDRB    R0, [R0,#(byte_200010B0 - 0x200010A2)]  ; XREF OUT: 0x200010B0:byte_200010B0
  080387D0  0228              CMP     R0, #2
  080387D2  0DD1              BNE     loc_80387F0  ; XREF OUT: 0x080387F0:loc_80387F0
  080387D4  0120              MOVS    R0, #1
  080387D6  0090              STR     R0, [SP,#0x220+var_220]
  080387D8  1423              MOVS    R3, #0x14
  080387DA  1B22              MOVS    R2, #0x1B
  080387DC  6721              MOVS    R1, #0x67 ; 'g'
  080387DE  A820              MOVS    R0, #0xA8
  080387E0  F7F702FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080387E4  1823              MOVS    R3, #0x18
  080387E6  1F22              MOVS    R2, #0x1F
  080387E8  6521              MOVS    R1, #0x65 ; 'e'
  080387EA  A620              MOVS    R0, #0xA6
  080387EC  F6F709FC          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_80387F0:
  ; XREF IN: 0x080387D2(Code_Near_Jump)
  080387F0  0CB0              ADD     SP, SP, #0x30 ; '0'
  080387F2  70BD              POP     {R4-R6,PC}
loc_80387F4:
  ; XREF IN: 0x0803864C(Data_Offset)
  080387F4  8B97              STR     R7, [SP,#0x1F0+arg_3C]
  080387F6  97A3              ADR     R3, loc_8038A54  ; XREF OUT: 0x08038A54:loc_8038A54
  080387F8  3A00              MOVS    R2, R7
  080387FA  0000              MOVS    R0, R0
aDst:
  ; XREF IN: 0x0803865E(Data_Offset)
  080387FC  4453543A00        DCB "DST:",0
loc_8038804:
  ; XREF IN: 0x080386D6(Data_Offset)
  08038804  8E9E              LDR     R6, [SP,#0x1F0+arg_48]
  08038806  8D8F              LDRH    R5, [R1,#0x3C]
  08038808  3A00              MOVS    R2, R7
  0803880A  0000              MOVS    R0, R0
loc_803880C:
  ; XREF IN: 0x080386E8(Data_Offset)
  0803880C  5449              LDR     R1, =0xA8072100  ; XREF OUT: 0x08038960:dword_8038960
  0803880E  4D45              CMP     R5, R9
  08038810  3A00              MOVS    R2, R7
  08038812  0000              MOVS    R0, R0
loc_8038814:
  ; XREF IN: 0x08040804(Data_Offset)
  08038814  F0B5              PUSH    {R4-R7,LR}
  08038816  85B0              SUB     SP, SP, #0x14
  08038818  0DF10902          ADD.W   R2, SP, #0x218+var_210+1
  0803881C  0021              MOVS    R1, #0
  0803881E  02A8              ADD     R0, SP, #0x218+var_210
  08038820  07F041FE          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08038824  DFF8B048          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x080390D8:off_80390D8, 0x20001044:unk_20001044
  08038828  04F22705          ADDW    R5, R4, #0x27 ; '''
  0803882C  EB78              LDRB    R3, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  0803882E  A978              LDRB    R1, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08038830  6A78              LDRB    R2, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08038832  94F82760          LDRB.W  R6, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  08038836  9DF80900          LDRB.W  R0, [SP,#0x218+var_210+1]
  0803883A  404F              LDR     R7, =unk_805B75C  ; XREF OUT: 0x0803893C:off_803893C, 0x0805B75C:unk_805B75C
  0803883C  06EB022C          ADD.W   R12, R6, R2,LSL#8
  08038840  1FFA8CFC          UXTH.W  R12, R12
  08038844  BCF1AD0F          CMP.W   R12, #0xAD
  08038848  0BD3              BCC     loc_8038862  ; XREF OUT: 0x08038862:loc_8038862
  0803884A  97F8712D          LDRB.W  R2, [R7,#(byte_805C4CD - 0x805B75C)]  ; XREF OUT: 0x0805C4CD:byte_805C4CD
  0803884E  0192              STR     R2, [SP,#0x218+var_214]
  08038850  0091              STR     R1, [SP,#0x218+var_218]
  08038852  0122              MOVS    R2, #1
  08038854  9DF80810          LDRB.W  R1, [SP,#0x218+var_210]
  08038858  07EBC000          ADD.W   R0, R7, R0,LSL#3
  0803885C  D0F8740D          LDR.W   R0, [R0,#0xD74]
  08038860  0EE0              B       loc_8038880  ; XREF OUT: 0x08038880:loc_8038880
loc_8038862:
  ; XREF IN: 0x08038848(Code_Near_Jump)
  08038862  06EB0222          ADD.W   R2, R6, R2,LSL#8
  08038866  02EB8206          ADD.W   R6, R2, R2,LSL#2
  0803886A  07EB8606          ADD.W   R6, R7, R6,LSL#2
  0803886E  7278              LDRB    R2, [R6,#1]
  08038870  0192              STR     R2, [SP,#0x218+var_214]
  08038872  0091              STR     R1, [SP,#0x218+var_218]
  08038874  0122              MOVS    R2, #1
  08038876  9DF80810          LDRB.W  R1, [SP,#0x218+var_210]
  0803887A  06EBC000          ADD.W   R0, R6, R0,LSL#3
  0803887E  4068              LDR     R0, [R0,#4]
loc_8038880:
  ; XREF IN: 0x08038860(Code_Near_Jump)
  08038880  07F09CFC          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  08038884  0020              MOVS    R0, #0
  08038886  8DF80C00          STRB.W  R0, [SP,#0x218+var_20C]
  0803888A  0F20              MOVS    R0, #0xF
  0803888C  8DF80D00          STRB.W  R0, [SP,#0x218+var_20B]
  08038890  A520              MOVS    R0, #0xA5
  08038892  8DF80E00          STRB.W  R0, [SP,#0x218+var_20A]
  08038896  7120              MOVS    R0, #0x71 ; 'q'
  08038898  8DF80F00          STRB.W  R0, [SP,#0x218+var_209]
  0803889C  2621              MOVS    R1, #0x26 ; '&'
  0803889E  03A8              ADD     R0, SP, #0x218+var_20C
  080388A0  01F0F4FD          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  080388A4  0022              MOVS    R2, #0
  080388A6  02A9              ADD     R1, SP, #0x218+var_210
  080388A8  0020              MOVS    R0, #0
  080388AA  07F0FCFD          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  080388AE  9DF80900          LDRB.W  R0, [SP,#0x218+var_210+1]
  080388B2  0128              CMP     R0, #1
  080388B4  0CBF              ITE EQ
  080388B6  0721              MOVEQ   R1, #7
  080388B8  0321              MOVNE   R1, #3
  080388BA  0195              STR     R5, [SP,#0x218+var_214]
  080388BC  0DF10A00          ADD.W   R0, SP, #0x218+var_210+2
  080388C0  0090              STR     R0, [SP,#0x218+var_218]
  080388C2  0DF10B03          ADD.W   R3, SP, #0x218+var_210+3
  080388C6  9DF80820          LDRB.W  R2, [SP,#0x218+var_210]
  080388CA  94F84C00          LDRB.W  R0, [R4,#(byte_20001090 - 0x20001044)]  ; XREF OUT: 0x20001090:byte_20001090
  080388CE  07F00FFC          BL      sub_80400F0  ; XREF OUT: 0x080400F0:sub_80400F0
  080388D2  A978              LDRB    R1, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  080388D4  E878              LDRB    R0, [R5,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  080388D6  07F0ADFC          BL      sub_8040234  ; XREF OUT: 0x08040234:sub_8040234
  080388DA  94F87F00          LDRB.W  R0, [R4,#(byte_200010C3 - 0x20001044)]  ; XREF OUT: 0x200010C3:byte_200010C3
  080388DE  0228              CMP     R0, #2
  080388E0  0BD1              BNE     loc_80388FA  ; XREF OUT: 0x080388FA:loc_80388FA
  080388E2  0120              MOVS    R0, #1
  080388E4  0090              STR     R0, [SP,#0x218+var_218]
  080388E6  2323              MOVS    R3, #0x23 ; '#'
  080388E8  1922              MOVS    R2, #0x19
  080388EA  1121              MOVS    R1, #0x11
  080388EC  AD20              MOVS    R0, #0xAD
  080388EE  F7F77BF9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080388F2  2723              MOVS    R3, #0x27 ; '''
  080388F4  1D22              MOVS    R2, #0x1D
  080388F6  0F21              MOVS    R1, #0xF
  080388F8  1AE0              B       loc_8038930  ; XREF OUT: 0x08038930:loc_8038930
loc_80388FA:
  ; XREF IN: 0x080388E0(Code_Near_Jump)
  080388FA  0328              CMP     R0, #3
  080388FC  0BD1              BNE     loc_8038916  ; XREF OUT: 0x08038916:loc_8038916
  080388FE  0120              MOVS    R0, #1
  08038900  0090              STR     R0, [SP,#0x218+var_218]
  08038902  2323              MOVS    R3, #0x23 ; '#'
  08038904  1922              MOVS    R2, #0x19
  08038906  3D21              MOVS    R1, #0x3D ; '='
  08038908  AD20              MOVS    R0, #0xAD
  0803890A  F7F76DF9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803890E  2723              MOVS    R3, #0x27 ; '''
  08038910  1D22              MOVS    R2, #0x1D
  08038912  3B21              MOVS    R1, #0x3B ; ';'
  08038914  0CE0              B       loc_8038930  ; XREF OUT: 0x08038930:loc_8038930
loc_8038916:
  ; XREF IN: 0x080388FC(Code_Near_Jump)
  08038916  0428              CMP     R0, #4
  08038918  0DD1              BNE     loc_8038936  ; XREF OUT: 0x08038936:loc_8038936
  0803891A  0120              MOVS    R0, #1
  0803891C  0090              STR     R0, [SP,#0x218+var_218]
  0803891E  1323              MOVS    R3, #0x13
  08038920  1922              MOVS    R2, #0x19
  08038922  6B21              MOVS    R1, #0x6B ; 'k'
  08038924  AD20              MOVS    R0, #0xAD
  08038926  F7F75FF9          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803892A  1723              MOVS    R3, #0x17
  0803892C  1D22              MOVS    R2, #0x1D
  0803892E  6921              MOVS    R1, #0x69 ; 'i'
loc_8038930:
  ; XREF IN: 0x080388F8(Code_Near_Jump), 0x08038914(Code_Near_Jump)
  08038930  AB20              MOVS    R0, #0xAB
  08038932  F6F766FB          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_8038936:
  ; XREF IN: 0x08038918(Code_Near_Jump)
  08038936  05B0              ADD     SP, SP, #0x14
  08038938  F0BD              POP     {R4-R7,PC}
off_803893C:
  ; XREF IN: 0x08037B70(Data_Read), 0x080383A2(Data_Read), 0x0803883A(Data_Read)
  0803893C  5CB70508          DCD unk_805B75C  ; XREF OUT: 0x0805B75C:unk_805B75C
off_8038940:
  ; XREF IN: 0x08037D64(Data_Read), 0x08037EBC(Data_Read)
  08038940  44260508          DCD unk_8052644  ; XREF OUT: 0x08052644:unk_8052644
off_8038944:
  ; XREF IN: 0x08037D70(Data_Read), 0x08037E0E(Data_Read), 0x08037E9E(Data_Read), 0x08037EC8(Data_Read), 0x08037EE4(Data_Read)
  08038944  2C230508          DCD unk_805232C  ; XREF OUT: 0x0805232C:unk_805232C
off_8038948:
  ; XREF IN: 0x08037F40(Data_Read)
  08038948  E0250508          DCD unk_80525E0  ; XREF OUT: 0x080525E0:unk_80525E0
off_803894C:
  ; XREF IN: 0x08037F50(Data_Read)
  0803894C  8C250508          DCD unk_805258C  ; XREF OUT: 0x0805258C:unk_805258C
off_8038950:
  ; XREF IN: 0x08037F5E(Data_Read)
  08038950  3C230508          DCD unk_805233C  ; XREF OUT: 0x0805233C:unk_805233C
off_8038954:
  ; XREF IN: 0x08037F88(Data_Read)
  08038954  74240508          DCD unk_8052474  ; XREF OUT: 0x08052474:unk_8052474
loc_8038958:
  ; XREF IN: 0x0804080C(Data_Offset)
  08038958  F0B5              PUSH    {R4-R7,LR}
  0803895A  99B0              SUB     SP, SP, #0x64 ; 'd'
  0803895C  0DF11F02          ADD.W   R2, SP, #0x27C+var_25D
dword_8038960:
  ; XREF IN: 0x0803880C(Data_Read)
  08038960  002107A8          DCD 0xA8072100
loc_8038A54:
  ; XREF IN: 0x080387F6(Data_Offset)
  08038A54  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038A58  0220              MOVS    R0, #2
  08038A5A  8DF81900          STRB.W  R0, [SP,#0x27C+var_263]
  08038A5E  0720              MOVS    R0, #7
  08038A60  8DF81000          STRB.W  R0, [SP,#0x27C+var_26C]
  08038A64  0821              MOVS    R1, #8
  08038A66  04F13800          ADD.W   R0, R4, #0x38 ; '8'
  08038A6A  F7F75DF9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08038A6E  8DF81800          STRB.W  R0, [SP,#0x27C+var_264]
  08038A72  04F23800          ADDW    R0, R4, #0x38 ; '8'
  08038A76  0590              STR     R0, [SP,#0x27C+var_268]
  08038A78  0022              MOVS    R2, #0
  08038A7A  04A9              ADD     R1, SP, #0x27C+var_26C
  08038A7C  03A8              ADD     R0, SP, #0x27C+var_270
  08038A7E  01F0A9FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08038A82  1320              MOVS    R0, #0x13
  08038A84  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038A88  2320              MOVS    R0, #0x23 ; '#'
  08038A8A  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038A8E  3C20              MOVS    R0, #0x3C ; '<'
  08038A90  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038A94  0220              MOVS    R0, #2
  08038A96  8DF81900          STRB.W  R0, [SP,#0x27C+var_263]
  08038A9A  0720              MOVS    R0, #7
  08038A9C  8DF81000          STRB.W  R0, [SP,#0x27C+var_26C]
  08038AA0  0B21              MOVS    R1, #0xB
  08038AA2  04F14000          ADD.W   R0, R4, #0x40 ; '@'
  08038AA6  F7F73FF9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08038AAA  8DF81800          STRB.W  R0, [SP,#0x27C+var_264]
  08038AAE  04F24000          ADDW    R0, R4, #0x40 ; '@'
  08038AB2  0590              STR     R0, [SP,#0x27C+var_268]
  08038AB4  0022              MOVS    R2, #0
  08038AB6  04A9              ADD     R1, SP, #0x27C+var_26C
  08038AB8  03A8              ADD     R0, SP, #0x27C+var_270
  08038ABA  01F08BFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08038ABE  6720              MOVS    R0, #0x67 ; 'g'
  08038AC0  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038AC4  2320              MOVS    R0, #0x23 ; '#'
  08038AC6  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038ACA  2420              MOVS    R0, #0x24 ; '$'
  08038ACC  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038AD0  0020              MOVS    R0, #0
  08038AD2  8DF81900          STRB.W  R0, [SP,#0x27C+var_263]
  08038AD6  0720              MOVS    R0, #7
  08038AD8  8DF81000          STRB.W  R0, [SP,#0x27C+var_26C]
  08038ADC  0621              MOVS    R1, #6
  08038ADE  04F14B00          ADD.W   R0, R4, #0x4B ; 'K'
  08038AE2  F7F721F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08038AE6  8DF81800          STRB.W  R0, [SP,#0x27C+var_264]
  08038AEA  04F24B00          ADDW    R0, R4, #0x4B ; 'K'
  08038AEE  0590              STR     R0, [SP,#0x27C+var_268]
  08038AF0  0022              MOVS    R2, #0
  08038AF2  04A9              ADD     R1, SP, #0x27C+var_26C
  08038AF4  03A8              ADD     R0, SP, #0x27C+var_270
  08038AF6  01F06DFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08038AFA  9120              MOVS    R0, #0x91
  08038AFC  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038B00  2320              MOVS    R0, #0x23 ; '#'
  08038B02  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038B06  0C20              MOVS    R0, #0xC
  08038B08  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038B0C  0020              MOVS    R0, #0
  08038B0E  8DF81900          STRB.W  R0, [SP,#0x27C+var_263]
  08038B12  0720              MOVS    R0, #7
  08038B14  8DF81000          STRB.W  R0, [SP,#0x27C+var_26C]
  08038B18  0221              MOVS    R1, #2
  08038B1A  04F15100          ADD.W   R0, R4, #0x51 ; 'Q'
  08038B1E  F7F703F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08038B22  8DF81800          STRB.W  R0, [SP,#0x27C+var_264]
  08038B26  04F25100          ADDW    R0, R4, #0x51 ; 'Q'
  08038B2A  17E0              B       loc_8038B5C  ; XREF OUT: 0x08038B5C:loc_8038B5C
loc_8038B5C:
  ; XREF IN: 0x08038B2A(Code_Near_Jump)
  08038B5C  0590              STR     R0, [SP,#0x27C+var_268]
  08038B5E  0022              MOVS    R2, #0
  08038B60  04A9              ADD     R1, SP, #0x27C+var_26C
  08038B62  03A8              ADD     R0, SP, #0x27C+var_270
  08038B64  01F036FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08038B68  94F85300          LDRB.W  R0, [R4,#0x53]
  08038B6C  0128              CMP     R0, #1
  08038B6E  04BF              ITT EQ
  08038B70  0023              MOVEQ   R3, #0
  08038B72  DFF89C2C          LDREQ.W R2, =unk_804D098  ; XREF OUT: 0x08039810:off_8039810, 0x0804D098:unk_804D098
  08038B76  04D0              BEQ     loc_8038B82  ; XREF OUT: 0x08038B82:loc_8038B82
  08038B78  0228              CMP     R0, #2
  08038B7A  06D1              BNE     loc_8038B8A  ; XREF OUT: 0x08038B8A:loc_8038B8A
  08038B7C  0023              MOVS    R3, #0
  08038B7E  DFF8942C          LDR.W   R2, =unk_804D0A0  ; XREF OUT: 0x08039814:off_8039814, 0x0804D0A0:unk_804D0A0
loc_8038B82:
  ; XREF IN: 0x08038B76(Code_Near_Jump)
  08038B82  3221              MOVS    R1, #0x32 ; '2'
  08038B84  1C20              MOVS    R0, #0x1C
  08038B86  03F077FA          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_8038B8A:
  ; XREF IN: 0x08038B7A(Code_Near_Jump)
  08038B8A  6622              MOVS    R2, #0x66 ; 'f'
  08038B8C  3421              MOVS    R1, #0x34 ; '4'
  08038B8E  3120              MOVS    R0, #0x31 ; '1'
  08038B90  F6F78CF9          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08038B94  0722              MOVS    R2, #7
  08038B96  3421              MOVS    R1, #0x34 ; '4'
  08038B98  3120              MOVS    R0, #0x31 ; '1'
  08038B9A  F6F7AEFA          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08038B9E  6622              MOVS    R2, #0x66 ; 'f'
  08038BA0  3A21              MOVS    R1, #0x3A ; ':'
  08038BA2  3120              MOVS    R0, #0x31 ; '1'
  08038BA4  F6F782F9          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08038BA8  0722              MOVS    R2, #7
  08038BAA  3421              MOVS    R1, #0x34 ; '4'
  08038BAC  9620              MOVS    R0, #0x96
  08038BAE  F6F7A4FA          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08038BB2  04F25305          ADDW    R5, R4, #0x53 ; 'S'
  08038BB6  A878              LDRB    R0, [R5,#2]
  08038BB8  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038BBC  6528              CMP     R0, #0x65 ; 'e'
  08038BBE  24BF              ITT CS
  08038BC0  6420              MOVCS   R0, #0x64 ; 'd'
  08038BC2  8DF80E00          STRBCS.W R0, [SP,#0x27C+var_26E]
  08038BC6  3220              MOVS    R0, #0x32 ; '2'
  08038BC8  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038BCC  3520              MOVS    R0, #0x35 ; '5'
  08038BCE  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038BD2  0520              MOVS    R0, #5
  08038BD4  8DF80F00          STRB.W  R0, [SP,#0x27C+var_26D]
  08038BD8  2521              MOVS    R1, #0x25 ; '%'
  08038BDA  03A8              ADD     R0, SP, #0x27C+var_270
  08038BDC  01F056FC          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08038BE0  E3A6              ADR     R6, unk_8038F70  ; XREF OUT: 0x08038F70:unk_8038F70
  08038BE2  0322              MOVS    R2, #3
  08038BE4  E3A1              ADR     R1, loc_8038F74  ; XREF OUT: 0x08038F74:loc_8038F74
  08038BE6  04F15E00          ADD.W   R0, R4, #0x5E ; '^'
  08038BEA  F8F77BFA          BL      sub_80310E4  ; XREF OUT: 0x080310E4:sub_80310E4
  08038BEE  0028              CMP     R0, #0
  08038BF0  3DD1              BNE     loc_8038C6E  ; XREF OUT: 0x08038C6E:loc_8038C6E
  08038BF2  5020              MOVS    R0, #0x50 ; 'P'
  08038BF4  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038BF8  3D20              MOVS    R0, #0x3D ; '='
  08038BFA  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038BFE  1E20              MOVS    R0, #0x1E
  08038C00  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038C04  0220              MOVS    R0, #2
  08038C06  8DF81900          STRB.W  R0, [SP,#0x27C+var_263]
  08038C0A  0720              MOVS    R0, #7
  08038C0C  8DF81000          STRB.W  R0, [SP,#0x27C+var_26C]
  08038C10  0821              MOVS    R1, #8
  08038C12  04F15600          ADD.W   R0, R4, #0x56 ; 'V'
  08038C16  F7F787F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08038C1A  8DF81800          STRB.W  R0, [SP,#0x27C+var_264]
  08038C1E  04F25600          ADDW    R0, R4, #0x56 ; 'V'
  08038C22  0590              STR     R0, [SP,#0x27C+var_268]
  08038C24  0022              MOVS    R2, #0
  08038C26  04A9              ADD     R1, SP, #0x27C+var_26C
  08038C28  03A8              ADD     R0, SP, #0x27C+var_270
  08038C2A  01F0D3FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08038C2E  7020              MOVS    R0, #0x70 ; 'p'
  08038C30  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038C34  3D20              MOVS    R0, #0x3D ; '='
  08038C36  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038C3A  0620              MOVS    R0, #6
  08038C3C  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038C40  0120              MOVS    R0, #1
  08038C42  8DF81900          STRB.W  R0, [SP,#0x27C+var_263]
  08038C46  0720              MOVS    R0, #7
  08038C48  8DF81000          STRB.W  R0, [SP,#0x27C+var_26C]
  08038C4C  0120              MOVS    R0, #1
  08038C4E  8DF81800          STRB.W  R0, [SP,#0x27C+var_264]
  08038C52  0596              STR     R6, [SP,#0x27C+var_268]
  08038C54  0022              MOVS    R2, #0
  08038C56  04A9              ADD     R1, SP, #0x27C+var_26C
  08038C58  03A8              ADD     R0, SP, #0x27C+var_270
  08038C5A  01F0BBFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08038C5E  7820              MOVS    R0, #0x78 ; 'x'
  08038C60  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038C64  3D20              MOVS    R0, #0x3D ; '='
  08038C66  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038C6A  1E20              MOVS    R0, #0x1E
  08038C6C  82E0              B       loc_8038D74  ; XREF OUT: 0x08038D74:loc_8038D74
loc_8038C6E:
  ; XREF IN: 0x08038BF0(Code_Near_Jump)
  08038C6E  0122              MOVS    R2, #1
  08038C70  C1A1              ADR     R1, loc_8038F78  ; XREF OUT: 0x08038F78:loc_8038F78
  08038C72  04F15E00          ADD.W   R0, R4, #0x5E ; '^'
  08038C76  F8F735FA          BL      sub_80310E4  ; XREF OUT: 0x080310E4:sub_80310E4
  08038C7A  0028              CMP     R0, #0
  08038C7C  3DD1              BNE     loc_8038CFA  ; XREF OUT: 0x08038CFA:loc_8038CFA
  08038C7E  3820              MOVS    R0, #0x38 ; '8'
  08038C80  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038C84  3D20              MOVS    R0, #0x3D ; '='
  08038C86  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038C8A  2A20              MOVS    R0, #0x2A ; '*'
  08038C8C  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038C90  0220              MOVS    R0, #2
  08038C92  8DF81900          STRB.W  R0, [SP,#0x27C+var_263]
  08038C96  0720              MOVS    R0, #7
  08038C98  8DF81000          STRB.W  R0, [SP,#0x27C+var_26C]
  08038C9C  0821              MOVS    R1, #8
  08038C9E  04F15600          ADD.W   R0, R4, #0x56 ; 'V'
  08038CA2  F7F741F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08038CA6  8DF81800          STRB.W  R0, [SP,#0x27C+var_264]
  08038CAA  04F25600          ADDW    R0, R4, #0x56 ; 'V'
  08038CAE  0590              STR     R0, [SP,#0x27C+var_268]
  08038CB0  0022              MOVS    R2, #0
  08038CB2  04A9              ADD     R1, SP, #0x27C+var_26C
  08038CB4  03A8              ADD     R0, SP, #0x27C+var_270
  08038CB6  01F08DFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08038CBA  6420              MOVS    R0, #0x64 ; 'd'
  08038CBC  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038CC0  3D20              MOVS    R0, #0x3D ; '='
  08038CC2  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038CC6  0620              MOVS    R0, #6
  08038CC8  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038CCC  0120              MOVS    R0, #1
  08038CCE  8DF81900          STRB.W  R0, [SP,#0x27C+var_263]
  08038CD2  0720              MOVS    R0, #7
  08038CD4  8DF81000          STRB.W  R0, [SP,#0x27C+var_26C]
  08038CD8  0120              MOVS    R0, #1
  08038CDA  8DF81800          STRB.W  R0, [SP,#0x27C+var_264]
  08038CDE  0596              STR     R6, [SP,#0x27C+var_268]
  08038CE0  0022              MOVS    R2, #0
  08038CE2  04A9              ADD     R1, SP, #0x27C+var_26C
  08038CE4  03A8              ADD     R0, SP, #0x27C+var_270
  08038CE6  01F075FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08038CEA  6C20              MOVS    R0, #0x6C ; 'l'
  08038CEC  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038CF0  3D20              MOVS    R0, #0x3D ; '='
  08038CF2  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038CF6  2A20              MOVS    R0, #0x2A ; '*'
  08038CF8  3CE0              B       loc_8038D74  ; XREF OUT: 0x08038D74:loc_8038D74
loc_8038CFA:
  ; XREF IN: 0x08038C7C(Code_Near_Jump)
  08038CFA  2C20              MOVS    R0, #0x2C ; ','
  08038CFC  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038D00  3D20              MOVS    R0, #0x3D ; '='
  08038D02  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038D06  3020              MOVS    R0, #0x30 ; '0'
  08038D08  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038D0C  0220              MOVS    R0, #2
  08038D0E  8DF81900          STRB.W  R0, [SP,#0x27C+var_263]
  08038D12  0720              MOVS    R0, #7
  08038D14  8DF81000          STRB.W  R0, [SP,#0x27C+var_26C]
  08038D18  0821              MOVS    R1, #8
  08038D1A  04F15600          ADD.W   R0, R4, #0x56 ; 'V'
  08038D1E  F7F703F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08038D22  8DF81800          STRB.W  R0, [SP,#0x27C+var_264]
  08038D26  04F25600          ADDW    R0, R4, #0x56 ; 'V'
  08038D2A  0590              STR     R0, [SP,#0x27C+var_268]
  08038D2C  0022              MOVS    R2, #0
  08038D2E  04A9              ADD     R1, SP, #0x27C+var_26C
  08038D30  03A8              ADD     R0, SP, #0x27C+var_270
  08038D32  01F04FFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08038D36  5E20              MOVS    R0, #0x5E ; '^'
  08038D38  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038D3C  3D20              MOVS    R0, #0x3D ; '='
  08038D3E  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038D42  0620              MOVS    R0, #6
  08038D44  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038D48  0120              MOVS    R0, #1
  08038D4A  8DF81900          STRB.W  R0, [SP,#0x27C+var_263]
  08038D4E  0720              MOVS    R0, #7
  08038D50  8DF81000          STRB.W  R0, [SP,#0x27C+var_26C]
  08038D54  0120              MOVS    R0, #1
  08038D56  8DF81800          STRB.W  R0, [SP,#0x27C+var_264]
  08038D5A  0596              STR     R6, [SP,#0x27C+var_268]
  08038D5C  0022              MOVS    R2, #0
  08038D5E  04A9              ADD     R1, SP, #0x27C+var_26C
  08038D60  03A8              ADD     R0, SP, #0x27C+var_270
  08038D62  01F037FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08038D66  6620              MOVS    R0, #0x66 ; 'f'
  08038D68  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038D6C  3D20              MOVS    R0, #0x3D ; '='
  08038D6E  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038D72  3020              MOVS    R0, #0x30 ; '0'
loc_8038D74:
  ; XREF IN: 0x08038C6C(Code_Near_Jump), 0x08038CF8(Code_Near_Jump)
  08038D74  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038D78  0220              MOVS    R0, #2
  08038D7A  8DF81900          STRB.W  R0, [SP,#0x27C+var_263]
  08038D7E  0720              MOVS    R0, #7
  08038D80  8DF81000          STRB.W  R0, [SP,#0x27C+var_26C]
  08038D84  0821              MOVS    R1, #8
  08038D86  04F15E00          ADD.W   R0, R4, #0x5E ; '^'
  08038D8A  F6F7CDFF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08038D8E  8DF81800          STRB.W  R0, [SP,#0x27C+var_264]
  08038D92  04F25E00          ADDW    R0, R4, #0x5E ; '^'
  08038D96  0590              STR     R0, [SP,#0x27C+var_268]
  08038D98  0022              MOVS    R2, #0
  08038D9A  04A9              ADD     R1, SP, #0x27C+var_26C
  08038D9C  03A8              ADD     R0, SP, #0x27C+var_270
  08038D9E  01F019FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08038DA2  0F20              MOVS    R0, #0xF
  08038DA4  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038DA8  6B20              MOVS    R0, #0x6B ; 'k'
  08038DAA  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038DAE  1820              MOVS    R0, #0x18
  08038DB0  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038DB4  0220              MOVS    R0, #2
  08038DB6  8DF81900          STRB.W  R0, [SP,#0x27C+var_263]
  08038DBA  0720              MOVS    R0, #7
  08038DBC  8DF81000          STRB.W  R0, [SP,#0x27C+var_26C]
  08038DC0  0421              MOVS    R1, #4
  08038DC2  04F16600          ADD.W   R0, R4, #0x66 ; 'f'
  08038DC6  F6F7AFFF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08038DCA  8DF81800          STRB.W  R0, [SP,#0x27C+var_264]
  08038DCE  04F26600          ADDW    R0, R4, #0x66 ; 'f'
  08038DD2  0590              STR     R0, [SP,#0x27C+var_268]
  08038DD4  0022              MOVS    R2, #0
  08038DD6  04A9              ADD     R1, SP, #0x27C+var_26C
  08038DD8  03A8              ADD     R0, SP, #0x27C+var_270
  08038DDA  01F0FBFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08038DDE  2920              MOVS    R0, #0x29 ; ')'
  08038DE0  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038DE4  6B20              MOVS    R0, #0x6B ; 'k'
  08038DE6  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038DEA  7820              MOVS    R0, #0x78 ; 'x'
  08038DEC  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038DF0  0020              MOVS    R0, #0
  08038DF2  8DF83900          STRB.W  R0, [SP,#0x27C+var_243]
  08038DF6  0720              MOVS    R0, #7
  08038DF8  8DF83000          STRB.W  R0, [SP,#0x27C+var_24C]
  08038DFC  0D21              MOVS    R1, #0xD
  08038DFE  04F17D00          ADD.W   R0, R4, #0x7D ; '}'
  08038E02  F6F791FF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08038E06  8DF83800          STRB.W  R0, [SP,#0x27C+var_244]
  08038E0A  04F27D00          ADDW    R0, R4, #0x7D ; '}'
  08038E0E  0D90              STR     R0, [SP,#0x27C+var_248]
  08038E10  E87D              LDRB    R0, [R5,#0x17]
  08038E12  0028              CMP     R0, #0
  08038E14  4DD0              BEQ     loc_8038EB2  ; XREF OUT: 0x08038EB2:loc_8038EB2
  08038E16  0022              MOVS    R2, #0
  08038E18  07A9              ADD     R1, SP, #0x27C+var_260
  08038E1A  0020              MOVS    R0, #0
  08038E1C  07F043FB          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08038E20  9DF81C00          LDRB.W  R0, [SP,#0x27C+var_260]
  08038E24  8DF82400          STRB.W  R0, [SP,#0x27C+var_258]
  08038E28  0020              MOVS    R0, #0
  08038E2A  8DF82D00          STRB.W  R0, [SP,#0x27C+var_250+1]
  08038E2E  1221              MOVS    R1, #0x12
  08038E30  04F16B00          ADD.W   R0, R4, #0x6B ; 'k'
  08038E34  F6F778FF          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08038E38  8DF82C00          STRB.W  R0, [SP,#0x27C+var_250]
  08038E3C  04F26B00          ADDW    R0, R4, #0x6B ; 'k'
  08038E40  0A90              STR     R0, [SP,#0x27C+var_254]
  08038E42  2221              MOVS    R1, #0x22 ; '"'
  08038E44  0FA8              ADD     R0, SP, #0x27C+var_240
  08038E46  F7F7FFFB          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  08038E4A  2820              MOVS    R0, #0x28 ; '('
  08038E4C  8DF83C00          STRB.W  R0, [SP,#0x27C+var_240]
  08038E50  9DF82C20          LDRB.W  R2, [SP,#0x27C+var_250]
  08038E54  04F16B01          ADD.W   R1, R4, #0x6B ; 'k'
  08038E58  0DF13D00          ADD.W   R0, SP, #0x27C+var_23F
  08038E5C  F7F714FC          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08038E60  9DF82C00          LDRB.W  R0, [SP,#0x27C+var_250]
  08038E64  0FA9              ADD     R1, SP, #0x27C+var_240
  08038E66  4018              ADDS    R0, R0, R1
  08038E68  2921              MOVS    R1, #0x29 ; ')'
  08038E6A  4170              STRB    R1, [R0,#1]
  08038E6C  0FA8              ADD     R0, SP, #0x27C+var_240
  08038E6E  F7F755FC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08038E72  8DF82C00          STRB.W  R0, [SP,#0x27C+var_250]
  08038E76  0FA8              ADD     R0, SP, #0x27C+var_240
  08038E78  0A90              STR     R0, [SP,#0x27C+var_254]
  08038E7A  0DF11D00          ADD.W   R0, SP, #0x27C+var_25F
  08038E7E  0290              STR     R0, [SP,#0x27C+var_274]
  08038E80  0DF11E00          ADD.W   R0, SP, #0x27C+var_25E
  08038E84  0190              STR     R0, [SP,#0x27C+var_278]
  08038E86  9DF80E00          LDRB.W  R0, [SP,#0x27C+var_26E]
  08038E8A  0090              STR     R0, [SP,#0x27C+var_27C]
  08038E8C  09AB              ADD     R3, SP, #0x27C+var_258
  08038E8E  0CAA              ADD     R2, SP, #0x27C+var_24C
  08038E90  0021              MOVS    R1, #0
  08038E92  0846              MOV     R0, R1
  08038E94  05F06CFB          BL      sub_803E570  ; XREF OUT: 0x0803E570:sub_803E570
  08038E98  9DF81D00          LDRB.W  R0, [SP,#0x27C+var_25F]
  08038E9C  0190              STR     R0, [SP,#0x27C+var_278]
  08038E9E  9DF81E00          LDRB.W  R0, [SP,#0x27C+var_25E]
  08038EA2  0090              STR     R0, [SP,#0x27C+var_27C]
  08038EA4  0023              MOVS    R3, #0
  08038EA6  09AA              ADD     R2, SP, #0x27C+var_258
  08038EA8  0CA9              ADD     R1, SP, #0x27C+var_24C
  08038EAA  03A8              ADD     R0, SP, #0x27C+var_270
  08038EAC  01F020FC          BL      sub_803A6F0  ; XREF OUT: 0x0803A6F0:sub_803A6F0
  08038EB0  16E0              B       loc_8038EE0  ; XREF OUT: 0x08038EE0:loc_8038EE0
loc_8038EB2:
  ; XREF IN: 0x08038E14(Code_Near_Jump)
  08038EB2  0DF11D00          ADD.W   R0, SP, #0x27C+var_25F
  08038EB6  0190              STR     R0, [SP,#0x27C+var_278]
  08038EB8  0DF11E00          ADD.W   R0, SP, #0x27C+var_25E
  08038EBC  0090              STR     R0, [SP,#0x27C+var_27C]
  08038EBE  9DF80E30          LDRB.W  R3, [SP,#0x27C+var_26E]
  08038EC2  0CAA              ADD     R2, SP, #0x27C+var_24C
  08038EC4  0021              MOVS    R1, #0
  08038EC6  0020              MOVS    R0, #0
  08038EC8  05F014FB          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08038ECC  9DF81D00          LDRB.W  R0, [SP,#0x27C+var_25F]
  08038ED0  0090              STR     R0, [SP,#0x27C+var_27C]
  08038ED2  9DF81E30          LDRB.W  R3, [SP,#0x27C+var_25E]
  08038ED6  0022              MOVS    R2, #0
  08038ED8  0CA9              ADD     R1, SP, #0x27C+var_24C
  08038EDA  03A8              ADD     R0, SP, #0x27C+var_270
  08038EDC  01F0BFFB          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_8038EE0:
  ; XREF IN: 0x08038EB0(Code_Near_Jump)
  08038EE0  0320              MOVS    R0, #3
  08038EE2  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038EE6  4C20              MOVS    R0, #0x4C ; 'L'
  08038EE8  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038EEC  1F20              MOVS    R0, #0x1F
  08038EEE  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038EF2  1520              MOVS    R0, #0x15
  08038EF4  8DF80F00          STRB.W  R0, [SP,#0x27C+var_26D]
  08038EF8  DFF8286B          LDR.W   R6, =unk_804D018  ; XREF OUT: 0x08039A24:off_8039A24, 0x0804D018:unk_804D018
  08038EFC  0896              STR     R6, [SP,#0x27C+var_25C]
  08038EFE  0520              MOVS    R0, #5
  08038F00  0190              STR     R0, [SP,#0x27C+var_278]
  08038F02  0920              MOVS    R0, #9
  08038F04  0090              STR     R0, [SP,#0x27C+var_27C]
  08038F06  08AB              ADD     R3, SP, #0x27C+var_25C
  08038F08  0022              MOVS    R2, #0
  08038F0A  2A21              MOVS    R1, #0x2A ; '*'
  08038F0C  03A8              ADD     R0, SP, #0x27C+var_270
  08038F0E  01F0C4FD          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  08038F12  2B20              MOVS    R0, #0x2B ; '+'
  08038F14  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038F18  4C20              MOVS    R0, #0x4C ; 'L'
  08038F1A  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038F1E  1F20              MOVS    R0, #0x1F
  08038F20  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038F24  1520              MOVS    R0, #0x15
  08038F26  8DF80F00          STRB.W  R0, [SP,#0x27C+var_26D]
  08038F2A  06F10800          ADD.W   R0, R6, #8
  08038F2E  0890              STR     R0, [SP,#0x27C+var_25C]
  08038F30  0520              MOVS    R0, #5
  08038F32  0190              STR     R0, [SP,#0x27C+var_278]
  08038F34  0920              MOVS    R0, #9
  08038F36  0090              STR     R0, [SP,#0x27C+var_27C]
  08038F38  08AB              ADD     R3, SP, #0x27C+var_25C
  08038F3A  0022              MOVS    R2, #0
  08038F3C  2A21              MOVS    R1, #0x2A ; '*'
  08038F3E  03A8              ADD     R0, SP, #0x27C+var_270
  08038F40  01F0ABFD          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  08038F44  4D20              MOVS    R0, #0x4D ; 'M'
  08038F46  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038F4A  4C20              MOVS    R0, #0x4C ; 'L'
  08038F4C  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038F50  2E20              MOVS    R0, #0x2E ; '.'
  08038F52  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038F56  1520              MOVS    R0, #0x15
  08038F58  8DF80F00          STRB.W  R0, [SP,#0x27C+var_26D]
  08038F5C  6878              LDRB    R0, [R5,#1]
  08038F5E  68B9              CBNZ    R0, loc_8038F7C  ; XREF OUT: 0x08038F7C:loc_8038F7C
  08038F60  0520              MOVS    R0, #5
  08038F62  0190              STR     R0, [SP,#0x27C+var_278]
  08038F64  1220              MOVS    R0, #0x12
  08038F66  0090              STR     R0, [SP,#0x27C+var_27C]
  08038F68  0023              MOVS    R3, #0
  08038F6A  0022              MOVS    R2, #0
  08038F6C  13E0              B       loc_8038F96  ; XREF OUT: 0x08038F96:loc_8038F96
loc_8038F74:
  ; XREF IN: 0x08038BE4(Data_Offset)
  08038F74  2020              MOVS    R0, #0x20 ; ' '
  08038F76  2000              MOVS    R0, R4
loc_8038F78:
  ; XREF IN: 0x08038C70(Data_Offset)
  08038F78  2000              MOVS    R0, R4
  08038F7A  0000              MOVS    R0, R0
loc_8038F7C:
  ; XREF IN: 0x08038F5E(Code_Near_Jump)
  08038F7C  0128              CMP     R0, #1
  08038F7E  0CBF              ITE EQ
  08038F80  06F22800          ADDWEQ  R0, R6, #0x28 ; '('
  08038F84  06F23000          ADDWNE  R0, R6, #0x30 ; '0'
  08038F88  0890              STR     R0, [SP,#0x27C+var_25C]
  08038F8A  0520              MOVS    R0, #5
  08038F8C  0190              STR     R0, [SP,#0x27C+var_278]
  08038F8E  1220              MOVS    R0, #0x12
  08038F90  0090              STR     R0, [SP,#0x27C+var_27C]
  08038F92  08AB              ADD     R3, SP, #0x27C+var_25C
  08038F94  0022              MOVS    R2, #0
loc_8038F96:
  ; XREF IN: 0x08038F6C(Code_Near_Jump)
  08038F96  2A21              MOVS    R1, #0x2A ; '*'
  08038F98  03A8              ADD     R0, SP, #0x27C+var_270
  08038F9A  01F07EFD          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  08038F9E  7E20              MOVS    R0, #0x7E ; '~'
  08038FA0  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038FA4  4C20              MOVS    R0, #0x4C ; 'L'
  08038FA6  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038FAA  1F20              MOVS    R0, #0x1F
  08038FAC  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038FB0  1520              MOVS    R0, #0x15
  08038FB2  8DF80F00          STRB.W  R0, [SP,#0x27C+var_26D]
  08038FB6  06F11800          ADD.W   R0, R6, #0x18
  08038FBA  0890              STR     R0, [SP,#0x27C+var_25C]
  08038FBC  0520              MOVS    R0, #5
  08038FBE  0190              STR     R0, [SP,#0x27C+var_278]
  08038FC0  0A20              MOVS    R0, #0xA
  08038FC2  0090              STR     R0, [SP,#0x27C+var_27C]
  08038FC4  08AB              ADD     R3, SP, #0x27C+var_25C
  08038FC6  0022              MOVS    R2, #0
  08038FC8  2A21              MOVS    R1, #0x2A ; '*'
  08038FCA  03A8              ADD     R0, SP, #0x27C+var_270
  08038FCC  01F065FD          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  08038FD0  A620              MOVS    R0, #0xA6
  08038FD2  8DF80C00          STRB.W  R0, [SP,#0x27C+var_270]
  08038FD6  4C20              MOVS    R0, #0x4C ; 'L'
  08038FD8  8DF80D00          STRB.W  R0, [SP,#0x27C+var_26F]
  08038FDC  1F20              MOVS    R0, #0x1F
  08038FDE  8DF80E00          STRB.W  R0, [SP,#0x27C+var_26E]
  08038FE2  1520              MOVS    R0, #0x15
  08038FE4  8DF80F00          STRB.W  R0, [SP,#0x27C+var_26D]
  08038FE8  06F12000          ADD.W   R0, R6, #0x20 ; ' '
  08038FEC  0890              STR     R0, [SP,#0x27C+var_25C]
  08038FEE  0520              MOVS    R0, #5
  08038FF0  0190              STR     R0, [SP,#0x27C+var_278]
  08038FF2  0920              MOVS    R0, #9
  08038FF4  0090              STR     R0, [SP,#0x27C+var_27C]
  08038FF6  08AB              ADD     R3, SP, #0x27C+var_25C
  08038FF8  0022              MOVS    R2, #0
  08038FFA  2A21              MOVS    R1, #0x2A ; '*'
  08038FFC  03A8              ADD     R0, SP, #0x27C+var_270
  08038FFE  01F04CFD          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  08039002  0520              MOVS    R0, #5
  08039004  0290              STR     R0, [SP,#0x27C+var_274]
  08039006  0620              MOVS    R0, #6
  08039008  0190              STR     R0, [SP,#0x27C+var_278]
  0803900A  3448              LDR     R0, =unk_804BDCC  ; XREF OUT: 0x080390DC:off_80390DC, 0x0804BDCC:unk_804BDCC
  0803900C  0090              STR     R0, [SP,#0x27C+var_27C]
  0803900E  1823              MOVS    R3, #0x18
  08039010  1F22              MOVS    R2, #0x1F
  08039012  6521              MOVS    R1, #0x65 ; 'e'
  08039014  A620              MOVS    R0, #0xA6
  08039016  03F062F8          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  0803901A  94F88A00          LDRB.W  R0, [R4,#0x8A]
  0803901E  0728              CMP     R0, #7
  08039020  0BD1              BNE     loc_803903A  ; XREF OUT: 0x0803903A:loc_803903A
  08039022  0120              MOVS    R0, #1
  08039024  0090              STR     R0, [SP,#0x27C+var_27C]
  08039026  1423              MOVS    R3, #0x14
  08039028  1B22              MOVS    R2, #0x1B
  0803902A  6721              MOVS    R1, #0x67 ; 'g'
  0803902C  A820              MOVS    R0, #0xA8
  0803902E  F6F7DBFD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08039032  1823              MOVS    R3, #0x18
  08039034  1F22              MOVS    R2, #0x1F
  08039036  6521              MOVS    R1, #0x65 ; 'e'
  08039038  48E0              B       loc_80390CC  ; XREF OUT: 0x080390CC:loc_80390CC
loc_803903A:
  ; XREF IN: 0x08039020(Code_Near_Jump)
  0803903A  0228              CMP     R0, #2
  0803903C  0CD1              BNE     loc_8039058  ; XREF OUT: 0x08039058:loc_8039058
  0803903E  0120              MOVS    R0, #1
  08039040  0090              STR     R0, [SP,#0x27C+var_27C]
  08039042  1123              MOVS    R3, #0x11
  08039044  1B22              MOVS    R2, #0x1B
  08039046  4E21              MOVS    R1, #0x4E ; 'N'
  08039048  0520              MOVS    R0, #5
  0803904A  F6F7CDFD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803904E  1523              MOVS    R3, #0x15
  08039050  1F22              MOVS    R2, #0x1F
  08039052  4C21              MOVS    R1, #0x4C ; 'L'
  08039054  0320              MOVS    R0, #3
  08039056  3AE0              B       loc_80390CE  ; XREF OUT: 0x080390CE:loc_80390CE
loc_8039058:
  ; XREF IN: 0x0803903C(Code_Near_Jump)
  08039058  0328              CMP     R0, #3
  0803905A  0CD1              BNE     loc_8039076  ; XREF OUT: 0x08039076:loc_8039076
  0803905C  0120              MOVS    R0, #1
  0803905E  0090              STR     R0, [SP,#0x27C+var_27C]
  08039060  1123              MOVS    R3, #0x11
  08039062  1B22              MOVS    R2, #0x1B
  08039064  4E21              MOVS    R1, #0x4E ; 'N'
  08039066  2D20              MOVS    R0, #0x2D ; '-'
  08039068  F6F7BEFD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803906C  1523              MOVS    R3, #0x15
  0803906E  1F22              MOVS    R2, #0x1F
  08039070  4C21              MOVS    R1, #0x4C ; 'L'
  08039072  2B20              MOVS    R0, #0x2B ; '+'
  08039074  2BE0              B       loc_80390CE  ; XREF OUT: 0x080390CE:loc_80390CE
loc_8039076:
  ; XREF IN: 0x0803905A(Code_Near_Jump)
  08039076  0428              CMP     R0, #4
  08039078  0CD1              BNE     loc_8039094  ; XREF OUT: 0x08039094:loc_8039094
  0803907A  0120              MOVS    R0, #1
  0803907C  0090              STR     R0, [SP,#0x27C+var_27C]
  0803907E  1123              MOVS    R3, #0x11
  08039080  2A22              MOVS    R2, #0x2A ; '*'
  08039082  4E21              MOVS    R1, #0x4E ; 'N'
  08039084  4F20              MOVS    R0, #0x4F ; 'O'
  08039086  F6F7AFFD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803908A  1523              MOVS    R3, #0x15
  0803908C  2E22              MOVS    R2, #0x2E ; '.'
  0803908E  4C21              MOVS    R1, #0x4C ; 'L'
  08039090  4D20              MOVS    R0, #0x4D ; 'M'
  08039092  1CE0              B       loc_80390CE  ; XREF OUT: 0x080390CE:loc_80390CE
loc_8039094:
  ; XREF IN: 0x08039078(Code_Near_Jump)
  08039094  0528              CMP     R0, #5
  08039096  0CD1              BNE     loc_80390B2  ; XREF OUT: 0x080390B2:loc_80390B2
  08039098  0120              MOVS    R0, #1
  0803909A  0090              STR     R0, [SP,#0x27C+var_27C]
  0803909C  1123              MOVS    R3, #0x11
  0803909E  1B22              MOVS    R2, #0x1B
  080390A0  4E21              MOVS    R1, #0x4E ; 'N'
  080390A2  8020              MOVS    R0, #0x80
  080390A4  F6F7A0FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080390A8  1523              MOVS    R3, #0x15
  080390AA  1F22              MOVS    R2, #0x1F
  080390AC  4C21              MOVS    R1, #0x4C ; 'L'
  080390AE  7E20              MOVS    R0, #0x7E ; '~'
  080390B0  0DE0              B       loc_80390CE  ; XREF OUT: 0x080390CE:loc_80390CE
loc_80390B2:
  ; XREF IN: 0x08039096(Code_Near_Jump)
  080390B2  0628              CMP     R0, #6
  080390B4  0DD1              BNE     loc_80390D2  ; XREF OUT: 0x080390D2:loc_80390D2
  080390B6  0120              MOVS    R0, #1
  080390B8  0090              STR     R0, [SP,#0x27C+var_27C]
  080390BA  1123              MOVS    R3, #0x11
  080390BC  1B22              MOVS    R2, #0x1B
  080390BE  4E21              MOVS    R1, #0x4E ; 'N'
  080390C0  A820              MOVS    R0, #0xA8
  080390C2  F6F791FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080390C6  1523              MOVS    R3, #0x15
  080390C8  1F22              MOVS    R2, #0x1F
  080390CA  4C21              MOVS    R1, #0x4C ; 'L'
loc_80390CC:
  ; XREF IN: 0x08039038(Code_Near_Jump)
  080390CC  A620              MOVS    R0, #0xA6
loc_80390CE:
  ; XREF IN: 0x08039056(Code_Near_Jump), 0x08039074(Code_Near_Jump), 0x08039092(Code_Near_Jump), 0x080390B0(Code_Near_Jump)
  080390CE  F5F798FF          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_80390D2:
  ; XREF IN: 0x080390B4(Code_Near_Jump)
  080390D2  19B0              ADD     SP, SP, #0x64 ; 'd'
  080390D4  F0BD              POP     {R4-R7,PC}
off_80390D8:
  ; XREF IN: 0x08038390(Data_Read), 0x08038824(Data_Read)
  080390D8  44100020          DCD unk_20001044  ; XREF OUT: 0x20001044:unk_20001044
off_80390DC:
  ; XREF IN: 0x080387B8(Data_Read), 0x0803900A(Data_Read)
  080390DC  CCBD0408          DCD unk_804BDCC  ; XREF OUT: 0x0804BDCC:unk_804BDCC
loc_80390E0:
  ; XREF IN: 0x08040814(Data_Offset)
  080390E0  F0B5              PUSH    {R4-R7,LR}
  080390E2  89B0              SUB     SP, SP, #0x24 ; '$'
  080390E4  2A26              MOVS    R6, #0x2A ; '*'
  080390E6  0DF11302          ADD.W   R2, SP, #0x250+var_23D
  080390EA  0021              MOVS    R1, #0
  080390EC  04A8              ADD     R0, SP, #0x250+var_240
  080390EE  07F0DAF9          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  080390F2  DFF8B04D          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x08039EA4:off_8039EA4, 0x20001044:unk_20001044
  080390F6  04F22705          ADDW    R5, R4, #0x27 ; '''
  080390FA  6978              LDRB    R1, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  080390FC  94F82720          LDRB.W  R2, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  08039100  9DF81300          LDRB.W  R0, [SP,#0x250+var_23D]
  08039104  DFF80477          LDR.W   R7, =unk_805B75C  ; XREF OUT: 0x0803980C:off_803980C, 0x0805B75C:unk_805B75C
  08039108  02EB0123          ADD.W   R3, R2, R1,LSL#8
  0803910C  9BB2              UXTH    R3, R3
  0803910E  AD2B              CMP     R3, #0xAD
  08039110  0DD3              BCC     loc_803912E  ; XREF OUT: 0x0803912E:loc_803912E
  08039112  97F8711D          LDRB.W  R1, [R7,#(byte_805C4CD - 0x805B75C)]  ; XREF OUT: 0x0805C4CD:byte_805C4CD
  08039116  0191              STR     R1, [SP,#0x250+var_24C]
  08039118  0021              MOVS    R1, #0
  0803911A  0091              STR     R1, [SP,#0x250+var_250]
  0803911C  0023              MOVS    R3, #0
  0803911E  0A46              MOV     R2, R1
  08039120  9DF81010          LDRB.W  R1, [SP,#0x250+var_240]
  08039124  07EBC000          ADD.W   R0, R7, R0,LSL#3
  08039128  D0F8740D          LDR.W   R0, [R0,#0xD74]
  0803912C  10E0              B       loc_8039150  ; XREF OUT: 0x08039150:loc_8039150
loc_803912E:
  ; XREF IN: 0x08039110(Code_Near_Jump)
  0803912E  02EB0121          ADD.W   R1, R2, R1,LSL#8
  08039132  01EB8102          ADD.W   R2, R1, R1,LSL#2
  08039136  07EB8207          ADD.W   R7, R7, R2,LSL#2
  0803913A  7978              LDRB    R1, [R7,#1]
  0803913C  0191              STR     R1, [SP,#0x250+var_24C]
  0803913E  0021              MOVS    R1, #0
  08039140  0091              STR     R1, [SP,#0x250+var_250]
  08039142  0023              MOVS    R3, #0
  08039144  0A46              MOV     R2, R1
  08039146  9DF81010          LDRB.W  R1, [SP,#0x250+var_240]
  0803914A  07EBC000          ADD.W   R0, R7, R0,LSL#3
  0803914E  4068              LDR     R0, [R0,#4]
loc_8039150:
  ; XREF IN: 0x0803912C(Code_Near_Jump)
  08039150  07F034F8          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  08039154  7222              MOVS    R2, #0x72 ; 'r'
  08039156  0E21              MOVS    R1, #0xE
  08039158  0020              MOVS    R0, #0
  0803915A  F5F7CEFF          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803915E  C622              MOVS    R2, #0xC6
  08039160  7F21              MOVS    R1, #0x7F
  08039162  0120              MOVS    R0, #1
  08039164  F5F7A2FE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08039168  7222              MOVS    R2, #0x72 ; 'r'
  0803916A  0E21              MOVS    R1, #0xE
  0803916C  C720              MOVS    R0, #0xC7
  0803916E  F5F7C4FF          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08039172  0A20              MOVS    R0, #0xA
  08039174  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  08039178  1320              MOVS    R0, #0x13
  0803917A  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  0803917E  B420              MOVS    R0, #0xB4
  08039180  8DF80E00          STRB.W  R0, [SP,#0x250+var_242]
  08039184  0C20              MOVS    R0, #0xC
  08039186  8DF80F00          STRB.W  R0, [SP,#0x250+var_241]
  0803918A  0020              MOVS    R0, #0
  0803918C  8DF81D00          STRB.W  R0, [SP,#0x250+var_233]
  08039190  0022              MOVS    R2, #0
  08039192  04A9              ADD     R1, SP, #0x250+var_240
  08039194  07F087F9          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08039198  9DF81000          LDRB.W  R0, [SP,#0x250+var_240]
  0803919C  8DF81400          STRB.W  R0, [SP,#0x250+var_23C]
  080391A0  1321              MOVS    R1, #0x13
  080391A2  04F12900          ADD.W   R0, R4, #0x29 ; ')'
  080391A6  F6F7BFFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080391AA  8DF81C00          STRB.W  R0, [SP,#0x250+var_234]
  080391AE  04F22900          ADDW    R0, R4, #0x29 ; ')'
  080391B2  0690              STR     R0, [SP,#0x250+var_238]
  080391B4  0DF11100          ADD.W   R0, SP, #0x250+var_23F
  080391B8  0190              STR     R0, [SP,#0x250+var_24C]
  080391BA  0DF11200          ADD.W   R0, SP, #0x250+var_23E
  080391BE  0090              STR     R0, [SP,#0x250+var_250]
  080391C0  9DF80E30          LDRB.W  R3, [SP,#0x250+var_242]
  080391C4  05AA              ADD     R2, SP, #0x250+var_23C
  080391C6  0021              MOVS    R1, #0
  080391C8  0846              MOV     R0, R1
  080391CA  05F093F9          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  080391CE  9DF81100          LDRB.W  R0, [SP,#0x250+var_23F]
  080391D2  0090              STR     R0, [SP,#0x250+var_250]
  080391D4  9DF81230          LDRB.W  R3, [SP,#0x250+var_23E]
  080391D8  0022              MOVS    R2, #0
  080391DA  05A9              ADD     R1, SP, #0x250+var_23C
  080391DC  03A8              ADD     R0, SP, #0x250+var_244
  080391DE  01F03EFA          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  080391E2  687D              LDRB    R0, [R5,#(byte_20001080 - 0x2000106B)]  ; XREF OUT: 0x20001080:byte_20001080
  080391E4  0128              CMP     R0, #1
  080391E6  04BF              ITT EQ
  080391E8  0023              MOVEQ   R3, #0
  080391EA  DFF82426          LDREQ.W R2, =unk_804D098  ; XREF OUT: 0x08039810:off_8039810, 0x0804D098:unk_804D098
  080391EE  0AD0              BEQ     loc_8039206  ; XREF OUT: 0x08039206:loc_8039206
  080391F0  0228              CMP     R0, #2
  080391F2  04BF              ITT EQ
  080391F4  0023              MOVEQ   R3, #0
  080391F6  DFF81C26          LDREQ.W R2, =unk_804D0A0  ; XREF OUT: 0x08039814:off_8039814, 0x0804D0A0:unk_804D0A0
  080391FA  04D0              BEQ     loc_8039206  ; XREF OUT: 0x08039206:loc_8039206
  080391FC  0328              CMP     R0, #3
  080391FE  06D1              BNE     loc_803920E  ; XREF OUT: 0x0803920E:loc_803920E
  08039200  0023              MOVS    R3, #0
  08039202  DFF8A42C          LDR.W   R2, =unk_804D0A8  ; XREF OUT: 0x08039EA8:off_8039EA8, 0x0804D0A8:unk_804D0A8
loc_8039206:
  ; XREF IN: 0x080391EE(Code_Near_Jump), 0x080391FA(Code_Near_Jump)
  08039206  2721              MOVS    R1, #0x27 ; '''
  08039208  1F20              MOVS    R0, #0x1F
  0803920A  02F035FF          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_803920E:
  ; XREF IN: 0x080391FE(Code_Near_Jump)
  0803920E  6622              MOVS    R2, #0x66 ; 'f'
  08039210  2921              MOVS    R1, #0x29 ; ')'
  08039212  3520              MOVS    R0, #0x35 ; '5'
  08039214  F5F74AFE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08039218  0722              MOVS    R2, #7
  0803921A  2921              MOVS    R1, #0x29 ; ')'
  0803921C  3520              MOVS    R0, #0x35 ; '5'
  0803921E  F5F76CFF          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08039222  6622              MOVS    R2, #0x66 ; 'f'
  08039224  2F21              MOVS    R1, #0x2F ; '/'
  08039226  3520              MOVS    R0, #0x35 ; '5'
  08039228  F5F740FE          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803922C  0722              MOVS    R2, #7
  0803922E  2921              MOVS    R1, #0x29 ; ')'
  08039230  9A20              MOVS    R0, #0x9A
  08039232  F5F762FF          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08039236  A87D              LDRB    R0, [R5,#(byte_20001081 - 0x2000106B)]  ; XREF OUT: 0x20001081:byte_20001081
  08039238  8DF80E00          STRB.W  R0, [SP,#0x250+var_242]
  0803923C  6528              CMP     R0, #0x65 ; 'e'
  0803923E  24BF              ITT CS
  08039240  6420              MOVCS   R0, #0x64 ; 'd'
  08039242  8DF80E00          STRBCS.W R0, [SP,#0x250+var_242]
  08039246  3620              MOVS    R0, #0x36 ; '6'
  08039248  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  0803924C  8DF80D60          STRB.W  R6, [SP,#0x250+var_243]
  08039250  0520              MOVS    R0, #5
  08039252  8DF80F00          STRB.W  R0, [SP,#0x250+var_241]
  08039256  2521              MOVS    R1, #0x25 ; '%'
  08039258  03A8              ADD     R0, SP, #0x250+var_244
  0803925A  01F017F9          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0803925E  E87D              LDRB    R0, [R5,#(byte_20001082 - 0x2000106B)]  ; XREF OUT: 0x20001082:byte_20001082
  08039260  0128              CMP     R0, #1
  08039262  36D1              BNE     loc_80392D2  ; XREF OUT: 0x080392D2:loc_80392D2
  08039264  5420              MOVS    R0, #0x54 ; 'T'
  08039266  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  0803926A  3220              MOVS    R0, #0x32 ; '2'
  0803926C  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  08039270  1E20              MOVS    R0, #0x1E
  08039272  8DF80E00          STRB.W  R0, [SP,#0x250+var_242]
  08039276  0220              MOVS    R0, #2
  08039278  8DF81D00          STRB.W  R0, [SP,#0x250+var_233]
  0803927C  0720              MOVS    R0, #7
  0803927E  8DF81400          STRB.W  R0, [SP,#0x250+var_23C]
  08039282  0521              MOVS    R1, #5
  08039284  04F13F00          ADD.W   R0, R4, #0x3F ; '?'
  08039288  F6F74EFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803928C  8DF81C00          STRB.W  R0, [SP,#0x250+var_234]
  08039290  04F23F00          ADDW    R0, R4, #0x3F ; '?'
  08039294  0690              STR     R0, [SP,#0x250+var_238]
  08039296  0022              MOVS    R2, #0
  08039298  05A9              ADD     R1, SP, #0x250+var_23C
  0803929A  03A8              ADD     R0, SP, #0x250+var_244
  0803929C  01F09AF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080392A0  7420              MOVS    R0, #0x74 ; 't'
  080392A2  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  080392A6  3220              MOVS    R0, #0x32 ; '2'
  080392A8  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  080392AC  0620              MOVS    R0, #6
  080392AE  8DF80E00          STRB.W  R0, [SP,#0x250+var_242]
  080392B2  0120              MOVS    R0, #1
  080392B4  8DF81D00          STRB.W  R0, [SP,#0x250+var_233]
  080392B8  0720              MOVS    R0, #7
  080392BA  8DF81400          STRB.W  R0, [SP,#0x250+var_23C]
  080392BE  0120              MOVS    R0, #1
  080392C0  8DF81C00          STRB.W  R0, [SP,#0x250+var_234]
  080392C4  6DA0              ADR     R0, unk_803947C  ; XREF OUT: 0x0803947C:unk_803947C
  080392C6  0690              STR     R0, [SP,#0x250+var_238]
  080392C8  0022              MOVS    R2, #0
  080392CA  05A9              ADD     R1, SP, #0x250+var_23C
  080392CC  03A8              ADD     R0, SP, #0x250+var_244
  080392CE  01F081F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_80392D2:
  ; XREF IN: 0x08039262(Code_Near_Jump)
  080392D2  7C20              MOVS    R0, #0x7C ; '|'
  080392D4  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  080392D8  3220              MOVS    R0, #0x32 ; '2'
  080392DA  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  080392DE  1E20              MOVS    R0, #0x1E
  080392E0  8DF80E00          STRB.W  R0, [SP,#0x250+var_242]
  080392E4  0220              MOVS    R0, #2
  080392E6  8DF81D00          STRB.W  R0, [SP,#0x250+var_233]
  080392EA  0720              MOVS    R0, #7
  080392EC  8DF81400          STRB.W  R0, [SP,#0x250+var_23C]
  080392F0  0521              MOVS    R1, #5
  080392F2  04F14400          ADD.W   R0, R4, #0x44 ; 'D'
  080392F6  F6F717FD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080392FA  8DF81C00          STRB.W  R0, [SP,#0x250+var_234]
  080392FE  04F24400          ADDW    R0, R4, #0x44 ; 'D'
  08039302  0690              STR     R0, [SP,#0x250+var_238]
  08039304  0022              MOVS    R2, #0
  08039306  05A9              ADD     R1, SP, #0x250+var_23C
  08039308  03A8              ADD     R0, SP, #0x250+var_244
  0803930A  01F063F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803930E  1020              MOVS    R0, #0x10
  08039310  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  08039314  3F20              MOVS    R0, #0x3F ; '?'
  08039316  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  0803931A  1120              MOVS    R0, #0x11
  0803931C  8DF80E00          STRB.W  R0, [SP,#0x250+var_242]
  08039320  0A20              MOVS    R0, #0xA
  08039322  8DF80F00          STRB.W  R0, [SP,#0x250+var_241]
  08039326  0120              MOVS    R0, #1
  08039328  8DF81D00          STRB.W  R0, [SP,#0x250+var_233]
  0803932C  0220              MOVS    R0, #2
  0803932E  8DF81400          STRB.W  R0, [SP,#0x250+var_23C]
  08039332  0320              MOVS    R0, #3
  08039334  8DF81C00          STRB.W  R0, [SP,#0x250+var_234]
  08039338  51A0              ADR     R0, unk_8039480  ; XREF OUT: 0x08039480:unk_8039480
  0803933A  0690              STR     R0, [SP,#0x250+var_238]
  0803933C  0022              MOVS    R2, #0
  0803933E  05A9              ADD     R1, SP, #0x250+var_23C
  08039340  03A8              ADD     R0, SP, #0x250+var_244
  08039342  01F047F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08039346  0D20              MOVS    R0, #0xD
  08039348  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  0803934C  4820              MOVS    R0, #0x48 ; 'H'
  0803934E  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  08039352  1720              MOVS    R0, #0x17
  08039354  8DF80E00          STRB.W  R0, [SP,#0x250+var_242]
  08039358  0120              MOVS    R0, #1
  0803935A  8DF81D00          STRB.W  R0, [SP,#0x250+var_233]
  0803935E  0220              MOVS    R0, #2
  08039360  8DF81400          STRB.W  R0, [SP,#0x250+var_23C]
  08039364  0520              MOVS    R0, #5
  08039366  8DF81C00          STRB.W  R0, [SP,#0x250+var_234]
  0803936A  0FF27040          ADR.W   R0, loc_80397DC  ; XREF OUT: 0x080397DC:loc_80397DC
  0803936E  0690              STR     R0, [SP,#0x250+var_238]
  08039370  0022              MOVS    R2, #0
  08039372  05A9              ADD     R1, SP, #0x250+var_23C
  08039374  03A8              ADD     R0, SP, #0x250+var_244
  08039376  01F02DF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803937A  0023              MOVS    R3, #0
  0803937C  DFF89C2D          LDR.W   R2, =unk_804D180  ; XREF OUT: 0x0803A11C:off_803A11C, 0x0804D180:unk_804D180
  08039380  4D21              MOVS    R1, #0x4D ; 'M'
  08039382  2B20              MOVS    R0, #0x2B ; '+'
  08039384  02F078FE          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  08039388  2B20              MOVS    R0, #0x2B ; '+'
  0803938A  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  0803938E  94F84900          LDRB.W  R0, [R4,#(byte_2000108D - 0x20001044)]  ; XREF OUT: 0x2000108D:byte_2000108D
  08039392  A0B1              CBZ     R0, loc_80393BE  ; XREF OUT: 0x080393BE:loc_80393BE
  08039394  0025              MOVS    R5, #0
  08039396  DFF8887D          LDR.W   R7, =unk_804D18C  ; XREF OUT: 0x0803A120:off_803A120, 0x0804D18C:unk_804D18C
loc_803939A:
  ; XREF IN: 0x080393BC(Code_Near_Jump)
  0803939A  0023              MOVS    R3, #0
  0803939C  3A46              MOV     R2, R7
  0803939E  4521              MOVS    R1, #0x45 ; 'E'
  080393A0  9DF80C00          LDRB.W  R0, [SP,#0x250+var_244]
  080393A4  02F068FE          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
  080393A8  9DF80C00          LDRB.W  R0, [SP,#0x250+var_244]
  080393AC  801C              ADDS    R0, R0, #2
  080393AE  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  080393B2  6D1C              ADDS    R5, R5, #1
  080393B4  94F84900          LDRB.W  R0, [R4,#(byte_2000108D - 0x20001044)]  ; XREF OUT: 0x2000108D:byte_2000108D
  080393B8  EDB2              UXTB    R5, R5
  080393BA  8542              CMP     R5, R0
  080393BC  EDD3              BCC     loc_803939A  ; XREF OUT: 0x0803939A:loc_803939A
loc_80393BE:
  ; XREF IN: 0x08039392(Code_Near_Jump)
  080393BE  04F24905          ADDW    R5, R4, #0x49 ; 'I'
  080393C2  6878              LDRB    R0, [R5,#(byte_2000108E - 0x2000108D)]  ; XREF OUT: 0x2000108E:byte_2000108E
  080393C4  40B1              CBZ     R0, loc_80393D8  ; XREF OUT: 0x080393D8:loc_80393D8
  080393C6  0023              MOVS    R3, #0
  080393C8  DFF8542D          LDR.W   R2, =unk_804D18C  ; XREF OUT: 0x0803A120:off_803A120, 0x0804D18C:unk_804D18C
  080393CC  4521              MOVS    R1, #0x45 ; 'E'
  080393CE  4000              LSLS    R0, R0, #1
  080393D0  2930              ADDS    R0, #0x29 ; ')'
  080393D2  C0B2              UXTB    R0, R0
  080393D4  02F050FE          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_80393D8:
  ; XREF IN: 0x080393C4(Code_Near_Jump)
  080393D8  287A              LDRB    R0, [R5,#(byte_20001095 - 0x2000108D)]  ; XREF OUT: 0x20001095:byte_20001095
  080393DA  0628              CMP     R0, #6
  080393DC  08BF              IT EQ
  080393DE  2926              MOVEQ   R6, #0x29 ; ')'
  080393E0  A620              MOVS    R0, #0xA6
  080393E2  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  080393E6  3820              MOVS    R0, #0x38 ; '8'
  080393E8  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  080393EC  1F20              MOVS    R0, #0x1F
  080393EE  8DF80E00          STRB.W  R0, [SP,#0x250+var_242]
  080393F2  1820              MOVS    R0, #0x18
  080393F4  8DF80F00          STRB.W  R0, [SP,#0x250+var_241]
  080393F8  0220              MOVS    R0, #2
  080393FA  8DF81400          STRB.W  R0, [SP,#0x250+var_23C]
  080393FE  0120              MOVS    R0, #1
  08039400  8DF81D00          STRB.W  R0, [SP,#0x250+var_233]
  08039404  0020              MOVS    R0, #0
  08039406  8DF81C00          STRB.W  R0, [SP,#0x250+var_234]
  0803940A  1EA0              ADR     R0, unk_8039484  ; XREF OUT: 0x08039484:unk_8039484
  0803940C  0690              STR     R0, [SP,#0x250+var_238]
  0803940E  0020              MOVS    R0, #0
  08039410  0190              STR     R0, [SP,#0x250+var_24C]
  08039412  0090              STR     R0, [SP,#0x250+var_250]
  08039414  0023              MOVS    R3, #0
  08039416  05AA              ADD     R2, SP, #0x250+var_23C
  08039418  3146              MOV     R1, R6
  0803941A  03A8              ADD     R0, SP, #0x250+var_244
  0803941C  01F03DFB          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  08039420  A820              MOVS    R0, #0xA8
  08039422  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  08039426  3B20              MOVS    R0, #0x3B ; ';'
  08039428  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  0803942C  1B20              MOVS    R0, #0x1B
  0803942E  8DF80E00          STRB.W  R0, [SP,#0x250+var_242]
  08039432  0A20              MOVS    R0, #0xA
  08039434  8DF80F00          STRB.W  R0, [SP,#0x250+var_241]
  08039438  0220              MOVS    R0, #2
  0803943A  8DF81400          STRB.W  R0, [SP,#0x250+var_23C]
  0803943E  0120              MOVS    R0, #1
  08039440  8DF81D00          STRB.W  R0, [SP,#0x250+var_233]
  08039444  0320              MOVS    R0, #3
  08039446  8DF81C00          STRB.W  R0, [SP,#0x250+var_234]
  0803944A  E3A0              ADR     R0, loc_80397D8  ; XREF OUT: 0x080397D8:loc_80397D8
  0803944C  0690              STR     R0, [SP,#0x250+var_238]
  0803944E  0FF29436          ADR.W   R6, aGain; "GAIN"  ; XREF OUT: 0x080397E4:aGain
  08039452  287A              LDRB    R0, [R5,#(byte_20001095 - 0x2000108D)]  ; XREF OUT: 0x20001095:byte_20001095
  08039454  0628              CMP     R0, #6
  08039456  17D1              BNE     loc_8039488  ; XREF OUT: 0x08039488:loc_8039488
  08039458  0122              MOVS    R2, #1
  0803945A  05A9              ADD     R1, SP, #0x250+var_23C
  0803945C  03A8              ADD     R0, SP, #0x250+var_244
  0803945E  01F0B9F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08039462  A820              MOVS    R0, #0xA8
  08039464  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  08039468  4420              MOVS    R0, #0x44 ; 'D'
  0803946A  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  0803946E  0420              MOVS    R0, #4
  08039470  8DF81C00          STRB.W  R0, [SP,#0x250+var_234]
  08039474  0696              STR     R6, [SP,#0x250+var_238]
  08039476  0122              MOVS    R2, #1
  08039478  16E0              B       loc_80394A8  ; XREF OUT: 0x080394A8:loc_80394A8
loc_8039488:
  ; XREF IN: 0x08039456(Code_Near_Jump)
  08039488  0022              MOVS    R2, #0
  0803948A  05A9              ADD     R1, SP, #0x250+var_23C
  0803948C  03A8              ADD     R0, SP, #0x250+var_244
  0803948E  01F0A1F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08039492  A820              MOVS    R0, #0xA8
  08039494  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  08039498  4420              MOVS    R0, #0x44 ; 'D'
  0803949A  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  0803949E  0420              MOVS    R0, #4
  080394A0  8DF81C00          STRB.W  R0, [SP,#0x250+var_234]
  080394A4  0696              STR     R6, [SP,#0x250+var_238]
  080394A6  0022              MOVS    R2, #0
loc_80394A8:
  ; XREF IN: 0x08039478(Code_Near_Jump)
  080394A8  05A9              ADD     R1, SP, #0x250+var_23C
  080394AA  03A8              ADD     R0, SP, #0x250+var_244
  080394AC  01F092F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080394B0  A878              LDRB    R0, [R5,#(byte_2000108F - 0x2000108D)]  ; XREF OUT: 0x2000108F:byte_2000108F
  080394B2  0028              CMP     R0, #0
  080394B4  56D1              BNE     loc_8039564  ; XREF OUT: 0x08039564:loc_8039564
  080394B6  1120              MOVS    R0, #0x11
  080394B8  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  080394BC  5D20              MOVS    R0, #0x5D ; ']'
  080394BE  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  080394C2  2620              MOVS    R0, #0x26 ; '&'
  080394C4  8DF80E00          STRB.W  R0, [SP,#0x250+var_242]
  080394C8  1720              MOVS    R0, #0x17
  080394CA  8DF80F00          STRB.W  R0, [SP,#0x250+var_241]
  080394CE  DFF8044E          LDR.W   R4, =unk_804D0F8  ; XREF OUT: 0x0803A2D4:off_803A2D4, 0x0804D0F8:unk_804D0F8
  080394D2  0894              STR     R4, [SP,#0x250+var_230]
  080394D4  0620              MOVS    R0, #6
  080394D6  0190              STR     R0, [SP,#0x250+var_24C]
  080394D8  0E20              MOVS    R0, #0xE
  080394DA  0090              STR     R0, [SP,#0x250+var_250]
  080394DC  08AB              ADD     R3, SP, #0x250+var_230
  080394DE  0022              MOVS    R2, #0
  080394E0  2A21              MOVS    R1, #0x2A ; '*'
  080394E2  03A8              ADD     R0, SP, #0x250+var_244
  080394E4  01F0D9FA          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  080394E8  3F20              MOVS    R0, #0x3F ; '?'
  080394EA  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  080394EE  5D20              MOVS    R0, #0x5D ; ']'
  080394F0  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  080394F4  2620              MOVS    R0, #0x26 ; '&'
  080394F6  8DF80E00          STRB.W  R0, [SP,#0x250+var_242]
  080394FA  1720              MOVS    R0, #0x17
  080394FC  8DF80F00          STRB.W  R0, [SP,#0x250+var_241]
  08039500  04F10800          ADD.W   R0, R4, #8
  08039504  0890              STR     R0, [SP,#0x250+var_230]
  08039506  0620              MOVS    R0, #6
  08039508  0190              STR     R0, [SP,#0x250+var_24C]
  0803950A  0F20              MOVS    R0, #0xF
  0803950C  0090              STR     R0, [SP,#0x250+var_250]
  0803950E  08AB              ADD     R3, SP, #0x250+var_230
  08039510  0022              MOVS    R2, #0
  08039512  2A21              MOVS    R1, #0x2A ; '*'
  08039514  03A8              ADD     R0, SP, #0x250+var_244
  08039516  01F0C0FA          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  0803951A  6D20              MOVS    R0, #0x6D ; 'm'
  0803951C  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  08039520  5D20              MOVS    R0, #0x5D ; ']'
  08039522  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  08039526  2620              MOVS    R0, #0x26 ; '&'
  08039528  8DF80E00          STRB.W  R0, [SP,#0x250+var_242]
  0803952C  1720              MOVS    R0, #0x17
  0803952E  8DF80F00          STRB.W  R0, [SP,#0x250+var_241]
  08039532  04F11000          ADD.W   R0, R4, #0x10
  08039536  0890              STR     R0, [SP,#0x250+var_230]
  08039538  0620              MOVS    R0, #6
  0803953A  0190              STR     R0, [SP,#0x250+var_24C]
  0803953C  0E20              MOVS    R0, #0xE
  0803953E  0090              STR     R0, [SP,#0x250+var_250]
  08039540  08AB              ADD     R3, SP, #0x250+var_230
  08039542  0022              MOVS    R2, #0
  08039544  2A21              MOVS    R1, #0x2A ; '*'
  08039546  03A8              ADD     R0, SP, #0x250+var_244
  08039548  01F0A7FA          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  0803954C  0520              MOVS    R0, #5
  0803954E  0290              STR     R0, [SP,#0x250+var_248]
  08039550  0620              MOVS    R0, #6
  08039552  0190              STR     R0, [SP,#0x250+var_24C]
  08039554  DFF8840D          LDR.W   R0, =unk_804BDCC  ; XREF OUT: 0x0803A2DC:off_803A2DC, 0x0804BDCC:unk_804BDCC
  08039558  0090              STR     R0, [SP,#0x250+var_250]
  0803955A  1823              MOVS    R3, #0x18
  0803955C  1F22              MOVS    R2, #0x1F
  0803955E  6521              MOVS    R1, #0x65 ; 'e'
  08039560  A620              MOVS    R0, #0xA6
  08039562  C6E0              B       loc_80396F2  ; XREF OUT: 0x080396F2:loc_80396F2
loc_8039564:
  ; XREF IN: 0x080394B4(Code_Near_Jump)
  08039564  C022              MOVS    R2, #0xC0
  08039566  5321              MOVS    R1, #0x53 ; 'S'
  08039568  0520              MOVS    R0, #5
  0803956A  F5F79FFC          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803956E  2A22              MOVS    R2, #0x2A ; '*'
  08039570  5321              MOVS    R1, #0x53 ; 'S'
  08039572  0520              MOVS    R0, #5
  08039574  F5F7C1FD          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08039578  C022              MOVS    R2, #0xC0
  0803957A  7C21              MOVS    R1, #0x7C ; '|'
  0803957C  0520              MOVS    R0, #5
  0803957E  F5F795FC          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08039582  2A22              MOVS    R2, #0x2A ; '*'
  08039584  5321              MOVS    R1, #0x53 ; 'S'
  08039586  C420              MOVS    R0, #0xC4
  08039588  F5F7B7FD          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803958C  3B20              MOVS    R0, #0x3B ; ';'
  0803958E  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  08039592  5820              MOVS    R0, #0x58 ; 'X'
  08039594  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  08039598  2E20              MOVS    R0, #0x2E ; '.'
  0803959A  8DF80E00          STRB.W  R0, [SP,#0x250+var_242]
  0803959E  0120              MOVS    R0, #1
  080395A0  8DF81D00          STRB.W  R0, [SP,#0x250+var_233]
  080395A4  0A20              MOVS    R0, #0xA
  080395A6  8DF80F00          STRB.W  R0, [SP,#0x250+var_241]
  080395AA  0220              MOVS    R0, #2
  080395AC  8DF81400          STRB.W  R0, [SP,#0x250+var_23C]
  080395B0  0820              MOVS    R0, #8
  080395B2  8DF81C00          STRB.W  R0, [SP,#0x250+var_234]
  080395B6  0FF23420          ADR.W   R0, loc_80397EC  ; XREF OUT: 0x080397EC:loc_80397EC
  080395BA  0690              STR     R0, [SP,#0x250+var_238]
  080395BC  0022              MOVS    R2, #0
  080395BE  05A9              ADD     R1, SP, #0x250+var_23C
  080395C0  03A8              ADD     R0, SP, #0x250+var_244
  080395C2  01F007F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080395C6  4520              MOVS    R0, #0x45 ; 'E'
  080395C8  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  080395CC  6E20              MOVS    R0, #0x6E ; 'n'
  080395CE  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  080395D2  1A20              MOVS    R0, #0x1A
  080395D4  8DF80E00          STRB.W  R0, [SP,#0x250+var_242]
  080395D8  0120              MOVS    R0, #1
  080395DA  8DF81D00          STRB.W  R0, [SP,#0x250+var_233]
  080395DE  0220              MOVS    R0, #2
  080395E0  8DF81400          STRB.W  R0, [SP,#0x250+var_23C]
  080395E4  0421              MOVS    R1, #4
  080395E6  04F14D00          ADD.W   R0, R4, #0x4D ; 'M'
  080395EA  F6F79DFB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080395EE  8DF81C00          STRB.W  R0, [SP,#0x250+var_234]
  080395F2  04F24D00          ADDW    R0, R4, #0x4D ; 'M'
  080395F6  0690              STR     R0, [SP,#0x250+var_238]
  080395F8  0022              MOVS    R2, #0
  080395FA  05A9              ADD     R1, SP, #0x250+var_23C
  080395FC  03A8              ADD     R0, SP, #0x250+var_244
  080395FE  00F0E9FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08039602  4222              MOVS    R2, #0x42 ; 'B'
  08039604  6421              MOVS    R1, #0x64 ; 'd'
  08039606  3120              MOVS    R0, #0x31 ; '1'
  08039608  F5F750FC          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803960C  0722              MOVS    R2, #7
  0803960E  6421              MOVS    R1, #0x64 ; 'd'
  08039610  3120              MOVS    R0, #0x31 ; '1'
  08039612  F5F772FD          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08039616  4222              MOVS    R2, #0x42 ; 'B'
  08039618  6A21              MOVS    R1, #0x6A ; 'j'
  0803961A  3120              MOVS    R0, #0x31 ; '1'
  0803961C  F5F746FC          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08039620  0722              MOVS    R2, #7
  08039622  6421              MOVS    R1, #0x64 ; 'd'
  08039624  7220              MOVS    R0, #0x72 ; 'r'
  08039626  F5F768FD          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0803962A  E878              LDRB    R0, [R5,#(byte_20001090 - 0x2000108D)]  ; XREF OUT: 0x20001090:byte_20001090
  0803962C  8DF80E00          STRB.W  R0, [SP,#0x250+var_242]
  08039630  4128              CMP     R0, #0x41 ; 'A'
  08039632  24BF              ITT CS
  08039634  4020              MOVCS   R0, #0x40 ; '@'
  08039636  8DF80E00          STRBCS.W R0, [SP,#0x250+var_242]
  0803963A  3220              MOVS    R0, #0x32 ; '2'
  0803963C  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  08039640  6520              MOVS    R0, #0x65 ; 'e'
  08039642  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  08039646  0520              MOVS    R0, #5
  08039648  8DF80F00          STRB.W  R0, [SP,#0x250+var_241]
  0803964C  2521              MOVS    R1, #0x25 ; '%'
  0803964E  03A8              ADD     R0, SP, #0x250+var_244
  08039650  00F01CFF          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08039654  1120              MOVS    R0, #0x11
  08039656  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  0803965A  5D20              MOVS    R0, #0x5D ; ']'
  0803965C  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  08039660  1D20              MOVS    R0, #0x1D
  08039662  8DF80E00          STRB.W  R0, [SP,#0x250+var_242]
  08039666  1720              MOVS    R0, #0x17
  08039668  8DF80F00          STRB.W  R0, [SP,#0x250+var_241]
  0803966C  2A21              MOVS    R1, #0x2A ; '*'
  0803966E  03A8              ADD     R0, SP, #0x250+var_244
  08039670  00F00CFF          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  08039674  9DF80C00          LDRB.W  R0, [SP,#0x250+var_244]
  08039678  C01E              SUBS    R0, R0, #3
  0803967A  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  0803967E  9DF80D00          LDRB.W  R0, [SP,#0x250+var_243]
  08039682  801D              ADDS    R0, R0, #6
  08039684  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  08039688  DFF8B44D          LDR.W   R4, =unk_804CEF4  ; XREF OUT: 0x0803A440:off_803A440, 0x0804CEF4:unk_804CEF4
  0803968C  04F10800          ADD.W   R0, R4, #8
  08039690  0890              STR     R0, [SP,#0x250+var_230]
  08039692  0022              MOVS    R2, #0
  08039694  08A9              ADD     R1, SP, #0x250+var_230
  08039696  03A8              ADD     R0, SP, #0x250+var_244
  08039698  01F057F8          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803969C  7620              MOVS    R0, #0x76 ; 'v'
  0803969E  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  080396A2  5D20              MOVS    R0, #0x5D ; ']'
  080396A4  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  080396A8  1D20              MOVS    R0, #0x1D
  080396AA  8DF80E00          STRB.W  R0, [SP,#0x250+var_242]
  080396AE  1720              MOVS    R0, #0x17
  080396B0  8DF80F00          STRB.W  R0, [SP,#0x250+var_241]
  080396B4  2A21              MOVS    R1, #0x2A ; '*'
  080396B6  03A8              ADD     R0, SP, #0x250+var_244
  080396B8  00F0E8FE          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  080396BC  9DF80C00          LDRB.W  R0, [SP,#0x250+var_244]
  080396C0  C01E              SUBS    R0, R0, #3
  080396C2  8DF80C00          STRB.W  R0, [SP,#0x250+var_244]
  080396C6  9DF80D00          LDRB.W  R0, [SP,#0x250+var_243]
  080396CA  801D              ADDS    R0, R0, #6
  080396CC  8DF80D00          STRB.W  R0, [SP,#0x250+var_243]
  080396D0  0894              STR     R4, [SP,#0x250+var_230]
  080396D2  0022              MOVS    R2, #0
  080396D4  08A9              ADD     R1, SP, #0x250+var_230
  080396D6  03A8              ADD     R0, SP, #0x250+var_244
  080396D8  01F037F8          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  080396DC  0320              MOVS    R0, #3
  080396DE  0290              STR     R0, [SP,#0x250+var_248]
  080396E0  0420              MOVS    R0, #4
  080396E2  0190              STR     R0, [SP,#0x250+var_24C]
  080396E4  DFF8F40B          LDR.W   R0, =unk_804BDCC  ; XREF OUT: 0x0803A2DC:off_803A2DC, 0x0804BDCC:unk_804BDCC
  080396E8  0090              STR     R0, [SP,#0x250+var_250]
  080396EA  1423              MOVS    R3, #0x14
  080396EC  1B22              MOVS    R2, #0x1B
  080396EE  6621              MOVS    R1, #0x66 ; 'f'
  080396F0  A720              MOVS    R0, #0xA7
loc_80396F2:
  ; XREF IN: 0x08039562(Code_Near_Jump)
  080396F2  02F0F4FC          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  080396F6  A878              LDRB    R0, [R5,#(byte_2000108F - 0x2000108D)]  ; XREF OUT: 0x2000108F:byte_2000108F
  080396F8  0028              CMP     R0, #0
  080396FA  287A              LDRB    R0, [R5,#(byte_20001095 - 0x2000108D)]  ; XREF OUT: 0x20001095:byte_20001095
  080396FC  3BD1              BNE     loc_8039776  ; XREF OUT: 0x08039776:loc_8039776
  080396FE  0528              CMP     R0, #5
  08039700  0CD1              BNE     loc_803971C  ; XREF OUT: 0x0803971C:loc_803971C
  08039702  0120              MOVS    R0, #1
  08039704  0090              STR     R0, [SP,#0x250+var_250]
  08039706  1423              MOVS    R3, #0x14
  08039708  1B22              MOVS    R2, #0x1B
  0803970A  6721              MOVS    R1, #0x67 ; 'g'
  0803970C  A820              MOVS    R0, #0xA8
  0803970E  F6F76BFA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08039712  1823              MOVS    R3, #0x18
  08039714  1F22              MOVS    R2, #0x1F
  08039716  6521              MOVS    R1, #0x65 ; 'e'
  08039718  A620              MOVS    R0, #0xA6
  0803971A  58E0              B       loc_80397CE  ; XREF OUT: 0x080397CE:loc_80397CE
loc_803971C:
  ; XREF IN: 0x08039700(Code_Near_Jump)
  0803971C  0328              CMP     R0, #3
  0803971E  0CD1              BNE     loc_803973A  ; XREF OUT: 0x0803973A:loc_803973A
  08039720  0120              MOVS    R0, #1
  08039722  0090              STR     R0, [SP,#0x250+var_250]
  08039724  1323              MOVS    R3, #0x13
  08039726  2222              MOVS    R2, #0x22 ; '"'
  08039728  5F21              MOVS    R1, #0x5F ; '_'
  0803972A  4120              MOVS    R0, #0x41 ; 'A'
  0803972C  F6F75CFA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08039730  1723              MOVS    R3, #0x17
  08039732  2622              MOVS    R2, #0x26 ; '&'
  08039734  5D21              MOVS    R1, #0x5D ; ']'
  08039736  3F20              MOVS    R0, #0x3F ; '?'
  08039738  49E0              B       loc_80397CE  ; XREF OUT: 0x080397CE:loc_80397CE
loc_803973A:
  ; XREF IN: 0x0803971E(Code_Near_Jump)
  0803973A  0228              CMP     R0, #2
  0803973C  0CD1              BNE     loc_8039758  ; XREF OUT: 0x08039758:loc_8039758
  0803973E  0120              MOVS    R0, #1
  08039740  0090              STR     R0, [SP,#0x250+var_250]
  08039742  1323              MOVS    R3, #0x13
  08039744  2222              MOVS    R2, #0x22 ; '"'
  08039746  5F21              MOVS    R1, #0x5F ; '_'
  08039748  1320              MOVS    R0, #0x13
  0803974A  F6F74DFA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803974E  1723              MOVS    R3, #0x17
  08039750  2622              MOVS    R2, #0x26 ; '&'
  08039752  5D21              MOVS    R1, #0x5D ; ']'
  08039754  1120              MOVS    R0, #0x11
  08039756  3AE0              B       loc_80397CE  ; XREF OUT: 0x080397CE:loc_80397CE
loc_8039758:
  ; XREF IN: 0x0803973C(Code_Near_Jump)
  08039758  0428              CMP     R0, #4
  0803975A  3AD1              BNE     loc_80397D2  ; XREF OUT: 0x080397D2:loc_80397D2
  0803975C  0120              MOVS    R0, #1
  0803975E  0090              STR     R0, [SP,#0x250+var_250]
  08039760  1323              MOVS    R3, #0x13
  08039762  2222              MOVS    R2, #0x22 ; '"'
  08039764  5F21              MOVS    R1, #0x5F ; '_'
  08039766  6F20              MOVS    R0, #0x6F ; 'o'
  08039768  F6F73EFA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803976C  1723              MOVS    R3, #0x17
  0803976E  2622              MOVS    R2, #0x26 ; '&'
  08039770  5D21              MOVS    R1, #0x5D ; ']'
  08039772  6D20              MOVS    R0, #0x6D ; 'm'
  08039774  2BE0              B       loc_80397CE  ; XREF OUT: 0x080397CE:loc_80397CE
loc_8039776:
  ; XREF IN: 0x080396FC(Code_Near_Jump)
  08039776  0828              CMP     R0, #8
  08039778  0CD1              BNE     loc_8039794  ; XREF OUT: 0x08039794:loc_8039794
  0803977A  0120              MOVS    R0, #1
  0803977C  0090              STR     R0, [SP,#0x250+var_250]
  0803977E  1323              MOVS    R3, #0x13
  08039780  1922              MOVS    R2, #0x19
  08039782  5F21              MOVS    R1, #0x5F ; '_'
  08039784  1320              MOVS    R0, #0x13
  08039786  F6F72FFA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803978A  1723              MOVS    R3, #0x17
  0803978C  1D22              MOVS    R2, #0x1D
  0803978E  5D21              MOVS    R1, #0x5D ; ']'
  08039790  1120              MOVS    R0, #0x11
  08039792  1CE0              B       loc_80397CE  ; XREF OUT: 0x080397CE:loc_80397CE
loc_8039794:
  ; XREF IN: 0x08039778(Code_Near_Jump)
  08039794  0728              CMP     R0, #7
  08039796  0CD1              BNE     loc_80397B2  ; XREF OUT: 0x080397B2:loc_80397B2
  08039798  0120              MOVS    R0, #1
  0803979A  0090              STR     R0, [SP,#0x250+var_250]
  0803979C  1323              MOVS    R3, #0x13
  0803979E  1922              MOVS    R2, #0x19
  080397A0  5F21              MOVS    R1, #0x5F ; '_'
  080397A2  7820              MOVS    R0, #0x78 ; 'x'
  080397A4  F6F720FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080397A8  1723              MOVS    R3, #0x17
  080397AA  1D22              MOVS    R2, #0x1D
  080397AC  5D21              MOVS    R1, #0x5D ; ']'
  080397AE  7620              MOVS    R0, #0x76 ; 'v'
  080397B0  0DE0              B       loc_80397CE  ; XREF OUT: 0x080397CE:loc_80397CE
loc_80397B2:
  ; XREF IN: 0x08039796(Code_Near_Jump)
  080397B2  0A28              CMP     R0, #0xA
  080397B4  0DD1              BNE     loc_80397D2  ; XREF OUT: 0x080397D2:loc_80397D2
  080397B6  0120              MOVS    R0, #1
  080397B8  0090              STR     R0, [SP,#0x250+var_250]
  080397BA  1023              MOVS    R3, #0x10
  080397BC  1722              MOVS    R2, #0x17
  080397BE  6821              MOVS    R1, #0x68 ; 'h'
  080397C0  A920              MOVS    R0, #0xA9
  080397C2  F6F711FA          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  080397C6  1423              MOVS    R3, #0x14
  080397C8  1B22              MOVS    R2, #0x1B
  080397CA  6621              MOVS    R1, #0x66 ; 'f'
  080397CC  A720              MOVS    R0, #0xA7
loc_80397CE:
  ; XREF IN: 0x0803971A(Code_Near_Jump), 0x08039738(Code_Near_Jump), 0x08039756(Code_Near_Jump), 0x08039774(Code_Near_Jump), 0x08039792(Code_Near_Jump), 0x080397B0(Code_Near_Jump)
  080397CE  F5F718FC          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_80397D2:
  ; XREF IN: 0x0803975A(Code_Near_Jump), 0x080397B4(Code_Near_Jump)
  080397D2  09B0              ADD     SP, SP, #0x24 ; '$'
  080397D4  F0BD              POP     {R4-R7,PC}
loc_80397D8:
  ; XREF IN: 0x0803944A(Data_Offset)
  080397D8  4D49              LDR     R1, =0x7868E07F  ; XREF OUT: 0x08039910:off_8039910, 0x7868E07F
  080397DA  4300              LSLS    R3, R0, #1
loc_80397DC:
  ; XREF IN: 0x0803936A(Data_Offset)
  080397DC  4C65              STR     R4, [R1,#0x54]  ; XREF OUT: 0x7868E0D3
  080397DE  7665              STR     R6, [R6,#0x54]
  080397E0  6C00              LSLS    R4, R5, #1
  080397E2  0000              MOVS    R0, R0
aGain:
  ; XREF IN: 0x0803944E(Data_Offset)
  080397E4  4741494E00        DCB "GAIN",0
loc_80397EC:
  ; XREF IN: 0x080395B6(Data_Offset)
  080397EC  4D49              LDR     R1, =0x216B22C0  ; XREF OUT: 0x08039924:dword_8039924
  080397EE  4320              MOVS    R0, #0x43 ; 'C'
  080397F0  4741              ADCS    R7, R0
  080397F2  494E              LDR     R6, =0x22C08082  ; XREF OUT: 0x08039918:dword_8039918
  080397F4  0000              MOVS    R0, R0
  080397F6  0000              MOVS    R0, R0
loc_80397F8:
  ; XREF IN: 0x08031C48(Code_Near_Call), 0x08039852(Code_Near_Call)
  080397F8  00B5              PUSH    {LR}
  080397FA  83B0              SUB     SP, SP, #0xC
  080397FC  DFF8440C          LDR.W   R0, =unk_8050A74  ; XREF OUT: 0x0803A444:off_803A444, 0x08050A74:unk_8050A74
  08039800  0190              STR     R0, [SP,#0x23C+var_238]
  08039802  3820              MOVS    R0, #0x38 ; '8'
  08039804  8DF80000          STRB.W  R0, [SP,#0x23C+var_23C]
  08039808  1D20              MOVS    R0, #0x1D
  0803980A  0EE0              B       loc_803982A  ; XREF OUT: 0x0803982A:loc_803982A
off_803980C:
  ; XREF IN: 0x08039104(Data_Read)
  0803980C  5CB70508          DCD unk_805B75C  ; XREF OUT: 0x0805B75C:unk_805B75C
off_8039810:
  ; XREF IN: 0x08038B72(Data_Read), 0x080391EA(Data_Read)
  08039810  98D00408          DCD unk_804D098  ; XREF OUT: 0x0804D098:unk_804D098
off_8039814:
  ; XREF IN: 0x08038B7E(Data_Read), 0x080391F6(Data_Read)
  08039814  A0D00408          DCD unk_804D0A0  ; XREF OUT: 0x0804D0A0:unk_804D0A0
loc_8039818:
  ; XREF IN: 0x08031C4C(Code_Near_Call), 0x08039860(Code_Near_Call)
  08039818  00B5              PUSH    {LR}
  0803981A  83B0              SUB     SP, SP, #0xC
  0803981C  DFF8280C          LDR.W   R0, =unk_8050B18  ; XREF OUT: 0x0803A448:off_803A448, 0x08050B18:unk_8050B18
  08039820  0190              STR     R0, [SP,#0x10+var_C]
  08039822  3D20              MOVS    R0, #0x3D ; '='
  08039824  8DF80000          STRB.W  R0, [SP,#0x10+var_10]
  08039828  4F20              MOVS    R0, #0x4F ; 'O'
loc_803982A:
  ; XREF IN: 0x0803980A(Code_Near_Jump)
  0803982A  8DF80100          STRB.W  R0, [SP,#0x10+var_F]
  0803982E  0020              MOVS    R0, #0
  08039830  ADF80200          STRH.W  R0, [SP,#0x10+var_E]
  08039834  0022              MOVS    R2, #0
  08039836  01A9              ADD     R1, SP, #0x10+var_C
  08039838  00A8              ADD     R0, SP, #0x10+var_10
  0803983A  00F086FF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803983E  03B0              ADD     SP, SP, #0xC
  08039840  00BD              POP     {PC}
loc_8039842:
  ; XREF IN: 0x0804081C(Data_Offset)
  08039842  30B5              PUSH    {R4,R5,LR}
  08039844  85B0              SUB     SP, SP, #0x14
  08039846  DFF8044C          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x0803A44C:off_803A44C, 0x20001044:unk_20001044
  0803984A  94F82700          LDRB.W  R0, [R4,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  0803984E  0128              CMP     R0, #1
  08039850  08BF              IT EQ
  08039852  FFF7D1FF          BLEQ    loc_80397F8  ; XREF OUT: 0x080397F8:loc_80397F8
  08039856  04F22705          ADDW    R5, R4, #0x27 ; '''
  0803985A  6878              LDRB    R0, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  0803985C  0128              CMP     R0, #1
  0803985E  08BF              IT EQ
  08039860  FFF7DAFF          BLEQ    loc_8039818  ; XREF OUT: 0x08039818:loc_8039818
  08039864  A878              LDRB    R0, [R5,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08039866  0128              CMP     R0, #1
  08039868  08D0              BEQ     loc_803987C  ; XREF OUT: 0x0803987C:loc_803987C
  0803986A  C0F0D880          BCC.W   loc_8039A1E  ; XREF OUT: 0x08039A1E:loc_8039A1E
  0803986E  0328              CMP     R0, #3
  08039870  4FD0              BEQ     off_8039910+2  ; XREF OUT: 0x08039912
  08039872  26D3              BCC     loc_80398C2  ; XREF OUT: 0x080398C2:loc_80398C2
  08039874  0428              CMP     R0, #4
  08039876  00F08980          BEQ.W   loc_803998C  ; XREF OUT: 0x0803998C:loc_803998C
  0803987A  D0E0              B       loc_8039A1E  ; XREF OUT: 0x08039A1E:loc_8039A1E
loc_803987C:
  ; XREF IN: 0x08039868(Code_Near_Jump)
  0803987C  6878              LDRB    R0, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  0803987E  0128              CMP     R0, #1
  08039880  40F0CD80          BNE.W   loc_8039A1E  ; XREF OUT: 0x08039A1E:loc_8039A1E
  08039884  0020              MOVS    R0, #0
  08039886  8DF80000          STRB.W  R0, [SP,#0x24+var_24]
  0803988A  6C20              MOVS    R0, #0x6C ; 'l'
  0803988C  8DF80100          STRB.W  R0, [SP,#0x24+var_23]
  08039890  C820              MOVS    R0, #0xC8
  08039892  8DF80200          STRB.W  R0, [SP,#0x24+var_22]
  08039896  1020              MOVS    R0, #0x10
  08039898  8DF80300          STRB.W  R0, [SP,#0x24+var_21]
  0803989C  0020              MOVS    R0, #0
  0803989E  8DF80E00          STRB.W  R0, [SP,#0x24+var_16]
  080398A2  0120              MOVS    R0, #1
  080398A4  8DF80D00          STRB.W  R0, [SP,#0x24+var_17]
  080398A8  0420              MOVS    R0, #4
  080398AA  8DF80400          STRB.W  R0, [SP,#0x24+var_20]
  080398AE  2121              MOVS    R1, #0x21 ; '!'
  080398B0  04F12A00          ADD.W   R0, R4, #0x2A ; '*'
  080398B4  F6F738FA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080398B8  8DF80C00          STRB.W  R0, [SP,#0x24+var_18]
  080398BC  04F22A00          ADDW    R0, R4, #0x2A ; '*'
  080398C0  A7E0              B       loc_8039A12  ; XREF OUT: 0x08039A12:loc_8039A12
loc_80398C2:
  ; XREF IN: 0x08039872(Code_Near_Jump)
  080398C2  6878              LDRB    R0, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  080398C4  0128              CMP     R0, #1
  080398C6  40F0AA80          BNE.W   loc_8039A1E  ; XREF OUT: 0x08039A1E:loc_8039A1E
  080398CA  94F86C00          LDRB.W  R0, [R4,#(byte_200010B0 - 0x20001044)]  ; XREF OUT: 0x200010B0:byte_200010B0
  080398CE  0028              CMP     R0, #0
  080398D0  14BF              ITE NE
  080398D2  0320              MOVNE   R0, #3
  080398D4  0720              MOVEQ   R0, #7
  080398D6  8DF80400          STRB.W  R0, [SP,#0x24+var_20]
  080398DA  0020              MOVS    R0, #0
  080398DC  8DF80000          STRB.W  R0, [SP,#0x24+var_24]
  080398E0  6F20              MOVS    R0, #0x6F ; 'o'
  080398E2  8DF80100          STRB.W  R0, [SP,#0x24+var_23]
  080398E6  C820              MOVS    R0, #0xC8
  080398E8  8DF80200          STRB.W  R0, [SP,#0x24+var_22]
  080398EC  0C20              MOVS    R0, #0xC
  080398EE  8DF80300          STRB.W  R0, [SP,#0x24+var_21]
  080398F2  0020              MOVS    R0, #0
  080398F4  8DF80E00          STRB.W  R0, [SP,#0x24+var_16]
  080398F8  0120              MOVS    R0, #1
  080398FA  8DF80D00          STRB.W  R0, [SP,#0x24+var_17]
  080398FE  2121              MOVS    R1, #0x21 ; '!'
  08039900  04F12A00          ADD.W   R0, R4, #0x2A ; '*'
  08039904  F6F710FA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08039908  8DF80C00          STRB.W  R0, [SP,#0x24+var_18]
  0803990C  04F22A00          ADDW    R0, R4, #0x2A ; '*'
off_8039910:
  ; XREF IN: 0x080397D8(Data_Read)
  08039910  7FE06878          DCD 0x7868E07F
dword_8039918:
  ; XREF IN: 0x080397F2(Data_Read)
  08039918  8280C022          DCD 0x22C08082
dword_8039924:
  ; XREF IN: 0x080397EC(Data_Read)
  08039924  C0226B21          DCD 0x216B22C0
loc_803998C:
  ; XREF IN: 0x08039876(Code_Near_Jump)
  0803998C  6878              LDRB    R0, [R5,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  0803998E  0128              CMP     R0, #1
  08039990  45D1              BNE     loc_8039A1E  ; XREF OUT: 0x08039A1E:loc_8039A1E
  08039992  0420              MOVS    R0, #4
  08039994  8DF80000          STRB.W  R0, [SP,#0x24+var_24]
  08039998  6720              MOVS    R0, #0x67 ; 'g'
  0803999A  8DF80100          STRB.W  R0, [SP,#0x24+var_23]
  0803999E  C020              MOVS    R0, #0xC0
  080399A0  8DF80200          STRB.W  R0, [SP,#0x24+var_22]
  080399A4  0C20              MOVS    R0, #0xC
  080399A6  8DF80300          STRB.W  R0, [SP,#0x24+var_21]
  080399AA  0020              MOVS    R0, #0
  080399AC  8DF80E00          STRB.W  R0, [SP,#0x24+var_16]
  080399B0  8DF80D00          STRB.W  R0, [SP,#0x24+var_17]
  080399B4  0720              MOVS    R0, #7
  080399B6  8DF80400          STRB.W  R0, [SP,#0x24+var_20]
  080399BA  2121              MOVS    R1, #0x21 ; '!'
  080399BC  04F12A00          ADD.W   R0, R4, #0x2A ; '*'
  080399C0  F6F7B2F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080399C4  8DF80C00          STRB.W  R0, [SP,#0x24+var_18]
  080399C8  04F22A00          ADDW    R0, R4, #0x2A ; '*'
  080399CC  0290              STR     R0, [SP,#0x24+var_1C]
  080399CE  0022              MOVS    R2, #0
  080399D0  01A9              ADD     R1, SP, #0x24+var_20
  080399D2  00A8              ADD     R0, SP, #0x24+var_24
  080399D4  00F0FEFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080399D8  0420              MOVS    R0, #4
  080399DA  8DF80000          STRB.W  R0, [SP,#0x24+var_24]
  080399DE  7420              MOVS    R0, #0x74 ; 't'
  080399E0  8DF80100          STRB.W  R0, [SP,#0x24+var_23]
  080399E4  C020              MOVS    R0, #0xC0
  080399E6  8DF80200          STRB.W  R0, [SP,#0x24+var_22]
  080399EA  0C20              MOVS    R0, #0xC
  080399EC  8DF80300          STRB.W  R0, [SP,#0x24+var_21]
  080399F0  0020              MOVS    R0, #0
  080399F2  8DF80E00          STRB.W  R0, [SP,#0x24+var_16]
  080399F6  8DF80D00          STRB.W  R0, [SP,#0x24+var_17]
  080399FA  0720              MOVS    R0, #7
  080399FC  8DF80400          STRB.W  R0, [SP,#0x24+var_20]
  08039A00  2121              MOVS    R1, #0x21 ; '!'
  08039A02  04F14B00          ADD.W   R0, R4, #0x4B ; 'K'
  08039A06  F6F78FF9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08039A0A  8DF80C00          STRB.W  R0, [SP,#0x24+var_18]
  08039A0E  04F24B00          ADDW    R0, R4, #0x4B ; 'K'
loc_8039A12:
  ; XREF IN: 0x080398C0(Code_Near_Jump)
  08039A12  0290              STR     R0, [SP,#0x24+var_1C]
  08039A14  0022              MOVS    R2, #0
  08039A16  01A9              ADD     R1, SP, #0x24+var_20
  08039A18  00A8              ADD     R0, SP, #0x24+var_24
  08039A1A  00F0DBFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_8039A1E:
  ; XREF IN: 0x0803986A(Code_Near_Jump), 0x0803987A(Code_Near_Jump), 0x08039880(Code_Near_Jump), 0x080398C6(Code_Near_Jump), 0x08039990(Code_Near_Jump)
  08039A1E  05B0              ADD     SP, SP, #0x14
  08039A20  30BD              POP     {R4,R5,PC}
off_8039A24:
  ; XREF IN: 0x08038EF8(Data_Read)
  08039A24  18D00408          DCD unk_804D018  ; XREF OUT: 0x0804D018:unk_804D018
loc_8039A28:
  ; XREF IN: 0x080407BC(Data_Offset)
  08039A28  2DE9F04F          PUSH.W  {R4-R11,LR}
  08039A2C  91B0              SUB     SP, SP, #0x44 ; 'D'
  08039A2E  08A8              ADD     R0, SP, #0x78+var_58
  08039A30  0FF28021          ADR.W   R1, unk_8039CB4  ; XREF OUT: 0x08039CB4:unk_8039CB4
  08039A34  B1E8FC50          LDM.W   R1!, {R2-R7,R12,LR}  ; XREF OUT: 0x08039CB4:unk_8039CB4
  08039A38  A0E8FC50          STM.W   R0!, {R2-R7,R12,LR}
  08039A3C  0DF11102          ADD.W   R2, SP, #0x78+var_68+1
  08039A40  0021              MOVS    R1, #0
  08039A42  04A8              ADD     R0, SP, #0x78+var_68
  08039A44  06F02FFD          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08039A48  DFF85804          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x08039EA4:off_8039EA4, 0x20001044:unk_20001044
  08039A4C  00F22704          ADDW    R4, R0, #0x27 ; '''
  08039A50  6178              LDRB    R1, [R4,#(byte_2000106C - 0x2000106B)]  ; XREF OUT: 0x2000106C:byte_2000106C
  08039A52  90F82720          LDRB.W  R2, [R0,#(byte_2000106B - 0x20001044)]  ; XREF OUT: 0x2000106B:byte_2000106B
  08039A56  9DF81100          LDRB.W  R0, [SP,#0x78+var_68+1]
  08039A5A  DFF8F459          LDR.W   R5, =unk_80559A4  ; XREF OUT: 0x0803A450:off_803A450, 0x080559A4:unk_80559A4
  08039A5E  02EB0123          ADD.W   R3, R2, R1,LSL#8
  08039A62  4FF48276          MOV.W   R6, #0x104
  08039A66  9BB2              UXTH    R3, R3
  08039A68  B342              CMP     R3, R6
  08039A6A  0FD3              BCC     loc_8039A8C  ; XREF OUT: 0x08039A8C:loc_8039A8C
  08039A6C  42F26601          MOVW    R1, #(byte_8057A0A - 0x80559A4)  ; XREF OUT: 0x08057A0A:byte_8057A0A
  08039A70  495D              LDRB    R1, [R1,R5]; byte_8057A0A  ; XREF OUT: 0x08057A0A:byte_8057A0A
  08039A72  0191              STR     R1, [SP,#0x78+var_74]
  08039A74  0021              MOVS    R1, #0
  08039A76  0091              STR     R1, [SP,#0x78+var_78]
  08039A78  0023              MOVS    R3, #0
  08039A7A  0A46              MOV     R2, R1
  08039A7C  9DF81010          LDRB.W  R1, [SP,#0x78+var_68]
  08039A80  42F26C06          MOVW    R6, #0x206C
  08039A84  05EBC000          ADD.W   R0, R5, R0,LSL#3
  08039A88  3058              LDR     R0, [R6,R0]
  08039A8A  0EE0              B       loc_8039AAA  ; XREF OUT: 0x08039AAA:loc_8039AAA
loc_8039A8C:
  ; XREF IN: 0x08039A6A(Code_Near_Jump)
  08039A8C  02EB0121          ADD.W   R1, R2, R1,LSL#8
  08039A90  05EB4115          ADD.W   R5, R5, R1,LSL#5
  08039A94  A979              LDRB    R1, [R5,#6]
  08039A96  0191              STR     R1, [SP,#0x78+var_74]
  08039A98  0021              MOVS    R1, #0
  08039A9A  0091              STR     R1, [SP,#0x78+var_78]
  08039A9C  0023              MOVS    R3, #0
  08039A9E  0A46              MOV     R2, R1
  08039AA0  9DF81010          LDRB.W  R1, [SP,#0x78+var_68]
  08039AA4  05EBC000          ADD.W   R0, R5, R0,LSL#3
  08039AA8  C068              LDR     R0, [R0,#0xC]
loc_8039AAA:
  ; XREF IN: 0x08039A8A(Code_Near_Jump)
  08039AAA  06F087FB          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  08039AAE  7122              MOVS    R2, #0x71 ; 'q'
  08039AB0  0F21              MOVS    R1, #0xF
  08039AB2  0020              MOVS    R0, #0
  08039AB4  F5F721FB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08039AB8  7122              MOVS    R2, #0x71 ; 'q'
  08039ABA  0F21              MOVS    R1, #0xF
  08039ABC  5420              MOVS    R0, #0x54 ; 'T'
  08039ABE  F5F71CFB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08039AC2  7122              MOVS    R2, #0x71 ; 'q'
  08039AC4  0F21              MOVS    R1, #0xF
  08039AC6  A820              MOVS    R0, #0xA8
  08039AC8  F5F717FB          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08039ACC  A922              MOVS    R2, #0xA9
  08039ACE  0F21              MOVS    R1, #0xF
  08039AD0  0020              MOVS    R0, #0
  08039AD2  F5F7EBF9          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08039AD6  A922              MOVS    R2, #0xA9
  08039AD8  2B21              MOVS    R1, #0x2B ; '+'
  08039ADA  0020              MOVS    R0, #0
  08039ADC  F5F7E6F9          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08039AE0  A922              MOVS    R2, #0xA9
  08039AE2  4721              MOVS    R1, #0x47 ; 'G'
  08039AE4  0020              MOVS    R0, #0
  08039AE6  F5F7E1F9          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08039AEA  A922              MOVS    R2, #0xA9
  08039AEC  6321              MOVS    R1, #0x63 ; 'c'
  08039AEE  0020              MOVS    R0, #0
  08039AF0  F5F7DCF9          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08039AF4  A922              MOVS    R2, #0xA9
  08039AF6  7F21              MOVS    R1, #0x7F
  08039AF8  0020              MOVS    R0, #0
  08039AFA  F5F7D7F9          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08039AFE  08AD              ADD     R5, SP, #0x78+var_58
  08039B00  1826              MOVS    R6, #0x18
  08039B02  0427              MOVS    R7, #4
loc_8039B04:
  ; XREF IN: 0x08039B7A(Code_Near_Jump)
  08039B04  A846              MOV     R8, R5
  08039B06  4FF01C09          MOV.W   R9, #0x1C
  08039B0A  4FF0020A          MOV.W   R10, #2
loc_8039B0E:
  ; XREF IN: 0x08039B72(Code_Near_Jump)
  08039B0E  D8F800B0          LDR.W   R11, [R8]
  08039B12  BBF1000F          CMP.W   R11, #0
  08039B16  26D0              BEQ     loc_8039B66  ; XREF OUT: 0x08039B66:loc_8039B66
  08039B18  8DF80C90          STRB.W  R9, [SP,#0x78+var_6C]
  08039B1C  8DF80D60          STRB.W  R6, [SP,#0x78+var_6B]
  08039B20  0C20              MOVS    R0, #0xC
  08039B22  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  08039B26  0320              MOVS    R0, #3
  08039B28  8DF81400          STRB.W  R0, [SP,#0x78+var_64]
  08039B2C  0020              MOVS    R0, #0
  08039B2E  8DF81D00          STRB.W  R0, [SP,#0x78+var_5B]
  08039B32  8DF81E00          STRB.W  R0, [SP,#0x78+var_5A]
  08039B36  5846              MOV     R0, R11
  08039B38  F6F7F0FD          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08039B3C  8DF81C00          STRB.W  R0, [SP,#0x78+var_5C]
  08039B40  CDF818B0          STR.W   R11, [SP,#0x78+var_60]
  08039B44  0020              MOVS    R0, #0
  08039B46  0090              STR     R0, [SP,#0x78+var_78]
  08039B48  0023              MOVS    R3, #0
  08039B4A  9DF81C20          LDRB.W  R2, [SP,#0x78+var_5C]
  08039B4E  5946              MOV     R1, R11
  08039B50  9DF81400          LDRB.W  R0, [SP,#0x78+var_64]
  08039B54  F6F718F9          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08039B58  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  08039B5C  0022              MOVS    R2, #0
  08039B5E  05A9              ADD     R1, SP, #0x78+var_64
  08039B60  03A8              ADD     R0, SP, #0x78+var_6C
  08039B62  00F037FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_8039B66:
  ; XREF IN: 0x08039B16(Code_Near_Jump)
  08039B66  09F15409          ADD.W   R9, R9, #0x54 ; 'T'
  08039B6A  08F10408          ADD.W   R8, R8, #4
  08039B6E  BAF1010A          SUBS.W  R10, R10, #1
  08039B72  CCD1              BNE     loc_8039B0E  ; XREF OUT: 0x08039B0E:loc_8039B0E
  08039B74  1C36              ADDS    R6, #0x1C
  08039B76  0835              ADDS    R5, #8
  08039B78  7F1E              SUBS    R7, R7, #1
  08039B7A  C3D1              BNE     loc_8039B04  ; XREF OUT: 0x08039B04:loc_8039B04
  08039B7C  0520              MOVS    R0, #5
  08039B7E  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  08039B82  1420              MOVS    R0, #0x14
  08039B84  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  08039B88  1320              MOVS    R0, #0x13
  08039B8A  8DF80E00          STRB.W  R0, [SP,#0x78+var_6A]
  08039B8E  8DF80F00          STRB.W  R0, [SP,#0x78+var_69]
  08039B92  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08039B94  0128              CMP     R0, #1
  08039B96  0CBF              ITE EQ
  08039B98  0122              MOVEQ   R2, #1
  08039B9A  0022              MOVNE   R2, #0
  08039B9C  A078              LDRB    R0, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08039B9E  C109              LSRS    R1, R0, #7
  08039BA0  03A8              ADD     R0, SP, #0x78+var_6C
  08039BA2  06F0BDFA          BL      sub_8040120  ; XREF OUT: 0x08040120:sub_8040120
  08039BA6  5920              MOVS    R0, #0x59 ; 'Y'
  08039BA8  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  08039BAC  1420              MOVS    R0, #0x14
  08039BAE  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  08039BB2  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08039BB4  0528              CMP     R0, #5
  08039BB6  0CBF              ITE EQ
  08039BB8  0122              MOVEQ   R2, #1
  08039BBA  0022              MOVNE   R2, #0
  08039BBC  A078              LDRB    R0, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08039BBE  C0F3C001          UBFX.W  R1, R0, #3, #1
  08039BC2  03A8              ADD     R0, SP, #0x78+var_6C
  08039BC4  06F0ACFA          BL      sub_8040120  ; XREF OUT: 0x08040120:sub_8040120
  08039BC8  0520              MOVS    R0, #5
  08039BCA  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  08039BCE  3020              MOVS    R0, #0x30 ; '0'
  08039BD0  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  08039BD4  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08039BD6  0228              CMP     R0, #2
  08039BD8  0CBF              ITE EQ
  08039BDA  0122              MOVEQ   R2, #1
  08039BDC  0022              MOVNE   R2, #0
  08039BDE  A078              LDRB    R0, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08039BE0  C0F38011          UBFX.W  R1, R0, #6, #1
  08039BE4  03A8              ADD     R0, SP, #0x78+var_6C
  08039BE6  06F09BFA          BL      sub_8040120  ; XREF OUT: 0x08040120:sub_8040120
  08039BEA  5920              MOVS    R0, #0x59 ; 'Y'
  08039BEC  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  08039BF0  3020              MOVS    R0, #0x30 ; '0'
  08039BF2  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  08039BF6  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08039BF8  0628              CMP     R0, #6
  08039BFA  0CBF              ITE EQ
  08039BFC  0122              MOVEQ   R2, #1
  08039BFE  0022              MOVNE   R2, #0
  08039C00  A078              LDRB    R0, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08039C02  C0F38001          UBFX.W  R1, R0, #2, #1
  08039C06  03A8              ADD     R0, SP, #0x78+var_6C
  08039C08  06F08AFA          BL      sub_8040120  ; XREF OUT: 0x08040120:sub_8040120
  08039C0C  0520              MOVS    R0, #5
  08039C0E  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  08039C12  4C20              MOVS    R0, #0x4C ; 'L'
  08039C14  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  08039C18  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08039C1A  0328              CMP     R0, #3
  08039C1C  0CBF              ITE EQ
  08039C1E  0122              MOVEQ   R2, #1
  08039C20  0022              MOVNE   R2, #0
  08039C22  A078              LDRB    R0, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08039C24  C0F34011          UBFX.W  R1, R0, #5, #1
  08039C28  03A8              ADD     R0, SP, #0x78+var_6C
  08039C2A  06F079FA          BL      sub_8040120  ; XREF OUT: 0x08040120:sub_8040120
  08039C2E  5920              MOVS    R0, #0x59 ; 'Y'
  08039C30  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  08039C34  4C20              MOVS    R0, #0x4C ; 'L'
  08039C36  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  08039C3A  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08039C3C  0728              CMP     R0, #7
  08039C3E  0CBF              ITE EQ
  08039C40  0122              MOVEQ   R2, #1
  08039C42  0022              MOVNE   R2, #0
  08039C44  A078              LDRB    R0, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08039C46  C0F34001          UBFX.W  R1, R0, #1, #1
  08039C4A  03A8              ADD     R0, SP, #0x78+var_6C
  08039C4C  06F068FA          BL      sub_8040120  ; XREF OUT: 0x08040120:sub_8040120
  08039C50  0520              MOVS    R0, #5
  08039C52  8DF80C00          STRB.W  R0, [SP,#0x78+var_6C]
  08039C56  6820              MOVS    R0, #0x68 ; 'h'
  08039C58  8DF80D00          STRB.W  R0, [SP,#0x78+var_6B]
  08039C5C  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08039C5E  0428              CMP     R0, #4
  08039C60  0CBF              ITE EQ
  08039C62  0122              MOVEQ   R2, #1
  08039C64  0022              MOVNE   R2, #0
  08039C66  A078              LDRB    R0, [R4,#(byte_2000106D - 0x2000106B)]  ; XREF OUT: 0x2000106D:byte_2000106D
  08039C68  C0F30011          UBFX.W  R1, R0, #4, #1
  08039C6C  03A8              ADD     R0, SP, #0x78+var_6C
  08039C6E  06F057FA          BL      sub_8040120  ; XREF OUT: 0x08040120:sub_8040120
  08039C72  0420              MOVS    R0, #4
  08039C74  0290              STR     R0, [SP,#0x78+var_70]
  08039C76  0520              MOVS    R0, #5
  08039C78  0190              STR     R0, [SP,#0x78+var_74]
  08039C7A  DFF86006          LDR.W   R0, =unk_804BDCC  ; XREF OUT: 0x0803A2DC:off_803A2DC, 0x0804BDCC:unk_804BDCC
  08039C7E  0090              STR     R0, [SP,#0x78+var_78]
  08039C80  1723              MOVS    R3, #0x17
  08039C82  1D22              MOVS    R2, #0x1D
  08039C84  6921              MOVS    R1, #0x69 ; 'i'
  08039C86  AB20              MOVS    R0, #0xAB
  08039C88  02F029FA          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  08039C8C  E078              LDRB    R0, [R4,#(byte_2000106E - 0x2000106B)]  ; XREF OUT: 0x2000106E:byte_2000106E
  08039C8E  0828              CMP     R0, #8
loc_8039C90:
  ; XREF IN: 0x08036388(Code_Near_Jump)
  08039C90  0DD1              BNE     loc_8039CAE  ; XREF OUT: 0x08039CAE:loc_8039CAE
  08039C92  0120              MOVS    R0, #1
  08039C94  0090              STR     R0, [SP,#0x68+var_68]
  08039C96  1323              MOVS    R3, #0x13
  08039C98  1922              MOVS    R2, #0x19
  08039C9A  6B21              MOVS    R1, #0x6B ; 'k'
  08039C9C  AD20              MOVS    R0, #0xAD
  08039C9E  F5F7A3FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08039CA2  1723              MOVS    R3, #0x17
  08039CA4  1D22              MOVS    R2, #0x1D
  08039CA6  6921              MOVS    R1, #0x69 ; 'i'
  08039CA8  AB20              MOVS    R0, #0xAB
  08039CAA  F5F7AAF9          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_8039CAE:
  ; XREF IN: 0x08039C90(Code_Near_Jump)
  08039CAE  11B0              ADD     SP, SP, #0x44 ; 'D'
  08039CB0  BDE8F08F          POP.W   {R4-R11,PC}
