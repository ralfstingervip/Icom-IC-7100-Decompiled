; ============================================================================
; Function: sub_8064F6A
; Address:  0x08064F6A - 0x08065252 (size=744 bytes, chunks=1)
; Callers (1):
;   <- 0x08064D58 (sub_8064C28) [Code_Near_Call]
; Callees (9):
;   -> 0x08001E5C (sub_8001E5C) [Code_Near_Call]
;   -> 0x08030648 (sub_8030648) [Code_Near_Call]
;   -> 0x08065312 (sub_8065312) [Code_Near_Call]
;   -> 0x080652EE (sub_80652EE) [Code_Near_Call]
;   -> 0x0806533C (sub_806533C) [Code_Near_Call]
;   -> 0x08064E96 (sub_8064DA4) [Code_Near_Jump]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x080310E4 (sub_80310E4) [Code_Near_Call]
;   -> 0x08001E2E (sub_8001E2E) [Code_Near_Call]
; ============================================================================

sub_8064F6A:
  ; XREF IN: 0x08064D58(Code_Near_Call)
  08064F6A  2DE9F04F          PUSH.W  {R4-R11,LR}
  08064F6E  85B0              SUB     SP, SP, #0x14
  08064F70  DFF89484          LDR.W   R8, =GPIOE_CRL  ; XREF OUT: 0x08065408:off_8065408, 0x40011800:GPIOE_CRL
  08064F74  0022              MOVS    R2, #0
  08064F76  0121              MOVS    R1, #1
  08064F78  4046              MOV     R0, R8
  08064F7A  9CF76FFF          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08064F7E  0022              MOVS    R2, #0
  08064F80  0221              MOVS    R1, #2
  08064F82  4046              MOV     R0, R8
  08064F84  9CF76AFF          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08064F88  0DF10C09          ADD.W   R9, SP, #0x38+var_2C
  08064F8C  DFF888A4          LDR.W   R10, =GPIOA_CRL  ; XREF OUT: 0x08065418:off_8065418, 0x40010800:GPIOA_CRL
  08064F90  DFF87CB4          LDR.W   R11, =byte_20001E24  ; XREF OUT: 0x08065410:off_8065410, 0x20001E24:byte_20001E24
  08064F94  DFF86844          LDR.W   R4, =byte_20001F64  ; XREF OUT: 0x08065400:off_8065400, 0x20001F64:byte_20001F64
  08064F98  DFF87854          LDR.W   R5, =word_20001F10  ; XREF OUT: 0x08065414:off_8065414, 0x20001F10:word_20001F10
  08064F9C  01AE              ADD     R6, SP, #0x38+var_34
  08064F9E  DFF86C74          LDR.W   R7, =byte_20001FBA  ; XREF OUT: 0x0806540C:off_806540C, 0x20001FBA:byte_20001FBA
  08064FA2  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064FA4  3728              CMP     R0, #0x37 ; '7'
  08064FA6  54D2              BCS     loc_8065052  ; XREF OUT: 0x08065052:loc_8065052
loc_8064FA8:
  ; XREF IN: 0x08065050(Code_Near_Jump)
  08064FA8  0022              MOVS    R2, #0
  08064FAA  0121              MOVS    R1, #1
  08064FAC  4046              MOV     R0, R8
  08064FAE  9CF755FF          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08064FB2  0022              MOVS    R2, #0
  08064FB4  0221              MOVS    R1, #2
  08064FB6  4046              MOV     R0, R8
  08064FB8  9CF750FF          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08064FBC  0022              MOVS    R2, #0
  08064FBE  8021              MOVS    R1, #0x80
  08064FC0  4046              MOV     R0, R8
  08064FC2  9CF74BFF          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08064FC6  0122              MOVS    R2, #1
  08064FC8  4FF48071          MOV.W   R1, #0x100
  08064FCC  4046              MOV     R0, R8
  08064FCE  9CF745FF          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08064FD2  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064FD4  3328              CMP     R0, #0x33 ; '3'
  08064FD6  18BF              IT NE
  08064FD8  3428              CMPNE   R0, #0x34 ; '4'
  08064FDA  05D0              BEQ     loc_8064FE8  ; XREF OUT: 0x08064FE8:loc_8064FE8
  08064FDC  0122              MOVS    R2, #1
  08064FDE  4FF40071          MOV.W   R1, #0x200
  08064FE2  4046              MOV     R0, R8
  08064FE4  9CF73AFF          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
