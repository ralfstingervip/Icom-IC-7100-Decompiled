; ============================================================================
; Function: sub_8042F78
; Address:  0x08042F78 - 0x08043126 (size=430 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C558 (sub_803C1F4) [Code_Near_Call]
; Callees (7):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x08042058 (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_8042F78:
  ; XREF IN: 0x0803C558(Code_Near_Call)
  08042F78  2DE9F84F          PUSH.W  {R3-R11,LR}
  08042F7C  84B0              SUB     SP, SP, #0x10
  08042F7E  0446              MOV     R4, R0
  08042F80  8A46              MOV     R10, R1
  08042F82  1546              MOV     R5, R2
  08042F84  DDF83890          LDR.W   R9, [SP,#0x38+arg_0]
  08042F88  DDF840B0          LDR.W   R11, [SP,#0x38+arg_8]
  08042F8C  DFF8F066          LDR.W   R6, =byte_20001F04  ; XREF OUT: 0x08043680:off_8043680, 0x20001F04:byte_20001F04
  08042F90  02AA              ADD     R2, SP, #0x38+var_30
  08042F92  0021              MOVS    R1, #0
  08042F94  3046              MOV     R0, R6
  08042F96  FDF786FA          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08042F9A  DFF8E876          LDR.W   R7, =byte_20001F78  ; XREF OUT: 0x08043684:off_8043684, 0x20001F78:byte_20001F78
  08042F9E  2878              LDRB    R0, [R5]
  08042FA0  401D              ADDS    R0, R0, #5
  08042FA2  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042FA4  6878              LDRB    R0, [R5,#1]
  08042FA6  801C              ADDS    R0, R0, #2
  08042FA8  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08042FAA  9C20              MOVS    R0, #0x9C
  08042FAC  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042FAE  0020              MOVS    R0, #0
  08042FB0  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08042FB2  9DF81000          LDRB.W  R0, [SP,#0x38+var_28]
  08042FB6  1921              MOVS    R1, #0x19
  08042FB8  01FB00F8          MUL.W   R8, R1, R0
  08042FBC  4444              ADD     R4, R8
  08042FBE  3078              LDRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08042FC0  BAF1010F          CMP.W   R10, #1
  08042FC4  29D1              BNE     loc_804301A  ; XREF OUT: 0x0804301A:loc_804301A
  08042FC6  DFF81CA9          LDR.W   R10, =unk_805B75C  ; XREF OUT: 0x080438E4:off_80438E4, 0x0805B75C:unk_805B75C
  08042FCA  0728              CMP     R0, #7
  08042FCC  0BD1              BNE     loc_8042FE6  ; XREF OUT: 0x08042FE6:loc_8042FE6
  08042FCE  E07A              LDRB    R0, [R4,#0xB]
  08042FD0  A17A              LDRB    R1, [R4,#0xA]
  08042FD2  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042FD6  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08042FDA  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042FDE  8078              LDRB    R0, [R0,#2]
  08042FE0  08B1              CBZ     R0, loc_8042FE6  ; XREF OUT: 0x08042FE6:loc_8042FE6
  08042FE2  0620              MOVS    R0, #6
  08042FE4  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8042FE6:
  ; XREF IN: 0x08042FCC(Code_Near_Jump), 0x08042FE0(Code_Near_Jump)
  08042FE6  E07A              LDRB    R0, [R4,#0xB]
  08042FE8  A17A              LDRB    R1, [R4,#0xA]
  08042FEA  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042FEE  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08042FF2  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042FF6  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08042FFA  8068              LDR     R0, [R0,#8]
  08042FFC  EDF78EFB          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08043000  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043002  E07A              LDRB    R0, [R4,#0xB]
  08043004  A17A              LDRB    R1, [R4,#0xA]
  08043006  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804300A  00EB8001          ADD.W   R1, R0, R0,LSL#2
  0804300E  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08043012  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08043016  8068              LDR     R0, [R0,#8]
  08043018  4FE0              B       loc_80430BA  ; XREF OUT: 0x080430BA:loc_80430BA
loc_804301A:
  ; XREF IN: 0x08042FC4(Code_Near_Jump)
  0804301A  BAF1020F          CMP.W   R10, #2
  0804301E  23D1              BNE     loc_8043068  ; XREF OUT: 0x08043068:loc_8043068
  08043020  DFF8E8A6          LDR.W   R10, =unk_80559A4  ; XREF OUT: 0x0804370C:off_804370C, 0x080559A4:unk_80559A4
  08043024  0728              CMP     R0, #7
  08043026  09D1              BNE     loc_804303C  ; XREF OUT: 0x0804303C:loc_804303C
  08043028  E07A              LDRB    R0, [R4,#0xB]
  0804302A  A17A              LDRB    R1, [R4,#0xA]
  0804302C  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043030  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08043034  C079              LDRB    R0, [R0,#7]
  08043036  08B1              CBZ     R0, loc_804303C  ; XREF OUT: 0x0804303C:loc_804303C
  08043038  0620              MOVS    R0, #6
  0804303A  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_804303C:
  ; XREF IN: 0x08043026(Code_Near_Jump), 0x08043036(Code_Near_Jump)
  0804303C  E07A              LDRB    R0, [R4,#0xB]
  0804303E  A17A              LDRB    R1, [R4,#0xA]
  08043040  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043044  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08043048  00EBC900          ADD.W   R0, R0, R9,LSL#3
  0804304C  0069              LDR     R0, [R0,#0x10]
  0804304E  EDF765FB          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08043052  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043054  E07A              LDRB    R0, [R4,#0xB]
  08043056  A17A              LDRB    R1, [R4,#0xA]
  08043058  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804305C  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08043060  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08043064  0069              LDR     R0, [R0,#0x10]
  08043066  28E0              B       loc_80430BA  ; XREF OUT: 0x080430BA:loc_80430BA
loc_8043068:
  ; XREF IN: 0x0804301E(Code_Near_Jump)
  08043068  DFF80CA9          LDR.W   R10, =unk_8065844  ; XREF OUT: 0x08043978:off_8043978, 0x08065844:unk_8065844
  0804306C  0728              CMP     R0, #7
  0804306E  0BD1              BNE     loc_8043088  ; XREF OUT: 0x08043088:loc_8043088
  08043070  E07A              LDRB    R0, [R4,#0xB]
  08043072  A17A              LDRB    R1, [R4,#0xA]
  08043074  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043078  00EB4001          ADD.W   R1, R0, R0,LSL#1
  0804307C  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08043080  4078              LDRB    R0, [R0,#1]
  08043082  08B1              CBZ     R0, loc_8043088  ; XREF OUT: 0x08043088:loc_8043088
  08043084  0620              MOVS    R0, #6
  08043086  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8043088:
  ; XREF IN: 0x0804306E(Code_Near_Jump), 0x08043082(Code_Near_Jump)
  08043088  E07A              LDRB    R0, [R4,#0xB]
  0804308A  A17A              LDRB    R1, [R4,#0xA]
  0804308C  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08043090  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08043094  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08043098  00EB8900          ADD.W   R0, R0, R9,LSL#2
  0804309C  4068              LDR     R0, [R0,#4]
  0804309E  EDF73DFB          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080430A2  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080430A4  E07A              LDRB    R0, [R4,#0xB]
  080430A6  A17A              LDRB    R1, [R4,#0xA]
  080430A8  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080430AC  00EB4001          ADD.W   R1, R0, R0,LSL#1
  080430B0  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080430B4  00EB8900          ADD.W   R0, R0, R9,LSL#2
  080430B8  4068              LDR     R0, [R0,#4]
loc_80430BA:
  ; XREF IN: 0x08043018(Code_Near_Jump), 0x08043066(Code_Near_Jump)
  080430BA  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080430BC  CDF804B0          STR.W   R11, [SP,#0x38+var_34]
  080430C0  0F98              LDR     R0, [SP,#0x38+arg_4]
  080430C2  0090              STR     R0, [SP,#0x38+var_38]
  080430C4  BB78              LDRB    R3, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080430C6  3246              MOV     R2, R6
  080430C8  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  080430CC  0020              MOVS    R0, #0
  080430CE  FBF711FA          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  080430D2  9BF80000          LDRB.W  R0, [R11]
  080430D6  0090              STR     R0, [SP,#0x38+var_38]
  080430D8  0F98              LDR     R0, [SP,#0x38+arg_4]
  080430DA  0378              LDRB    R3, [R0]
  080430DC  0022              MOVS    R2, #0
  080430DE  3146              MOV     R1, R6
  080430E0  3846              MOV     R0, R7
  080430E2  F7F7BCFA          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  080430E6  2878              LDRB    R0, [R5]
  080430E8  1130              ADDS    R0, #0x11
  080430EA  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  080430EC  6878              LDRB    R0, [R5,#1]
  080430EE  0F30              ADDS    R0, #0xF
  080430F0  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080430F2  3820              MOVS    R0, #0x38 ; '8'
  080430F4  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080430F6  0320              MOVS    R0, #3
  080430F8  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  080430FA  0220              MOVS    R0, #2
  080430FC  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080430FE  DFF8B80B          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x08043CB8:off_8043CB8, 0x20001044:unk_20001044
  08043102  08EB0004          ADD.W   R4, R8, R0
  08043106  0821              MOVS    R1, #8
  08043108  04F13300          ADD.W   R0, R4, #0x33 ; '3'
  0804310C  ECF70CFE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08043110  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043112  04F23300          ADDW    R0, R4, #0x33 ; '3'
  08043116  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08043118  0022              MOVS    R2, #0
  0804311A  3146              MOV     R1, R6
  0804311C  3846              MOV     R0, R7
  0804311E  F7F759FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08043122  FEF799BF          B.W     loc_8042058  ; XREF OUT: 0x08042058:loc_8042058
