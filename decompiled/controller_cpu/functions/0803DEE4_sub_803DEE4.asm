; ============================================================================
; Function: sub_803DEE4
; Address:  0x0803DEE4 - 0x0803DFB6 (size=210 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C06E (sub_803C038) [Code_Near_Jump]
; Callees (5):
;   -> 0x0803E2BE (sub_803E2BE) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
; ============================================================================

sub_803DEE4:
  ; XREF IN: 0x0803C06E(Code_Near_Jump)
  0803DEE4  F0B5              PUSH    {R4-R7,LR}
  0803DEE6  8FB0              SUB     SP, SP, #0x3C
  0803DEE8  0020              MOVS    R0, #0
  0803DEEA  ADF80C00          STRH.W  R0, [SP,#0x50+var_44]
  0803DEEE  0320              MOVS    R0, #3
  0803DEF0  8DF81000          STRB.W  R0, [SP,#0x50+var_40]
  0803DEF4  0020              MOVS    R0, #0
  0803DEF6  8DF81A00          STRB.W  R0, [SP,#0x50+var_36]
  0803DEFA  8DF81900          STRB.W  R0, [SP,#0x50+var_37]
  0803DEFE  0024              MOVS    R4, #0
  0803DF00  0725              MOVS    R5, #7
  0803DF02  DFF8DC65          LDR.W   R6, =unk_20001044  ; XREF OUT: 0x0803E4E0:off_803E4E0, 0x20001044:unk_20001044
loc_803DF06:
  ; XREF IN: 0x0803DFB0(Code_Near_Jump)
  0803DF06  0A20              MOVS    R0, #0xA
  0803DF08  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  0803DF0C  9220              MOVS    R0, #0x92
  0803DF0E  8DF80A00          STRB.W  R0, [SP,#0x50+var_46]
  0803DF12  1D20              MOVS    R0, #0x1D
  0803DF14  8DF80B00          STRB.W  R0, [SP,#0x50+var_45]
  0803DF18  8DF80950          STRB.W  R5, [SP,#0x50+var_47]
  0803DF1C  E1B2              UXTB    R1, R4
  0803DF1E  02A8              ADD     R0, SP, #0x50+var_48
  0803DF20  00F0CDF9          BL      sub_803E2BE  ; XREF OUT: 0x0803E2BE:sub_803E2BE
  0803DF24  1320              MOVS    R0, #0x13
  0803DF26  8DF80800          STRB.W  R0, [SP,#0x50+var_48]
  0803DF2A  9DF80900          LDRB.W  R0, [SP,#0x50+var_47]
  0803DF2E  0830              ADDS    R0, #8
  0803DF30  8DF80900          STRB.W  R0, [SP,#0x50+var_47]
  0803DF34  8420              MOVS    R0, #0x84
  0803DF36  8DF80A00          STRB.W  R0, [SP,#0x50+var_46]
  0803DF3A  0020              MOVS    R0, #0
  0803DF3C  8DF80B00          STRB.W  R0, [SP,#0x50+var_45]
  0803DF40  06F25327          ADDW    R7, R6, #0x253
  0803DF44  1821              MOVS    R1, #0x18
  0803DF46  3846              MOV     R0, R7
  0803DF48  F1F7EEFE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803DF4C  8DF81800          STRB.W  R0, [SP,#0x50+var_38]
  0803DF50  96F88302          LDRB.W  R0, [R6,#0x283]
  0803DF54  80B1              CBZ     R0, loc_803DF78  ; XREF OUT: 0x0803DF78:loc_803DF78
  0803DF56  2A20              MOVS    R0, #0x2A ; '*'
  0803DF58  8DF81C00          STRB.W  R0, [SP,#0x50+var_34]
  0803DF5C  1822              MOVS    R2, #0x18
  0803DF5E  3946              MOV     R1, R7
  0803DF60  0DF11D00          ADD.W   R0, SP, #0x50+var_33
  0803DF64  F2F790FB          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  0803DF68  07A8              ADD     R0, SP, #0x50+var_34
  0803DF6A  0590              STR     R0, [SP,#0x50+var_3C]
  0803DF6C  9DF81800          LDRB.W  R0, [SP,#0x50+var_38]
  0803DF70  401C              ADDS    R0, R0, #1
  0803DF72  8DF81800          STRB.W  R0, [SP,#0x50+var_38]
  0803DF76  00E0              B       loc_803DF7A  ; XREF OUT: 0x0803DF7A:loc_803DF7A
loc_803DF78:
  ; XREF IN: 0x0803DF54(Code_Near_Jump)
  0803DF78  0597              STR     R7, [SP,#0x50+var_3C]
loc_803DF7A:
  ; XREF IN: 0x0803DF76(Code_Near_Jump)
  0803DF7A  03A8              ADD     R0, SP, #0x50+var_44
  0803DF7C  0190              STR     R0, [SP,#0x50+var_4C]
  0803DF7E  0DF10D00          ADD.W   R0, SP, #0x50+var_44+1
  0803DF82  0090              STR     R0, [SP,#0x50+var_50]
  0803DF84  9DF80A30          LDRB.W  R3, [SP,#0x50+var_46]
  0803DF88  04AA              ADD     R2, SP, #0x50+var_40
  0803DF8A  E1B2              UXTB    R1, R4
  0803DF8C  0C20              MOVS    R0, #0xC
  0803DF8E  00F0B1FA          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803DF92  9DF80C00          LDRB.W  R0, [SP,#0x50+var_44]
  0803DF96  0090              STR     R0, [SP,#0x50+var_50]
  0803DF98  9DF80D30          LDRB.W  R3, [SP,#0x50+var_44+1]
  0803DF9C  0022              MOVS    R2, #0
  0803DF9E  04A9              ADD     R1, SP, #0x50+var_40
  0803DFA0  02A8              ADD     R0, SP, #0x50+var_48
  0803DFA2  FCF75CFB          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0803DFA6  641C              ADDS    R4, R4, #1
  0803DFA8  06F23206          ADDW    R6, R6, #0x32 ; '2'
  0803DFAC  1C35              ADDS    R5, #0x1C
  0803DFAE  042C              CMP     R4, #4
  0803DFB0  A9DB              BLT     loc_803DF06  ; XREF OUT: 0x0803DF06:loc_803DF06
  0803DFB2  0FB0              ADD     SP, SP, #0x3C ; '<'
  0803DFB4  F0BD              POP     {R4-R7,PC}
