; ============================================================================
; Function: sub_8041A7A
; Address:  0x08041A7A - 0x08041B98 (size=286 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C3FC (sub_803C1F4) [Code_Near_Call]
; Callees (8):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802E524 (sub_802E524) [Code_Near_Call]
;   -> 0x080438E8 (sub_8043764) [Code_Near_Jump]
;   -> 0x080421CE (sub_80420DE) [Code_Near_Jump]
; ============================================================================

sub_8041A7A:
  ; XREF IN: 0x0803C3FC(Code_Near_Call)
  08041A7A  2DE9F04F          PUSH.W  {R4-R11,LR}
  08041A7E  83B0              SUB     SP, SP, #0xC
  08041A80  0C46              MOV     R4, R1
  08041A82  9046              MOV     R8, R2
  08041A84  9946              MOV     R9, R3
  08041A86  0C9F              LDR     R7, [SP,#0x30+arg_0]
  08041A88  704D              LDR     R5, =byte_20001F78  ; XREF OUT: 0x08041C4C:off_8041C4C, 0x20001F78:byte_20001F78
  08041A8A  2078              LDRB    R0, [R4]
  08041A8C  401D              ADDS    R0, R0, #5
  08041A8E  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08041A90  6078              LDRB    R0, [R4,#1]
  08041A92  801C              ADDS    R0, R0, #2
  08041A94  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08041A96  9820              MOVS    R0, #0x98
  08041A98  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041A9A  6D4E              LDR     R6, =byte_20001F04  ; XREF OUT: 0x08041C50:off_8041C50, 0x20001F04:byte_20001F04
  08041A9C  0020              MOVS    R0, #0
  08041A9E  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041AA0  4E20              MOVS    R0, #0x4E ; 'N'
  08041AA2  DFF8201B          LDR.W   R1, =unk_20001044  ; XREF OUT: 0x080425C4:off_80425C4, 0x20001044:unk_20001044
  08041AA6  00FB081A          MLA.W   R10, R0, R8, R1
  08041AAA  9AF81201          LDRB.W  R0, [R10,#0x112]
  08041AAE  0128              CMP     R0, #1
  08041AB0  05D1              BNE     loc_8041ABE  ; XREF OUT: 0x08041ABE:loc_8041ABE
  08041AB2  0320              MOVS    R0, #3
  08041AB4  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08041AB6  0AF2251B          ADDW    R11, R10, #0x125
  08041ABA  0D21              MOVS    R1, #0xD
  08041ABC  07E0              B       loc_8041ACE  ; XREF OUT: 0x08041ACE:loc_8041ACE
loc_8041ABE:
  ; XREF IN: 0x08041AB0(Code_Near_Jump)
  08041ABE  0022              MOVS    R2, #0
  08041AC0  3146              MOV     R1, R6
  08041AC2  0020              MOVS    R0, #0
  08041AC4  FEF7EFFC          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08041AC8  0AF2131B          ADDW    R11, R10, #0x113
  08041ACC  1221              MOVS    R1, #0x12
loc_8041ACE:
  ; XREF IN: 0x08041ABC(Code_Near_Jump)
  08041ACE  5846              MOV     R0, R11
  08041AD0  EEF72AF9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08041AD4  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041AD6  C6F804B0          STR.W   R11, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08041ADA  0197              STR     R7, [SP,#0x30+var_2C]
  08041ADC  CDF80090          STR.W   R9, [SP,#0x30+var_30]
  08041AE0  AB78              LDRB    R3, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041AE2  3246              MOV     R2, R6
  08041AE4  4146              MOV     R1, R8
  08041AE6  0020              MOVS    R0, #0
  08041AE8  FCF704FD          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08041AEC  3878              LDRB    R0, [R7]
  08041AEE  0090              STR     R0, [SP,#0x30+var_30]
  08041AF0  99F80030          LDRB.W  R3, [R9]
  08041AF4  0022              MOVS    R2, #0
  08041AF6  3146              MOV     R1, R6
  08041AF8  2846              MOV     R0, R5
  08041AFA  F8F7B0FD          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08041AFE  9AF81201          LDRB.W  R0, [R10,#0x112]
  08041B02  0128              CMP     R0, #1
  08041B04  15D0              BEQ     loc_8041B32  ; XREF OUT: 0x08041B32:loc_8041B32
  08041B06  2078              LDRB    R0, [R4]
  08041B08  0B30              ADDS    R0, #0xB
  08041B0A  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08041B0C  6078              LDRB    R0, [R4,#1]
  08041B0E  1230              ADDS    R0, #0x12
  08041B10  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08041B12  3020              MOVS    R0, #0x30 ; '0'
  08041B14  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041B16  0120              MOVS    R0, #1
  08041B18  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08041B1A  0020              MOVS    R0, #0
  08041B1C  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041B1E  0D20              MOVS    R0, #0xD
  08041B20  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041B22  0AF22510          ADDW    R0, R10, #0x125
  08041B26  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08041B28  0022              MOVS    R2, #0
  08041B2A  3146              MOV     R1, R6
  08041B2C  2846              MOV     R0, R5
  08041B2E  F8F751FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_8041B32:
  ; XREF IN: 0x08041B04(Code_Near_Jump)
  08041B32  9AF83201          LDRB.W  R0, [R10,#0x132]
  08041B36  70B3              CBZ     R0, loc_8041B96  ; XREF OUT: 0x08041B96:loc_8041B96
  08041B38  0022              MOVS    R2, #0
  08041B3A  0023              MOVS    R3, #0
  08041B3C  0AF23210          ADDW    R0, R10, #0x132
  08041B40  4178              LDRB    R1, [R0,#1]
  08041B42  0129              CMP     R1, #1
  08041B44  05D0              BEQ     loc_8041B52  ; XREF OUT: 0x08041B52:loc_8041B52
  08041B46  0229              CMP     R1, #2
  08041B48  02BF              ITTT EQ
  08041B4A  8078              LDRBEQ  R0, [R0,#2]
  08041B4C  421C              ADDEQ   R2, R0, #1
  08041B4E  0123              MOVEQ   R3, #1
  08041B50  01E0              B       loc_8041B56  ; XREF OUT: 0x08041B56:loc_8041B56
loc_8041B52:
  ; XREF IN: 0x08041B44(Code_Near_Jump)
  08041B52  8078              LDRB    R0, [R0,#2]
  08041B54  421C              ADDS    R2, R0, #1
loc_8041B56:
  ; XREF IN: 0x08041B50(Code_Near_Jump)
  08041B56  2078              LDRB    R0, [R4]
  08041B58  7130              ADDS    R0, #0x71 ; 'q'
  08041B5A  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08041B5C  6178              LDRB    R1, [R4,#1]
  08041B5E  0F31              ADDS    R1, #0xF
  08041B60  6970              STRB    R1, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08041B62  0193              STR     R3, [SP,#0x30+var_2C]
  08041B64  0123              MOVS    R3, #1
  08041B66  0093              STR     R3, [SP,#0x30+var_30]
  08041B68  0223              MOVS    R3, #2
  08041B6A  D2B2              UXTB    R2, R2
  08041B6C  C9B2              UXTB    R1, R1
  08041B6E  C0B2              UXTB    R0, R0
  08041B70  ECF7D8FC          BL      sub_802E524  ; XREF OUT: 0x0802E524:sub_802E524
  08041B74  2078              LDRB    R0, [R4]
  08041B76  8038              SUBS    R0, #0x80
  08041B78  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08041B7A  6078              LDRB    R0, [R4,#1]
  08041B7C  1130              ADDS    R0, #0x11
  08041B7E  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08041B80  1F20              MOVS    R0, #0x1F
  08041B82  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041B84  0220              MOVS    R0, #2
  08041B86  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08041B88  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041B8A  0520              MOVS    R0, #5
  08041B8C  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041B8E  0AF23510          ADDW    R0, R10, #0x135
  08041B92  01F0A9BE          B.W     loc_80438E8  ; XREF OUT: 0x080438E8:loc_80438E8
loc_8041B96:
  ; XREF IN: 0x08041B36(Code_Near_Jump)
  08041B96  1AE3              B       loc_80421CE  ; XREF OUT: 0x080421CE:loc_80421CE
