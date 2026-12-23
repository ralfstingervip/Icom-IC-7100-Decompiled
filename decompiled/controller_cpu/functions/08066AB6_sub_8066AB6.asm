; ============================================================================
; Function: sub_8066AB6
; Address:  0x08066AB6 - 0x08066B96 (size=224 bytes, chunks=1)
; Callees (24):
;   -> 0x08064390 (sub_8064390) [Code_Near_Call]
;   -> 0x08031BA6 (sub_8031BA6) [Code_Near_Call]
;   -> 0x080314EE (sub_80314EE) [Code_Near_Call]
;   -> 0x08001CEE (sub_8001CEE) [Code_Near_Call]
;   -> 0x080022AE (sub_80022AE) [Code_Near_Call]
;   -> 0x0800203C (sub_800203C) [Code_Near_Call]
;   -> 0x08033924 (sub_8033924) [Code_Near_Call]
;   -> 0x080022D4 (sub_80022D4) [Code_Near_Call]
;   -> 0x080022C0 (sub_80022C0) [Code_Near_Call]
;   -> 0x08040BD8 (sub_8040BD8) [Code_Near_Call]
;   -> 0x08064C28 (sub_8064C28) [Code_Near_Call]
;   -> 0x08030E6A (sub_8030E6A) [Code_Near_Call]
;   -> 0x080315E4 (sub_80315E4) [Code_Near_Call]
;   -> 0x08031B00 (sub_8031B00) [Code_Near_Call]
;   -> 0x080323AC (sub_80323AC) [Code_Near_Call]
;   -> 0x08044F64 (sub_8044F64) [Code_Near_Call]
;   -> 0x08031DD8 (sub_8031DD8) [Code_Near_Call]
;   -> 0x08032526 (sub_8032526) [Code_Near_Call]
;   -> 0x0803264A (sub_803264A) [Code_Near_Call]
;   -> 0x08032960 (sub_8032960) [Code_Near_Call]
;   -> 0x080647CE (sub_80647CE) [Code_Near_Call]
;   -> 0x080647F6 (sub_80647F6) [Code_Near_Call]
;   -> 0x08031182 (sub_8031182) [Code_Near_Call]
;   -> 0x08031584 (sub_8031584) [Code_Near_Call]
; ============================================================================

