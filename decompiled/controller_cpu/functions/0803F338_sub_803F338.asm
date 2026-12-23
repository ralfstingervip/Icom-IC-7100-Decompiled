; ============================================================================
; Function: sub_803F338
; Address:  0x0803F338 - 0x0803F3E2 (size=170 bytes, chunks=1)
; Callers (1):
;   <- 0x0803F456 (sub_803F40C) [Code_Near_Jump]
; Callees (3):
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A76A (sub_803A76A) [Code_Near_Call]
; Strings referenced (1):
;   0x0803F3EC: 'GPS MESSAGE:'
; ============================================================================

sub_803F338:
  ; XREF IN: 0x0803F456(Code_Near_Jump)
  0803F338  10B5              PUSH    {R4,LR}
  0803F33A  84B0              SUB     SP, SP, #0x10
  0803F33C  1400              MOVS    R4, R2
  0803F33E  4ED0              BEQ     loc_803F3DE  ; XREF OUT: 0x0803F3DE:loc_803F3DE
  0803F340  0521              MOVS    R1, #5
  0803F342  8DF80010          STRB.W  R1, [SP,#0x18+var_18]
  0803F346  1421              MOVS    R1, #0x14
  0803F348  8DF80110          STRB.W  R1, [SP,#0x18+var_17]
  0803F34C  5C21              MOVS    R1, #0x5C ; '\'
  0803F34E  8DF80210          STRB.W  R1, [SP,#0x18+var_16]
  0803F352  0C21              MOVS    R1, #0xC
  0803F354  8DF80310          STRB.W  R1, [SP,#0x18+var_15]
  0803F358  0021              MOVS    R1, #0
  0803F35A  8DF80D10          STRB.W  R1, [SP,#0x18+var_B]
  0803F35E  8DF80E10          STRB.W  R1, [SP,#0x18+var_A]
  0803F362  8DF80400          STRB.W  R0, [SP,#0x18+var_14]
  0803F366  0328              CMP     R0, #3
  0803F368  02BF              ITTT EQ
  0803F36A  0C20              MOVEQ   R0, #0xC
  0803F36C  8DF80C00          STRBEQ.W R0, [SP,#0x18+var_C]
  0803F370  0FF27800          ADREQ.W R0, aGpsMessage; "GPS MESSAGE:"  ; XREF OUT: 0x0803F3EC:aGpsMessage
  0803F374  04D0              BEQ     loc_803F380  ; XREF OUT: 0x0803F380:loc_803F380
  0803F376  0E20              MOVS    R0, #0xE
  0803F378  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  0803F37C  0FF27C00          ADR.W   R0, unk_803F3FC  ; XREF OUT: 0x0803F3FC:unk_803F3FC
loc_803F380:
  ; XREF IN: 0x0803F374(Code_Near_Jump)
  0803F380  0290              STR     R0, [SP,#0x18+var_10]
  0803F382  0022              MOVS    R2, #0
  0803F384  01A9              ADD     R1, SP, #0x18+var_14
  0803F386  00A8              ADD     R0, SP, #0x18+var_18
  0803F388  FBF724F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803F38C  0F20              MOVS    R0, #0xF
  0803F38E  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  0803F392  2420              MOVS    R0, #0x24 ; '$'
  0803F394  8DF80100          STRB.W  R0, [SP,#0x18+var_17]
  0803F398  9020              MOVS    R0, #0x90
  0803F39A  8DF80200          STRB.W  R0, [SP,#0x18+var_16]
  0803F39E  0C20              MOVS    R0, #0xC
  0803F3A0  8DF80300          STRB.W  R0, [SP,#0x18+var_15]
  0803F3A4  0020              MOVS    R0, #0
  0803F3A6  8DF80D00          STRB.W  R0, [SP,#0x18+var_B]
  0803F3AA  8DF80E00          STRB.W  R0, [SP,#0x18+var_A]
  0803F3AE  0E48              LDR     R0, =unk_20001044  ; XREF OUT: 0x0803F3E8:off_803F3E8, 0x20001044:unk_20001044
  0803F3B0  407A              LDRB    R0, [R0,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0803F3B2  0006              LSLS    R0, R0, #0x18
  0803F3B4  54BF              ITE PL
  0803F3B6  0320              MOVPL   R0, #3
  0803F3B8  0620              MOVMI   R0, #6
  0803F3BA  8DF80400          STRB.W  R0, [SP,#0x18+var_14]
  0803F3BE  2B21              MOVS    R1, #0x2B ; '+'
  0803F3C0  04F10900          ADD.W   R0, R4, #9
  0803F3C4  F0F7B0FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803F3C8  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  0803F3CC  04F20900          ADDW    R0, R4, #9
  0803F3D0  0290              STR     R0, [SP,#0x18+var_10]
  0803F3D2  0323              MOVS    R3, #3
  0803F3D4  0422              MOVS    R2, #4
  0803F3D6  01A9              ADD     R1, SP, #0x18+var_14
  0803F3D8  00A8              ADD     R0, SP, #0x18+var_18
  0803F3DA  FBF7C6F9          BL      sub_803A76A  ; XREF OUT: 0x0803A76A:sub_803A76A
loc_803F3DE:
  ; XREF IN: 0x0803F33E(Code_Near_Jump)
  0803F3DE  04B0              ADD     SP, SP, #0x10
  0803F3E0  10BD              POP     {R4,PC}
