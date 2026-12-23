; ============================================================================
; Function: sub_8043126
; Address:  0x08043126 - 0x080432BE (size=408 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C56C (sub_803C1F4) [Code_Near_Call]
; Callees (6):
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
;   -> 0x0803C078 (sub_803C078) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x08041E82 (sub_8041DFC) [Code_Near_Jump]
; ============================================================================

sub_8043126:
  ; XREF IN: 0x0803C56C(Code_Near_Call)
  08043126  2DE9FC47          PUSH.W  {R2-R10,LR}
  0804312A  0C46              MOV     R4, R1
  0804312C  9146              MOV     R9, R2
  0804312E  9A46              MOV     R10, R3
  08043130  0A9F              LDR     R7, [SP,#0x28+arg_0]
  08043132  4E20              MOVS    R0, #0x4E ; 'N'
  08043134  DA49              LDR     R1, =unk_20001044  ; XREF OUT: 0x080434A0:off_80434A0, 0x20001044:unk_20001044
  08043136  00FB0918          MLA.W   R8, R0, R9, R1
  0804313A  98F81421          LDRB.W  R2, [R8,#0x114]
  0804313E  2078              LDRB    R0, [R4]
  08043140  DFF84055          LDR.W   R5, =byte_20001F78  ; XREF OUT: 0x08043684:off_8043684, 0x20001F78:byte_20001F78
  08043144  62BB              CBNZ    R2, loc_80431A0  ; XREF OUT: 0x080431A0:loc_80431A0
  08043146  801C              ADDS    R0, R0, #2
  08043148  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804314A  6078              LDRB    R0, [R4,#1]
  0804314C  401C              ADDS    R0, R0, #1
  0804314E  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043150  0C20              MOVS    R0, #0xC
  08043152  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043154  DFF82865          LDR.W   R6, =byte_20001F04  ; XREF OUT: 0x08043680:off_8043680, 0x20001F04:byte_20001F04
  08043158  0720              MOVS    R0, #7
  0804315A  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  0804315C  0020              MOVS    R0, #0
  0804315E  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08043160  0220              MOVS    R0, #2
  08043162  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043164  08F21210          ADDW    R0, R8, #0x112
  08043168  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  0804316A  3146              MOV     R1, R6
  0804316C  2846              MOV     R0, R5
  0804316E  F7F731FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08043172  98F81501          LDRB.W  R0, [R8,#0x115]
  08043176  0028              CMP     R0, #0
  08043178  3CD0              BEQ     loc_80431F4  ; XREF OUT: 0x080431F4:loc_80431F4
  0804317A  2078              LDRB    R0, [R4]
  0804317C  401D              ADDS    R0, R0, #5
  0804317E  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043180  6078              LDRB    R0, [R4,#1]
  08043182  1030              ADDS    R0, #0x10
  08043184  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043186  0020              MOVS    R0, #0
  08043188  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804318A  E870              STRB    R0, [R5,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  0804318C  DFF87C1D          LDR.W   R1, =dword_20001F7C  ; XREF OUT: 0x08043F0C:off_8043F0C, 0x20001F7C:dword_20001F7C
  08043190  DFF87C0D          LDR.W   R0, =unk_804C3E4  ; XREF OUT: 0x08043F10:off_8043F10, 0x0804C3E4:unk_804C3E4
  08043194  0860              STR     R0, [R1]  ; XREF OUT: 0x20001F7C:dword_20001F7C
  08043196  0022              MOVS    R2, #0
  08043198  2846              MOV     R0, R5
  0804319A  F7F7D6FA          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0804319E  29E0              B       loc_80431F4  ; XREF OUT: 0x080431F4:loc_80431F4
loc_80431A0:
  ; XREF IN: 0x08043144(Code_Near_Jump)
  080431A0  401C              ADDS    R0, R0, #1
  080431A2  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  080431A4  6178              LDRB    R1, [R4,#1]
  080431A6  891C              ADDS    R1, R1, #2
  080431A8  6970              STRB    R1, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080431AA  531E              SUBS    R3, R2, #1
  080431AC  012B              CMP     R3, #1
  080431AE  09D8              BHI     loc_80431C4  ; XREF OUT: 0x080431C4:loc_80431C4
  080431B0  0023              MOVS    R3, #0
  080431B2  DFF8606D          LDR.W   R6, =unk_804D2C8  ; XREF OUT: 0x08043F14:off_8043F14, 0x0804D2C8:unk_804D2C8
  080431B6  06EBC202          ADD.W   R2, R6, R2,LSL#3
  080431BA  083A              SUBS    R2, #8
  080431BC  C9B2              UXTB    R1, R1
  080431BE  C0B2              UXTB    R0, R0
  080431C0  F8F75AFF          BL      sub_803C078  ; XREF OUT: 0x0803C078:sub_803C078
loc_80431C4:
  ; XREF IN: 0x080431AE(Code_Near_Jump)
  080431C4  2078              LDRB    R0, [R4]
  080431C6  801C              ADDS    R0, R0, #2
  080431C8  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  080431CA  6078              LDRB    R0, [R4,#1]
  080431CC  0930              ADDS    R0, #9
  080431CE  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080431D0  0C20              MOVS    R0, #0xC
  080431D2  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080431D4  DFF8A864          LDR.W   R6, =byte_20001F04  ; XREF OUT: 0x08043680:off_8043680, 0x20001F04:byte_20001F04
  080431D8  0720              MOVS    R0, #7
  080431DA  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  080431DC  0020              MOVS    R0, #0
  080431DE  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080431E0  0220              MOVS    R0, #2
  080431E2  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080431E4  08F21210          ADDW    R0, R8, #0x112
  080431E8  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080431EA  0022              MOVS    R2, #0
  080431EC  3146              MOV     R1, R6
  080431EE  2846              MOV     R0, R5
  080431F0  F7F7F0F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_80431F4:
  ; XREF IN: 0x08043178(Code_Near_Jump), 0x0804319E(Code_Near_Jump)
  080431F4  2078              LDRB    R0, [R4]
  080431F6  1930              ADDS    R0, #0x19
  080431F8  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  080431FA  6078              LDRB    R0, [R4,#1]
  080431FC  401C              ADDS    R0, R0, #1
  080431FE  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043200  3C20              MOVS    R0, #0x3C ; '<'
  08043202  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043204  0720              MOVS    R0, #7
  08043206  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08043208  0020              MOVS    R0, #0
  0804320A  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  0804320C  0A20              MOVS    R0, #0xA
  0804320E  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043210  08F21610          ADDW    R0, R8, #0x116
  08043214  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08043216  0022              MOVS    R2, #0
  08043218  3146              MOV     R1, R6
  0804321A  2846              MOV     R0, R5
  0804321C  F7F7DAF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08043220  2078              LDRB    R0, [R4]
  08043222  5D30              ADDS    R0, #0x5D ; ']'
  08043224  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043226  6078              LDRB    R0, [R4,#1]
  08043228  801C              ADDS    R0, R0, #2
  0804322A  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  0804322C  2420              MOVS    R0, #0x24 ; '$'
  0804322E  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043230  0220              MOVS    R0, #2
  08043232  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08043234  0020              MOVS    R0, #0
  08043236  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08043238  0620              MOVS    R0, #6
  0804323A  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804323C  08F22010          ADDW    R0, R8, #0x120
  08043240  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08043242  0022              MOVS    R2, #0
  08043244  3146              MOV     R1, R6
  08043246  2846              MOV     R0, R5
  08043248  F7F7C4F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0804324C  2078              LDRB    R0, [R4]
  0804324E  7838              SUBS    R0, #0x78 ; 'x'
  08043250  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043252  6078              LDRB    R0, [R4,#1]
  08043254  801C              ADDS    R0, R0, #2
  08043256  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043258  1920              MOVS    R0, #0x19
  0804325A  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804325C  0220              MOVS    R0, #2
  0804325E  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08043260  0020              MOVS    R0, #0
  08043262  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08043264  0520              MOVS    R0, #5
  08043266  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043268  08F22610          ADDW    R0, R8, #0x126
  0804326C  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  0804326E  0022              MOVS    R2, #0
  08043270  3146              MOV     R1, R6
  08043272  2846              MOV     R0, R5
  08043274  F7F7AEF9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08043278  2078              LDRB    R0, [R4]
  0804327A  1730              ADDS    R0, #0x17
  0804327C  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804327E  6078              LDRB    R0, [R4,#1]
  08043280  0E30              ADDS    R0, #0xE
  08043282  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043284  8A20              MOVS    R0, #0x8A
  08043286  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043288  0022              MOVS    R2, #0
  0804328A  3146              MOV     R1, R6
  0804328C  0020              MOVS    R0, #0
  0804328E  FDF70AF9          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08043292  0020              MOVS    R0, #0
  08043294  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08043296  1020              MOVS    R0, #0x10
  08043298  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804329A  08F22B10          ADDW    R0, R8, #0x12B
  0804329E  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080432A0  0197              STR     R7, [SP,#0x28+var_24]
  080432A2  CDF800A0          STR.W   R10, [SP,#0x28+var_28]
  080432A6  AB78              LDRB    R3, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080432A8  3246              MOV     R2, R6
  080432AA  4946              MOV     R1, R9
  080432AC  0420              MOVS    R0, #4
  080432AE  FBF721F9          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  080432B2  3878              LDRB    R0, [R7]
  080432B4  0090              STR     R0, [SP,#0x28+var_28]
  080432B6  9AF80030          LDRB.W  R3, [R10]
  080432BA  FEF7E2BD          B.W     loc_8041E82  ; XREF OUT: 0x08041E82:loc_8041E82
