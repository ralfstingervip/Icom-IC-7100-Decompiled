; ============================================================================
; Function: sub_8059194
; Address:  0x08059194 - 0x080592B6 (size=290 bytes, chunks=1)
; Callees (1):
;   -> 0x0803B494 (sub_803B494) [Code_Near_Call]
; ============================================================================

sub_8059194:
  ; XREF IN: 0x080408AC(Data_Offset)
  08059194  1CB5              PUSH    {R2-R4,LR}
  08059196  0020              MOVS    R0, #0
  08059198  8DF80400          STRB.W  R0, [SP,#0x10+var_C]
  0805919C  4520              MOVS    R0, #0x45 ; 'E'
  0805919E  8DF80500          STRB.W  R0, [SP,#0x10+var_B]
  080591A2  DFF8D40E          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x0805A078:off_805A078, 0x20001044:unk_20001044
  080591A6  00F2B204          ADDW    R4, R0, #0xB2
  080591AA  6178              LDRB    R1, [R4,#(byte_200010F7 - 0x200010F6)]  ; XREF OUT: 0x200010F7:byte_200010F7
  080591AC  8DF80010          STRB.W  R1, [SP,#0x10+var_10]
  080591B0  A178              LDRB    R1, [R4,#(byte_200010F8 - 0x200010F6)]  ; XREF OUT: 0x200010F8:byte_200010F8
  080591B2  8DF80110          STRB.W  R1, [SP,#0x10+var_F]
  080591B6  90F8B200          LDRB.W  R0, [R0,#(byte_200010F6 - 0x20001044)]  ; XREF OUT: 0x200010F6:byte_200010F6
  080591BA  8DF80200          STRB.W  R0, [SP,#0x10+var_E]
  080591BE  0022              MOVS    R2, #0
  080591C0  00A9              ADD     R1, SP, #0x10+var_10
  080591C2  01A8              ADD     R0, SP, #0x10+var_C
  080591C4  E2F766F9          BL      sub_803B494  ; XREF OUT: 0x0803B494:sub_803B494
  080591C8  0020              MOVS    R0, #0
  080591CA  8DF80400          STRB.W  R0, [SP,#0x10+var_C]
  080591CE  6E20              MOVS    R0, #0x6E ; 'n'
  080591D0  8DF80500          STRB.W  R0, [SP,#0x10+var_B]
  080591D4  E079              LDRB    R0, [R4,#(byte_200010FD - 0x200010F6)]  ; XREF OUT: 0x200010FD:byte_200010FD
  080591D6  8DF80000          STRB.W  R0, [SP,#0x10+var_10]
  080591DA  207A              LDRB    R0, [R4,#(byte_200010FE - 0x200010F6)]  ; XREF OUT: 0x200010FE:byte_200010FE
  080591DC  8DF80100          STRB.W  R0, [SP,#0x10+var_F]
  080591E0  0020              MOVS    R0, #0
  080591E2  8DF80200          STRB.W  R0, [SP,#0x10+var_E]
  080591E6  0122              MOVS    R2, #1
  080591E8  00A9              ADD     R1, SP, #0x10+var_10
  080591EA  01A8              ADD     R0, SP, #0x10+var_C
  080591EC  E2F752F9          BL      sub_803B494  ; XREF OUT: 0x0803B494:sub_803B494
  080591F0  0020              MOVS    R0, #0
  080591F2  8DF80400          STRB.W  R0, [SP,#0x10+var_C]
  080591F6  5A20              MOVS    R0, #0x5A ; 'Z'
  080591F8  8DF80500          STRB.W  R0, [SP,#0x10+var_B]
  080591FC  E078              LDRB    R0, [R4,#(byte_200010F9 - 0x200010F6)]  ; XREF OUT: 0x200010F9:byte_200010F9
  080591FE  8DF80000          STRB.W  R0, [SP,#0x10+var_10]
  08059202  2079              LDRB    R0, [R4,#(byte_200010FA - 0x200010F6)]  ; XREF OUT: 0x200010FA:byte_200010FA
  08059204  8DF80100          STRB.W  R0, [SP,#0x10+var_F]
  08059208  0020              MOVS    R0, #0
  0805920A  8DF80200          STRB.W  R0, [SP,#0x10+var_E]
  0805920E  0222              MOVS    R2, #2
  08059210  00A9              ADD     R1, SP, #0x10+var_10
  08059212  01A8              ADD     R0, SP, #0x10+var_C
  08059214  E2F73EF9          BL      sub_803B494  ; XREF OUT: 0x0803B494:sub_803B494
  08059218  0020              MOVS    R0, #0
  0805921A  8DF80400          STRB.W  R0, [SP,#0x10+var_C]
  0805921E  6120              MOVS    R0, #0x61 ; 'a'
  08059220  8DF80500          STRB.W  R0, [SP,#0x10+var_B]
  08059224  6079              LDRB    R0, [R4,#(byte_200010FB - 0x200010F6)]  ; XREF OUT: 0x200010FB:byte_200010FB
  08059226  8DF80000          STRB.W  R0, [SP,#0x10+var_10]
  0805922A  A079              LDRB    R0, [R4,#(byte_200010FC - 0x200010F6)]  ; XREF OUT: 0x200010FC:byte_200010FC
  0805922C  8DF80100          STRB.W  R0, [SP,#0x10+var_F]
  08059230  0020              MOVS    R0, #0
  08059232  8DF80200          STRB.W  R0, [SP,#0x10+var_E]
  08059236  0322              MOVS    R2, #3
  08059238  00A9              ADD     R1, SP, #0x10+var_10
  0805923A  01A8              ADD     R0, SP, #0x10+var_C
  0805923C  E2F72AF9          BL      sub_803B494  ; XREF OUT: 0x0803B494:sub_803B494
  08059240  0020              MOVS    R0, #0
  08059242  8DF80400          STRB.W  R0, [SP,#0x10+var_C]
  08059246  7920              MOVS    R0, #0x79 ; 'y'
  08059248  8DF80500          STRB.W  R0, [SP,#0x10+var_B]
  0805924C  607A              LDRB    R0, [R4,#(byte_200010FF - 0x200010F6)]  ; XREF OUT: 0x200010FF:byte_200010FF
  0805924E  8DF80000          STRB.W  R0, [SP,#0x10+var_10]
  08059252  A07A              LDRB    R0, [R4,#(byte_20001100 - 0x200010F6)]  ; XREF OUT: 0x20001100:byte_20001100
  08059254  8DF80100          STRB.W  R0, [SP,#0x10+var_F]
  08059258  0020              MOVS    R0, #0
  0805925A  8DF80200          STRB.W  R0, [SP,#0x10+var_E]
  0805925E  0422              MOVS    R2, #4
  08059260  00A9              ADD     R1, SP, #0x10+var_10
  08059262  01A8              ADD     R0, SP, #0x10+var_C
  08059264  E2F716F9          BL      sub_803B494  ; XREF OUT: 0x0803B494:sub_803B494
  08059268  0020              MOVS    R0, #0
  0805926A  8DF80400          STRB.W  R0, [SP,#0x10+var_C]
  0805926E  5820              MOVS    R0, #0x58 ; 'X'
  08059270  8DF80500          STRB.W  R0, [SP,#0x10+var_B]
  08059274  E07A              LDRB    R0, [R4,#(byte_20001101 - 0x200010F6)]  ; XREF OUT: 0x20001101:byte_20001101
  08059276  8DF80000          STRB.W  R0, [SP,#0x10+var_10]
  0805927A  0020              MOVS    R0, #0
  0805927C  8DF80100          STRB.W  R0, [SP,#0x10+var_F]
  08059280  8DF80200          STRB.W  R0, [SP,#0x10+var_E]
  08059284  0522              MOVS    R2, #5
  08059286  00A9              ADD     R1, SP, #0x10+var_10
  08059288  01A8              ADD     R0, SP, #0x10+var_C
  0805928A  E2F703F9          BL      sub_803B494  ; XREF OUT: 0x0803B494:sub_803B494
  0805928E  0020              MOVS    R0, #0
  08059290  8DF80400          STRB.W  R0, [SP,#0x10+var_C]
  08059294  6C20              MOVS    R0, #0x6C ; 'l'
  08059296  8DF80500          STRB.W  R0, [SP,#0x10+var_B]
  0805929A  207B              LDRB    R0, [R4,#(byte_20001102 - 0x200010F6)]  ; XREF OUT: 0x20001102:byte_20001102
  0805929C  8DF80000          STRB.W  R0, [SP,#0x10+var_10]
  080592A0  0020              MOVS    R0, #0
  080592A2  8DF80100          STRB.W  R0, [SP,#0x10+var_F]
  080592A6  8DF80200          STRB.W  R0, [SP,#0x10+var_E]
  080592AA  0622              MOVS    R2, #6
  080592AC  00A9              ADD     R1, SP, #0x10+var_10
  080592AE  01A8              ADD     R0, SP, #0x10+var_C
  080592B0  E2F7F0F8          BL      sub_803B494  ; XREF OUT: 0x0803B494:sub_803B494
  080592B4  13BD              POP     {R0,R1,R4,PC}
