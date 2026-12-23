; ============================================================================
; Function: sub_8064C28
; Address:  0x08064C28 - 0x08064DA4 (size=380 bytes, chunks=1)
; Callers (1):
;   <- 0x08066B48 (sub_8066AB6) [Code_Near_Call]
; Callees (8):
;   -> 0x08001E5C (sub_8001E5C) [Code_Near_Call]
;   -> 0x08032278 (sub_8032278) [Code_Near_Call]
;   -> 0x0806533C (sub_806533C) [Code_Near_Call]
;   -> 0x08064DA4 (sub_8064DA4) [Code_Near_Call]
;   -> 0x08065312 (sub_8065312) [Code_Near_Call]
;   -> 0x080652EE (sub_80652EE) [Code_Near_Call]
;   -> 0x08064E9C (sub_8064E9C) [Code_Near_Call]
;   -> 0x08064F6A (sub_8064F6A) [Code_Near_Call]
; ============================================================================

sub_8064C28:
  ; XREF IN: 0x08066B48(Code_Near_Call)
  08064C28  F8B5              PUSH    {R3-R7,LR}
  08064C2A  DFF8D447          LDR.W   R4, =byte_20001F64  ; XREF OUT: 0x08065400:off_8065400, 0x20001F64:byte_20001F64
  08064C2E  DFF8D407          LDR.W   R0, =byte_20001F5C  ; XREF OUT: 0x08065404:off_8065404, 0x20001F5C:byte_20001F5C
  08064C32  FF21              MOVS    R1, #0xFF
  08064C34  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001F5C:byte_20001F5C
  08064C36  0022              MOVS    R2, #0
  08064C38  2270              STRB    R2, [R4]  ; XREF OUT: 0x20001F64:byte_20001F64
  08064C3A  4170              STRB    R1, [R0,#(byte_20001F5D - 0x20001F5C)]  ; XREF OUT: 0x20001F5D:byte_20001F5D
  08064C3C  6270              STRB    R2, [R4,#(byte_20001F65 - 0x20001F64)]  ; XREF OUT: 0x20001F65:byte_20001F65
  08064C3E  8170              STRB    R1, [R0,#(byte_20001F5E - 0x20001F5C)]  ; XREF OUT: 0x20001F5E:byte_20001F5E
  08064C40  A270              STRB    R2, [R4,#(byte_20001F66 - 0x20001F64)]  ; XREF OUT: 0x20001F66:byte_20001F66
  08064C42  C170              STRB    R1, [R0,#(byte_20001F5F - 0x20001F5C)]  ; XREF OUT: 0x20001F5F:byte_20001F5F
  08064C44  E270              STRB    R2, [R4,#(byte_20001F67 - 0x20001F64)]  ; XREF OUT: 0x20001F67:byte_20001F67
  08064C46  0171              STRB    R1, [R0,#(byte_20001F60 - 0x20001F5C)]  ; XREF OUT: 0x20001F60:byte_20001F60
  08064C48  2271              STRB    R2, [R4,#(byte_20001F68 - 0x20001F64)]  ; XREF OUT: 0x20001F68:byte_20001F68
  08064C4A  DFF8BC67          LDR.W   R6, =GPIOE_CRL  ; XREF OUT: 0x08065408:off_8065408, 0x40011800:GPIOE_CRL
  08064C4E  0121              MOVS    R1, #1
  08064C50  3046              MOV     R0, R6
  08064C52  9DF703F9          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08064C56  0022              MOVS    R2, #0
  08064C58  0221              MOVS    R1, #2
  08064C5A  3046              MOV     R0, R6
  08064C5C  9DF7FEF8          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08064C60  0022              MOVS    R2, #0
  08064C62  8021              MOVS    R1, #0x80
  08064C64  3046              MOV     R0, R6
  08064C66  9DF7F9F8          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08064C6A  0122              MOVS    R2, #1
  08064C6C  4FF48071          MOV.W   R1, #0x100
  08064C70  3046              MOV     R0, R6
  08064C72  9DF7F3F8          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08064C76  DFF89457          LDR.W   R5, =byte_20001FBA  ; XREF OUT: 0x0806540C:off_806540C, 0x20001FBA:byte_20001FBA
  08064C7A  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064C7C  3328              CMP     R0, #0x33 ; '3'
  08064C7E  18BF              IT NE
  08064C80  3428              CMPNE   R0, #0x34 ; '4'
  08064C82  05D0              BEQ     loc_8064C90  ; XREF OUT: 0x08064C90:loc_8064C90
  08064C84  0122              MOVS    R2, #1
  08064C86  4FF40071          MOV.W   R1, #0x200
  08064C8A  3046              MOV     R0, R6
  08064C8C  9DF7E6F8          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
loc_8064C90:
  ; XREF IN: 0x08064C82(Code_Near_Jump)
  08064C90  0122              MOVS    R2, #1
  08064C92  4FF48061          MOV.W   R1, #0x400
  08064C96  3046              MOV     R0, R6
  08064C98  9DF7E0F8          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08064C9C  CDF7ECFA          BL      sub_8032278  ; XREF OUT: 0x08032278:sub_8032278
  08064CA0  DFF86C67          LDR.W   R6, =byte_20001E24  ; XREF OUT: 0x08065410:off_8065410, 0x20001E24:byte_20001E24
  08064CA4  3078              LDRB    R0, [R6]  ; XREF OUT: 0x20001E24:byte_20001E24
  08064CA6  0628              CMP     R0, #6
  08064CA8  04D0              BEQ     loc_8064CB4  ; XREF OUT: 0x08064CB4:loc_8064CB4
  08064CAA  09D3              BCC     loc_8064CC0  ; XREF OUT: 0x08064CC0:loc_8064CC0
  08064CAC  0828              CMP     R0, #8
  08064CAE  05D0              BEQ     loc_8064CBC  ; XREF OUT: 0x08064CBC:loc_8064CBC
  08064CB0  02D3              BCC     loc_8064CB8  ; XREF OUT: 0x08064CB8:loc_8064CB8
  08064CB2  05E0              B       loc_8064CC0  ; XREF OUT: 0x08064CC0:loc_8064CC0
loc_8064CB4:
  ; XREF IN: 0x08064CA8(Code_Near_Jump)
  08064CB4  1120              MOVS    R0, #0x11
  08064CB6  04E0              B       loc_8064CC2  ; XREF OUT: 0x08064CC2:loc_8064CC2
loc_8064CB8:
  ; XREF IN: 0x08064CB0(Code_Near_Jump)
  08064CB8  2020              MOVS    R0, #0x20 ; ' '
  08064CBA  02E0              B       loc_8064CC2  ; XREF OUT: 0x08064CC2:loc_8064CC2
loc_8064CBC:
  ; XREF IN: 0x08064CAE(Code_Near_Jump)
  08064CBC  2A20              MOVS    R0, #0x2A ; '*'
  08064CBE  00E0              B       loc_8064CC2  ; XREF OUT: 0x08064CC2:loc_8064CC2
loc_8064CC0:
  ; XREF IN: 0x08064CAA(Code_Near_Jump), 0x08064CB2(Code_Near_Jump)
  08064CC0  0020              MOVS    R0, #0
loc_8064CC2:
  ; XREF IN: 0x08064CB6(Code_Near_Jump), 0x08064CBA(Code_Near_Jump), 0x08064CBE(Code_Near_Jump)
  08064CC2  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064CC4  00F03AFB          BL      sub_806533C  ; XREF OUT: 0x0806533C:sub_806533C
  08064CC8  00F06CF8          BL      sub_8064DA4  ; XREF OUT: 0x08064DA4:sub_8064DA4
  08064CCC  0CE0              B       loc_8064CE8  ; XREF OUT: 0x08064CE8:loc_8064CE8
loc_8064CCE:
  ; XREF IN: 0x08064D04(Code_Near_Jump)
  08064CCE  9DF80010          LDRB.W  R1, [SP,#0x18+var_18]
  08064CD2  4906              LSLS    R1, R1, #0x19
  08064CD4  02D5              BPL     loc_8064CDC  ; XREF OUT: 0x08064CDC:loc_8064CDC
  08064CD6  1D28              CMP     R0, #0x1D
  08064CD8  28BF              IT CS
  08064CDA  401E              SUBCS   R0, R0, #1
loc_8064CDC:
  ; XREF IN: 0x08064CD4(Code_Near_Jump), 0x08064D08(Code_Near_Jump)
  08064CDC  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064CDE  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064CE0  B842              CMP     R0, R7
  08064CE2  04D0              BEQ     loc_8064CEE  ; XREF OUT: 0x08064CEE:loc_8064CEE
  08064CE4  00F02AFB          BL      sub_806533C  ; XREF OUT: 0x0806533C:sub_806533C
loc_8064CE8:
  ; XREF IN: 0x08064CCC(Code_Near_Jump), 0x08064D52(Code_Near_Jump)
  08064CE8  2F78              LDRB    R7, [R5]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064CEA  202F              CMP     R7, #0x20 ; ' '
  08064CEC  0DD2              BCS     loc_8064D0A  ; XREF OUT: 0x08064D0A:loc_8064D0A
loc_8064CEE:
  ; XREF IN: 0x08064CE2(Code_Near_Jump)
  08064CEE  00F010FB          BL      sub_8065312  ; XREF OUT: 0x08065312:sub_8065312
  08064CF2  00F0FCFA          BL      sub_80652EE  ; XREF OUT: 0x080652EE:sub_80652EE
  08064CF6  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F64:byte_20001F64
  08064CF8  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  08064CFC  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064CFE  9DF80010          LDRB.W  R1, [SP,#0x18+var_18]
  08064D02  0906              LSLS    R1, R1, #0x18
  08064D04  E3D5              BPL     loc_8064CCE  ; XREF OUT: 0x08064CCE:loc_8064CCE
  08064D06  401C              ADDS    R0, R0, #1
  08064D08  E8E7              B       loc_8064CDC  ; XREF OUT: 0x08064CDC:loc_8064CDC
loc_8064D0A:
  ; XREF IN: 0x08064CEC(Code_Near_Jump)
  08064D0A  A7F12000          SUB.W   R0, R7, #0x20 ; ' '
  08064D0E  0A28              CMP     R0, #0xA
  08064D10  20D2              BCS     loc_8064D54  ; XREF OUT: 0x08064D54:loc_8064D54
loc_8064D12:
  ; XREF IN: 0x08064D4E(Code_Near_Jump)
  08064D12  2F78              LDRB    R7, [R5]  ; XREF OUT: 0x20001FBA:byte_20001FBA
loc_8064D14:
  ; XREF IN: 0x08064D40(Code_Near_Jump)
  08064D14  00F0FDFA          BL      sub_8065312  ; XREF OUT: 0x08065312:sub_8065312
  08064D18  00F0E9FA          BL      sub_80652EE  ; XREF OUT: 0x080652EE:sub_80652EE
  08064D1C  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F64:byte_20001F64
  08064D1E  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  08064D22  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064D24  9DF80010          LDRB.W  R1, [SP,#0x18+var_18]
  08064D28  0906              LSLS    R1, R1, #0x18
  08064D2A  48BF              IT MI
  08064D2C  401C              ADDMI   R0, R0, #1
  08064D2E  04D4              BMI     loc_8064D3A  ; XREF OUT: 0x08064D3A:loc_8064D3A
  08064D30  9DF80010          LDRB.W  R1, [SP,#0x18+var_18]
  08064D34  4906              LSLS    R1, R1, #0x19
  08064D36  48BF              IT MI
  08064D38  401E              SUBMI   R0, R0, #1
loc_8064D3A:
  ; XREF IN: 0x08064D2E(Code_Near_Jump)
  08064D3A  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064D3C  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064D3E  B842              CMP     R0, R7
  08064D40  E8D0              BEQ     loc_8064D14  ; XREF OUT: 0x08064D14:loc_8064D14
  08064D42  00F0FBFA          BL      sub_806533C  ; XREF OUT: 0x0806533C:sub_806533C
  08064D46  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064D48  A0F12001          SUB.W   R1, R0, #0x20 ; ' '
  08064D4C  0A29              CMP     R1, #0xA
  08064D4E  E0D3              BCC     loc_8064D12  ; XREF OUT: 0x08064D12:loc_8064D12
  08064D50  2028              CMP     R0, #0x20 ; ' '
  08064D52  C9D3              BCC     loc_8064CE8  ; XREF OUT: 0x08064CE8:loc_8064CE8
loc_8064D54:
  ; XREF IN: 0x08064D10(Code_Near_Jump)
  08064D54  00F0A2F8          BL      sub_8064E9C  ; XREF OUT: 0x08064E9C:sub_8064E9C
loc_8064D58:
  ; XREF IN: 0x08064D9C(Code_Near_Jump)
  08064D58  00F007F9          BL      sub_8064F6A  ; XREF OUT: 0x08064F6A:sub_8064F6A
  08064D5C  07E0              B       loc_8064D6E  ; XREF OUT: 0x08064D6E:loc_8064D6E
loc_8064D5E:
  ; XREF IN: 0x08064D84(Code_Near_Jump)
  08064D5E  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064D60  401C              ADDS    R0, R0, #1
  08064D62  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001FBA:byte_20001FBA
loc_8064D64:
  ; XREF IN: 0x08064D8C(Code_Near_Jump)
  08064D64  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064D66  B842              CMP     R0, R7
  08064D68  04D0              BEQ     loc_8064D74  ; XREF OUT: 0x08064D74:loc_8064D74
  08064D6A  00F0E7FA          BL      sub_806533C  ; XREF OUT: 0x0806533C:sub_806533C
loc_8064D6E:
  ; XREF IN: 0x08064D5C(Code_Near_Jump)
  08064D6E  2F78              LDRB    R7, [R5]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064D70  382F              CMP     R7, #0x38 ; '8'
  08064D72  11D2              BCS     loc_8064D98  ; XREF OUT: 0x08064D98:loc_8064D98
loc_8064D74:
  ; XREF IN: 0x08064D68(Code_Near_Jump)
  08064D74  00F0CDFA          BL      sub_8065312  ; XREF OUT: 0x08065312:sub_8065312
  08064D78  00F0B9FA          BL      sub_80652EE  ; XREF OUT: 0x080652EE:sub_80652EE
  08064D7C  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F64:byte_20001F64
  08064D7E  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  08064D82  0006              LSLS    R0, R0, #0x18
  08064D84  EBD4              BMI     loc_8064D5E  ; XREF OUT: 0x08064D5E:loc_8064D5E
  08064D86  9DF80000          LDRB.W  R0, [SP,#0x18+var_18]
  08064D8A  4006              LSLS    R0, R0, #0x19
  08064D8C  EAD5              BPL     loc_8064D64  ; XREF OUT: 0x08064D64:loc_8064D64
  08064D8E  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064D90  401E              SUBS    R0, R0, #1
  08064D92  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064D94  00F0D2FA          BL      sub_806533C  ; XREF OUT: 0x0806533C:sub_806533C
loc_8064D98:
  ; XREF IN: 0x08064D72(Code_Near_Jump)
  08064D98  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064D9A  3828              CMP     R0, #0x38 ; '8'
  08064D9C  DCD3              BCC     loc_8064D58  ; XREF OUT: 0x08064D58:loc_8064D58
  08064D9E  0420              MOVS    R0, #4
  08064DA0  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001E24:byte_20001E24
  08064DA2  F1BD              POP     {R0,R4-R7,PC}
