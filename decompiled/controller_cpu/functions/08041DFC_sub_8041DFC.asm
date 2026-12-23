; ============================================================================
; Function: sub_8041DFC
; Address:  0x08041DFC - 0x08041E90 (size=148 bytes, chunks=1)
; Callers (3):
;   <- 0x0803C43C (sub_803C1F4) [Code_Near_Call]
;   <- 0x0804192C (sub_8041890) [Code_Near_Jump]
;   <- 0x080432BA (sub_8043126) [Code_Near_Jump]
; Callees (3):
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
; ============================================================================

sub_8041DFC:
  ; XREF IN: 0x0803C43C(Code_Near_Call)
  08041DFC  2DE9FC47          PUSH.W  {R2-R10,LR}
  08041E00  0C46              MOV     R4, R1
  08041E02  9046              MOV     R8, R2
  08041E04  9946              MOV     R9, R3
  08041E06  0A9F              LDR     R7, [SP,#0x28+arg_0]
  08041E08  DFF83C5B          LDR.W   R5, =byte_20001F78  ; XREF OUT: 0x08042948:off_8042948, 0x20001F78:byte_20001F78
  08041E0C  2078              LDRB    R0, [R4]
  08041E0E  C01D              ADDS    R0, R0, #7
  08041E10  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08041E12  6078              LDRB    R0, [R4,#1]
  08041E14  0930              ADDS    R0, #9
  08041E16  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08041E18  0C20              MOVS    R0, #0xC
  08041E1A  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041E1C  DFF8246B          LDR.W   R6, =byte_20001F04  ; XREF OUT: 0x08042944:off_8042944, 0x20001F04:byte_20001F04
  08041E20  0720              MOVS    R0, #7
  08041E22  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08041E24  0020              MOVS    R0, #0
  08041E26  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041E28  0220              MOVS    R0, #2
  08041E2A  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041E2C  4E20              MOVS    R0, #0x4E ; 'N'
  08041E2E  DFF86014          LDR.W   R1, =unk_20001044  ; XREF OUT: 0x08042290:off_8042290, 0x20001044:unk_20001044
  08041E32  00FB081A          MLA.W   R10, R0, R8, R1
  08041E36  0AF21210          ADDW    R0, R10, #0x112
  08041E3A  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08041E3C  0022              MOVS    R2, #0
  08041E3E  3146              MOV     R1, R6
  08041E40  2846              MOV     R0, R5
  08041E42  F8F7C7FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08041E46  2078              LDRB    R0, [R4]
  08041E48  1530              ADDS    R0, #0x15
  08041E4A  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08041E4C  6078              LDRB    R0, [R4,#1]
  08041E4E  0930              ADDS    R0, #9
  08041E50  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08041E52  8A20              MOVS    R0, #0x8A
  08041E54  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041E56  0320              MOVS    R0, #3
  08041E58  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08041E5A  0020              MOVS    R0, #0
  08041E5C  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041E5E  0D20              MOVS    R0, #0xD
  08041E60  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041E62  0AF21410          ADDW    R0, R10, #0x114
loc_8041E66:
  ; XREF IN: 0x0804192C(Code_Near_Jump)
  08041E66  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08041E68  0197              STR     R7, [SP,#0x28+var_24]
  08041E6A  CDF80090          STR.W   R9, [SP,#0x28+var_28]
  08041E6E  AB78              LDRB    R3, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041E70  3246              MOV     R2, R6
  08041E72  4146              MOV     R1, R8
  08041E74  0020              MOVS    R0, #0
  08041E76  FCF73DFB          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08041E7A  3878              LDRB    R0, [R7]
  08041E7C  0090              STR     R0, [SP,#0x28+var_28]
  08041E7E  99F80030          LDRB.W  R3, [R9]
loc_8041E82:
  ; XREF IN: 0x080432BA(Code_Near_Jump)
  08041E82  0022              MOVS    R2, #0
  08041E84  3146              MOV     R1, R6
  08041E86  2846              MOV     R0, R5
  08041E88  F8F7E9FB          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08041E8C  BDE8F387          POP.W   {R0,R1,R4-R10,PC}
