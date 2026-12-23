; ============================================================================
; Function: sub_804192E
; Address:  0x0804192E - 0x08041A7A (size=332 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C3E8 (sub_803C1F4) [Code_Near_Call]
; Callees (8):
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x080438E8 (sub_8043764) [Code_Near_Jump]
;   -> 0x080421CE (sub_80420DE) [Code_Near_Jump]
; ============================================================================

sub_804192E:
  ; XREF IN: 0x0803C3E8(Code_Near_Call)
  0804192E  2DE9F04F          PUSH.W  {R4-R11,LR}
  08041932  83B0              SUB     SP, SP, #0xC
  08041934  0C46              MOV     R4, R1
  08041936  9146              MOV     R9, R2
  08041938  9A46              MOV     R10, R3
  0804193A  0C9F              LDR     R7, [SP,#0x30+arg_0]
  0804193C  4E20              MOVS    R0, #0x4E ; 'N'
  0804193E  DFF85019          LDR.W   R1, =unk_20001044  ; XREF OUT: 0x08042290:off_8042290, 0x20001044:unk_20001044
  08041942  00FB0918          MLA.W   R8, R0, R9, R1
  08041946  C14D              LDR     R5, =byte_20001F78  ; XREF OUT: 0x08041C4C:off_8041C4C, 0x20001F78:byte_20001F78
  08041948  98F83F01          LDRB.W  R0, [R8,#0x13F]
  0804194C  98B1              CBZ     R0, loc_8041976  ; XREF OUT: 0x08041976:loc_8041976
  0804194E  2078              LDRB    R0, [R4]
  08041950  7438              SUBS    R0, #0x74 ; 't'
  08041952  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08041954  6078              LDRB    R0, [R4,#1]
  08041956  001D              ADDS    R0, R0, #4
  08041958  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  0804195A  0020              MOVS    R0, #0
  0804195C  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804195E  E870              STRB    R0, [R5,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08041960  DFF88C14          LDR.W   R1, =dword_20001F7C  ; XREF OUT: 0x08041DF0:off_8041DF0, 0x20001F7C:dword_20001F7C
  08041964  DFF8580C          LDR.W   R0, =unk_804CD24  ; XREF OUT: 0x080425C0:off_80425C0, 0x0804CD24:unk_804CD24
  08041968  0860              STR     R0, [R1]  ; XREF OUT: 0x20001F7C:dword_20001F7C
  0804196A  0022              MOVS    R2, #0
  0804196C  2846              MOV     R0, R5
  0804196E  F8F7ECFE          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  08041972  8420              MOVS    R0, #0x84
  08041974  00E0              B       loc_8041978  ; XREF OUT: 0x08041978:loc_8041978
loc_8041976:
  ; XREF IN: 0x0804194C(Code_Near_Jump)
  08041976  9C20              MOVS    R0, #0x9C
loc_8041978:
  ; XREF IN: 0x08041974(Code_Near_Jump)
  08041978  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804197A  2078              LDRB    R0, [R4]
  0804197C  401D              ADDS    R0, R0, #5
  0804197E  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08041980  6078              LDRB    R0, [R4,#1]
  08041982  801C              ADDS    R0, R0, #2
  08041984  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08041986  B24E              LDR     R6, =byte_20001F04  ; XREF OUT: 0x08041C50:off_8041C50, 0x20001F04:byte_20001F04
  08041988  0020              MOVS    R0, #0
  0804198A  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  0804198C  98F81201          LDRB.W  R0, [R8,#0x112]
  08041990  0128              CMP     R0, #1
  08041992  02D0              BEQ     loc_804199A  ; XREF OUT: 0x0804199A:loc_804199A
  08041994  0228              CMP     R0, #2
  08041996  06D0              BEQ     loc_80419A6  ; XREF OUT: 0x080419A6:loc_80419A6
  08041998  0BE0              B       loc_80419B2  ; XREF OUT: 0x080419B2:loc_80419B2
loc_804199A:
  ; XREF IN: 0x08041992(Code_Near_Jump)
  0804199A  0320              MOVS    R0, #3
  0804199C  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  0804199E  08F2241B          ADDW    R11, R8, #0x124
  080419A2  0821              MOVS    R1, #8
  080419A4  0DE0              B       loc_80419C2  ; XREF OUT: 0x080419C2:loc_80419C2
loc_80419A6:
  ; XREF IN: 0x08041996(Code_Near_Jump)
  080419A6  0320              MOVS    R0, #3
  080419A8  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  080419AA  08F2341B          ADDW    R11, R8, #0x134
  080419AE  0B21              MOVS    R1, #0xB
  080419B0  07E0              B       loc_80419C2  ; XREF OUT: 0x080419C2:loc_80419C2
loc_80419B2:
  ; XREF IN: 0x08041998(Code_Near_Jump)
  080419B2  0022              MOVS    R2, #0
  080419B4  3146              MOV     R1, R6
  080419B6  0020              MOVS    R0, #0
  080419B8  FEF775FD          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  080419BC  08F2141B          ADDW    R11, R8, #0x114
  080419C0  1021              MOVS    R1, #0x10
loc_80419C2:
  ; XREF IN: 0x080419A4(Code_Near_Jump), 0x080419B0(Code_Near_Jump)
  080419C2  5846              MOV     R0, R11
  080419C4  EEF7B0F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080419C8  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080419CA  C6F804B0          STR.W   R11, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080419CE  0197              STR     R7, [SP,#0x30+var_2C]
  080419D0  CDF800A0          STR.W   R10, [SP,#0x30+var_30]
  080419D4  AB78              LDRB    R3, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080419D6  3246              MOV     R2, R6
  080419D8  4946              MOV     R1, R9
  080419DA  0020              MOVS    R0, #0
  080419DC  FCF78AFD          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  080419E0  3878              LDRB    R0, [R7]
  080419E2  0090              STR     R0, [SP,#0x30+var_30]
  080419E4  9AF80030          LDRB.W  R3, [R10]
  080419E8  0022              MOVS    R2, #0
  080419EA  3146              MOV     R1, R6
  080419EC  2846              MOV     R0, R5
  080419EE  F8F736FE          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  080419F2  2078              LDRB    R0, [R4]
  080419F4  1130              ADDS    R0, #0x11
  080419F6  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  080419F8  6078              LDRB    R0, [R4,#1]
  080419FA  0F30              ADDS    R0, #0xF
  080419FC  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080419FE  3020              MOVS    R0, #0x30 ; '0'
  08041A00  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041A02  0720              MOVS    R0, #7
  08041A04  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08041A06  0020              MOVS    R0, #0
  08041A08  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041A0A  0820              MOVS    R0, #8
  08041A0C  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041A0E  08F22C10          ADDW    R0, R8, #0x12C
  08041A12  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08041A14  0022              MOVS    R2, #0
  08041A16  3146              MOV     R1, R6
  08041A18  2846              MOV     R0, R5
  08041A1A  F8F7DBFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08041A1E  98F81301          LDRB.W  R0, [R8,#0x113]
  08041A22  0028              CMP     R0, #0
  08041A24  98F81201          LDRB.W  R0, [R8,#0x112]
  08041A28  12D1              BNE     loc_8041A50  ; XREF OUT: 0x08041A50:loc_8041A50
  08041A2A  0128              CMP     R0, #1
  08041A2C  24D0              BEQ     loc_8041A78  ; XREF OUT: 0x08041A78:loc_8041A78
  08041A2E  2078              LDRB    R0, [R4]
  08041A30  5130              ADDS    R0, #0x51 ; 'Q'
  08041A32  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08041A34  6078              LDRB    R0, [R4,#1]
  08041A36  1230              ADDS    R0, #0x12
  08041A38  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08041A3A  3020              MOVS    R0, #0x30 ; '0'
  08041A3C  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041A3E  0120              MOVS    R0, #1
  08041A40  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08041A42  0020              MOVS    R0, #0
  08041A44  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041A46  0820              MOVS    R0, #8
  08041A48  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041A4A  08F22410          ADDW    R0, R8, #0x124
  08041A4E  11E0              B       loc_8041A74  ; XREF OUT: 0x08041A74:loc_8041A74
loc_8041A50:
  ; XREF IN: 0x08041A28(Code_Near_Jump)
  08041A50  0228              CMP     R0, #2
  08041A52  11D0              BEQ     loc_8041A78  ; XREF OUT: 0x08041A78:loc_8041A78
  08041A54  2078              LDRB    R0, [R4]
  08041A56  5130              ADDS    R0, #0x51 ; 'Q'
  08041A58  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001F78:byte_20001F78
  08041A5A  6078              LDRB    R0, [R4,#1]
  08041A5C  1130              ADDS    R0, #0x11
  08041A5E  6870              STRB    R0, [R5,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08041A60  3E20              MOVS    R0, #0x3E ; '>'
  08041A62  A870              STRB    R0, [R5,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041A64  0220              MOVS    R0, #2
  08041A66  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08041A68  0020              MOVS    R0, #0
  08041A6A  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041A6C  0B20              MOVS    R0, #0xB
  08041A6E  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041A70  08F23410          ADDW    R0, R8, #0x134
loc_8041A74:
  ; XREF IN: 0x08041A4E(Code_Near_Jump)
  08041A74  01F038BF          B.W     loc_80438E8  ; XREF OUT: 0x080438E8:loc_80438E8
loc_8041A78:
  ; XREF IN: 0x08041A2C(Code_Near_Jump), 0x08041A52(Code_Near_Jump)
  08041A78  A9E3              B       loc_80421CE  ; XREF OUT: 0x080421CE:loc_80421CE