sub_8066AB6:
  ; XREF IN: 0x08066F28(Data_Offset)
  08066AB6  30B5              PUSH    {R4,R5,LR}
  08066AB8  85B0              SUB     SP, SP, #0x14
  08066ABA  FDF769FC          BL      sub_8064390  ; XREF OUT: 0x08064390:sub_8064390
  08066ABE  6748              LDR     R0, =byte_20001FB4  ; XREF OUT: 0x08066C5C:off_8066C5C, 0x20001FB4:byte_20001FB4
  08066AC0  0021              MOVS    R1, #0
  08066AC2  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FB4:byte_20001FB4
  08066AC4  664C              LDR     R4, =byte_20001FB5  ; XREF OUT: 0x08066C60:off_8066C60, 0x20001FB5:byte_20001FB5
  08066AC6  2170              STRB    R1, [R4]  ; XREF OUT: 0x20001FB5:byte_20001FB5
  08066AC8  664D              LDR     R5, =byte_20001FB6  ; XREF OUT: 0x08066C64:off_8066C64, 0x20001FB6:byte_20001FB6
  08066ACA  2970              STRB    R1, [R5]  ; XREF OUT: 0x20001FB6:byte_20001FB6
  08066ACC  6648              LDR     R0, =byte_20001FB7  ; XREF OUT: 0x08066C68:off_8066C68, 0x20001FB7:byte_20001FB7
  08066ACE  0170              STRB    R1, [R0]  ; XREF OUT: 0x20001FB7:byte_20001FB7
  08066AD0  CBF769F8          BL      sub_8031BA6  ; XREF OUT: 0x08031BA6:sub_8031BA6
  08066AD4  6548              LDR     R0, =unk_20001044  ; XREF OUT: 0x08066C6C:off_8066C6C, 0x20001044:unk_20001044
  08066AD6  8079              LDRB    R0, [R0,#(byte_2000104A - 0x20001044)]  ; XREF OUT: 0x2000104A:byte_2000104A
  08066AD8  CAF709FD          BL      sub_80314EE  ; XREF OUT: 0x080314EE:sub_80314EE
  08066ADC  0121              MOVS    R1, #1
  08066ADE  0120              MOVS    R0, #1
  08066AE0  9BF705F9          BL      sub_8001CEE  ; XREF OUT: 0x08001CEE:sub_8001CEE
  08066AE4  01A8              ADD     R0, SP, #0x20+var_1C
  08066AE6  9BF7E2FB          BL      sub_80022AE  ; XREF OUT: 0x080022AE:sub_80022AE
  08066AEA  1F20              MOVS    R0, #0x1F
  08066AEC  ADF80400          STRH.W  R0, [SP,#0x20+var_1C]
  08066AF0  9820              MOVS    R0, #0x98
  08066AF2  ADF80800          STRH.W  R0, [SP,#0x20+var_18]
  08066AF6  01A9              ADD     R1, SP, #0x20+var_1C
  08066AF8  4FF08040          MOV.W   R0, #0x40000000
  08066AFC  9BF79EFA          BL      sub_800203C  ; XREF OUT: 0x0800203C:sub_800203C
  08066B00  1C20              MOVS    R0, #0x1C
  08066B02  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  08066B06  0120              MOVS    R0, #1
  08066B08  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  08066B0C  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  08066B10  8DF80300          STRB.W  R0, [SP,#0x20+var_1D]
  08066B14  00A8              ADD     R0, SP, #0x20+var_20
  08066B16  CCF705FF          BL      sub_8033924  ; XREF OUT: 0x08033924:sub_8033924
  08066B1A  0122              MOVS    R2, #1
  08066B1C  1146              MOV     R1, R2
  08066B1E  4FF08040          MOV.W   R0, #0x40000000
  08066B22  9BF7D7FB          BL      sub_80022D4  ; XREF OUT: 0x080022D4:sub_80022D4
  08066B26  0121              MOVS    R1, #1
  08066B28  4FF08040          MOV.W   R0, #0x40000000
  08066B2C  9BF7C8FB          BL      sub_80022C0  ; XREF OUT: 0x080022C0:sub_80022C0
  08066B30  0A20              MOVS    R0, #0xA
  08066B32  DAF751F8          BL      sub_8040BD8  ; XREF OUT: 0x08040BD8:sub_8040BD8
  08066B36  0B20              MOVS    R0, #0xB
  08066B38  DAF74EF8          BL      sub_8040BD8  ; XREF OUT: 0x08040BD8:sub_8040BD8
  08066B3C  4C48              LDR     R0, =byte_20001E24  ; XREF OUT: 0x08066C70:off_8066C70, 0x20001E24:byte_20001E24
  08066B3E  0078              LDRB    R0, [R0]  ; XREF OUT: 0x20001E24:byte_20001E24
  08066B40  0428              CMP     R0, #4
  08066B42  03D0              BEQ     loc_8066B4C  ; XREF OUT: 0x08066B4C:loc_8066B4C
  08066B44  0528              CMP     R0, #5
  08066B46  04D3              BCC     loc_8066B52  ; XREF OUT: 0x08066B52:loc_8066B52
  08066B48  FEF76EF8          BL      sub_8064C28  ; XREF OUT: 0x08064C28:sub_8064C28
loc_8066B4C:
  ; XREF IN: 0x08066B42(Code_Near_Jump)
  08066B4C  0020              MOVS    R0, #0
  08066B4E  CAF78CF9          BL      sub_8030E6A  ; XREF OUT: 0x08030E6A:sub_8030E6A
loc_8066B52:
  ; XREF IN: 0x08066B46(Code_Near_Jump), 0x08066B84(Code_Near_Jump), 0x08066B94(Code_Near_Jump)
  08066B52  0120              MOVS    R0, #1
  08066B54  CAF746FD          BL      sub_80315E4  ; XREF OUT: 0x080315E4:sub_80315E4
  08066B58  CAF7D2FF          BL      sub_8031B00  ; XREF OUT: 0x08031B00:sub_8031B00
  08066B5C  CBF726FC          BL      sub_80323AC  ; XREF OUT: 0x080323AC:sub_80323AC
  08066B60  DEF700FA          BL      sub_8044F64  ; XREF OUT: 0x08044F64:sub_8044F64
  08066B64  CBF738F9          BL      sub_8031DD8  ; XREF OUT: 0x08031DD8:sub_8031DD8
  08066B68  CBF7DDFC          BL      sub_8032526  ; XREF OUT: 0x08032526:sub_8032526
  08066B6C  CBF76DFD          BL      sub_803264A  ; XREF OUT: 0x0803264A:sub_803264A
  08066B70  CBF7F6FE          BL      sub_8032960  ; XREF OUT: 0x08032960:sub_8032960
  08066B74  FDF72BFE          BL      sub_80647CE  ; XREF OUT: 0x080647CE:sub_80647CE
  08066B78  FDF73DFE          BL      sub_80647F6  ; XREF OUT: 0x080647F6:sub_80647F6
  08066B7C  CAF701FB          BL      sub_8031182  ; XREF OUT: 0x08031182:sub_8031182
  08066B80  2878              LDRB    R0, [R5]  ; XREF OUT: 0x20001FB6:byte_20001FB6
  08066B82  0128              CMP     R0, #1
  08066B84  E5D1              BNE     loc_8066B52  ; XREF OUT: 0x08066B52:loc_8066B52
  08066B86  0020              MOVS    R0, #0
  08066B88  2870              STRB    R0, [R5]  ; XREF OUT: 0x20001FB6:byte_20001FB6
  08066B8A  0120              MOVS    R0, #1
  08066B8C  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001FB5:byte_20001FB5
  08066B8E  0A20              MOVS    R0, #0xA
  08066B90  CAF7F8FC          BL      sub_8031584  ; XREF OUT: 0x08031584:sub_8031584
  08066B94  DDE7              B       loc_8066B52  ; XREF OUT: 0x08066B52:loc_8066B52
