; ============================================================================
; Function: sub_8031BA6
; Address:  0x08031BA6 - 0x08031CEE (size=328 bytes, chunks=1)
; Callers (2):
;   <- 0x08066AD0 (sub_8066AB6) [Code_Near_Call]
;   <- 0x08066C1C (sub_8066B96) [Code_Near_Call]
; Callees (10):
;   -> 0x0803310C (sub_803310C) [Code_Near_Call]
;   -> 0x08004BA0 (sub_8004BA0) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x08031CEE (sub_8031CEE) [Code_Near_Call]
;   -> 0x080397F8 (sub_8036142) [Code_Near_Call]
;   -> 0x08039818 (sub_8036142) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0804054E (sub_804054E) [Code_Near_Call]
;   -> 0x080313FC (sub_80313FC) [Code_Near_Call]
; Strings referenced (1):
;   0x08031EB4: 'Touch Screen Calibration'
; ============================================================================

sub_8031BA6:
  ; XREF IN: 0x08066AD0(Code_Near_Call), 0x08066C1C(Code_Near_Call)
  08031BA6  10B5              PUSH    {R4,LR}
  08031BA8  84B0              SUB     SP, SP, #0x10
  08031BAA  4FF44861          MOV.W   R1, #0xC80
  08031BAE  B548              LDR     R0, =unk_20000008  ; XREF OUT: 0x08031E84:off_8031E84, 0x20000008:unk_20000008
  08031BB0  01F0ACFA          BL      sub_803310C  ; XREF OUT: 0x0803310C:sub_803310C
  08031BB4  B448              LDR     R0, =byte_20001E24  ; XREF OUT: 0x08031E88:off_8031E88, 0x20001E24:byte_20001E24
  08031BB6  0078              LDRB    R0, [R0]  ; XREF OUT: 0x20001E24:byte_20001E24
  08031BB8  0428              CMP     R0, #4
  08031BBA  3AD1              BNE     loc_8031C32  ; XREF OUT: 0x08031C32:loc_8031C32
  08031BBC  1920              MOVS    R0, #0x19
  08031BBE  8DF80800          STRB.W  R0, [SP,#0x18+var_10]
  08031BC2  0020              MOVS    R0, #0
  08031BC4  0190              STR     R0, [SP,#0x18+var_14]
  08031BC6  3C20              MOVS    R0, #0x3C ; '<'
  08031BC8  0090              STR     R0, [SP,#0x18+var_18]
  08031BCA  02AB              ADD     R3, SP, #0x18+var_10
  08031BCC  1822              MOVS    R2, #0x18
  08031BCE  0FF2E421          ADR.W   R1, aTouchScreenCal; "Touch Screen Calibration"  ; XREF OUT: 0x08031EB4:aTouchScreenCal
  08031BD2  0320              MOVS    R0, #3
  08031BD4  D2F7E4FF          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  08031BD8  AC48              LDR     R0, =byte_20001FBD  ; XREF OUT: 0x08031E8C:off_8031E8C, 0x20001FBD:byte_20001FBD
  08031BDA  0078              LDRB    R0, [R0]  ; XREF OUT: 0x20001FBD:byte_20001FBD
  08031BDC  0128              CMP     R0, #1
  08031BDE  16D0              BEQ     loc_8031C0E  ; XREF OUT: 0x08031C0E:loc_8031C0E
  08031BE0  1ED3              BCC     loc_8031C20  ; XREF OUT: 0x08031C20:loc_8031C20
  08031BE2  0328              CMP     R0, #3
  08031BE4  01D0              BEQ     loc_8031BEA  ; XREF OUT: 0x08031BEA:loc_8031BEA
  08031BE6  09D3              BCC     loc_8031BFC  ; XREF OUT: 0x08031BFC:loc_8031BFC
  08031BE8  1AE0              B       loc_8031C20  ; XREF OUT: 0x08031C20:loc_8031C20
loc_8031BEA:
  ; XREF IN: 0x08031BE4(Code_Near_Jump)
  08031BEA  0020              MOVS    R0, #0
  08031BEC  0090              STR     R0, [SP,#0x18+var_18]
  08031BEE  0323              MOVS    R3, #3
  08031BF0  0322              MOVS    R2, #3
  08031BF2  7321              MOVS    R1, #0x73 ; 's'
  08031BF4  BB20              MOVS    R0, #0xBB
  08031BF6  FDF7F7FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08031BFA  74E0              B       loc_8031CE6  ; XREF OUT: 0x08031CE6:loc_8031CE6
loc_8031BFC:
  ; XREF IN: 0x08031BE6(Code_Near_Jump)
  08031BFC  0020              MOVS    R0, #0
  08031BFE  0090              STR     R0, [SP,#0x18+var_18]
  08031C00  0323              MOVS    R3, #3
  08031C02  0322              MOVS    R2, #3
  08031C04  7321              MOVS    R1, #0x73 ; 's'
  08031C06  0A20              MOVS    R0, #0xA
  08031C08  FDF7EEFF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08031C0C  6BE0              B       loc_8031CE6  ; XREF OUT: 0x08031CE6:loc_8031CE6
loc_8031C0E:
  ; XREF IN: 0x08031BDE(Code_Near_Jump)
  08031C0E  0020              MOVS    R0, #0
  08031C10  0090              STR     R0, [SP,#0x18+var_18]
  08031C12  0323              MOVS    R3, #3
  08031C14  0322              MOVS    R2, #3
  08031C16  0A21              MOVS    R1, #0xA
  08031C18  BB20              MOVS    R0, #0xBB
  08031C1A  FDF7E5FF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08031C1E  62E0              B       loc_8031CE6  ; XREF OUT: 0x08031CE6:loc_8031CE6
loc_8031C20:
  ; XREF IN: 0x08031BE0(Code_Near_Jump), 0x08031BE8(Code_Near_Jump)
  08031C20  0020              MOVS    R0, #0
  08031C22  0090              STR     R0, [SP,#0x18+var_18]
  08031C24  0323              MOVS    R3, #3
  08031C26  0322              MOVS    R2, #3
  08031C28  0A21              MOVS    R1, #0xA
  08031C2A  0846              MOV     R0, R1
  08031C2C  FDF7DCFF          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  08031C30  59E0              B       loc_8031CE6  ; XREF OUT: 0x08031CE6:loc_8031CE6
loc_8031C32:
  ; XREF IN: 0x08031BBA(Code_Near_Jump)
  08031C32  0528              CMP     R0, #5
  08031C34  04D3              BCC     loc_8031C40  ; XREF OUT: 0x08031C40:loc_8031C40
  08031C36  9648              LDR     R0, =byte_20001FBA  ; XREF OUT: 0x08031E90:off_8031E90, 0x20001FBA:byte_20001FBA
  08031C38  0078              LDRB    R0, [R0]  ; XREF OUT: 0x20001FBA:byte_20001FBA
  08031C3A  00F058F8          BL      sub_8031CEE  ; XREF OUT: 0x08031CEE:sub_8031CEE
  08031C3E  52E0              B       loc_8031CE6  ; XREF OUT: 0x08031CE6:loc_8031CE6
loc_8031C40:
  ; XREF IN: 0x08031C34(Code_Near_Jump)
  08031C40  944C              LDR     R4, =unk_20001044  ; XREF OUT: 0x08031E94:off_8031E94, 0x20001044:unk_20001044
  08031C42  E079              LDRB    R0, [R4,#(byte_2000104B - 0x20001044)]  ; XREF OUT: 0x2000104B:byte_2000104B
  08031C44  0228              CMP     R0, #2
  08031C46  4AD1              BNE     loc_8031CDE  ; XREF OUT: 0x08031CDE:loc_8031CDE
  08031C48  07F0D6FD          BL      loc_80397F8  ; XREF OUT: 0x080397F8:loc_80397F8
  08031C4C  07F0E4FD          BL      loc_8039818  ; XREF OUT: 0x08039818:loc_8039818
  08031C50  0420              MOVS    R0, #4
  08031C52  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  08031C56  6720              MOVS    R0, #0x67 ; 'g'
  08031C58  8DF80100          STRB.W  R0, [SP,#0x18+var_18+1]
  08031C5C  C020              MOVS    R0, #0xC0
  08031C5E  8DF80200          STRB.W  R0, [SP,#0x18+var_18+2]
  08031C62  0C20              MOVS    R0, #0xC
  08031C64  8DF80300          STRB.W  R0, [SP,#0x18+var_18+3]
  08031C68  0020              MOVS    R0, #0
  08031C6A  8DF80E00          STRB.W  R0, [SP,#0x18+var_A]
  08031C6E  8DF80D00          STRB.W  R0, [SP,#0x18+var_B]
  08031C72  0720              MOVS    R0, #7
  08031C74  8DF80400          STRB.W  R0, [SP,#0x18+var_14]
  08031C78  2121              MOVS    R1, #0x21 ; '!'
  08031C7A  04F10900          ADD.W   R0, R4, #9
  08031C7E  FEF753F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08031C82  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  08031C86  04F20900          ADDW    R0, R4, #9
  08031C8A  0290              STR     R0, [SP,#0x18+var_10]
  08031C8C  0022              MOVS    R2, #0
  08031C8E  01A9              ADD     R1, SP, #0x18+var_14
  08031C90  00A8              ADD     R0, SP, #0x18+var_18
  08031C92  08F09FFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08031C96  0420              MOVS    R0, #4
  08031C98  8DF80000          STRB.W  R0, [SP,#0x18+var_18]
  08031C9C  7420              MOVS    R0, #0x74 ; 't'
  08031C9E  8DF80100          STRB.W  R0, [SP,#0x18+var_18+1]
  08031CA2  C020              MOVS    R0, #0xC0
  08031CA4  8DF80200          STRB.W  R0, [SP,#0x18+var_18+2]
  08031CA8  0C20              MOVS    R0, #0xC
  08031CAA  8DF80300          STRB.W  R0, [SP,#0x18+var_18+3]
  08031CAE  0020              MOVS    R0, #0
  08031CB0  8DF80E00          STRB.W  R0, [SP,#0x18+var_A]
  08031CB4  8DF80D00          STRB.W  R0, [SP,#0x18+var_B]
  08031CB8  0720              MOVS    R0, #7
  08031CBA  8DF80400          STRB.W  R0, [SP,#0x18+var_14]
  08031CBE  2121              MOVS    R1, #0x21 ; '!'
  08031CC0  04F12A00          ADD.W   R0, R4, #0x2A ; '*'
  08031CC4  FEF730F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08031CC8  8DF80C00          STRB.W  R0, [SP,#0x18+var_C]
  08031CCC  04F22A00          ADDW    R0, R4, #0x2A ; '*'
  08031CD0  0290              STR     R0, [SP,#0x18+var_10]
  08031CD2  0022              MOVS    R2, #0
  08031CD4  01A9              ADD     R1, SP, #0x18+var_14
  08031CD6  00A8              ADD     R0, SP, #0x18+var_18
  08031CD8  08F07CFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08031CDC  03E0              B       loc_8031CE6  ; XREF OUT: 0x08031CE6:loc_8031CE6
loc_8031CDE:
  ; XREF IN: 0x08031C46(Code_Near_Jump)
  08031CDE  0128              CMP     R0, #1
  08031CE0  08BF              IT EQ
  08031CE2  0EF034FC          BLEQ    sub_804054E  ; XREF OUT: 0x0804054E:sub_804054E
loc_8031CE6:
  ; XREF IN: 0x08031BFA(Code_Near_Jump), 0x08031C0C(Code_Near_Jump), 0x08031C1E(Code_Near_Jump), 0x08031C30(Code_Near_Jump), 0x08031C3E(Code_Near_Jump), 0x08031CDC(Code_Near_Jump)
  08031CE6  FFF789FB          BL      sub_80313FC  ; XREF OUT: 0x080313FC:sub_80313FC
  08031CEA  04B0              ADD     SP, SP, #0x10
  08031CEC  10BD              POP     {R4,PC}
