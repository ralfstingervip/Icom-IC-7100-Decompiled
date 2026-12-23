; ============================================================================
; Function: sub_805A370
; Address:  0x0805A370 - 0x0805A5AC (size=572 bytes, chunks=1)
; Callees (8):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A8E2 (sub_803A8E2) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803AA9A (sub_803AA9A) [Code_Near_Call]
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
; ============================================================================

sub_805A370:
  ; XREF IN: 0x080408E4(Data_Offset)
  0805A370  2DE9F043          PUSH.W  {R4-R9,LR}
  0805A374  87B0              SUB     SP, SP, #0x1C
  0805A376  0020              MOVS    R0, #0
  0805A378  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0805A37C  5820              MOVS    R0, #0x58 ; 'X'
  0805A37E  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0805A382  C820              MOVS    R0, #0xC8
  0805A384  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0805A388  0820              MOVS    R0, #8
  0805A38A  8DF80B00          STRB.W  R0, [SP,#0x38+var_2E+1]
  0805A38E  0220              MOVS    R0, #2
  0805A390  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  0805A394  DFF83C92          LDR.W   R9, =unk_20001044  ; XREF OUT: 0x0805A5D4:off_805A5D4, 0x20001044:unk_20001044
  0805A398  09F29E05          ADDW    R5, R9, #0x9E
  0805A39C  1421              MOVS    R1, #0x14
  0805A39E  2846              MOV     R0, R5
  0805A3A0  D5F7C2FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805A3A4  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0805A3A8  0495              STR     R5, [SP,#0x38+var_28]
  0805A3AA  0020              MOVS    R0, #0
  0805A3AC  8DF81500          STRB.W  R0, [SP,#0x38+var_23]
  0805A3B0  8DF81600          STRB.W  R0, [SP,#0x38+var_22]
  0805A3B4  0023              MOVS    R3, #0
  0805A3B6  0122              MOVS    R2, #1
  0805A3B8  03A9              ADD     R1, SP, #0x38+var_2C
  0805A3BA  02A8              ADD     R0, SP, #0x38+var_30
  0805A3BC  E0F791FA          BL      sub_803A8E2  ; XREF OUT: 0x0803A8E2:sub_803A8E2
  0805A3C0  6420              MOVS    R0, #0x64 ; 'd'
  0805A3C2  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0805A3C6  2420              MOVS    R0, #0x24 ; '$'
  0805A3C8  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0805A3CC  0C20              MOVS    R0, #0xC
  0805A3CE  8DF80B00          STRB.W  R0, [SP,#0x38+var_2E+1]
  0805A3D2  0120              MOVS    R0, #1
  0805A3D4  8DF81500          STRB.W  R0, [SP,#0x38+var_23]
  0805A3D8  0022              MOVS    R2, #0
  0805A3DA  03A9              ADD     R1, SP, #0x38+var_2C
  0805A3DC  1046              MOV     R0, R2
  0805A3DE  E6F762F8          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0805A3E2  4D46              MOV     R5, R9
  0805A3E4  0226              MOVS    R6, #2
  0805A3E6  0427              MOVS    R7, #4
loc_805A3E8:
  ; XREF IN: 0x0805A41C(Code_Near_Jump)
  0805A3E8  8DF80860          STRB.W  R6, [SP,#0x38+var_30]
  0805A3EC  05F2B200          ADDW    R0, R5, #0xB2
  0805A3F0  0490              STR     R0, [SP,#0x38+var_28]
  0805A3F2  1021              MOVS    R1, #0x10
  0805A3F4  D5F798FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805A3F8  05A9              ADD     R1, SP, #0x38+var_24
  0805A3FA  0091              STR     R1, [SP,#0x38+var_38]
  0805A3FC  9DF80A30          LDRB.W  R3, [SP,#0x38+var_2E]
  0805A400  0246              MOV     R2, R0
  0805A402  0499              LDR     R1, [SP,#0x38+var_28]
  0805A404  9DF80C00          LDRB.W  R0, [SP,#0x38+var_2C]
  0805A408  D5F7BEFC          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0805A40C  0022              MOVS    R2, #0
  0805A40E  03A9              ADD     R1, SP, #0x38+var_2C
  0805A410  02A8              ADD     R0, SP, #0x38+var_30
  0805A412  E0F7DFF8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805A416  2836              ADDS    R6, #0x28 ; '('
  0805A418  1035              ADDS    R5, #0x10
  0805A41A  7F1E              SUBS    R7, R7, #1
  0805A41C  E4D1              BNE     loc_805A3E8  ; XREF OUT: 0x0805A3E8:loc_805A3E8
  0805A41E  0220              MOVS    R0, #2
  0805A420  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  0805A424  0120              MOVS    R0, #1
  0805A426  8DF81500          STRB.W  R0, [SP,#0x38+var_23]
  0805A42A  0020              MOVS    R0, #0
  0805A42C  8DF81600          STRB.W  R0, [SP,#0x38+var_22]
  0805A430  0025              MOVS    R5, #0
  0805A432  4E46              MOV     R6, R9
  0805A434  0127              MOVS    R7, #1
  0805A436  DFF87C81          LDR.W   R8, =unk_804C25C  ; XREF OUT: 0x0804C25C:unk_804C25C, 0x0805A5B4:off_805A5B4
loc_805A43A:
  ; XREF IN: 0x0805A4CC(Code_Near_Jump)
  0805A43A  05F13300          ADD.W   R0, R5, #0x33 ; '3'
  0805A43E  99F89710          LDRB.W  R1, [R9,#(byte_200010DB - 0x20001044)]  ; XREF OUT: 0x200010DB:byte_200010DB
  0805A442  8842              CMP     R0, R1
  0805A444  1FBF              ITTTT NE
  0805A446  681C              ADDNE   R0, R5, #1
  0805A448  09F1F201          ADDNE.W R1, R9, #0xF2
  0805A44C  4978              LDRBNE  R1, [R1,#(byte_20001137 - 0x20001136)]  ; XREF OUT: 0x20001137:byte_20001137
  0805A44E  8842              CMPNE   R0, R1
  0805A450  0CBF              ITE EQ
  0805A452  2924              MOVEQ   R4, #0x29 ; ')'
  0805A454  2A24              MOVNE   R4, #0x2A ; '*'
  0805A456  8DF80870          STRB.W  R7, [SP,#0x38+var_30]
  0805A45A  7120              MOVS    R0, #0x71 ; 'q'
  0805A45C  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0805A460  2620              MOVS    R0, #0x26 ; '&'
  0805A462  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0805A466  0F20              MOVS    R0, #0xF
  0805A468  8DF80B00          STRB.W  R0, [SP,#0x38+var_2E+1]
  0805A46C  0521              MOVS    R1, #5
  0805A46E  06F17E00          ADD.W   R0, R6, #0x7E ; '~'
  0805A472  D5F759FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805A476  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0805A47A  06F27E00          ADDW    R0, R6, #0x7E ; '~'
  0805A47E  0490              STR     R0, [SP,#0x38+var_28]
  0805A480  0020              MOVS    R0, #0
  0805A482  0190              STR     R0, [SP,#0x38+var_34]
  0805A484  0090              STR     R0, [SP,#0x38+var_38]
  0805A486  0023              MOVS    R3, #0
  0805A488  03AA              ADD     R2, SP, #0x38+var_2C
  0805A48A  2146              MOV     R1, R4
  0805A48C  02A8              ADD     R0, SP, #0x38+var_30
  0805A48E  E0F704FB          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  0805A492  681C              ADDS    R0, R5, #1
  0805A494  99F8F210          LDRB.W  R1, [R9,#(byte_20001136 - 0x20001044)]  ; XREF OUT: 0x20001136:byte_20001136
  0805A498  8842              CMP     R0, R1
  0805A49A  12D1              BNE     loc_805A4C2  ; XREF OUT: 0x0805A4C2:loc_805A4C2
  0805A49C  9DF80800          LDRB.W  R0, [SP,#0x38+var_30]
  0805A4A0  0A30              ADDS    R0, #0xA
  0805A4A2  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0805A4A6  7420              MOVS    R0, #0x74 ; 't'
  0805A4A8  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0805A4AC  0020              MOVS    R0, #0
  0805A4AE  ADF80A00          STRH.W  R0, [SP,#0x38+var_2E]
  0805A4B2  08F10800          ADD.W   R0, R8, #8
  0805A4B6  0690              STR     R0, [SP,#0x38+var_20]
  0805A4B8  0122              MOVS    R2, #1
  0805A4BA  06A9              ADD     R1, SP, #0x38+var_20
  0805A4BC  02A8              ADD     R0, SP, #0x38+var_30
  0805A4BE  E0F744F9          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_805A4C2:
  ; XREF IN: 0x0805A49A(Code_Near_Jump)
  0805A4C2  6D1C              ADDS    R5, R5, #1
  0805A4C4  2837              ADDS    R7, #0x28 ; '('
  0805A4C6  06F20506          ADDW    R6, R6, #5
  0805A4CA  052D              CMP     R5, #5
  0805A4CC  B5DB              BLT     loc_805A43A  ; XREF OUT: 0x0805A43A:loc_805A43A
  0805A4CE  09F2F205          ADDW    R5, R9, #0xF2
  0805A4D2  A878              LDRB    R0, [R5,#(byte_20001138 - 0x20001136)]  ; XREF OUT: 0x20001138:byte_20001138
  0805A4D4  0128              CMP     R0, #1
  0805A4D6  66D1              BNE     loc_805A5A6  ; XREF OUT: 0x0805A5A6:loc_805A5A6
  0805A4D8  7920              MOVS    R0, #0x79 ; 'y'
  0805A4DA  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0805A4DE  5920              MOVS    R0, #0x59 ; 'Y'
  0805A4E0  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0805A4E4  4F20              MOVS    R0, #0x4F ; 'O'
  0805A4E6  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0805A4EA  1820              MOVS    R0, #0x18
  0805A4EC  8DF80B00          STRB.W  R0, [SP,#0x38+var_2E+1]
  0805A4F0  1621              MOVS    R1, #0x16
  0805A4F2  02A8              ADD     R0, SP, #0x38+var_30
  0805A4F4  DFF7CAFF          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0805A4F8  9DF80800          LDRB.W  R0, [SP,#0x38+var_30]
  0805A4FC  0830              ADDS    R0, #8
  0805A4FE  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0805A502  9DF80900          LDRB.W  R0, [SP,#0x38+var_2F]
  0805A506  001D              ADDS    R0, R0, #4
  0805A508  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0805A50C  4320              MOVS    R0, #0x43 ; 'C'
  0805A50E  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0805A512  1120              MOVS    R0, #0x11
  0805A514  8DF80B00          STRB.W  R0, [SP,#0x38+var_2E+1]
  0805A518  2F48              LDR     R0, =unk_804D260  ; XREF OUT: 0x0804D260:unk_804D260, 0x0805A5D8:off_805A5D8
  0805A51A  0690              STR     R0, [SP,#0x38+var_20]
  0805A51C  0022              MOVS    R2, #0
  0805A51E  06A9              ADD     R1, SP, #0x38+var_20
  0805A520  02A8              ADD     R0, SP, #0x38+var_30
  0805A522  E0F712F9          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0805A526  ED78              LDRB    R5, [R5,#(byte_20001139 - 0x20001136)]  ; XREF OUT: 0x20001139:byte_20001139
  0805A528  F5B1              CBZ     R5, loc_805A568  ; XREF OUT: 0x0805A568:loc_805A568
  0805A52A  8520              MOVS    R0, #0x85
  0805A52C  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0805A530  6920              MOVS    R0, #0x69 ; 'i'
  0805A532  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0805A536  0120              MOVS    R0, #1
  0805A538  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0805A53C  0220              MOVS    R0, #2
  0805A53E  8DF80B00          STRB.W  R0, [SP,#0x38+var_2E+1]
  0805A542  242D              CMP     R5, #0x24 ; '$'
  0805A544  ACBF              ITE GE
  0805A546  2325              MOVGE   R5, #0x23 ; '#'
  0805A548  012D              CMPLT   R5, #1
  0805A54A  0DDB              BLT     loc_805A568  ; XREF OUT: 0x0805A568:loc_805A568
  0805A54C  234E              LDR     R6, =unk_804CA40  ; XREF OUT: 0x0804CA40:unk_804CA40, 0x0805A5DC:off_805A5DC
loc_805A54E:
  ; XREF IN: 0x0805A566(Code_Near_Jump)
  0805A54E  9DF80800          LDRB.W  R0, [SP,#0x38+var_30]
  0805A552  401C              ADDS    R0, R0, #1
  0805A554  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0805A558  0696              STR     R6, [SP,#0x38+var_20]
  0805A55A  0022              MOVS    R2, #0
  0805A55C  06A9              ADD     R1, SP, #0x38+var_20
  0805A55E  02A8              ADD     R0, SP, #0x38+var_30
  0805A560  E0F7F3F8          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0805A564  6D1E              SUBS    R5, R5, #1
  0805A566  F2D1              BNE     loc_805A54E  ; XREF OUT: 0x0805A54E:loc_805A54E
loc_805A568:
  ; XREF IN: 0x0805A528(Code_Near_Jump), 0x0805A54A(Code_Near_Jump)
  0805A568  AA20              MOVS    R0, #0xAA
  0805A56A  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0805A56E  6720              MOVS    R0, #0x67 ; 'g'
  0805A570  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0805A574  0E20              MOVS    R0, #0xE
  0805A576  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0805A57A  0520              MOVS    R0, #5
  0805A57C  8DF80B00          STRB.W  R0, [SP,#0x38+var_2E+1]
  0805A580  0020              MOVS    R0, #0
  0805A582  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  0805A586  0220              MOVS    R0, #2
  0805A588  8DF81500          STRB.W  R0, [SP,#0x38+var_23]
  0805A58C  09F2F600          ADDW    R0, R9, #0xF6
  0805A590  0490              STR     R0, [SP,#0x38+var_28]
  0805A592  0321              MOVS    R1, #3
  0805A594  D5F7C8FB          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0805A598  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0805A59C  0022              MOVS    R2, #0
  0805A59E  03A9              ADD     R1, SP, #0x38+var_2C
  0805A5A0  02A8              ADD     R0, SP, #0x38+var_30
  0805A5A2  E0F717F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_805A5A6:
  ; XREF IN: 0x0805A4D6(Code_Near_Jump)
  0805A5A6  07B0              ADD     SP, SP, #0x1C
  0805A5A8  BDE8F083          POP.W   {R4-R9,PC}