loc_8064FE8:
  ; XREF IN: 0x08064FDA(Code_Near_Jump)
  08064FE8  0122              MOVS    R2, #1
  08064FEA  4FF48061          MOV.W   R1, #0x400
  08064FEE  4046              MOV     R0, R8
  08064FF0  9CF734FF          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  08064FF4  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08064FF6  3128              CMP     R0, #0x31 ; '1'
  08064FF8  44D2              BCS     loc_8065084  ; XREF OUT: 0x08065084:loc_8065084
  08064FFA  0521              MOVS    R1, #5
  08064FFC  03A8              ADD     R0, SP, #0x38+var_2C
  08064FFE  CBF723FB          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  08065002  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08065004  0FF23C41          ADR.W   R1, unk_8065444  ; XREF OUT: 0x08065444:unk_8065444
  08065008  01EB4000          ADD.W   R0, R1, R0,LSL#1
  0806500C  10F85A1C          LDRB.W  R1, [R0,#-0x5A]
  08065010  03AA              ADD     R2, SP, #0x38+var_2C
  08065012  0123              MOVS    R3, #1
  08065014  10F9590C          LDRSB.W R0, [R0,#-0x59]
  08065018  03FA00F0          LSL.W   R0, R3, R0
  0806501C  8854              STRB    R0, [R1,R2]
  0806501E  0020              MOVS    R0, #0
  08065020  E870              STRB    R0, [R5,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
loc_8065022:
  ; XREF IN: 0x0806507C(Code_Near_Jump)
  08065022  00F076F9          BL      sub_8065312  ; XREF OUT: 0x08065312:sub_8065312
  08065026  00F062F9          BL      sub_80652EE  ; XREF OUT: 0x080652EE:sub_80652EE
  0806502A  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F64:byte_20001F64
  0806502C  8DF80000          STRB.W  R0, [SP,#0x38+var_38]
  08065030  0006              LSLS    R0, R0, #0x18
  08065032  24D4              BMI     loc_806507E  ; XREF OUT: 0x0806507E:loc_806507E
  08065034  9DF80000          LDRB.W  R0, [SP,#0x38+var_38]
  08065038  4006              LSLS    R0, R0, #0x19
  0806503A  0BD5              BPL     loc_8065054  ; XREF OUT: 0x08065054:loc_8065054
  0806503C  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  0806503E  2D28              CMP     R0, #0x2D ; '-'
  08065040  08D0              BEQ     loc_8065054  ; XREF OUT: 0x08065054:loc_8065054
loc_8065042:
  ; XREF IN: 0x080650C2(Code_Near_Jump), 0x08065114(Code_Near_Jump), 0x0806517E(Code_Near_Jump), 0x080651DC(Code_Near_Jump), 0x08065250(Code_Near_Jump)
  08065042  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08065044  401E              SUBS    R0, R0, #1
loc_8065046:
  ; XREF IN: 0x08065082(Code_Near_Jump)
  08065046  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
loc_8065048:
  ; XREF IN: 0x08065212(Code_Near_Jump)
  08065048  00F078F9          BL      sub_806533C  ; XREF OUT: 0x0806533C:sub_806533C
  0806504C  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  0806504E  3728              CMP     R0, #0x37 ; '7'
  08065050  AAD3              BCC     loc_8064FA8  ; XREF OUT: 0x08064FA8:loc_8064FA8
loc_8065052:
  ; XREF IN: 0x08064FA6(Code_Near_Jump)
  08065052  20E7              B       loc_8064E96  ; XREF OUT: 0x08064E96:loc_8064E96
loc_8065054:
  ; XREF IN: 0x0806503A(Code_Near_Jump), 0x08065040(Code_Near_Jump)
  08065054  0522              MOVS    R2, #5
  08065056  0BF10E01          ADD.W   R1, R11, #0xE
  0806505A  01A8              ADD     R0, SP, #0x38+var_34
  0806505C  CBF714FB          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08065060  F078              LDRB    R0, [R6,#3]
  08065062  00F0F200          AND.W   R0, R0, #0xF2
  08065066  F070              STRB    R0, [R6,#3]
  08065068  0522              MOVS    R2, #5
  0806506A  03A9              ADD     R1, SP, #0x38+var_2C
  0806506C  01A8              ADD     R0, SP, #0x38+var_34
  0806506E  CCF739F8          BL      sub_80310E4  ; XREF OUT: 0x080310E4:sub_80310E4
  08065072  08B1              CBZ     R0, loc_8065078  ; XREF OUT: 0x08065078:loc_8065078
  08065074  0020              MOVS    R0, #0
  08065076  E870              STRB    R0, [R5,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
loc_8065078:
  ; XREF IN: 0x08065072(Code_Near_Jump)
  08065078  E878              LDRB    R0, [R5,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
  0806507A  0228              CMP     R0, #2
  0806507C  D1D3              BCC     loc_8065022  ; XREF OUT: 0x08065022:loc_8065022
loc_806507E:
  ; XREF IN: 0x08065032(Code_Near_Jump), 0x080650B8(Code_Near_Jump), 0x0806510C(Code_Near_Jump), 0x08065144(Code_Near_Jump), 0x08065176(Code_Near_Jump), 0x08065194(Code_Near_Jump), 0x080651D2(Code_Near_Jump), 0x0806520E(Code_Near_Jump), ... (+1)
  0806507E  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08065080  401C              ADDS    R0, R0, #1
  08065082  E0E7              B       loc_8065046  ; XREF OUT: 0x08065046:loc_8065046
loc_8065084:
  ; XREF IN: 0x08064FF8(Code_Near_Jump)
  08065084  3328              CMP     R0, #0x33 ; '3'
  08065086  1DD2              BCS     loc_80650C4  ; XREF OUT: 0x080650C4:loc_80650C4
  08065088  3138              SUBS    R0, #0x31 ; '1'
  0806508A  0128              CMP     R0, #1
  0806508C  04D1              BNE     loc_8065098  ; XREF OUT: 0x08065098:loc_8065098
  0806508E  0122              MOVS    R2, #1
  08065090  8021              MOVS    R1, #0x80
  08065092  4046              MOV     R0, R8
  08065094  9CF7E2FE          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
loc_8065098:
  ; XREF IN: 0x0806508C(Code_Near_Jump), 0x080650B6(Code_Near_Jump), 0x080650C0(Code_Near_Jump)
  08065098  00F03BF9          BL      sub_8065312  ; XREF OUT: 0x08065312:sub_8065312
  0806509C  00F027F9          BL      sub_80652EE  ; XREF OUT: 0x080652EE:sub_80652EE
  080650A0  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F64:byte_20001F64
  080650A2  8DF80000          STRB.W  R0, [SP,#0x38+var_38]
  080650A6  0006              LSLS    R0, R0, #0x18
  080650A8  07D5              BPL     loc_80650BA  ; XREF OUT: 0x080650BA:loc_80650BA
  080650AA  4FF40061          MOV.W   R1, #0x800
  080650AE  5046              MOV     R0, R10
  080650B0  9CF7BDFE          BL      sub_8001E2E  ; XREF OUT: 0x08001E2E:sub_8001E2E
  080650B4  0128              CMP     R0, #1
  080650B6  EFD1              BNE     loc_8065098  ; XREF OUT: 0x08065098:loc_8065098
  080650B8  E1E7              B       loc_806507E  ; XREF OUT: 0x0806507E:loc_806507E
loc_80650BA:
  ; XREF IN: 0x080650A8(Code_Near_Jump)
  080650BA  9DF80000          LDRB.W  R0, [SP,#0x38+var_38]
  080650BE  4006              LSLS    R0, R0, #0x19
  080650C0  EAD5              BPL     loc_8065098  ; XREF OUT: 0x08065098:loc_8065098
  080650C2  BEE7              B       loc_8065042  ; XREF OUT: 0x08065042:loc_8065042
loc_80650C4:
  ; XREF IN: 0x08065086(Code_Near_Jump)
  080650C4  3428              CMP     R0, #0x34 ; '4'
  080650C6  3ED2              BCS     loc_8065146  ; XREF OUT: 0x08065146:loc_8065146
  080650C8  0521              MOVS    R1, #5
  080650CA  01A8              ADD     R0, SP, #0x38+var_34
  080650CC  CBF7BCFA          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  080650D0  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  080650D2  0FF27831          ADR.W   R1, unk_806544C  ; XREF OUT: 0x0806544C:unk_806544C
  080650D6  01EB4000          ADD.W   R0, R1, R0,LSL#1
  080650DA  10F8661C          LDRB.W  R1, [R0,#-0x66]
  080650DE  01AA              ADD     R2, SP, #0x38+var_34
  080650E0  0123              MOVS    R3, #1
  080650E2  10F9650C          LDRSB.W R0, [R0,#-0x65]
  080650E6  03FA00F0          LSL.W   R0, R3, R0
  080650EA  8854              STRB    R0, [R1,R2]
  080650EC  0022              MOVS    R2, #0
  080650EE  4FF40071          MOV.W   R1, #0x200
  080650F2  4046              MOV     R0, R8
  080650F4  9CF7B2FE          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  080650F8  0020              MOVS    R0, #0
  080650FA  E870              STRB    R0, [R5,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
loc_80650FC:
  ; XREF IN: 0x08065142(Code_Near_Jump)
  080650FC  00F009F9          BL      sub_8065312  ; XREF OUT: 0x08065312:sub_8065312
  08065100  00F0F5F8          BL      sub_80652EE  ; XREF OUT: 0x080652EE:sub_80652EE
  08065104  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F64:byte_20001F64
  08065106  8DF80000          STRB.W  R0, [SP,#0x38+var_38]
  0806510A  0006              LSLS    R0, R0, #0x18
  0806510C  B7D4              BMI     loc_806507E  ; XREF OUT: 0x0806507E:loc_806507E
  0806510E  9DF80000          LDRB.W  R0, [SP,#0x38+var_38]
  08065112  4006              LSLS    R0, R0, #0x19
  08065114  95D4              BMI     loc_8065042  ; XREF OUT: 0x08065042:loc_8065042
  08065116  0522              MOVS    R2, #5
  08065118  0BF10E01          ADD.W   R1, R11, #0xE
  0806511C  03A8              ADD     R0, SP, #0x38+var_2C
  0806511E  CBF7B3FA          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  08065122  99F80300          LDRB.W  R0, [R9,#3]
  08065126  00F0FA00          AND.W   R0, R0, #0xFA
  0806512A  89F80300          STRB.W  R0, [R9,#3]
  0806512E  0522              MOVS    R2, #5
  08065130  01A9              ADD     R1, SP, #0x38+var_34
  08065132  03A8              ADD     R0, SP, #0x38+var_2C
  08065134  CBF7D6FF          BL      sub_80310E4  ; XREF OUT: 0x080310E4:sub_80310E4
  08065138  08B1              CBZ     R0, loc_806513E  ; XREF OUT: 0x0806513E:loc_806513E
  0806513A  0020              MOVS    R0, #0
  0806513C  E870              STRB    R0, [R5,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
loc_806513E:
  ; XREF IN: 0x08065138(Code_Near_Jump)
  0806513E  E878              LDRB    R0, [R5,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
  08065140  0228              CMP     R0, #2
  08065142  DBD3              BCC     loc_80650FC  ; XREF OUT: 0x080650FC:loc_80650FC
  08065144  9BE7              B       loc_806507E  ; XREF OUT: 0x0806507E:loc_806507E
loc_8065146:
  ; XREF IN: 0x080650C6(Code_Near_Jump)
  08065146  3528              CMP     R0, #0x35 ; '5'
  08065148  25D2              BCS     loc_8065196  ; XREF OUT: 0x08065196:loc_8065196
  0806514A  0020              MOVS    R0, #0
  0806514C  E870              STRB    R0, [R5,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
  0806514E  0022              MOVS    R2, #0
  08065150  4FF48071          MOV.W   R1, #0x100
  08065154  4046              MOV     R0, R8
  08065156  9CF781FE          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
  0806515A  0022              MOVS    R2, #0
  0806515C  4FF40071          MOV.W   R1, #0x200
  08065160  4046              MOV     R0, R8
  08065162  9CF77BFE          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
loc_8065166:
  ; XREF IN: 0x08065192(Code_Near_Jump)
  08065166  00F0D4F8          BL      sub_8065312  ; XREF OUT: 0x08065312:sub_8065312
  0806516A  00F0C0F8          BL      sub_80652EE  ; XREF OUT: 0x080652EE:sub_80652EE
  0806516E  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F64:byte_20001F64
  08065170  8DF80000          STRB.W  R0, [SP,#0x38+var_38]
  08065174  0006              LSLS    R0, R0, #0x18
  08065176  82D4              BMI     loc_806507E  ; XREF OUT: 0x0806507E:loc_806507E
  08065178  9DF80000          LDRB.W  R0, [SP,#0x38+var_38]
  0806517C  4006              LSLS    R0, R0, #0x19
  0806517E  3FF560AF          BMI.W   loc_8065042  ; XREF OUT: 0x08065042:loc_8065042
  08065182  9BF81F00          LDRB.W  R0, [R11,#(byte_20001E43 - 0x20001E24)]  ; XREF OUT: 0x20001E43:byte_20001E43
  08065186  4128              CMP     R0, #0x41 ; 'A'
  08065188  1CBF              ITT NE
  0806518A  0020              MOVNE   R0, #0
  0806518C  E870              STRBNE  R0, [R5,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
  0806518E  E878              LDRB    R0, [R5,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
  08065190  0228              CMP     R0, #2
  08065192  E8D3              BCC     loc_8065166  ; XREF OUT: 0x08065166:loc_8065166
  08065194  73E7              B       loc_806507E  ; XREF OUT: 0x0806507E:loc_806507E
loc_8065196:
  ; XREF IN: 0x08065148(Code_Near_Jump)
  08065196  3628              CMP     R0, #0x36 ; '6'
  08065198  3AD2              BCS     loc_8065210  ; XREF OUT: 0x08065210:loc_8065210
  0806519A  0521              MOVS    R1, #5
  0806519C  03A8              ADD     R0, SP, #0x38+var_2C
  0806519E  CBF753FA          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  080651A2  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  080651A4  0FF2A821          ADR.W   R1, unk_8065450  ; XREF OUT: 0x08065450:unk_8065450
  080651A8  01EB4000          ADD.W   R0, R1, R0,LSL#1
  080651AC  10F86A1C          LDRB.W  R1, [R0,#-0x6A]
  080651B0  03AA              ADD     R2, SP, #0x38+var_2C
  080651B2  0123              MOVS    R3, #1
  080651B4  10F9690C          LDRSB.W R0, [R0,#-0x69]
  080651B8  03FA00F0          LSL.W   R0, R3, R0
  080651BC  8854              STRB    R0, [R1,R2]
  080651BE  0020              MOVS    R0, #0
  080651C0  E870              STRB    R0, [R5,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
loc_80651C2:
  ; XREF IN: 0x0806520C(Code_Near_Jump)
  080651C2  00F0A6F8          BL      sub_8065312  ; XREF OUT: 0x08065312:sub_8065312
  080651C6  00F092F8          BL      sub_80652EE  ; XREF OUT: 0x080652EE:sub_80652EE
  080651CA  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F64:byte_20001F64
  080651CC  8DF80000          STRB.W  R0, [SP,#0x38+var_38]
  080651D0  0006              LSLS    R0, R0, #0x18
  080651D2  3FF554AF          BMI.W   loc_806507E  ; XREF OUT: 0x0806507E:loc_806507E
  080651D6  9DF80000          LDRB.W  R0, [SP,#0x38+var_38]
  080651DA  4006              LSLS    R0, R0, #0x19
  080651DC  3FF531AF          BMI.W   loc_8065042  ; XREF OUT: 0x08065042:loc_8065042
  080651E0  0522              MOVS    R2, #5
  080651E2  0BF10E01          ADD.W   R1, R11, #0xE
  080651E6  01A8              ADD     R0, SP, #0x38+var_34
  080651E8  CBF74EFA          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  080651EC  9DF80700          LDRB.W  R0, [SP,#0x38+var_31]
  080651F0  00F0F200          AND.W   R0, R0, #0xF2
  080651F4  8DF80700          STRB.W  R0, [SP,#0x38+var_31]
  080651F8  0522              MOVS    R2, #5
  080651FA  03A9              ADD     R1, SP, #0x38+var_2C
  080651FC  01A8              ADD     R0, SP, #0x38+var_34
  080651FE  CBF771FF          BL      sub_80310E4  ; XREF OUT: 0x080310E4:sub_80310E4
  08065202  08B1              CBZ     R0, loc_8065208  ; XREF OUT: 0x08065208:loc_8065208
  08065204  0020              MOVS    R0, #0
  08065206  E870              STRB    R0, [R5,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
loc_8065208:
  ; XREF IN: 0x08065202(Code_Near_Jump)
  08065208  E878              LDRB    R0, [R5,#(word_20001F12+1 - 0x20001F10)]  ; XREF OUT: 0x20001F13
  0806520A  0228              CMP     R0, #2
  0806520C  D9D3              BCC     loc_80651C2  ; XREF OUT: 0x080651C2:loc_80651C2
  0806520E  36E7              B       loc_806507E  ; XREF OUT: 0x0806507E:loc_806507E
loc_8065210:
  ; XREF IN: 0x08065198(Code_Near_Jump)
  08065210  3728              CMP     R0, #0x37 ; '7'
  08065212  BFF419AF          BCS.W   loc_8065048  ; XREF OUT: 0x08065048:loc_8065048
  08065216  3138              SUBS    R0, #0x31 ; '1'
  08065218  0128              CMP     R0, #1
  0806521A  04D1              BNE     loc_8065226  ; XREF OUT: 0x08065226:loc_8065226
  0806521C  0122              MOVS    R2, #1
  0806521E  8021              MOVS    R1, #0x80
  08065220  4046              MOV     R0, R8
  08065222  9CF71BFE          BL      sub_8001E5C  ; XREF OUT: 0x08001E5C:sub_8001E5C
loc_8065226:
  ; XREF IN: 0x0806521A(Code_Near_Jump), 0x08065244(Code_Near_Jump), 0x0806524E(Code_Near_Jump)
  08065226  00F074F8          BL      sub_8065312  ; XREF OUT: 0x08065312:sub_8065312
  0806522A  00F060F8          BL      sub_80652EE  ; XREF OUT: 0x080652EE:sub_80652EE
  0806522E  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F64:byte_20001F64
  08065230  8DF80000          STRB.W  R0, [SP,#0x38+var_38]
  08065234  0006              LSLS    R0, R0, #0x18
  08065236  07D5              BPL     loc_8065248  ; XREF OUT: 0x08065248:loc_8065248
  08065238  4FF40061          MOV.W   R1, #0x800
  0806523C  5046              MOV     R0, R10
  0806523E  9CF7F6FD          BL      sub_8001E2E  ; XREF OUT: 0x08001E2E:sub_8001E2E
  08065242  0128              CMP     R0, #1
  08065244  EFD1              BNE     loc_8065226  ; XREF OUT: 0x08065226:loc_8065226
  08065246  1AE7              B       loc_806507E  ; XREF OUT: 0x0806507E:loc_806507E
loc_8065248:
  ; XREF IN: 0x08065236(Code_Near_Jump)
  08065248  9DF80000          LDRB.W  R0, [SP,#0x38+var_38]
  0806524C  4006              LSLS    R0, R0, #0x19
  0806524E  EAD5              BPL     loc_8065226  ; XREF OUT: 0x08065226:loc_8065226
  08065250  F7E6              B       loc_8065042  ; XREF OUT: 0x08065042:loc_8065042
