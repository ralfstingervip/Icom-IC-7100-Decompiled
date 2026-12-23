; ============================================================================
; Function: sub_805A084
; Address:  0x0805A084 - 0x0805A2E8 (size=612 bytes, chunks=1)
; Callers (1):
;   <- 0x080585A8 (sub_80583D8) [Code_Near_Jump]
; Callees (4):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A8E2 (sub_803A8E2) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803C10E (sub_803C10E) [Code_Near_Call]
; ============================================================================

sub_805A084:
  ; XREF IN: 0x080408D4(Data_Offset)
  0805A084  70B5              PUSH    {R4-R6,LR}
  0805A086  84B0              SUB     SP, SP, #0x10
  0805A088  DFF84845          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x0805A5D4:off_805A5D4, 0x20001044:unk_20001044
  0805A08C  94F89D50          LDRB.W  R5, [R4,#(byte_200010E1 - 0x20001044)]  ; XREF OUT: 0x200010E1:byte_200010E1
  0805A090  0020              MOVS    R0, #0
  0805A092  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0805A096  012D              CMP     R5, #1
  0805A098  0CBF              ITE EQ
  0805A09A  3820              MOVEQ   R0, #0x38 ; '8'
  0805A09C  2320              MOVNE   R0, #0x23 ; '#'
  0805A09E  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0805A0A2  C820              MOVS    R0, #0xC8
  0805A0A4  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  0805A0A8  0820              MOVS    R0, #8
  0805A0AA  8DF80300          STRB.W  R0, [SP,#0x20+var_1D]
  0805A0AE  0220              MOVS    R0, #2
  0805A0B0  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0805A0B4  04F29E06          ADDW    R6, R4, #0x9E
  0805A0B8  1421              MOVS    R1, #0x14
  0805A0BA  3046              MOV     R0, R6
  0805A0BC  D5F734FE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805A0C0  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0805A0C4  0296              STR     R6, [SP,#0x20+var_18]
  0805A0C6  0020              MOVS    R0, #0
  0805A0C8  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  0805A0CC  8DF80E00          STRB.W  R0, [SP,#0x20+var_12]
  0805A0D0  0298              LDR     R0, [SP,#0x20+var_18]
  0805A0D2  28B1              CBZ     R0, loc_805A0E0  ; XREF OUT: 0x0805A0E0:loc_805A0E0
  0805A0D4  0023              MOVS    R3, #0
  0805A0D6  0122              MOVS    R2, #1
  0805A0D8  01A9              ADD     R1, SP, #0x20+var_1C
  0805A0DA  00A8              ADD     R0, SP, #0x20+var_20
  0805A0DC  E0F701FC          BL      sub_803A8E2  ; XREF OUT: 0x0803A8E2:sub_803A8E2
loc_805A0E0:
  ; XREF IN: 0x0805A0D2(Code_Near_Jump)
  0805A0E0  0720              MOVS    R0, #7
  0805A0E2  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0805A0E6  012D              CMP     R5, #1
  0805A0E8  0CBF              ITE EQ
  0805A0EA  4520              MOVEQ   R0, #0x45 ; 'E'
  0805A0EC  3320              MOVNE   R0, #0x33 ; '3'
  0805A0EE  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0805A0F2  1220              MOVS    R0, #0x12
  0805A0F4  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  0805A0F8  0120              MOVS    R0, #1
  0805A0FA  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0805A0FE  0020              MOVS    R0, #0
  0805A100  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  0805A104  04F21216          ADDW    R6, R4, #0x112
  0805A108  0421              MOVS    R1, #4
  0805A10A  3046              MOV     R0, R6
  0805A10C  D5F70CFE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805A110  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0805A114  0296              STR     R6, [SP,#0x20+var_18]
  0805A116  0022              MOVS    R2, #0
  0805A118  01A9              ADD     R1, SP, #0x20+var_1C
  0805A11A  00A8              ADD     R0, SP, #0x20+var_20
  0805A11C  E0F75AFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805A120  2520              MOVS    R0, #0x25 ; '%'
  0805A122  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0805A126  012D              CMP     R5, #1
  0805A128  0CBF              ITE EQ
  0805A12A  4520              MOVEQ   R0, #0x45 ; 'E'
  0805A12C  3320              MOVNE   R0, #0x33 ; '3'
  0805A12E  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0805A132  A220              MOVS    R0, #0xA2
  0805A134  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  0805A138  0120              MOVS    R0, #1
  0805A13A  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0805A13E  0020              MOVS    R0, #0
  0805A140  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  0805A144  04F21616          ADDW    R6, R4, #0x116
  0805A148  4621              MOVS    R1, #0x46 ; 'F'
  0805A14A  3046              MOV     R0, R6
  0805A14C  D5F7ECFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805A150  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0805A154  0296              STR     R6, [SP,#0x20+var_18]
  0805A156  0022              MOVS    R2, #0
  0805A158  01A9              ADD     R1, SP, #0x20+var_1C
  0805A15A  00A8              ADD     R0, SP, #0x20+var_20
  0805A15C  E0F73AFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805A160  0720              MOVS    R0, #7
  0805A162  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0805A166  012D              CMP     R5, #1
  0805A168  0CBF              ITE EQ
  0805A16A  5020              MOVEQ   R0, #0x50 ; 'P'
  0805A16C  4320              MOVNE   R0, #0x43 ; 'C'
  0805A16E  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0805A172  1220              MOVS    R0, #0x12
  0805A174  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  0805A178  0120              MOVS    R0, #1
  0805A17A  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0805A17E  0020              MOVS    R0, #0
  0805A180  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  0805A184  04F25C16          ADDW    R6, R4, #0x15C
  0805A188  0421              MOVS    R1, #4
  0805A18A  3046              MOV     R0, R6
  0805A18C  D5F7CCFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805A190  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0805A194  0296              STR     R6, [SP,#0x20+var_18]
  0805A196  0022              MOVS    R2, #0
  0805A198  01A9              ADD     R1, SP, #0x20+var_1C
  0805A19A  00A8              ADD     R0, SP, #0x20+var_20
  0805A19C  E0F71AFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805A1A0  2520              MOVS    R0, #0x25 ; '%'
  0805A1A2  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0805A1A6  012D              CMP     R5, #1
  0805A1A8  0CBF              ITE EQ
  0805A1AA  5020              MOVEQ   R0, #0x50 ; 'P'
  0805A1AC  4320              MOVNE   R0, #0x43 ; 'C'
  0805A1AE  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0805A1B2  A220              MOVS    R0, #0xA2
  0805A1B4  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  0805A1B8  0120              MOVS    R0, #1
  0805A1BA  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0805A1BE  0020              MOVS    R0, #0
  0805A1C0  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  0805A1C4  04F26016          ADDW    R6, R4, #0x160
  0805A1C8  4621              MOVS    R1, #0x46 ; 'F'
  0805A1CA  3046              MOV     R0, R6
  0805A1CC  D5F7ACFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805A1D0  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0805A1D4  0296              STR     R6, [SP,#0x20+var_18]
  0805A1D6  0022              MOVS    R2, #0
  0805A1D8  01A9              ADD     R1, SP, #0x20+var_1C
  0805A1DA  00A8              ADD     R0, SP, #0x20+var_20
  0805A1DC  E0F7FAF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805A1E0  0720              MOVS    R0, #7
  0805A1E2  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0805A1E6  012D              CMP     R5, #1
  0805A1E8  0CBF              ITE EQ
  0805A1EA  5B20              MOVEQ   R0, #0x5B ; '['
  0805A1EC  5320              MOVNE   R0, #0x53 ; 'S'
  0805A1EE  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0805A1F2  1220              MOVS    R0, #0x12
  0805A1F4  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  0805A1F8  0120              MOVS    R0, #1
  0805A1FA  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0805A1FE  0020              MOVS    R0, #0
  0805A200  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  0805A204  04F2A616          ADDW    R6, R4, #0x1A6
  0805A208  0421              MOVS    R1, #4
  0805A20A  3046              MOV     R0, R6
  0805A20C  D5F78CFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805A210  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0805A214  0296              STR     R6, [SP,#0x20+var_18]
  0805A216  0022              MOVS    R2, #0
  0805A218  01A9              ADD     R1, SP, #0x20+var_1C
  0805A21A  00A8              ADD     R0, SP, #0x20+var_20
  0805A21C  E0F7DAF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805A220  2520              MOVS    R0, #0x25 ; '%'
  0805A222  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0805A226  012D              CMP     R5, #1
  0805A228  0CBF              ITE EQ
  0805A22A  5B20              MOVEQ   R0, #0x5B ; '['
  0805A22C  5320              MOVNE   R0, #0x53 ; 'S'
  0805A22E  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0805A232  A220              MOVS    R0, #0xA2
  0805A234  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  0805A238  0120              MOVS    R0, #1
  0805A23A  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0805A23E  0020              MOVS    R0, #0
  0805A240  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  0805A244  04F2AA16          ADDW    R6, R4, #0x1AA
  0805A248  4621              MOVS    R1, #0x46 ; 'F'
  0805A24A  3046              MOV     R0, R6
  0805A24C  D5F76CFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805A250  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0805A254  0296              STR     R6, [SP,#0x20+var_18]
  0805A256  0022              MOVS    R2, #0
  0805A258  01A9              ADD     R1, SP, #0x20+var_1C
  0805A25A  00A8              ADD     R0, SP, #0x20+var_20
  0805A25C  E0F7BAF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805A260  0720              MOVS    R0, #7
  0805A262  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0805A266  012D              CMP     R5, #1
  0805A268  0CBF              ITE EQ
  0805A26A  6620              MOVEQ   R0, #0x66 ; 'f'
  0805A26C  6320              MOVNE   R0, #0x63 ; 'c'
  0805A26E  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0805A272  1220              MOVS    R0, #0x12
  0805A274  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  0805A278  0120              MOVS    R0, #1
  0805A27A  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0805A27E  0020              MOVS    R0, #0
  0805A280  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  0805A284  04F2F016          ADDW    R6, R4, #0x1F0
  0805A288  0421              MOVS    R1, #4
  0805A28A  3046              MOV     R0, R6
  0805A28C  D5F74CFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805A290  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0805A294  0296              STR     R6, [SP,#0x20+var_18]
  0805A296  0022              MOVS    R2, #0
  0805A298  01A9              ADD     R1, SP, #0x20+var_1C
  0805A29A  00A8              ADD     R0, SP, #0x20+var_20
  0805A29C  E0F79AF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805A2A0  2520              MOVS    R0, #0x25 ; '%'
  0805A2A2  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0805A2A6  012D              CMP     R5, #1
  0805A2A8  0CBF              ITE EQ
  0805A2AA  6620              MOVEQ   R0, #0x66 ; 'f'
  0805A2AC  6320              MOVNE   R0, #0x63 ; 'c'
  0805A2AE  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0805A2B2  A220              MOVS    R0, #0xA2
  0805A2B4  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  0805A2B8  0120              MOVS    R0, #1
  0805A2BA  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  0805A2BE  0020              MOVS    R0, #0
  0805A2C0  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  0805A2C4  04F2F414          ADDW    R4, R4, #0x1F4
  0805A2C8  4621              MOVS    R1, #0x46 ; 'F'
  0805A2CA  2046              MOV     R0, R4
  0805A2CC  D5F72CFD          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805A2D0  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0805A2D4  0294              STR     R4, [SP,#0x20+var_18]
loc_805A2D6:
  ; XREF IN: 0x080585A8(Code_Near_Jump)
  0805A2D6  0022              MOVS    R2, #0
  0805A2D8  01A9              ADD     R1, SP, #0x20+var_1C
  0805A2DA  00A8              ADD     R0, SP, #0x20+var_20
  0805A2DC  E0F77AF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805A2E0  E1F715FF          BL      sub_803C10E  ; XREF OUT: 0x0803C10E:sub_803C10E
  0805A2E4  04B0              ADD     SP, SP, #0x10
  0805A2E6  70BD              POP     {R4-R6,PC}
