; ============================================================================
; Function: sub_80420DE
; Address:  0x080420DE - 0x080421D4 (size=246 bytes, chunks=1)
; Callers (6):
;   <- 0x0803C474 (sub_803C1F4) [Code_Near_Call]
;   <- 0x080410DC (sub_8040F7C) [Code_Near_Jump]
;   <- 0x08041A78 (sub_804192E) [Code_Near_Jump]
;   <- 0x08041B96 (sub_8041A7A) [Code_Near_Jump]
;   <- 0x08041C48 (sub_8041B98) [Code_Near_Jump]
;   <- 0x08044DE6 (sub_8044D1A) [Code_Near_Jump]
; Callees (5):
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x08040ECC (sub_8040ECC) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
; Strings referenced (1):
;   0x080421D4: '-------- '
; ============================================================================

sub_80420DE:
  ; XREF IN: 0x0803C474(Code_Near_Call)
  080420DE  2DE9F04F          PUSH.W  {R4-R11,LR}
  080420E2  83B0              SUB     SP, SP, #0xC
  080420E4  0C46              MOV     R4, R1
  080420E6  9046              MOV     R8, R2
  080420E8  9946              MOV     R9, R3
  080420EA  0C9F              LDR     R7, [SP,#0x30+arg_0]
  080420EC  DFF85858          LDR.W   R5, =byte_20001F78  ; XREF OUT: 0x08042948:off_8042948, 0x20001F78:byte_20001F78
  080420F0  2078              LDRB    R0, [R4]
  080420F2  401D              ADDS    R0, R0, #5
  080420F4  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  080420F6  6078              LDRB    R0, [R4,#1]
  080420F8  801C              ADDS    R0, R0, #2
  080420FA  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080420FC  1220              MOVS    R0, #0x12
  080420FE  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042100  DFF84068          LDR.W   R6, =byte_20001F04  ; XREF OUT: 0x08042944:off_8042944, 0x20001F04:byte_20001F04
  08042104  0720              MOVS    R0, #7
  08042106  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08042108  0020              MOVS    R0, #0
  0804210A  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  0804210C  0320              MOVS    R0, #3
  0804210E  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042110  4E20              MOVS    R0, #0x4E ; 'N'
  08042112  5F49              LDR     R1, =unk_20001044  ; XREF OUT: 0x08042290:off_8042290, 0x20001044:unk_20001044
  08042114  00FB081A          MLA.W   R10, R0, R8, R1
  08042118  0AF21210          ADDW    R0, R10, #0x112
  0804211C  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  0804211E  0022              MOVS    R2, #0
  08042120  3146              MOV     R1, R6
  08042122  2846              MOV     R0, R5
  08042124  F8F756FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08042128  0AF2271B          ADDW    R11, R10, #0x127
  0804212C  0922              MOVS    R2, #9
  0804212E  5946              MOV     R1, R11
  08042130  0FF2A000          ADR.W   R0, asc_80421D4; "-------- "  ; XREF OUT: 0x080421D4:asc_80421D4
  08042134  FEF7CAFE          BL      sub_8040ECC  ; XREF OUT: 0x08040ECC:sub_8040ECC
  08042138  0028              CMP     R0, #0
  0804213A  0CBF              ITE EQ
  0804213C  0720              MOVEQ   R0, #7
  0804213E  0320              MOVNE   R0, #3
  08042140  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08042142  2078              LDRB    R0, [R4]
  08042144  1930              ADDS    R0, #0x19
  08042146  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042148  6078              LDRB    R0, [R4,#1]
  0804214A  801C              ADDS    R0, R0, #2
  0804214C  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  0804214E  8A20              MOVS    R0, #0x8A
  08042150  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042152  0020              MOVS    R0, #0
  08042154  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08042156  0920              MOVS    R0, #9
  08042158  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804215A  C6F804B0          STR.W   R11, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  0804215E  0197              STR     R7, [SP,#0x30+var_2C]
  08042160  CDF80090          STR.W   R9, [SP,#0x30+var_30]
  08042164  AB78              LDRB    R3, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042166  3246              MOV     R2, R6
  08042168  4146              MOV     R1, R8
  0804216A  0020              MOVS    R0, #0
  0804216C  FCF7C2F9          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08042170  3878              LDRB    R0, [R7]
  08042172  0090              STR     R0, [SP,#0x30+var_30]
  08042174  99F80030          LDRB.W  R3, [R9]
  08042178  0022              MOVS    R2, #0
  0804217A  3146              MOV     R1, R6
  0804217C  2846              MOV     R0, R5
  0804217E  F8F76EFA          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08042182  0022              MOVS    R2, #0
  08042184  3146              MOV     R1, R6
  08042186  0020              MOVS    R0, #0
  08042188  FEF78DF9          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0804218C  2078              LDRB    R0, [R4]
  0804218E  1930              ADDS    R0, #0x19
  08042190  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042192  6078              LDRB    R0, [R4,#1]
  08042194  0F30              ADDS    R0, #0xF
  08042196  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08042198  8A20              MOVS    R0, #0x8A
  0804219A  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804219C  0020              MOVS    R0, #0
  0804219E  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080421A0  1220              MOVS    R0, #0x12
  080421A2  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080421A4  0AF21510          ADDW    R0, R10, #0x115
  080421A8  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080421AA  0197              STR     R7, [SP,#0x30+var_2C]
  080421AC  CDF80090          STR.W   R9, [SP,#0x30+var_30]
  080421B0  AB78              LDRB    R3, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080421B2  3246              MOV     R2, R6
  080421B4  4146              MOV     R1, R8
  080421B6  0420              MOVS    R0, #4
  080421B8  FCF79CF9          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  080421BC  3878              LDRB    R0, [R7]
  080421BE  0090              STR     R0, [SP,#0x30+var_30]
  080421C0  99F80030          LDRB.W  R3, [R9]
  080421C4  0022              MOVS    R2, #0
  080421C6  3146              MOV     R1, R6
  080421C8  2846              MOV     R0, R5
loc_80421CA:
  ; XREF IN: 0x080410DC(Code_Near_Jump)
  080421CA  F8F748FA          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_80421CE:
  ; XREF IN: 0x08041A78(Code_Near_Jump), 0x08041B96(Code_Near_Jump), 0x08041C48(Code_Near_Jump), 0x08044DE6(Code_Near_Jump)
  080421CE  03B0              ADD     SP, SP, #0xC
  080421D0  BDE8F08F          POP.W   {R4-R11,PC}
