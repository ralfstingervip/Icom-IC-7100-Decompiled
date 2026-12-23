; ============================================================================
; Function: sub_8040F7C
; Address:  0x08040F7C - 0x080410E0 (size=356 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C352 (sub_803C1F4) [Code_Near_Call]
; Callees (4):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x080421CA (sub_80420DE) [Code_Near_Jump]
; ============================================================================

sub_8040F7C:
  ; XREF IN: 0x0803C352(Code_Near_Call)
  08040F7C  2DE9F04F          PUSH.W  {R4-R11,LR}
  08040F80  83B0              SUB     SP, SP, #0xC
  08040F82  0646              MOV     R6, R0
  08040F84  8A46              MOV     R10, R1
  08040F86  9B46              MOV     R11, R3
  08040F88  DDF83080          LDR.W   R8, [SP,#0x30+arg_0]
  08040F8C  0D9D              LDR     R5, [SP,#0x30+arg_4]
  08040F8E  DDF83890          LDR.W   R9, [SP,#0x30+arg_8]
  08040F92  DFF8B87C          LDR.W   R7, =byte_20001F78  ; XREF OUT: 0x08041C4C:off_8041C4C, 0x20001F78:byte_20001F78
  08040F96  1078              LDRB    R0, [R2]
  08040F98  401D              ADDS    R0, R0, #5
  08040F9A  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08040F9C  5078              LDRB    R0, [R2,#1]
  08040F9E  0930              ADDS    R0, #9
  08040FA0  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08040FA2  9C20              MOVS    R0, #0x9C
  08040FA4  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08040FA6  0020              MOVS    R0, #0
  08040FA8  F870              STRB    R0, [R7,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08040FAA  DFF8A44C          LDR.W   R4, =byte_20001F04  ; XREF OUT: 0x08041C50:off_8041C50, 0x20001F04:byte_20001F04
  08040FAE  02AA              ADD     R2, SP, #0x30+var_28
  08040FB0  0021              MOVS    R1, #0
  08040FB2  2046              MOV     R0, R4
  08040FB4  FFF777FA          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08040FB8  1920              MOVS    R0, #0x19
  08040FBA  00FB0B66          MLA.W   R6, R0, R11, R6
  08040FBE  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
  08040FC0  BAF1030F          CMP.W   R10, #3
  08040FC4  29D1              BNE     loc_804101A  ; XREF OUT: 0x0804101A:loc_804101A
  08040FC6  DFF88CAC          LDR.W   R10, =unk_8065844  ; XREF OUT: 0x08041C54:off_8041C54, 0x08065844:unk_8065844
  08040FCA  0728              CMP     R0, #7
  08040FCC  0BD1              BNE     loc_8040FE6  ; XREF OUT: 0x08040FE6:loc_8040FE6
  08040FCE  F07A              LDRB    R0, [R6,#0xB]
  08040FD0  B17A              LDRB    R1, [R6,#0xA]
  08040FD2  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08040FD6  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08040FDA  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08040FDE  4078              LDRB    R0, [R0,#1]
  08040FE0  08B1              CBZ     R0, loc_8040FE6  ; XREF OUT: 0x08040FE6:loc_8040FE6
  08040FE2  0620              MOVS    R0, #6
  08040FE4  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8040FE6:
  ; XREF IN: 0x08040FCC(Code_Near_Jump), 0x08040FE0(Code_Near_Jump)
  08040FE6  F07A              LDRB    R0, [R6,#0xB]
  08040FE8  B17A              LDRB    R1, [R6,#0xA]
  08040FEA  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08040FEE  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08040FF2  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08040FF6  00EB8800          ADD.W   R0, R0, R8,LSL#2
  08040FFA  4068              LDR     R0, [R0,#4]
  08040FFC  EFF78EFB          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08041000  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041002  F07A              LDRB    R0, [R6,#0xB]
  08041004  B17A              LDRB    R1, [R6,#0xA]
  08041006  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804100A  00EB4001          ADD.W   R1, R0, R0,LSL#1
  0804100E  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041012  00EB8800          ADD.W   R0, R0, R8,LSL#2
  08041016  4068              LDR     R0, [R0,#4]
  08041018  4FE0              B       loc_80410BA  ; XREF OUT: 0x080410BA:loc_80410BA
loc_804101A:
  ; XREF IN: 0x08040FC4(Code_Near_Jump)
  0804101A  BAF1020F          CMP.W   R10, #2
  0804101E  23D1              BNE     loc_8041068  ; XREF OUT: 0x08041068:loc_8041068
  08041020  DFF834AC          LDR.W   R10, =unk_80559A4  ; XREF OUT: 0x08041C58:off_8041C58, 0x080559A4:unk_80559A4
  08041024  0728              CMP     R0, #7
  08041026  09D1              BNE     loc_804103C  ; XREF OUT: 0x0804103C:loc_804103C
  08041028  F07A              LDRB    R0, [R6,#0xB]
  0804102A  B17A              LDRB    R1, [R6,#0xA]
  0804102C  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041030  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08041034  C079              LDRB    R0, [R0,#7]
  08041036  08B1              CBZ     R0, loc_804103C  ; XREF OUT: 0x0804103C:loc_804103C
  08041038  0620              MOVS    R0, #6
  0804103A  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_804103C:
  ; XREF IN: 0x08041026(Code_Near_Jump), 0x08041036(Code_Near_Jump)
  0804103C  F07A              LDRB    R0, [R6,#0xB]
  0804103E  B17A              LDRB    R1, [R6,#0xA]
  08041040  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041044  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08041048  00EBC800          ADD.W   R0, R0, R8,LSL#3
  0804104C  0069              LDR     R0, [R0,#0x10]
  0804104E  EFF765FB          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08041052  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041054  F07A              LDRB    R0, [R6,#0xB]
  08041056  B17A              LDRB    R1, [R6,#0xA]
  08041058  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804105C  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08041060  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08041064  0069              LDR     R0, [R0,#0x10]
  08041066  28E0              B       loc_80410BA  ; XREF OUT: 0x080410BA:loc_80410BA
loc_8041068:
  ; XREF IN: 0x0804101E(Code_Near_Jump)
  08041068  DFF880AD          LDR.W   R10, =unk_805B75C  ; XREF OUT: 0x08041DEC:off_8041DEC, 0x0805B75C:unk_805B75C
  0804106C  0728              CMP     R0, #7
  0804106E  0BD1              BNE     loc_8041088  ; XREF OUT: 0x08041088:loc_8041088
  08041070  F07A              LDRB    R0, [R6,#0xB]
  08041072  B17A              LDRB    R1, [R6,#0xA]
  08041074  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041078  00EB8001          ADD.W   R1, R0, R0,LSL#2
  0804107C  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041080  8078              LDRB    R0, [R0,#2]
  08041082  08B1              CBZ     R0, loc_8041088  ; XREF OUT: 0x08041088:loc_8041088
  08041084  0620              MOVS    R0, #6
  08041086  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8041088:
  ; XREF IN: 0x0804106E(Code_Near_Jump), 0x08041082(Code_Near_Jump)
  08041088  F07A              LDRB    R0, [R6,#0xB]
  0804108A  B17A              LDRB    R1, [R6,#0xA]
  0804108C  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041090  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08041094  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041098  00EBC800          ADD.W   R0, R0, R8,LSL#3
  0804109C  8068              LDR     R0, [R0,#8]
  0804109E  EFF73DFB          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080410A2  2072              STRB    R0, [R4,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080410A4  F07A              LDRB    R0, [R6,#0xB]
  080410A6  B17A              LDRB    R1, [R6,#0xA]
  080410A8  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080410AC  00EB8001          ADD.W   R1, R0, R0,LSL#2
  080410B0  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080410B4  00EBC800          ADD.W   R0, R0, R8,LSL#3
  080410B8  8068              LDR     R0, [R0,#8]
loc_80410BA:
  ; XREF IN: 0x08041018(Code_Near_Jump), 0x08041066(Code_Near_Jump)
  080410BA  6060              STR     R0, [R4,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080410BC  CDF80490          STR.W   R9, [SP,#0x30+var_2C]
  080410C0  0095              STR     R5, [SP,#0x30+var_30]
  080410C2  BB78              LDRB    R3, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080410C4  2246              MOV     R2, R4
  080410C6  5946              MOV     R1, R11
  080410C8  0020              MOVS    R0, #0
  080410CA  FDF713FA          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  080410CE  99F80000          LDRB.W  R0, [R9]
  080410D2  0090              STR     R0, [SP,#0x30+var_30]
  080410D4  2B78              LDRB    R3, [R5]
  080410D6  0022              MOVS    R2, #0
  080410D8  2146              MOV     R1, R4
  080410DA  3846              MOV     R0, R7
  080410DC  01F075B8          B.W     loc_80421CA  ; XREF OUT: 0x080421CA:loc_80421CA
