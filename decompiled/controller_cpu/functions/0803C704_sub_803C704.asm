; ============================================================================
; Function: sub_803C704
; Address:  0x0803C704 - 0x0803C84A (size=326 bytes, chunks=1)
; Callers (1):
;   <- 0x0803BD7A (sub_803BD58) [Code_Near_Jump]
; Callees (7):
;   -> 0x0803A48C (sub_803A48C) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0803D0BC (sub_803CECC) [Code_Near_Jump]
; ============================================================================

sub_803C704:
  ; XREF IN: 0x0803BD7A(Code_Near_Jump)
  0803C704  2DE9F247          PUSH.W  {R1,R4-R10,LR}
  0803C708  87B0              SUB     SP, SP, #0x1C
  0803C70A  0446              MOV     R4, R0
  0803C70C  1546              MOV     R5, R2
  0803C70E  0026              MOVS    R6, #0
  0803C710  ADF80860          STRH.W  R6, [SP,#0x40+var_38]
  0803C714  002C              CMP     R4, #0
  0803C716  18BF              IT NE
  0803C718  002D              CMPNE   R5, #0
  0803C71A  00F09480          BEQ.W   loc_803C846  ; XREF OUT: 0x0803C846:loc_803C846
  0803C71E  2621              MOVS    R1, #0x26 ; '&'
  0803C720  FDF7B4FE          BL      sub_803A48C  ; XREF OUT: 0x0803A48C:sub_803A48C
  0803C724  A078              LDRB    R0, [R4,#2]
  0803C726  821F              SUBS    R2, R0, #6
  0803C728  D2B2              UXTB    R2, R2
  0803C72A  2B21              MOVS    R1, #0x2B ; '+'
  0803C72C  2078              LDRB    R0, [R4]
  0803C72E  801D              ADDS    R0, R0, #6
  0803C730  C0B2              UXTB    R0, R0
  0803C732  F2F7BBFB          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803C736  A078              LDRB    R0, [R4,#2]
  0803C738  821F              SUBS    R2, R0, #6
  0803C73A  D2B2              UXTB    R2, R2
  0803C73C  4721              MOVS    R1, #0x47 ; 'G'
  0803C73E  2078              LDRB    R0, [R4]
  0803C740  801D              ADDS    R0, R0, #6
  0803C742  C0B2              UXTB    R0, R0
  0803C744  F2F7B2FB          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803C748  A078              LDRB    R0, [R4,#2]
  0803C74A  821F              SUBS    R2, R0, #6
  0803C74C  D2B2              UXTB    R2, R2
  0803C74E  6321              MOVS    R1, #0x63 ; 'c'
  0803C750  2078              LDRB    R0, [R4]
  0803C752  801D              ADDS    R0, R0, #6
  0803C754  C0B2              UXTB    R0, R0
  0803C756  F2F7A9FB          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0803C75A  07AA              ADD     R2, SP, #0x40+var_24
  0803C75C  0021              MOVS    R1, #0
  0803C75E  04A8              ADD     R0, SP, #0x40+var_30
  0803C760  03F0A1FE          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0803C764  9DF81000          LDRB.W  R0, [SP,#0x40+var_30]
  0803C768  0728              CMP     R0, #7
  0803C76A  14D1              BNE     loc_803C796  ; XREF OUT: 0x0803C796:loc_803C796
  0803C76C  DFF83427          LDR.W   R2, =unk_80559A4  ; XREF OUT: 0x0803CEA4:off_803CEA4, 0x080559A4:unk_80559A4
  0803C770  6878              LDRB    R0, [R5,#1]
  0803C772  2978              LDRB    R1, [R5]
  0803C774  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0803C778  02EB4010          ADD.W   R0, R2, R0,LSL#5
  0803C77C  007A              LDRB    R0, [R0,#8]
  0803C77E  10B1              CBZ     R0, loc_803C786  ; XREF OUT: 0x0803C786:loc_803C786
  0803C780  0620              MOVS    R0, #6
  0803C782  8DF81000          STRB.W  R0, [SP,#0x40+var_30]
loc_803C786:
  ; XREF IN: 0x0803C77E(Code_Near_Jump)
  0803C786  6878              LDRB    R0, [R5,#1]
  0803C788  2978              LDRB    R1, [R5]
  0803C78A  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0803C78E  4001              LSLS    R0, R0, #5
  0803C790  805C              LDRB    R0, [R0,R2]
  0803C792  461C              ADDS    R6, R0, #1
  0803C794  F6B2              UXTB    R6, R6
loc_803C796:
  ; XREF IN: 0x0803C76A(Code_Near_Jump)
  0803C796  0020              MOVS    R0, #0
  0803C798  8DF81900          STRB.W  R0, [SP,#0x40+var_27]
  0803C79C  8DF81A00          STRB.W  R0, [SP,#0x40+var_26]
  0803C7A0  8046              MOV     R8, R0
  0803C7A2  2F46              MOV     R7, R5
  0803C7A4  4FF00F09          MOV.W   R9, #0xF
  0803C7A8  DFF8F8A6          LDR.W   R10, =unk_80559A4  ; XREF OUT: 0x0803CEA4:off_803CEA4, 0x080559A4:unk_80559A4
loc_803C7AC:
  ; XREF IN: 0x0803C844(Code_Near_Jump)
  0803C7AC  84F80190          STRB.W  R9, [R4,#1]
  0803C7B0  B879              LDRB    R0, [R7,#6]
  0803C7B2  FF28              CMP     R0, #0xFF
  0803C7B4  3FD0              BEQ     loc_803C836  ; XREF OUT: 0x0803C836:loc_803C836
  0803C7B6  2078              LDRB    R0, [R4]
  0803C7B8  0930              ADDS    R0, #9
  0803C7BA  8DF80C00          STRB.W  R0, [SP,#0x40+var_34]
  0803C7BE  6078              LDRB    R0, [R4,#1]
  0803C7C0  0930              ADDS    R0, #9
  0803C7C2  8DF80D00          STRB.W  R0, [SP,#0x40+var_33]
  0803C7C6  9620              MOVS    R0, #0x96
  0803C7C8  8DF80E00          STRB.W  R0, [SP,#0x40+var_32]
  0803C7CC  0020              MOVS    R0, #0
  0803C7CE  8DF80F00          STRB.W  R0, [SP,#0x40+var_31]
  0803C7D2  B879              LDRB    R0, [R7,#6]
  0803C7D4  3018              ADDS    R0, R6, R0
  0803C7D6  6978              LDRB    R1, [R5,#1]
  0803C7D8  2A78              LDRB    R2, [R5]
  0803C7DA  02EB0121          ADD.W   R1, R2, R1,LSL#8
  0803C7DE  0AEB4111          ADD.W   R1, R10, R1,LSL#5
  0803C7E2  C969              LDR     R1, [R1,#0x1C]
  0803C7E4  51F82000          LDR.W   R0, [R1,R0,LSL#2]
  0803C7E8  0590              STR     R0, [SP,#0x40+var_2C]
  0803C7EA  B879              LDRB    R0, [R7,#6]
  0803C7EC  3018              ADDS    R0, R6, R0
  0803C7EE  6978              LDRB    R1, [R5,#1]
  0803C7F0  2A78              LDRB    R2, [R5]
  0803C7F2  02EB0121          ADD.W   R1, R2, R1,LSL#8
  0803C7F6  0AEB4111          ADD.W   R1, R10, R1,LSL#5
  0803C7FA  C969              LDR     R1, [R1,#0x1C]
  0803C7FC  51F82000          LDR.W   R0, [R1,R0,LSL#2]
  0803C800  F3F78CFF          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  0803C804  8DF81800          STRB.W  R0, [SP,#0x40+var_28]
  0803C808  02A8              ADD     R0, SP, #0x40+var_38
  0803C80A  0190              STR     R0, [SP,#0x40+var_3C]
  0803C80C  0DF10900          ADD.W   R0, SP, #0x40+var_38+1
  0803C810  0090              STR     R0, [SP,#0x40+var_40]
  0803C812  9DF80E30          LDRB.W  R3, [SP,#0x40+var_32]
  0803C816  04AA              ADD     R2, SP, #0x40+var_30
  0803C818  5FFA88F1          UXTB.W  R1, R8
  0803C81C  0020              MOVS    R0, #0
  0803C81E  01F069FE          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803C822  9DF80800          LDRB.W  R0, [SP,#0x40+var_38]
  0803C826  0090              STR     R0, [SP,#0x40+var_40]
  0803C828  9DF80930          LDRB.W  R3, [SP,#0x40+var_38+1]
  0803C82C  0022              MOVS    R2, #0
  0803C82E  04A9              ADD     R1, SP, #0x40+var_30
  0803C830  03A8              ADD     R0, SP, #0x40+var_34
  0803C832  FDF714FF          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_803C836:
  ; XREF IN: 0x0803C7B4(Code_Near_Jump)
  0803C836  08F10108          ADD.W   R8, R8, #1
  0803C83A  09F11C09          ADD.W   R9, R9, #0x1C
  0803C83E  7F1C              ADDS    R7, R7, #1
  0803C840  B8F1040F          CMP.W   R8, #4
  0803C844  B2DB              BLT     loc_803C7AC  ; XREF OUT: 0x0803C7AC:loc_803C7AC
loc_803C846:
  ; XREF IN: 0x0803C71A(Code_Near_Jump)
  0803C846  00F039BC          B.W     loc_803D0BC  ; XREF OUT: 0x0803D0BC:loc_803D0BC
