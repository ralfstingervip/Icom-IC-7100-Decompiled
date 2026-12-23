; ============================================================================
; Function: sub_80432BE
; Address:  0x080432BE - 0x080434A0 (size=482 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C578 (sub_803C1F4) [Code_Near_Call]
; Callees (6):
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x08004BA0 (sub_8004BA0) [Code_Near_Call]
;   -> 0x08042058 (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_80432BE:
  ; XREF IN: 0x0803C578(Code_Near_Call)
  080432BE  2DE9F24F          PUSH.W  {R1,R4-R11,LR}
  080432C2  84B0              SUB     SP, SP, #0x10
  080432C4  4E20              MOVS    R0, #0x4E ; 'N'
  080432C6  00FB02F7          MUL.W   R7, R0, R2
  080432CA  754E              LDR     R6, =unk_20001044  ; XREF OUT: 0x080434A0:off_80434A0, 0x20001044:unk_20001044
  080432CC  07EB060B          ADD.W   R11, R7, R6
  080432D0  DFF8B043          LDR.W   R4, =byte_20001F78  ; XREF OUT: 0x08043684:off_8043684, 0x20001F78:byte_20001F78
  080432D4  9BF81501          LDRB.W  R0, [R11,#0x115]
  080432D8  90B1              CBZ     R0, loc_8043300  ; XREF OUT: 0x08043300:loc_8043300
  080432DA  0878              LDRB    R0, [R1]
  080432DC  801C              ADDS    R0, R0, #2
  080432DE  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  080432E0  0498              LDR     R0, [SP,#0x38+var_28]
  080432E2  4078              LDRB    R0, [R0,#1]
  080432E4  C01C              ADDS    R0, R0, #3
  080432E6  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080432E8  0020              MOVS    R0, #0
  080432EA  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080432EC  E070              STRB    R0, [R4,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  080432EE  DFF81C1C          LDR.W   R1, =dword_20001F7C  ; XREF OUT: 0x08043F0C:off_8043F0C, 0x20001F7C:dword_20001F7C
  080432F2  DFF8240C          LDR.W   R0, =unk_804C25C  ; XREF OUT: 0x08043F18:off_8043F18, 0x0804C25C:unk_804C25C
  080432F6  0860              STR     R0, [R1]  ; XREF OUT: 0x20001F7C:dword_20001F7C
  080432F8  0122              MOVS    R2, #1
  080432FA  2046              MOV     R0, R4
  080432FC  F7F725FA          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_8043300:
  ; XREF IN: 0x080432D8(Code_Near_Jump)
  08043300  0498              LDR     R0, [SP,#0x38+var_28]
  08043302  0078              LDRB    R0, [R0]
  08043304  0A30              ADDS    R0, #0xA
  08043306  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043308  0498              LDR     R0, [SP,#0x38+var_28]
  0804330A  4078              LDRB    R0, [R0,#1]
  0804330C  801C              ADDS    R0, R0, #2
  0804330E  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043310  0C20              MOVS    R0, #0xC
  08043312  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08043314  DA4D              LDR     R5, =byte_20001F04  ; XREF OUT: 0x08043680:off_8043680, 0x20001F04:byte_20001F04
  08043316  0720              MOVS    R0, #7
  08043318  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F04:byte_20001F04
  0804331A  0020              MOVS    R0, #0
  0804331C  6872              STRB    R0, [R5,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  0804331E  0320              MOVS    R0, #3
  08043320  2872              STRB    R0, [R5,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08043322  0BF21210          ADDW    R0, R11, #0x112
  08043326  6860              STR     R0, [R5,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08043328  0022              MOVS    R2, #0
  0804332A  2946              MOV     R1, R5
  0804332C  2046              MOV     R0, R4
  0804332E  F7F751F9          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08043332  B819              ADDS    R0, R7, R6
  08043334  00F21610          ADDW    R0, R0, #0x116
  08043338  0021              MOVS    R1, #0
  0804333A  ADF80810          STRH.W  R1, [SP,#0x38+var_30]
  0804333E  0246              MOV     R2, R0
  08043340  4623              MOVS    R3, #0x46 ; 'F'
  08043342  DFF8049E          LDR.W   R9, =unk_20001B6C  ; XREF OUT: 0x08044148:off_8044148, 0x20001B6C:unk_20001B6C
loc_8043346:
  ; XREF IN: 0x080433BE(Code_Near_Jump)
  08043346  0F5C              LDRB    R7, [R1,R0]
  08043348  2A2F              CMP     R7, #0x2A ; '*'
  0804334A  2CD1              BNE     loc_80433A6  ; XREF OUT: 0x080433A6:loc_80433A6
  0804334C  9BF85C61          LDRB.W  R6, [R11,#0x15C]
  08043350  202E              CMP     R6, #0x20 ; ' '
  08043352  14D1              BNE     loc_804337E  ; XREF OUT: 0x0804337E:loc_804337E
  08043354  0BF1010C          ADD.W   R12, R11, #1
  08043358  4FF0030E          MOV.W   LR, #3
  0804335C  0126              MOVS    R6, #1
loc_804335E:
  ; XREF IN: 0x0804337A(Code_Near_Jump)
  0804335E  9CF85C71          LDRB.W  R7, [R12,#0x15C]
  08043362  01F80970          STRB.W  R7, [R1,R9]
  08043366  01EB0907          ADD.W   R7, R1, R9
  0804336A  87F84A60          STRB.W  R6, [R7,#0x4A]
  0804336E  491C              ADDS    R1, R1, #1
  08043370  C9B2              UXTB    R1, R1
  08043372  0CF1010C          ADD.W   R12, R12, #1
  08043376  BEF1010E          SUBS.W  LR, LR, #1
  0804337A  F0D1              BNE     loc_804335E  ; XREF OUT: 0x0804335E:loc_804335E
  0804337C  1DE0              B       loc_80433BA  ; XREF OUT: 0x080433BA:loc_80433BA
loc_804337E:
  ; XREF IN: 0x08043352(Code_Near_Jump)
  0804337E  DC46              MOV     R12, R11
  08043380  4FF0040E          MOV.W   LR, #4
  08043384  0126              MOVS    R6, #1
loc_8043386:
  ; XREF IN: 0x080433A2(Code_Near_Jump)
  08043386  9CF85C71          LDRB.W  R7, [R12,#0x15C]
  0804338A  01F80970          STRB.W  R7, [R1,R9]
  0804338E  01EB0907          ADD.W   R7, R1, R9
  08043392  87F84A60          STRB.W  R6, [R7,#0x4A]
  08043396  491C              ADDS    R1, R1, #1
  08043398  C9B2              UXTB    R1, R1
  0804339A  0CF1010C          ADD.W   R12, R12, #1
  0804339E  BEF1010E          SUBS.W  LR, LR, #1
  080433A2  F0D1              BNE     loc_8043386  ; XREF OUT: 0x08043386:loc_8043386
  080433A4  09E0              B       loc_80433BA  ; XREF OUT: 0x080433BA:loc_80433BA
loc_80433A6:
  ; XREF IN: 0x0804334A(Code_Near_Jump)
  080433A6  1778              LDRB    R7, [R2]
  080433A8  01F80970          STRB.W  R7, [R1,R9]
  080433AC  01EB0907          ADD.W   R7, R1, R9
  080433B0  0026              MOVS    R6, #0
  080433B2  87F84A60          STRB.W  R6, [R7,#0x4A]
  080433B6  491C              ADDS    R1, R1, #1
  080433B8  C9B2              UXTB    R1, R1
loc_80433BA:
  ; XREF IN: 0x0804337C(Code_Near_Jump), 0x080433A4(Code_Near_Jump)
  080433BA  521C              ADDS    R2, R2, #1
  080433BC  5B1E              SUBS    R3, R3, #1
  080433BE  C2D1              BNE     loc_8043346  ; XREF OUT: 0x08043346:loc_8043346
  080433C0  0498              LDR     R0, [SP,#0x38+var_28]
  080433C2  0078              LDRB    R0, [R0]
  080433C4  1E30              ADDS    R0, #0x1E
  080433C6  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  080433C8  0498              LDR     R0, [SP,#0x38+var_28]
  080433CA  4078              LDRB    R0, [R0,#1]
  080433CC  801C              ADDS    R0, R0, #2
  080433CE  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080433D0  8420              MOVS    R0, #0x84
  080433D2  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080433D4  0C20              MOVS    R0, #0xC
  080433D6  E070              STRB    R0, [R4,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  080433D8  0320              MOVS    R0, #3
  080433DA  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F04:byte_20001F04
  080433DC  0020              MOVS    R0, #0
  080433DE  6872              STRB    R0, [R5,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080433E0  CB46              MOV     R11, R9
  080433E2  8046              MOV     R8, R0
  080433E4  4A26              MOVS    R6, #0x4A ; 'J'
  080433E6  4FF0020A          MOV.W   R10, #2
loc_80433EA:
  ; XREF IN: 0x0804349A(Code_Near_Jump)
  080433EA  02A8              ADD     R0, SP, #0x38+var_30
  080433EC  0090              STR     R0, [SP,#0x38+var_38]
  080433EE  A378              LDRB    R3, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080433F0  4A22              MOVS    R2, #0x4A ; 'J'
  080433F2  5946              MOV     R1, R11
  080433F4  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001F04:byte_20001F04
  080433F6  ECF7C7FC          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  080433FA  9DF80800          LDRB.W  R0, [SP,#0x38+var_30]
  080433FE  F6B2              UXTB    R6, R6
  08043400  8642              CMP     R6, R0
  08043402  98BF              IT LS
  08043404  3046              MOVLS   R0, R6
  08043406  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0804340A  0027              MOVS    R7, #0
  0804340C  9DF80800          LDRB.W  R0, [SP,#0x38+var_30]
  08043410  0128              CMP     R0, #1
  08043412  30DB              BLT     loc_8043476  ; XREF OUT: 0x08043476:loc_8043476
loc_8043414:
  ; XREF IN: 0x08043474(Code_Near_Jump)
  08043414  17F80B00          LDRB.W  R0, [R7,R11]
  08043418  8DF80900          STRB.W  R0, [SP,#0x38+var_30+1]
  0804341C  0020              MOVS    R0, #0
  0804341E  0090              STR     R0, [SP,#0x38+var_38]
  08043420  0023              MOVS    R3, #0
  08043422  0122              MOVS    R2, #1
  08043424  0DF10901          ADD.W   R1, SP, #0x38+var_30+1
  08043428  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001F04:byte_20001F04
  0804342A  ECF7ADFC          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0804342E  0246              MOV     R2, R0
  08043430  6178              LDRB    R1, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043432  08EB0700          ADD.W   R0, R8, R7
  08043436  4844              ADD     R0, R9
  08043438  90F84A00          LDRB.W  R0, [R0,#0x4A]
  0804343C  58B1              CBZ     R0, loc_8043456  ; XREF OUT: 0x08043456:loc_8043456
  0804343E  0120              MOVS    R0, #1
  08043440  0090              STR     R0, [SP,#0x38+var_38]
  08043442  E378              LDRB    R3, [R4,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08043444  D2B2              UXTB    R2, R2
  08043446  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  08043448  ECF7CEFB          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0804344C  0120              MOVS    R0, #(byte_20001F79 - 0x20001F78)  ; XREF OUT: 0x20001F79:byte_20001F79
  0804344E  0190              STR     R0, [SP,#0x38+var_34]
  08043450  2056              LDRSB   R0, [R4,R0]; byte_20001F79  ; XREF OUT: 0x20001F79:byte_20001F79
  08043452  0090              STR     R0, [SP,#0x38+var_38]
  08043454  02E0              B       loc_804345C  ; XREF OUT: 0x0804345C:loc_804345C
loc_8043456:
  ; XREF IN: 0x0804343C(Code_Near_Jump)
  08043456  0190              STR     R0, [SP,#0x38+var_34]
  08043458  49B2              SXTB    R1, R1
  0804345A  0091              STR     R1, [SP,#0x38+var_38]
loc_804345C:
  ; XREF IN: 0x08043454(Code_Near_Jump)
  0804345C  2346              MOV     R3, R4
  0804345E  0122              MOVS    R2, #1
  08043460  0DF10901          ADD.W   R1, SP, #0x38+var_30+1
  08043464  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001F04:byte_20001F04
  08043466  C1F79BFB          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  0804346A  781C              ADDS    R0, R7, #1
  0804346C  C7B2              UXTB    R7, R0
  0804346E  9DF80800          LDRB.W  R0, [SP,#0x38+var_30]
  08043472  8742              CMP     R7, R0
  08043474  CEDB              BLT     loc_8043414  ; XREF OUT: 0x08043414:loc_8043414
loc_8043476:
  ; XREF IN: 0x08043412(Code_Near_Jump)
  08043476  0498              LDR     R0, [SP,#0x38+var_28]
  08043478  0078              LDRB    R0, [R0]
  0804347A  1E30              ADDS    R0, #0x1E
  0804347C  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804347E  6078              LDRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043480  E178              LDRB    R1, [R4,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08043482  491C              ADDS    R1, R1, #1
  08043484  0818              ADDS    R0, R1, R0
  08043486  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08043488  9DF80800          LDRB.W  R0, [SP,#0x38+var_30]
  0804348C  8344              ADD     R11, R0
  0804348E  8044              ADD     R8, R0
  08043490  5FFA88F8          UXTB.W  R8, R8
  08043494  361A              SUBS    R6, R6, R0
  08043496  BAF1010A          SUBS.W  R10, R10, #1
  0804349A  A6D1              BNE     loc_80433EA  ; XREF OUT: 0x080433EA:loc_80433EA
  0804349C  FEF7DCBD          B.W     loc_8042058  ; XREF OUT: 0x08042058:loc_8042058
