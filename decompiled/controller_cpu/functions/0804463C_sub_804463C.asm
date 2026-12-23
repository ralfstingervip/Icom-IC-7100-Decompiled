; ============================================================================
; Function: sub_804463C
; Address:  0x0804463C - 0x08044714 (size=216 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C64C (sub_803C1F4) [Code_Near_Call]
; Callees (6):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x080438F0 (sub_8043764) [Code_Near_Jump]
; ============================================================================

sub_804463C:
  ; XREF IN: 0x0803C64C(Code_Near_Call)
  0804463C  2DE9F04F          PUSH.W  {R4-R11,LR}
  08044640  83B0              SUB     SP, SP, #0xC
  08044642  0E46              MOV     R6, R1
  08044644  9046              MOV     R8, R2
  08044646  0C9F              LDR     R7, [SP,#0x30+arg_0]
  08044648  DDF83490          LDR.W   R9, [SP,#0x30+arg_4]
  0804464C  DFF8A847          LDR.W   R4, =byte_20001F78  ; XREF OUT: 0x08044DF8:off_8044DF8, 0x20001F78:byte_20001F78
  08044650  3078              LDRB    R0, [R6]
  08044652  401D              ADDS    R0, R0, #5
  08044654  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  08044656  7078              LDRB    R0, [R6,#1]
  08044658  0930              ADDS    R0, #9
  0804465A  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  0804465C  1220              MOVS    R0, #0x12
  0804465E  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044660  DFF89857          LDR.W   R5, =byte_20001F04  ; XREF OUT: 0x08044DFC:off_8044DFC, 0x20001F04:byte_20001F04
  08044664  0020              MOVS    R0, #0
  08044666  6872              STRB    R0, [R5,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08044668  0720              MOVS    R0, #7
  0804466A  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F04:byte_20001F04
  0804466C  4E20              MOVS    R0, #0x4E ; 'N'
  0804466E  DFF89017          LDR.W   R1, =unk_20001044  ; XREF OUT: 0x08044E00:off_8044E00, 0x20001044:unk_20001044
  08044672  00FB081A          MLA.W   R10, R0, R8, R1
  08044676  0AF2121B          ADDW    R11, R10, #0x112
  0804467A  0321              MOVS    R1, #3
  0804467C  5846              MOV     R0, R11
  0804467E  EBF753FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08044682  2872              STRB    R0, [R5,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044684  C5F804B0          STR.W   R11, [R5,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08044688  0022              MOVS    R2, #0
  0804468A  2946              MOV     R1, R5
  0804468C  2046              MOV     R0, R4
  0804468E  F5F7A1FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08044692  0020              MOVS    R0, #0
  08044694  6872              STRB    R0, [R5,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08044696  A872              STRB    R0, [R5,#(byte_20001F0E - 0x20001F04)]  ; XREF OUT: 0x20001F0E:byte_20001F0E
  08044698  0022              MOVS    R2, #0
  0804469A  2946              MOV     R1, R5
  0804469C  FBF703FF          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  080446A0  3078              LDRB    R0, [R6]
  080446A2  1930              ADDS    R0, #0x19
  080446A4  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  080446A6  7078              LDRB    R0, [R6,#1]
  080446A8  0930              ADDS    R0, #9
  080446AA  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080446AC  6620              MOVS    R0, #0x66 ; 'f'
  080446AE  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080446B0  0AF21510          ADDW    R0, R10, #0x115
  080446B4  6860              STR     R0, [R5,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080446B6  1021              MOVS    R1, #0x10
  080446B8  EBF736FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080446BC  2872              STRB    R0, [R5,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080446BE  CDF80490          STR.W   R9, [SP,#0x30+var_2C]
  080446C2  0097              STR     R7, [SP,#0x30+var_30]
  080446C4  A378              LDRB    R3, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080446C6  2A46              MOV     R2, R5
  080446C8  4146              MOV     R1, R8
  080446CA  0020              MOVS    R0, #0
  080446CC  F9F712FF          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  080446D0  99F80000          LDRB.W  R0, [R9]
  080446D4  0090              STR     R0, [SP,#0x30+var_30]
  080446D6  3B78              LDRB    R3, [R7]
  080446D8  0022              MOVS    R2, #0
  080446DA  2946              MOV     R1, R5
  080446DC  2046              MOV     R0, R4
  080446DE  F5F7BEFF          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  080446E2  3078              LDRB    R0, [R6]
  080446E4  7838              SUBS    R0, #0x78 ; 'x'
  080446E6  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  080446E8  7078              LDRB    R0, [R6,#1]
  080446EA  0930              ADDS    R0, #9
  080446EC  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080446EE  1820              MOVS    R0, #0x18
  080446F0  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080446F2  0220              MOVS    R0, #2
  080446F4  6872              STRB    R0, [R5,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080446F6  0720              MOVS    R0, #7
  080446F8  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F04:byte_20001F04
  080446FA  0AF22516          ADDW    R6, R10, #0x125
  080446FE  0421              MOVS    R1, #4
  08044700  3046              MOV     R0, R6
  08044702  EBF711FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08044706  2872              STRB    R0, [R5,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044708  6E60              STR     R6, [R5,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  0804470A  0022              MOVS    R2, #0
  0804470C  2946              MOV     R1, R5
  0804470E  2046              MOV     R0, R4
  08044710  FFF7EEB8          B.W     loc_80438F0  ; XREF OUT: 0x080438F0:loc_80438F0
