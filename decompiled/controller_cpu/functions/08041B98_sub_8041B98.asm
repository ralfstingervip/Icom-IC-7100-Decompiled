; ============================================================================
; Function: sub_8041B98
; Address:  0x08041B98 - 0x08041C4A (size=178 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C410 (sub_803C1F4) [Code_Near_Call]
; Callees (6):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x080438E8 (sub_8043764) [Code_Near_Jump]
;   -> 0x080421CE (sub_80420DE) [Code_Near_Jump]
; ============================================================================

sub_8041B98:
  ; XREF IN: 0x0803C410(Code_Near_Call)
  08041B98  2DE9F04F          PUSH.W  {R4-R11,LR}
  08041B9C  83B0              SUB     SP, SP, #0xC
  08041B9E  0C46              MOV     R4, R1
  08041BA0  9046              MOV     R8, R2
  08041BA2  9946              MOV     R9, R3
  08041BA4  0C9F              LDR     R7, [SP,#0x30+arg_0]
  08041BA6  294D              LDR     R5, =byte_20001F78  ; XREF OUT: 0x08041C4C:off_8041C4C, 0x20001F78:byte_20001F78
  08041BA8  2078              LDRB    R0, [R4]
  08041BAA  401D              ADDS    R0, R0, #5
  08041BAC  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08041BAE  6078              LDRB    R0, [R4,#1]
  08041BB0  801C              ADDS    R0, R0, #2
  08041BB2  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08041BB4  9820              MOVS    R0, #0x98
  08041BB6  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041BB8  254E              LDR     R6, =byte_20001F04  ; XREF OUT: 0x08041C50:off_8041C50, 0x20001F04:byte_20001F04
  08041BBA  0020              MOVS    R0, #0
  08041BBC  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041BBE  4E20              MOVS    R0, #0x4E ; 'N'
  08041BC0  DFF8001A          LDR.W   R1, =unk_20001044  ; XREF OUT: 0x080425C4:off_80425C4, 0x20001044:unk_20001044
  08041BC4  00FB081A          MLA.W   R10, R0, R8, R1
  08041BC8  9AF81201          LDRB.W  R0, [R10,#0x112]
  08041BCC  0128              CMP     R0, #1
  08041BCE  05D1              BNE     loc_8041BDC  ; XREF OUT: 0x08041BDC:loc_8041BDC
  08041BD0  0320              MOVS    R0, #3
  08041BD2  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08041BD4  0AF2231B          ADDW    R11, R10, #0x123
  08041BD8  0821              MOVS    R1, #8
  08041BDA  07E0              B       loc_8041BEC  ; XREF OUT: 0x08041BEC:loc_8041BEC
loc_8041BDC:
  ; XREF IN: 0x08041BCE(Code_Near_Jump)
  08041BDC  0022              MOVS    R2, #0
  08041BDE  3146              MOV     R1, R6
  08041BE0  0020              MOVS    R0, #0
  08041BE2  FEF760FC          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08041BE6  0AF2131B          ADDW    R11, R10, #0x113
  08041BEA  1021              MOVS    R1, #0x10
loc_8041BEC:
  ; XREF IN: 0x08041BDA(Code_Near_Jump)
  08041BEC  5846              MOV     R0, R11
  08041BEE  EEF79BF8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08041BF2  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041BF4  C6F804B0          STR.W   R11, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08041BF8  0197              STR     R7, [SP,#0x30+var_2C]
  08041BFA  CDF80090          STR.W   R9, [SP,#0x30+var_30]
  08041BFE  AB78              LDRB    R3, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041C00  3246              MOV     R2, R6
  08041C02  4146              MOV     R1, R8
  08041C04  0020              MOVS    R0, #0
  08041C06  FCF775FC          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08041C0A  3878              LDRB    R0, [R7]
  08041C0C  0090              STR     R0, [SP,#0x30+var_30]
  08041C0E  99F80030          LDRB.W  R3, [R9]
  08041C12  0022              MOVS    R2, #0
  08041C14  3146              MOV     R1, R6
  08041C16  2846              MOV     R0, R5
  08041C18  F8F721FD          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08041C1C  9AF81201          LDRB.W  R0, [R10,#0x112]
  08041C20  0128              CMP     R0, #1
  08041C22  11D0              BEQ     loc_8041C48  ; XREF OUT: 0x08041C48:loc_8041C48
  08041C24  2078              LDRB    R0, [R4]
  08041C26  5130              ADDS    R0, #0x51 ; 'Q'
  08041C28  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08041C2A  6078              LDRB    R0, [R4,#1]
  08041C2C  1230              ADDS    R0, #0x12
  08041C2E  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08041C30  3020              MOVS    R0, #0x30 ; '0'
  08041C32  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041C34  0120              MOVS    R0, #1
  08041C36  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08041C38  0020              MOVS    R0, #0
  08041C3A  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041C3C  0820              MOVS    R0, #8
  08041C3E  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041C40  0AF22310          ADDW    R0, R10, #0x123
  08041C44  01F050BE          B.W     loc_80438E8  ; XREF OUT: 0x080438E8:loc_80438E8
loc_8041C48:
  ; XREF IN: 0x08041C22(Code_Near_Jump)
  08041C48  C1E2              B       loc_80421CE  ; XREF OUT: 0x080421CE:loc_80421CE
