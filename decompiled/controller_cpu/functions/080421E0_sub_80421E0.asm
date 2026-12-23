; ============================================================================
; Function: sub_80421E0
; Address:  0x080421E0 - 0x08042290 (size=176 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C480 (sub_803C1F4) [Code_Near_Call]
; Callees (2):
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Jump]
; ============================================================================

sub_80421E0:
  ; XREF IN: 0x0803C480(Code_Near_Call)
  080421E0  F8B5              PUSH    {R3-R7,LR}
  080421E2  0C46              MOV     R4, R1
  080421E4  DFF86057          LDR.W   R5, =byte_20001F78  ; XREF OUT: 0x08042948:off_8042948, 0x20001F78:byte_20001F78
  080421E8  2078              LDRB    R0, [R4]
  080421EA  401D              ADDS    R0, R0, #5
  080421EC  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  080421EE  6078              LDRB    R0, [R4,#1]
  080421F0  801C              ADDS    R0, R0, #2
  080421F2  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080421F4  1220              MOVS    R0, #0x12
  080421F6  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080421F8  DFF84867          LDR.W   R6, =byte_20001F04  ; XREF OUT: 0x08042944:off_8042944, 0x20001F04:byte_20001F04
  080421FC  0720              MOVS    R0, #7
  080421FE  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08042200  0020              MOVS    R0, #0
  08042202  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08042204  0320              MOVS    R0, #3
  08042206  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042208  4E20              MOVS    R0, #0x4E ; 'N'
  0804220A  2149              LDR     R1, =unk_20001044  ; XREF OUT: 0x08042290:off_8042290, 0x20001044:unk_20001044
  0804220C  00FB0217          MLA.W   R7, R0, R2, R1
  08042210  07F21210          ADDW    R0, R7, #0x112
  08042214  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08042216  0022              MOVS    R2, #0
  08042218  3146              MOV     R1, R6
  0804221A  2846              MOV     R0, R5
  0804221C  F8F7DAF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08042220  2078              LDRB    R0, [R4]
  08042222  1930              ADDS    R0, #0x19
  08042224  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042226  8A20              MOVS    R0, #0x8A
  08042228  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804222A  0320              MOVS    R0, #3
  0804222C  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  0804222E  0020              MOVS    R0, #0
  08042230  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08042232  DFF83C0D          LDR.W   R0, =unk_20001F4C  ; XREF OUT: 0x08042F70:off_8042F70, 0x20001F4C:unk_20001F4C
  08042236  0146              MOV     R1, R0
  08042238  3A46              MOV     R2, R7
  0804223A  0823              MOVS    R3, #8
loc_804223C:
  ; XREF IN: 0x08042248(Code_Near_Jump)
  0804223C  92F815C1          LDRB.W  R12, [R2,#0x115]
  08042240  01F801CB          STRB.W  R12, [R1],#1
  08042244  521C              ADDS    R2, R2, #1
  08042246  5B1E              SUBS    R3, R3, #1
  08042248  F8D1              BNE     loc_804223C  ; XREF OUT: 0x0804223C:loc_804223C
  0804224A  6178              LDRB    R1, [R4,#1]
  0804224C  891C              ADDS    R1, R1, #2
  0804224E  6970              STRB    R1, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08042250  0821              MOVS    R1, #8
  08042252  3172              STRB    R1, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042254  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08042256  0022              MOVS    R2, #0
  08042258  3146              MOV     R1, R6
  0804225A  2846              MOV     R0, R5
  0804225C  F8F7BAF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08042260  DFF8100D          LDR.W   R0, =unk_20001F54  ; XREF OUT: 0x08042F74:off_8042F74, 0x20001F54:unk_20001F54
  08042264  0146              MOV     R1, R0
  08042266  0522              MOVS    R2, #5
loc_8042268:
  ; XREF IN: 0x08042274(Code_Near_Jump)
  08042268  97F81D31          LDRB.W  R3, [R7,#0x11D]
  0804226C  01F8013B          STRB.W  R3, [R1],#1
  08042270  7F1C              ADDS    R7, R7, #1
  08042272  521E              SUBS    R2, R2, #1
  08042274  F8D1              BNE     loc_8042268  ; XREF OUT: 0x08042268:loc_8042268
  08042276  6178              LDRB    R1, [R4,#1]
  08042278  0F31              ADDS    R1, #0xF
  0804227A  6970              STRB    R1, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  0804227C  0521              MOVS    R1, #5
  0804227E  3172              STRB    R1, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042280  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08042282  0022              MOVS    R2, #0
  08042284  3146              MOV     R1, R6
  08042286  2846              MOV     R0, R5
  08042288  BDE8F840          POP.W   {R3-R7,LR}
  0804228C  F8F7A2B9          B.W     sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
