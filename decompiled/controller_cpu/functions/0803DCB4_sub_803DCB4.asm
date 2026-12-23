; ============================================================================
; Function: sub_803DCB4
; Address:  0x0803DCB4 - 0x0803DDD0 (size=284 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C062 (sub_803C038) [Code_Near_Jump]
; Callees (3):
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
; ============================================================================

sub_803DCB4:
  ; XREF IN: 0x0803C062(Code_Near_Jump)
  0803DCB4  70B5              PUSH    {R4-R6,LR}
  0803DCB6  8CB0              SUB     SP, SP, #0x30
  0803DCB8  0220              MOVS    R0, #2
  0803DCBA  8DF80400          STRB.W  R0, [SP,#0x40+var_3C]
  0803DCBE  0020              MOVS    R0, #0
  0803DCC0  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  0803DCC4  0724              MOVS    R4, #7
  0803DCC6  DFF81858          LDR.W   R5, =unk_20001044  ; XREF OUT: 0x0803E4E0:off_803E4E0, 0x20001044:unk_20001044
  0803DCCA  0426              MOVS    R6, #4
loc_803DCCC:
  ; XREF IN: 0x0803DDC8(Code_Near_Jump)
  0803DCCC  0A20              MOVS    R0, #0xA
  0803DCCE  8DF80000          STRB.W  R0, [SP,#0x40+var_40]
  0803DCD2  9220              MOVS    R0, #0x92
  0803DCD4  8DF80200          STRB.W  R0, [SP,#0x40+var_3E]
  0803DCD8  1D20              MOVS    R0, #0x1D
  0803DCDA  8DF80300          STRB.W  R0, [SP,#0x40+var_3D]
  0803DCDE  8DF80140          STRB.W  R4, [SP,#0x40+var_3F]
  0803DCE2  2621              MOVS    R1, #0x26 ; '&'
  0803DCE4  00A8              ADD     R0, SP, #0x40+var_40
  0803DCE6  FCF7D1FB          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0803DCEA  9DF80100          LDRB.W  R0, [SP,#0x40+var_3F]
  0803DCEE  0A30              ADDS    R0, #0xA
  0803DCF0  8DF80100          STRB.W  R0, [SP,#0x40+var_3F]
  0803DCF4  0020              MOVS    R0, #0
  0803DCF6  8DF80300          STRB.W  R0, [SP,#0x40+var_3D]
  0803DCFA  0F20              MOVS    R0, #0xF
  0803DCFC  8DF80000          STRB.W  R0, [SP,#0x40+var_40]
  0803DD00  0D20              MOVS    R0, #0xD
  0803DD02  8DF80200          STRB.W  R0, [SP,#0x40+var_3E]
  0803DD06  0020              MOVS    R0, #0
  0803DD08  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  0803DD0C  0320              MOVS    R0, #3
  0803DD0E  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  0803DD12  0322              MOVS    R2, #3
  0803DD14  05F26B21          ADDW    R1, R5, #0x26B
  0803DD18  05A8              ADD     R0, SP, #0x40+var_2C
  0803DD1A  F2F7B5FC          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  0803DD1E  05A8              ADD     R0, SP, #0x40+var_2C
  0803DD20  0290              STR     R0, [SP,#0x40+var_38]
  0803DD22  0022              MOVS    R2, #0
  0803DD24  01A9              ADD     R1, SP, #0x40+var_3C
  0803DD26  00A8              ADD     R0, SP, #0x40+var_40
  0803DD28  FCF754FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803DD2C  1F20              MOVS    R0, #0x1F
  0803DD2E  8DF80000          STRB.W  R0, [SP,#0x40+var_40]
  0803DD32  3820              MOVS    R0, #0x38 ; '8'
  0803DD34  8DF80200          STRB.W  R0, [SP,#0x40+var_3E]
  0803DD38  0220              MOVS    R0, #2
  0803DD3A  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  0803DD3E  0A20              MOVS    R0, #0xA
  0803DD40  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  0803DD44  0246              MOV     R2, R0
  0803DD46  05F26E21          ADDW    R1, R5, #0x26E
  0803DD4A  09A8              ADD     R0, SP, #0x40+var_1C
  0803DD4C  F2F79CFC          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  0803DD50  09A8              ADD     R0, SP, #0x40+var_1C
  0803DD52  0290              STR     R0, [SP,#0x40+var_38]
  0803DD54  0022              MOVS    R2, #0
  0803DD56  01A9              ADD     R1, SP, #0x40+var_3C
  0803DD58  00A8              ADD     R0, SP, #0x40+var_40
  0803DD5A  FCF73BFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803DD5E  5820              MOVS    R0, #0x58 ; 'X'
  0803DD60  8DF80000          STRB.W  R0, [SP,#0x40+var_40]
  0803DD64  0620              MOVS    R0, #6
  0803DD66  8DF80200          STRB.W  R0, [SP,#0x40+var_3E]
  0803DD6A  0020              MOVS    R0, #0
  0803DD6C  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  0803DD70  0120              MOVS    R0, #1
  0803DD72  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  0803DD76  05F27820          ADDW    R0, R5, #0x278
  0803DD7A  04A9              ADD     R1, SP, #0x40+var_30
  0803DD7C  0278              LDRB    R2, [R0]
  0803DD7E  0A70              STRB    R2, [R1]
  0803DD80  04A8              ADD     R0, SP, #0x40+var_30
  0803DD82  0290              STR     R0, [SP,#0x40+var_38]
  0803DD84  0022              MOVS    R2, #0
  0803DD86  01A9              ADD     R1, SP, #0x40+var_3C
  0803DD88  00A8              ADD     R0, SP, #0x40+var_40
  0803DD8A  FCF723FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803DD8E  5F20              MOVS    R0, #0x5F ; '_'
  0803DD90  8DF80000          STRB.W  R0, [SP,#0x40+var_40]
  0803DD94  3820              MOVS    R0, #0x38 ; '8'
  0803DD96  8DF80200          STRB.W  R0, [SP,#0x40+var_3E]
  0803DD9A  0220              MOVS    R0, #2
  0803DD9C  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  0803DDA0  0A20              MOVS    R0, #0xA
  0803DDA2  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  0803DDA6  0246              MOV     R2, R0
  0803DDA8  05F27921          ADDW    R1, R5, #0x279
  0803DDAC  06A8              ADD     R0, SP, #0x40+var_28
  0803DDAE  F2F76BFC          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  0803DDB2  06A8              ADD     R0, SP, #0x40+var_28
  0803DDB4  0290              STR     R0, [SP,#0x40+var_38]
  0803DDB6  0022              MOVS    R2, #0
  0803DDB8  01A9              ADD     R1, SP, #0x40+var_3C
  0803DDBA  00A8              ADD     R0, SP, #0x40+var_40
  0803DDBC  FCF70AFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803DDC0  05F23205          ADDW    R5, R5, #0x32 ; '2'
  0803DDC4  1C34              ADDS    R4, #0x1C
  0803DDC6  761E              SUBS    R6, R6, #1
  0803DDC8  7FF480AF          BNE.W   loc_803DCCC  ; XREF OUT: 0x0803DCCC:loc_803DCCC
  0803DDCC  0CB0              ADD     SP, SP, #0x30 ; '0'
  0803DDCE  70BD              POP     {R4-R6,PC}
