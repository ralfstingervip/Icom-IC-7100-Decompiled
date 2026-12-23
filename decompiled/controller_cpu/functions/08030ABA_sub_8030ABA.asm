; ============================================================================
; Function: sub_8030ABA
; Address:  0x08030ABA - 0x08030E08 (size=846 bytes, chunks=1)
; Callers (1):
;   <- 0x08066C36 (sub_8066C2E) [Code_Near_Call]
; Callees (3):
;   -> 0x08001E2E (sub_8001E2E) [Code_Near_Call]
;   -> 0x080307C8 (sub_80307C8) [Code_Near_Call]
;   -> 0x08030754 (sub_8030754) [Code_Near_Call]
; ============================================================================

sub_8030ABA:
  ; XREF IN: 0x08066C36(Code_Near_Call)
  08030ABA  2DE9F04F          PUSH.W  {R4-R11,LR}
  08030ABE  85B0              SUB     SP, SP, #0x14
  08030AC0  DFF89475          LDR.W   R7, =byte_20001F6C  ; XREF OUT: 0x08031058:off_8031058, 0x20001F6C:byte_20001F6C
  08030AC4  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001F6C:byte_20001F6C
  08030AC6  0128              CMP     R0, #1
  08030AC8  15D0              BEQ     loc_8030AF6  ; XREF OUT: 0x08030AF6:loc_8030AF6
  08030ACA  4FF48061          MOV.W   R1, #0x400
  08030ACE  DFF88C05          LDR.W   R0, =GPIOC_CRL  ; XREF OUT: 0x0803105C:off_803105C, 0x40011000:GPIOC_CRL
  08030AD2  D1F7ACF9          BL      sub_8001E2E  ; XREF OUT: 0x08001E2E:sub_8001E2E
  08030AD6  0028              CMP     R0, #0
  08030AD8  40F09381          BNE.W   loc_8030E02  ; XREF OUT: 0x08030E02:loc_8030E02
  08030ADC  FFF774FE          BL      sub_80307C8  ; XREF OUT: 0x080307C8:sub_80307C8
  08030AE0  7880              STRH    R0, [R7,#(word_20001F6E - 0x20001F6C)]  ; XREF OUT: 0x20001F6E:word_20001F6E
  08030AE2  0120              MOVS    R0, #1
  08030AE4  FFF770FE          BL      sub_80307C8  ; XREF OUT: 0x080307C8:sub_80307C8
  08030AE8  B880              STRH    R0, [R7,#(word_20001F70 - 0x20001F6C)]  ; XREF OUT: 0x20001F70:word_20001F70
  08030AEA  DFF87405          LDR.W   R0, =word_20001F10  ; XREF OUT: 0x08031060:off_8031060, 0x20001F10:word_20001F10
  08030AEE  0021              MOVS    R1, #0
  08030AF0  0171              STRB    R1, [R0,#(word_20001F14 - 0x20001F10)]  ; XREF OUT: 0x20001F14:word_20001F14
  08030AF2  0120              MOVS    R0, #1
  08030AF4  84E1              B       loc_8030E00  ; XREF OUT: 0x08030E00:loc_8030E00
loc_8030AF6:
  ; XREF IN: 0x08030AC8(Code_Near_Jump)
  08030AF6  DFF86805          LDR.W   R0, =word_20001F10  ; XREF OUT: 0x08031060:off_8031060, 0x20001F10:word_20001F10
  08030AFA  0079              LDRB    R0, [R0,#(word_20001F14 - 0x20001F10)]  ; XREF OUT: 0x20001F14:word_20001F14
  08030AFC  0A28              CMP     R0, #0xA
  08030AFE  C0F08081          BCC.W   loc_8030E02  ; XREF OUT: 0x08030E02:loc_8030E02
  08030B02  DFF86055          LDR.W   R5, =byte_20001F94  ; XREF OUT: 0x08031064:off_8031064, 0x20001F94:byte_20001F94
  08030B06  4FF48061          MOV.W   R1, #0x400
  08030B0A  DFF85005          LDR.W   R0, =GPIOC_CRL  ; XREF OUT: 0x0803105C:off_803105C, 0x40011000:GPIOC_CRL
  08030B0E  D1F78EF9          BL      sub_8001E2E  ; XREF OUT: 0x08001E2E:sub_8001E2E
  08030B12  0028              CMP     R0, #0
  08030B14  40F06181          BNE.W   loc_8030DDA  ; XREF OUT: 0x08030DDA:loc_8030DDA
  08030B18  FFF756FE          BL      sub_80307C8  ; XREF OUT: 0x080307C8:sub_80307C8
  08030B1C  8246              MOV     R10, R0
  08030B1E  5646              MOV     R6, R10
  08030B20  0120              MOVS    R0, #1
  08030B22  FFF751FE          BL      sub_80307C8  ; XREF OUT: 0x080307C8:sub_80307C8
  08030B26  8146              MOV     R9, R0
  08030B28  C846              MOV     R8, R9
  08030B2A  7888              LDRH    R0, [R7,#(word_20001F6E - 0x20001F6C)]  ; XREF OUT: 0x20001F6E:word_20001F6E
  08030B2C  2978              LDRB    R1, [R5]  ; XREF OUT: 0x20001F94:byte_20001F94
  08030B2E  C907              LSLS    R1, R1, #0x1F
  08030B30  00F19380          BMI.W   loc_8030C5A  ; XREF OUT: 0x08030C5A:loc_8030C5A
  08030B34  301A              SUBS    R0, R6, R0
  08030B36  00B2              SXTH    R0, R0
  08030B38  B7F90410          LDRSH.W R1, [R7,#(word_20001F70 - 0x20001F6C)]  ; XREF OUT: 0x20001F70:word_20001F70
  08030B3C  A8EB0101          SUB.W   R1, R8, R1
  08030B40  09B2              SXTH    R1, R1
  08030B42  0028              CMP     R0, #0
  08030B44  48BF              IT MI
  08030B46  4042              NEGMI   R0, R0
  08030B48  0029              CMP     R1, #0
  08030B4A  48BF              IT MI
  08030B4C  4942              NEGMI   R1, R1
  08030B4E  7E80              STRH    R6, [R7,#(word_20001F6E - 0x20001F6C)]  ; XREF OUT: 0x20001F6E:word_20001F6E
  08030B50  A7F80480          STRH.W  R8, [R7,#(word_20001F70 - 0x20001F6C)]  ; XREF OUT: 0x20001F70:word_20001F70
  08030B54  00B2              SXTH    R0, R0
  08030B56  2128              CMP     R0, #0x21 ; '!'
  08030B58  BCBF              ITT LT
  08030B5A  09B2              SXTHLT  R1, R1
  08030B5C  2129              CMPLT   R1, #0x21 ; '!'
  08030B5E  80F23881          BGE.W   loc_8030DD2  ; XREF OUT: 0x08030DD2:loc_8030DD2
  08030B62  DFF80465          LDR.W   R6, =word_20001FA4  ; XREF OUT: 0x08031068:off_8031068, 0x20001FA4:word_20001FA4
  08030B66  7088              LDRH    R0, [R6,#(word_20001FA6 - 0x20001FA4)]  ; XREF OUT: 0x20001FA6:word_20001FA6
  08030B68  ADF80800          STRH.W  R0, [SP,#0x38+var_30]
  08030B6C  DFF8FCB4          LDR.W   R11, =word_20001FA0  ; XREF OUT: 0x0803106C:off_803106C, 0x20001FA0:word_20001FA0
  08030B70  02AC              ADD     R4, SP, #0x38+var_30
  08030B72  BBF80200          LDRH.W  R0, [R11,#(word_20001FA2 - 0x20001FA0)]  ; XREF OUT: 0x20001FA2:word_20001FA2
  08030B76  6080              STRH    R0, [R4,#2]
  08030B78  DFF8F484          LDR.W   R8, =word_20001F98  ; XREF OUT: 0x08031070:off_8031070, 0x20001F98:word_20001F98
  08030B7C  0120              MOVS    R0, #1
  08030B7E  0190              STR     R0, [SP,#0x38+var_34]
  08030B80  0090              STR     R0, [SP,#0x38+var_38]
  08030B82  0223              MOVS    R3, #2
  08030B84  4246              MOV     R2, R8
  08030B86  02A9              ADD     R1, SP, #0x38+var_30
  08030B88  4846              MOV     R0, R9
  08030B8A  FFF7E3FD          BL      sub_8030754  ; XREF OUT: 0x08030754:sub_8030754
  08030B8E  ADF80E00          STRH.W  R0, [SP,#0x38+var_2A]
  08030B92  3088              LDRH    R0, [R6]  ; XREF OUT: 0x20001FA4:word_20001FA4
  08030B94  ADF80800          STRH.W  R0, [SP,#0x38+var_30]
  08030B98  BBF80000          LDRH.W  R0, [R11]  ; XREF OUT: 0x20001FA0:word_20001FA0
  08030B9C  6080              STRH    R0, [R4,#2]
  08030B9E  DFF8D444          LDR.W   R4, =word_20001F9C  ; XREF OUT: 0x08031074:off_8031074, 0x20001F9C:word_20001F9C
  08030BA2  0120              MOVS    R0, #1
  08030BA4  0190              STR     R0, [SP,#0x38+var_34]
  08030BA6  0090              STR     R0, [SP,#0x38+var_38]
  08030BA8  0223              MOVS    R3, #2
  08030BAA  2246              MOV     R2, R4
  08030BAC  02A9              ADD     R1, SP, #0x38+var_30
  08030BAE  4846              MOV     R0, R9
  08030BB0  FFF7D0FD          BL      sub_8030754  ; XREF OUT: 0x08030754:sub_8030754
  08030BB4  ADF80C00          STRH.W  R0, [SP,#0x38+var_2C]
  08030BB8  0020              MOVS    R0, #0
  08030BBA  0190              STR     R0, [SP,#0x38+var_34]
  08030BBC  0090              STR     R0, [SP,#0x38+var_38]
  08030BBE  0223              MOVS    R3, #2
  08030BC0  0FF21852          ADR.W   R2, unk_80310DC  ; XREF OUT: 0x080310DC:unk_80310DC
  08030BC4  03A9              ADD     R1, SP, #0x38+var_2C
  08030BC6  5046              MOV     R0, R10
  08030BC8  FFF7C4FD          BL      sub_8030754  ; XREF OUT: 0x08030754:sub_8030754
  08030BCC  C828              CMP     R0, #0xC8
  08030BCE  28BF              IT CS
  08030BD0  C720              MOVCS   R0, #0xC7
  08030BD2  C0F1C700          RSB.W   R0, R0, #0xC7
  08030BD6  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  08030BDA  6088              LDRH    R0, [R4,#(word_20001F9E - 0x20001F9C)]  ; XREF OUT: 0x20001F9E:word_20001F9E
  08030BDC  ADF80C00          STRH.W  R0, [SP,#0x38+var_2C]
  08030BE0  03AF              ADD     R7, SP, #0x38+var_2C
  08030BE2  B8F80200          LDRH.W  R0, [R8,#(word_20001F9A - 0x20001F98)]  ; XREF OUT: 0x20001F9A:word_20001F9A
  08030BE6  7880              STRH    R0, [R7,#2]
  08030BE8  0120              MOVS    R0, #1
  08030BEA  0190              STR     R0, [SP,#0x38+var_34]
  08030BEC  0090              STR     R0, [SP,#0x38+var_38]
  08030BEE  0223              MOVS    R3, #2
  08030BF0  5A46              MOV     R2, R11
  08030BF2  03A9              ADD     R1, SP, #0x38+var_2C
  08030BF4  5046              MOV     R0, R10
  08030BF6  FFF7ADFD          BL      sub_8030754  ; XREF OUT: 0x08030754:sub_8030754
  08030BFA  ADF81200          STRH.W  R0, [SP,#0x38+var_26]
  08030BFE  2088              LDRH    R0, [R4]  ; XREF OUT: 0x20001F9C:word_20001F9C
  08030C00  ADF80C00          STRH.W  R0, [SP,#0x38+var_2C]
  08030C04  B8F80000          LDRH.W  R0, [R8]  ; XREF OUT: 0x20001F98:word_20001F98
  08030C08  7880              STRH    R0, [R7,#2]
  08030C0A  0120              MOVS    R0, #1
  08030C0C  0190              STR     R0, [SP,#0x38+var_34]
  08030C0E  0090              STR     R0, [SP,#0x38+var_38]
  08030C10  0223              MOVS    R3, #2
  08030C12  3246              MOV     R2, R6
  08030C14  03A9              ADD     R1, SP, #0x38+var_2C
  08030C16  5046              MOV     R0, R10
  08030C18  FFF79CFD          BL      sub_8030754  ; XREF OUT: 0x08030754:sub_8030754
  08030C1C  ADF81000          STRH.W  R0, [SP,#0x38+var_28]
  08030C20  0020              MOVS    R0, #0
  08030C22  0190              STR     R0, [SP,#0x38+var_34]
  08030C24  0090              STR     R0, [SP,#0x38+var_38]
  08030C26  0223              MOVS    R3, #2
  08030C28  0FF2B442          ADR.W   R2, unk_80310E0  ; XREF OUT: 0x080310E0:unk_80310E0
  08030C2C  04A9              ADD     R1, SP, #0x38+var_28
  08030C2E  4846              MOV     R0, R9
  08030C30  FFF790FD          BL      sub_8030754  ; XREF OUT: 0x08030754:sub_8030754
  08030C34  8028              CMP     R0, #0x80
  08030C36  28BF              IT CS
  08030C38  7F20              MOVCS   R0, #0x7F
  08030C3A  72B6              CPSID   I
  08030C3C  DFF83814          LDR.W   R1, =byte_20001FBB  ; XREF OUT: 0x08031078:off_8031078, 0x20001FBB:byte_20001FBB
  08030C40  9DF80820          LDRB.W  R2, [SP,#0x38+var_30]
  08030C44  0A70              STRB    R2, [R1]  ; XREF OUT: 0x20001FBB:byte_20001FBB
  08030C46  C0F17F00          RSB.W   R0, R0, #0x7F
  08030C4A  DFF83014          LDR.W   R1, =byte_20001FBC  ; XREF OUT: 0x0803107C:off_803107C, 0x20001FBC:byte_20001FBC
  08030C4E  0870              STRB    R0, [R1]  ; XREF OUT: 0x20001FBC:byte_20001FBC
  08030C50  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001F94:byte_20001F94
  08030C52  40F00100          ORR.W   R0, R0, #1
  08030C56  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F94:byte_20001F94
  08030C58  B3E0              B       loc_8030DC2  ; XREF OUT: 0x08030DC2:loc_8030DC2
loc_8030C5A:
  ; XREF IN: 0x08030B30(Code_Near_Jump)
  08030C5A  DFF81C94          LDR.W   R9, =byte_20001FBB  ; XREF OUT: 0x08031078:off_8031078, 0x20001FBB:byte_20001FBB
  08030C5E  99F80010          LDRB.W  R1, [R9]  ; XREF OUT: 0x20001FBB:byte_20001FBB
  08030C62  8DF80810          STRB.W  R1, [SP,#0x38+var_30]
  08030C66  DFF81454          LDR.W   R5, =byte_20001FBC  ; XREF OUT: 0x0803107C:off_803107C, 0x20001FBC:byte_20001FBC
  08030C6A  2C78              LDRB    R4, [R5]  ; XREF OUT: 0x20001FBC:byte_20001FBC
  08030C6C  311A              SUBS    R1, R6, R0
  08030C6E  89B2              UXTH    R1, R1
  08030C70  0029              CMP     R1, #0
  08030C72  4CD0              BEQ     loc_8030D0E  ; XREF OUT: 0x08030D0E:loc_8030D0E
  08030C74  8642              CMP     R6, R0
  08030C76  2FBF              ITEEE CS
  08030C78  A6F10800          SUBCS.W R0, R6, #8
  08030C7C  4942              NEGCC   R1, R1
  08030C7E  89B2              UXTHCC  R1, R1
  08030C80  06F10800          ADDCC.W R0, R6, #8
  08030C84  0929              CMP     R1, #9
  08030C86  42D3              BCC     loc_8030D0E  ; XREF OUT: 0x08030D0E:loc_8030D0E
  08030C88  7880              STRH    R0, [R7,#(word_20001F6E - 0x20001F6C)]  ; XREF OUT: 0x20001F6E:word_20001F6E
  08030C8A  B888              LDRH    R0, [R7,#(word_20001F70 - 0x20001F6C)]  ; XREF OUT: 0x20001F70:word_20001F70
  08030C8C  ADF80C00          STRH.W  R0, [SP,#0x38+var_2C]
  08030C90  DFF8D463          LDR.W   R6, =word_20001FA4  ; XREF OUT: 0x08031068:off_8031068, 0x20001FA4:word_20001FA4
  08030C94  7088              LDRH    R0, [R6,#(word_20001FA6 - 0x20001FA4)]  ; XREF OUT: 0x20001FA6:word_20001FA6
  08030C96  ADF80800          STRH.W  R0, [SP,#0x38+var_30]
  08030C9A  0DF1080A          ADD.W   R10, SP, #0x38+var_30
  08030C9E  DFF8CCB3          LDR.W   R11, =word_20001FA0  ; XREF OUT: 0x0803106C:off_803106C, 0x20001FA0:word_20001FA0
  08030CA2  BBF80200          LDRH.W  R0, [R11,#(word_20001FA2 - 0x20001FA0)]  ; XREF OUT: 0x20001FA2:word_20001FA2
  08030CA6  AAF80200          STRH.W  R0, [R10,#2]
  08030CAA  0120              MOVS    R0, #1
  08030CAC  0190              STR     R0, [SP,#0x38+var_34]
  08030CAE  0090              STR     R0, [SP,#0x38+var_38]
  08030CB0  0223              MOVS    R3, #2
  08030CB2  DFF8BC23          LDR.W   R2, =word_20001F98  ; XREF OUT: 0x08031070:off_8031070, 0x20001F98:word_20001F98
  08030CB6  02A9              ADD     R1, SP, #0x38+var_30
  08030CB8  BDF80C00          LDRH.W  R0, [SP,#0x38+var_2C]
  08030CBC  FFF74AFD          BL      sub_8030754  ; XREF OUT: 0x08030754:sub_8030754
  08030CC0  ADF81200          STRH.W  R0, [SP,#0x38+var_26]
  08030CC4  3088              LDRH    R0, [R6]  ; XREF OUT: 0x20001FA4:word_20001FA4
  08030CC6  ADF80800          STRH.W  R0, [SP,#0x38+var_30]
  08030CCA  BBF80000          LDRH.W  R0, [R11]  ; XREF OUT: 0x20001FA0:word_20001FA0
  08030CCE  AAF80200          STRH.W  R0, [R10,#2]
  08030CD2  0120              MOVS    R0, #1
  08030CD4  0190              STR     R0, [SP,#0x38+var_34]
  08030CD6  0090              STR     R0, [SP,#0x38+var_38]
  08030CD8  0223              MOVS    R3, #2
  08030CDA  DFF89823          LDR.W   R2, =word_20001F9C  ; XREF OUT: 0x08031074:off_8031074, 0x20001F9C:word_20001F9C
  08030CDE  02A9              ADD     R1, SP, #0x38+var_30
  08030CE0  BDF80C00          LDRH.W  R0, [SP,#0x38+var_2C]
  08030CE4  FFF736FD          BL      sub_8030754  ; XREF OUT: 0x08030754:sub_8030754
  08030CE8  ADF81000          STRH.W  R0, [SP,#0x38+var_28]
  08030CEC  0020              MOVS    R0, #0
  08030CEE  0190              STR     R0, [SP,#0x38+var_34]
  08030CF0  0090              STR     R0, [SP,#0x38+var_38]
  08030CF2  0223              MOVS    R3, #2
  08030CF4  0FF2E432          ADR.W   R2, unk_80310DC  ; XREF OUT: 0x080310DC:unk_80310DC
  08030CF8  04A9              ADD     R1, SP, #0x38+var_28
  08030CFA  7888              LDRH    R0, [R7,#(word_20001F6E - 0x20001F6C)]  ; XREF OUT: 0x20001F6E:word_20001F6E
  08030CFC  FFF72AFD          BL      sub_8030754  ; XREF OUT: 0x08030754:sub_8030754
  08030D00  C828              CMP     R0, #0xC8
  08030D02  28BF              IT CS
  08030D04  C720              MOVCS   R0, #0xC7
  08030D06  C0F1C700          RSB.W   R0, R0, #0xC7
  08030D0A  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
loc_8030D0E:
  ; XREF IN: 0x08030C72(Code_Near_Jump), 0x08030C86(Code_Near_Jump)
  08030D0E  B888              LDRH    R0, [R7,#(word_20001F70 - 0x20001F6C)]  ; XREF OUT: 0x20001F70:word_20001F70
  08030D10  A8EB0001          SUB.W   R1, R8, R0
  08030D14  89B2              UXTH    R1, R1
  08030D16  0029              CMP     R1, #0
  08030D18  43D0              BEQ     loc_8030DA2  ; XREF OUT: 0x08030DA2:loc_8030DA2
  08030D1A  8045              CMP     R8, R0
  08030D1C  2FBF              ITEEE CS
  08030D1E  A8F10800          SUBCS.W R0, R8, #8
  08030D22  4942              NEGCC   R1, R1
  08030D24  89B2              UXTHCC  R1, R1
  08030D26  08F10800          ADDCC.W R0, R8, #8
  08030D2A  0929              CMP     R1, #9
  08030D2C  39D3              BCC     loc_8030DA2  ; XREF OUT: 0x08030DA2:loc_8030DA2
  08030D2E  B880              STRH    R0, [R7,#(word_20001F70 - 0x20001F6C)]  ; XREF OUT: 0x20001F70:word_20001F70
  08030D30  7E88              LDRH    R6, [R7,#(word_20001F6E - 0x20001F6C)]  ; XREF OUT: 0x20001F6E:word_20001F6E
  08030D32  D04C              LDR     R4, =word_20001F9C  ; XREF OUT: 0x08031074:off_8031074, 0x20001F9C:word_20001F9C
  08030D34  6088              LDRH    R0, [R4,#(word_20001F9E - 0x20001F9C)]  ; XREF OUT: 0x20001F9E:word_20001F9E
  08030D36  ADF80C00          STRH.W  R0, [SP,#0x38+var_2C]
  08030D3A  0DF10C0B          ADD.W   R11, SP, #0x38+var_2C
  08030D3E  DFF83083          LDR.W   R8, =word_20001F98  ; XREF OUT: 0x08031070:off_8031070, 0x20001F98:word_20001F98
  08030D42  B8F80200          LDRH.W  R0, [R8,#(word_20001F9A - 0x20001F98)]  ; XREF OUT: 0x20001F9A:word_20001F9A
  08030D46  ABF80200          STRH.W  R0, [R11,#2]
  08030D4A  0120              MOVS    R0, #1
  08030D4C  0190              STR     R0, [SP,#0x38+var_34]
  08030D4E  0090              STR     R0, [SP,#0x38+var_38]
  08030D50  0223              MOVS    R3, #2
  08030D52  C64A              LDR     R2, =word_20001FA0  ; XREF OUT: 0x0803106C:off_803106C, 0x20001FA0:word_20001FA0
  08030D54  03A9              ADD     R1, SP, #0x38+var_2C
  08030D56  3046              MOV     R0, R6
  08030D58  FFF7FCFC          BL      sub_8030754  ; XREF OUT: 0x08030754:sub_8030754
  08030D5C  ADF81200          STRH.W  R0, [SP,#0x38+var_26]
  08030D60  2088              LDRH    R0, [R4]  ; XREF OUT: 0x20001F9C:word_20001F9C
  08030D62  ADF80C00          STRH.W  R0, [SP,#0x38+var_2C]
  08030D66  B8F80000          LDRH.W  R0, [R8]  ; XREF OUT: 0x20001F98:word_20001F98
  08030D6A  ABF80200          STRH.W  R0, [R11,#2]
  08030D6E  0120              MOVS    R0, #1
  08030D70  0190              STR     R0, [SP,#0x38+var_34]
  08030D72  0090              STR     R0, [SP,#0x38+var_38]
  08030D74  0223              MOVS    R3, #2
  08030D76  BC4A              LDR     R2, =word_20001FA4  ; XREF OUT: 0x08031068:off_8031068, 0x20001FA4:word_20001FA4
  08030D78  03A9              ADD     R1, SP, #0x38+var_2C
  08030D7A  3046              MOV     R0, R6
  08030D7C  FFF7EAFC          BL      sub_8030754  ; XREF OUT: 0x08030754:sub_8030754
  08030D80  ADF81000          STRH.W  R0, [SP,#0x38+var_28]
  08030D84  0020              MOVS    R0, #0
  08030D86  0190              STR     R0, [SP,#0x38+var_34]
  08030D88  0090              STR     R0, [SP,#0x38+var_38]
  08030D8A  0223              MOVS    R3, #2
  08030D8C  0FF25032          ADR.W   R2, unk_80310E0  ; XREF OUT: 0x080310E0:unk_80310E0
  08030D90  04A9              ADD     R1, SP, #0x38+var_28
  08030D92  B888              LDRH    R0, [R7,#(word_20001F70 - 0x20001F6C)]  ; XREF OUT: 0x20001F70:word_20001F70
  08030D94  FFF7DEFC          BL      sub_8030754  ; XREF OUT: 0x08030754:sub_8030754
  08030D98  8028              CMP     R0, #0x80
  08030D9A  28BF              IT CS
  08030D9C  7F20              MOVCS   R0, #0x7F
  08030D9E  C0F17F04          RSB.W   R4, R0, #0x7F
loc_8030DA2:
  ; XREF IN: 0x08030D18(Code_Near_Jump), 0x08030D2C(Code_Near_Jump)
  08030DA2  9DF80800          LDRB.W  R0, [SP,#0x38+var_30]
  08030DA6  99F80010          LDRB.W  R1, [R9]  ; XREF OUT: 0x20001FBB:byte_20001FBB
  08030DAA  8842              CMP     R0, R1
  08030DAC  02BF              ITTT EQ
  08030DAE  2878              LDRBEQ  R0, [R5]  ; XREF OUT: 0x20001FBC:byte_20001FBC
  08030DB0  E4B2              UXTBEQ  R4, R4
  08030DB2  8442              CMPEQ   R4, R0
  08030DB4  0DD0              BEQ     loc_8030DD2  ; XREF OUT: 0x08030DD2:loc_8030DD2
  08030DB6  72B6              CPSID   I
  08030DB8  9DF80800          LDRB.W  R0, [SP,#0x38+var_30]
  08030DBC  89F80000          STRB.W  R0, [R9]  ; XREF OUT: 0x20001FBB:byte_20001FBB
  08030DC0  2C70              STRB    R4, [R5]  ; XREF OUT: 0x20001FBC:byte_20001FBC
loc_8030DC2:
  ; XREF IN: 0x08030C58(Code_Near_Jump)
  08030DC2  62B6              CPSIE   I
  08030DC4  AE48              LDR     R0, =byte_20001E24  ; XREF OUT: 0x08031080:off_8031080, 0x20001E24:byte_20001E24
  08030DC6  0078              LDRB    R0, [R0]  ; XREF OUT: 0x20001E24:byte_20001E24
  08030DC8  0428              CMP     R0, #4
  08030DCA  02D0              BEQ     loc_8030DD2  ; XREF OUT: 0x08030DD2:loc_8030DD2
  08030DCC  AD48              LDR     R0, =byte_20001FB6  ; XREF OUT: 0x08031084:off_8031084, 0x20001FB6:byte_20001FB6
  08030DCE  0121              MOVS    R1, #1
  08030DD0  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FB6:byte_20001FB6
loc_8030DD2:
  ; XREF IN: 0x08030B5E(Code_Near_Jump), 0x08030DB4(Code_Near_Jump), 0x08030DCA(Code_Near_Jump)
  08030DD2  A348              LDR     R0, =word_20001F10  ; XREF OUT: 0x08031060:off_8031060, 0x20001F10:word_20001F10
  08030DD4  0021              MOVS    R1, #0
  08030DD6  0171              STRB    R1, [R0,#(word_20001F14 - 0x20001F10)]  ; XREF OUT: 0x20001F14:word_20001F14
  08030DD8  13E0              B       loc_8030E02  ; XREF OUT: 0x08030E02:loc_8030E02
loc_8030DDA:
  ; XREF IN: 0x08030B14(Code_Near_Jump)
  08030DDA  72B6              CPSID   I
  08030DDC  A648              LDR     R0, =byte_20001FBB  ; XREF OUT: 0x08031078:off_8031078, 0x20001FBB:byte_20001FBB
  08030DDE  0021              MOVS    R1, #0
  08030DE0  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FBB:byte_20001FBB
  08030DE2  A648              LDR     R0, =byte_20001FBC  ; XREF OUT: 0x0803107C:off_803107C, 0x20001FBC:byte_20001FBC
  08030DE4  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FBC:byte_20001FBC
  08030DE6  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001F94:byte_20001F94
  08030DE8  00F0FE00          AND.W   R0, R0, #0xFE
  08030DEC  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F94:byte_20001F94
  08030DEE  62B6              CPSIE   I
  08030DF0  A348              LDR     R0, =byte_20001E24  ; XREF OUT: 0x08031080:off_8031080, 0x20001E24:byte_20001E24
  08030DF2  0078              LDRB    R0, [R0]  ; XREF OUT: 0x20001E24:byte_20001E24
  08030DF4  0428              CMP     R0, #4
  08030DF6  02D0              BEQ     loc_8030DFE  ; XREF OUT: 0x08030DFE:loc_8030DFE
  08030DF8  A248              LDR     R0, =byte_20001FB6  ; XREF OUT: 0x08031084:off_8031084, 0x20001FB6:byte_20001FB6
  08030DFA  0121              MOVS    R1, #1
  08030DFC  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FB6:byte_20001FB6
loc_8030DFE:
  ; XREF IN: 0x08030DF6(Code_Near_Jump)
  08030DFE  0020              MOVS    R0, #0
loc_8030E00:
  ; XREF IN: 0x08030AF4(Code_Near_Jump)
  08030E00  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F6C:byte_20001F6C
loc_8030E02:
  ; XREF IN: 0x08030AD8(Code_Near_Jump), 0x08030AFE(Code_Near_Jump), 0x08030DD8(Code_Near_Jump)
  08030E02  05B0              ADD     SP, SP, #0x14
  08030E04  BDE8F08F          POP.W   {R4-R11,PC}
