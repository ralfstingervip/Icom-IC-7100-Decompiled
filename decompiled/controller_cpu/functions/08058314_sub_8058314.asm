; ============================================================================
; Function: sub_8058314
; Address:  0x08058314 - 0x080583C8 (size=180 bytes, chunks=1)
; Callees (4):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A8E2 (sub_803A8E2) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x08058EC0 (sub_8058B68) [Code_Near_Jump]
; ============================================================================

sub_8058314:
  ; XREF IN: 0x0804086C(Data_Offset)
  08058314  30B5              PUSH    {R4,R5,LR}
  08058316  85B0              SUB     SP, SP, #0x14
  08058318  0020              MOVS    R0, #0
  0805831A  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0805831E  5820              MOVS    R0, #0x58 ; 'X'
  08058320  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  08058324  C820              MOVS    R0, #0xC8
  08058326  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  0805832A  0820              MOVS    R0, #8
  0805832C  8DF80300          STRB.W  R0, [SP,#0x20+var_1E+1]
  08058330  0120              MOVS    R0, #1
  08058332  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  08058336  DFF86C44          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x080587A4:off_80587A4, 0x20001044:unk_20001044
  0805833A  04F29E05          ADDW    R5, R4, #0x9E
  0805833E  1421              MOVS    R1, #0x14
  08058340  2846              MOV     R0, R5
  08058342  D7F7F1FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08058346  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  0805834A  0295              STR     R5, [SP,#0x20+var_18]
  0805834C  0020              MOVS    R0, #0
  0805834E  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  08058352  8DF80E00          STRB.W  R0, [SP,#0x20+var_12]
  08058356  0023              MOVS    R3, #0
  08058358  0122              MOVS    R2, #1
  0805835A  01A9              ADD     R1, SP, #0x20+var_1C
  0805835C  00A8              ADD     R0, SP, #0x20+var_20
  0805835E  E2F7C0FA          BL      sub_803A8E2  ; XREF OUT: 0x0803A8E2:sub_803A8E2
  08058362  0120              MOVS    R0, #1
  08058364  8DF80400          STRB.W  R0, [SP,#0x20+var_1C]
  08058368  0020              MOVS    R0, #0
  0805836A  8DF80D00          STRB.W  R0, [SP,#0x20+var_13]
  0805836E  8DF80E00          STRB.W  R0, [SP,#0x20+var_12]
  08058372  0120              MOVS    R0, #1
  08058374  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  08058378  5A20              MOVS    R0, #0x5A ; 'Z'
  0805837A  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0805837E  0020              MOVS    R0, #0
  08058380  ADF80200          STRH.W  R0, [SP,#0x20+var_1E]
  08058384  04F2B205          ADDW    R5, R4, #0xB2
  08058388  2121              MOVS    R1, #0x21 ; '!'
  0805838A  2846              MOV     R0, R5
  0805838C  D7F7CCFC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08058390  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  08058394  0295              STR     R5, [SP,#0x20+var_18]
  08058396  0022              MOVS    R2, #0
  08058398  01A9              ADD     R1, SP, #0x20+var_1C
  0805839A  00A8              ADD     R0, SP, #0x20+var_20
  0805839C  E2F71AF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080583A0  0120              MOVS    R0, #1
  080583A2  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  080583A6  6620              MOVS    R0, #0x66 ; 'f'
  080583A8  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  080583AC  0020              MOVS    R0, #0
  080583AE  ADF80200          STRH.W  R0, [SP,#0x20+var_1E]
  080583B2  04F2D304          ADDW    R4, R4, #0xD3
  080583B6  2121              MOVS    R1, #0x21 ; '!'
  080583B8  2046              MOV     R0, R4
  080583BA  D7F7B5FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080583BE  8DF80C00          STRB.W  R0, [SP,#0x20+var_14]
  080583C2  0294              STR     R4, [SP,#0x20+var_18]
  080583C4  00F07CBD          B.W     loc_8058EC0  ; XREF OUT: 0x08058EC0:loc_8058EC0
