; ============================================================================
; Function: sub_803E930
; Address:  0x0803E930 - 0x0803EBF0 (size=704 bytes, chunks=1)
; Callers (1):
;   <- 0x0803F438 (sub_803F40C) [Code_Near_Call]
; Callees (6):
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0803E600 (sub_803E570) [Code_Near_Jump]
; Strings referenced (3):
;   0x0803EBF4: 'RXRPT1'
;   0x0803EBFC: 'RXRPT2'
;   0x0803EC0C: 'FREQUENCY:'
; ============================================================================

sub_803E930:
  ; XREF IN: 0x0803F438(Code_Near_Call)
  0803E930  2DE9F043          PUSH.W  {R4-R9,LR}
  0803E934  87B0              SUB     SP, SP, #0x1C
  0803E936  8046              MOV     R8, R0
  0803E938  8946              MOV     R9, R1
  0803E93A  1646              MOV     R6, R2
  0803E93C  1F46              MOV     R7, R3
  0803E93E  0E9C              LDR     R4, [SP,#0x38+arg_0]
  0803E940  002C              CMP     R4, #0
  0803E942  00F05481          BEQ.W   loc_803EBEE  ; XREF OUT: 0x0803EBEE:loc_803EBEE
  0803E946  0020              MOVS    R0, #0
  0803E948  8DF80B00          STRB.W  R0, [SP,#0x38+var_2D]
  0803E94C  8DF81500          STRB.W  R0, [SP,#0x38+var_23]
  0803E950  8DF81600          STRB.W  R0, [SP,#0x38+var_22]
  0803E954  607A              LDRB    R0, [R4,#9]
  0803E956  0006              LSLS    R0, R0, #0x18
  0803E958  00F10C81          BMI.W   loc_803EB74  ; XREF OUT: 0x0803EB74:loc_803EB74
  0803E95C  0520              MOVS    R0, #5
  0803E95E  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803E962  1420              MOVS    R0, #0x14
  0803E964  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803E968  4820              MOVS    R0, #0x48 ; 'H'
  0803E96A  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803E96E  0320              MOVS    R0, #3
  0803E970  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  0803E974  0620              MOVS    R0, #6
  0803E976  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0803E97A  0FF27820          ADR.W   R0, aRxrpt1; "RXRPT1"  ; XREF OUT: 0x0803EBF4:aRxrpt1
  0803E97E  0490              STR     R0, [SP,#0x38+var_28]
  0803E980  0022              MOVS    R2, #0
  0803E982  03A9              ADD     R1, SP, #0x38+var_2C
  0803E984  02A8              ADD     R0, SP, #0x38+var_30
  0803E986  FBF725FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803E98A  0020              MOVS    R0, #0
  0803E98C  0090              STR     R0, [SP,#0x38+var_38]
  0803E98E  0023              MOVS    R3, #0
  0803E990  9DF81420          LDRB.W  R2, [SP,#0x38+var_24]
  0803E994  0499              LDR     R1, [SP,#0x38+var_28]
  0803E996  9DF80C00          LDRB.W  R0, [SP,#0x38+var_2C]
  0803E99A  F1F7F5F9          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803E99E  9DF80810          LDRB.W  R1, [SP,#0x38+var_30]
  0803E9A2  4018              ADDS    R0, R0, R1
  0803E9A4  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803E9A8  1420              MOVS    R0, #0x14
  0803E9AA  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803E9AE  8DF80C80          STRB.W  R8, [SP,#0x38+var_2C]
  0803E9B2  0120              MOVS    R0, #1
  0803E9B4  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0803E9B8  8DA5              ADR     R5, unk_803EBF0  ; XREF OUT: 0x0803EBF0:unk_803EBF0
  0803E9BA  0495              STR     R5, [SP,#0x38+var_28]
  0803E9BC  0020              MOVS    R0, #0
  0803E9BE  0090              STR     R0, [SP,#0x38+var_38]
  0803E9C0  0346              MOV     R3, R0
  0803E9C2  0122              MOVS    R2, #1
  0803E9C4  2946              MOV     R1, R5
  0803E9C6  4046              MOV     R0, R8
  0803E9C8  F1F7DEF9          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803E9CC  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803E9D0  0022              MOVS    R2, #0
  0803E9D2  03A9              ADD     R1, SP, #0x38+var_2C
  0803E9D4  02A8              ADD     R0, SP, #0x38+var_30
  0803E9D6  FBF7FDFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803E9DA  0F20              MOVS    R0, #0xF
  0803E9DC  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803E9E0  2420              MOVS    R0, #0x24 ; '$'
  0803E9E2  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803E9E6  9020              MOVS    R0, #0x90
  0803E9E8  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803E9EC  0320              MOVS    R0, #3
  0803E9EE  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  0803E9F2  0D21              MOVS    R1, #0xD
  0803E9F4  04F11D00          ADD.W   R0, R4, #0x1D
  0803E9F8  F1F796F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803E9FC  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0803EA00  04F21D00          ADDW    R0, R4, #0x1D
  0803EA04  0490              STR     R0, [SP,#0x38+var_28]
  0803EA06  0022              MOVS    R2, #0
  0803EA08  03A9              ADD     R1, SP, #0x38+var_2C
  0803EA0A  02A8              ADD     R0, SP, #0x38+var_30
  0803EA0C  FBF7E2FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803EA10  0F20              MOVS    R0, #0xF
  0803EA12  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803EA16  3420              MOVS    R0, #0x34 ; '4'
  0803EA18  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803EA1C  9020              MOVS    R0, #0x90
  0803EA1E  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803EA22  8DF80C90          STRB.W  R9, [SP,#0x38+var_2C]
  0803EA26  1221              MOVS    R1, #0x12
  0803EA28  04F10B00          ADD.W   R0, R4, #0xB
  0803EA2C  F1F77CF9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803EA30  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0803EA34  04F20B00          ADDW    R0, R4, #0xB
  0803EA38  0490              STR     R0, [SP,#0x38+var_28]
  0803EA3A  0197              STR     R7, [SP,#0x38+var_34]
  0803EA3C  0096              STR     R6, [SP,#0x38+var_38]
  0803EA3E  9DF80A30          LDRB.W  R3, [SP,#0x38+var_2E]
  0803EA42  03AA              ADD     R2, SP, #0x38+var_2C
  0803EA44  0021              MOVS    R1, #0
  0803EA46  0846              MOV     R0, R1
  0803EA48  FFF754FD          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803EA4C  3878              LDRB    R0, [R7]
  0803EA4E  0090              STR     R0, [SP,#0x38+var_38]
  0803EA50  3378              LDRB    R3, [R6]
  0803EA52  0022              MOVS    R2, #0
  0803EA54  03A9              ADD     R1, SP, #0x38+var_2C
  0803EA56  02A8              ADD     R0, SP, #0x38+var_30
  0803EA58  FBF701FE          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0803EA5C  0520              MOVS    R0, #5
  0803EA5E  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803EA62  4420              MOVS    R0, #0x44 ; 'D'
  0803EA64  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803EA68  4820              MOVS    R0, #0x48 ; 'H'
  0803EA6A  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803EA6E  0320              MOVS    R0, #3
  0803EA70  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  0803EA74  0620              MOVS    R0, #6
  0803EA76  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0803EA7A  0FF28010          ADR.W   R0, aRxrpt2; "RXRPT2"  ; XREF OUT: 0x0803EBFC:aRxrpt2
  0803EA7E  0490              STR     R0, [SP,#0x38+var_28]
  0803EA80  0022              MOVS    R2, #0
  0803EA82  03A9              ADD     R1, SP, #0x38+var_2C
  0803EA84  02A8              ADD     R0, SP, #0x38+var_30
  0803EA86  FBF7A5FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803EA8A  0020              MOVS    R0, #0
  0803EA8C  0090              STR     R0, [SP,#0x38+var_38]
  0803EA8E  0346              MOV     R3, R0
  0803EA90  9DF81420          LDRB.W  R2, [SP,#0x38+var_24]
  0803EA94  0499              LDR     R1, [SP,#0x38+var_28]
  0803EA96  9DF80C00          LDRB.W  R0, [SP,#0x38+var_2C]
  0803EA9A  F1F775F9          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803EA9E  9DF80810          LDRB.W  R1, [SP,#0x38+var_30]
  0803EAA2  4018              ADDS    R0, R0, R1
  0803EAA4  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803EAA8  4420              MOVS    R0, #0x44 ; 'D'
  0803EAAA  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803EAAE  8DF80C80          STRB.W  R8, [SP,#0x38+var_2C]
  0803EAB2  0120              MOVS    R0, #1
  0803EAB4  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0803EAB8  0495              STR     R5, [SP,#0x38+var_28]
  0803EABA  0020              MOVS    R0, #0
  0803EABC  0090              STR     R0, [SP,#0x38+var_38]
  0803EABE  0346              MOV     R3, R0
  0803EAC0  0122              MOVS    R2, #1
  0803EAC2  2946              MOV     R1, R5
  0803EAC4  4046              MOV     R0, R8
  0803EAC6  F1F75FF9          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  0803EACA  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803EACE  0022              MOVS    R2, #0
  0803EAD0  03A9              ADD     R1, SP, #0x38+var_2C
  0803EAD2  02A8              ADD     R0, SP, #0x38+var_30
  0803EAD4  FBF77EFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803EAD8  0F20              MOVS    R0, #0xF
  0803EADA  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803EADE  5420              MOVS    R0, #0x54 ; 'T'
  0803EAE0  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803EAE4  9020              MOVS    R0, #0x90
  0803EAE6  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803EAEA  0320              MOVS    R0, #3
  0803EAEC  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  0803EAF0  0D21              MOVS    R1, #0xD
  0803EAF2  04F13D00          ADD.W   R0, R4, #0x3D ; '='
  0803EAF6  F1F717F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803EAFA  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0803EAFE  04F23D00          ADDW    R0, R4, #0x3D ; '='
  0803EB02  0490              STR     R0, [SP,#0x38+var_28]
  0803EB04  0022              MOVS    R2, #0
  0803EB06  03A9              ADD     R1, SP, #0x38+var_2C
  0803EB08  02A8              ADD     R0, SP, #0x38+var_30
  0803EB0A  FBF763FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803EB0E  0F20              MOVS    R0, #0xF
  0803EB10  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803EB14  6420              MOVS    R0, #0x64 ; 'd'
  0803EB16  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803EB1A  9020              MOVS    R0, #0x90
  0803EB1C  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803EB20  8DF80C90          STRB.W  R9, [SP,#0x38+var_2C]
  0803EB24  1221              MOVS    R1, #0x12
  0803EB26  04F12B00          ADD.W   R0, R4, #0x2B ; '+'
  0803EB2A  F1F7FDF8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803EB2E  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0803EB32  04F22B00          ADDW    R0, R4, #0x2B ; '+'
  0803EB36  0490              STR     R0, [SP,#0x38+var_28]
  0803EB38  0197              STR     R7, [SP,#0x38+var_34]
  0803EB3A  0096              STR     R6, [SP,#0x38+var_38]
  0803EB3C  9DF80A30          LDRB.W  R3, [SP,#0x38+var_2E]
  0803EB40  03AA              ADD     R2, SP, #0x38+var_2C
  0803EB42  0021              MOVS    R1, #0
  0803EB44  0120              MOVS    R0, #1
  0803EB46  FFF7D5FC          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803EB4A  3878              LDRB    R0, [R7]
  0803EB4C  0090              STR     R0, [SP,#0x38+var_38]
  0803EB4E  3378              LDRB    R3, [R6]
  0803EB50  0022              MOVS    R2, #0
  0803EB52  03A9              ADD     R1, SP, #0x38+var_2C
  0803EB54  02A8              ADD     R0, SP, #0x38+var_30
  0803EB56  FBF782FD          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0803EB5A  4D20              MOVS    R0, #0x4D ; 'M'
  0803EB5C  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803EB60  4520              MOVS    R0, #0x45 ; 'E'
  0803EB62  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803EB66  3820              MOVS    R0, #0x38 ; '8'
  0803EB68  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803EB6C  0220              MOVS    R0, #2
  0803EB6E  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  0803EB72  2BE0              B       loc_803EBCC  ; XREF OUT: 0x0803EBCC:loc_803EBCC
loc_803EB74:
  ; XREF IN: 0x0803E958(Code_Near_Jump)
  0803EB74  0520              MOVS    R0, #5
  0803EB76  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803EB7A  1420              MOVS    R0, #0x14
  0803EB7C  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803EB80  4820              MOVS    R0, #0x48 ; 'H'
  0803EB82  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803EB86  8DF80C80          STRB.W  R8, [SP,#0x38+var_2C]
  0803EB8A  B8F1070F          CMP.W   R8, #7
  0803EB8E  02BF              ITTT EQ
  0803EB90  0720              MOVEQ   R0, #7
  0803EB92  8DF81400          STRBEQ.W R0, [SP,#0x38+var_24]
  0803EB96  0FF26C00          ADREQ.W R0, unk_803EC04  ; XREF OUT: 0x0803EC04:unk_803EC04
  0803EB9A  04D0              BEQ     loc_803EBA6  ; XREF OUT: 0x0803EBA6:loc_803EBA6
  0803EB9C  0A20              MOVS    R0, #0xA
  0803EB9E  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0803EBA2  0FF26800          ADR.W   R0, aFrequency; "FREQUENCY:"  ; XREF OUT: 0x0803EC0C:aFrequency
loc_803EBA6:
  ; XREF IN: 0x0803EB9A(Code_Near_Jump)
  0803EBA6  0490              STR     R0, [SP,#0x38+var_28]
  0803EBA8  0022              MOVS    R2, #0
  0803EBAA  03A9              ADD     R1, SP, #0x38+var_2C
  0803EBAC  02A8              ADD     R0, SP, #0x38+var_30
  0803EBAE  FBF711FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803EBB2  0F20              MOVS    R0, #0xF
  0803EBB4  8DF80800          STRB.W  R0, [SP,#0x38+var_30]
  0803EBB8  2420              MOVS    R0, #0x24 ; '$'
  0803EBBA  8DF80900          STRB.W  R0, [SP,#0x38+var_2F]
  0803EBBE  4820              MOVS    R0, #0x48 ; 'H'
  0803EBC0  8DF80A00          STRB.W  R0, [SP,#0x38+var_2E]
  0803EBC4  0320              MOVS    R0, #3
  0803EBC6  8DF80C00          STRB.W  R0, [SP,#0x38+var_2C]
  0803EBCA  0220              MOVS    R0, #2
loc_803EBCC:
  ; XREF IN: 0x0803EB72(Code_Near_Jump)
  0803EBCC  8DF81500          STRB.W  R0, [SP,#0x38+var_23]
  0803EBD0  0A21              MOVS    R1, #0xA
  0803EBD2  04F14A00          ADD.W   R0, R4, #0x4A ; 'J'
  0803EBD6  F1F7A7F8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803EBDA  8DF81400          STRB.W  R0, [SP,#0x38+var_24]
  0803EBDE  04F24A00          ADDW    R0, R4, #0x4A ; 'J'
  0803EBE2  0490              STR     R0, [SP,#0x38+var_28]
  0803EBE4  0022              MOVS    R2, #0
  0803EBE6  03A9              ADD     R1, SP, #0x38+var_2C
  0803EBE8  02A8              ADD     R0, SP, #0x38+var_30
  0803EBEA  FBF7F3FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_803EBEE:
  ; XREF IN: 0x0803E942(Code_Near_Jump)
  0803EBEE  07E5              B       loc_803E600  ; XREF OUT: 0x0803E600:loc_803E600
