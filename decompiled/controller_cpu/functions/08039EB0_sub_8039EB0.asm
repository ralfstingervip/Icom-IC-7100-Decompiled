; ============================================================================
; Function: sub_8039EB0
; Address:  0x08039EB0 - 0x0803A10A (size=602 bytes, chunks=1)
; Callees (11):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x080401BC (sub_80401BC) [Code_Near_Call]
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802FD88 (sub_802FD88) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x08030348 (sub_8030348) [Code_Near_Call]
;   -> 0x0803C0DE (sub_803C0DE) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F002 (sub_802F002) [Code_Near_Call]
; ============================================================================

sub_8039EB0:
  ; XREF IN: 0x0804082C(Data_Offset)
  08039EB0  30B5              PUSH    {R4,R5,LR}
  08039EB2  89B0              SUB     SP, SP, #0x24
  08039EB4  03A8              ADD     R0, SP, #0x30+var_24
  08039EB6  0021              MOVS    R1, #0
  08039EB8  0160              STR     R1, [R0]
  08039EBA  05A8              ADD     R0, SP, #0x30+var_1C
  08039EBC  0022              MOVS    R2, #0
  08039EBE  0B46              MOV     R3, R1
  08039EC0  0EC0              STM     R0!, {R1-R3}
  08039EC2  0DF11102          ADD.W   R2, SP, #0x30+var_1F
  08039EC6  04A8              ADD     R0, SP, #0x30+var_20
  08039EC8  06F0EDFA          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08039ECC  DFF87C45          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x0803A44C:off_803A44C, 0x20001044:unk_20001044
  08039ED0  04F58970          ADD.W   R0, R4, #0x112
  08039ED4  4178              LDRB    R1, [R0,#(byte_20001157 - 0x20001156)]  ; XREF OUT: 0x20001157:byte_20001157
  08039ED6  94F81221          LDRB.W  R2, [R4,#(byte_20001156 - 0x20001044)]  ; XREF OUT: 0x20001156:byte_20001156
  08039EDA  9DF81100          LDRB.W  R0, [SP,#0x30+var_1F]
  08039EDE  DFF87455          LDR.W   R5, =unk_805B75C  ; XREF OUT: 0x0803A454:off_803A454, 0x0805B75C:unk_805B75C
  08039EE2  02EB0123          ADD.W   R3, R2, R1,LSL#8
  08039EE6  9BB2              UXTH    R3, R3
  08039EE8  AD2B              CMP     R3, #0xAD
  08039EEA  0DD3              BCC     loc_8039F08  ; XREF OUT: 0x08039F08:loc_8039F08
  08039EEC  95F8711D          LDRB.W  R1, [R5,#(byte_805C4CD - 0x805B75C)]  ; XREF OUT: 0x0805C4CD:byte_805C4CD
  08039EF0  0191              STR     R1, [SP,#0x30+var_2C]
  08039EF2  0021              MOVS    R1, #0
  08039EF4  0091              STR     R1, [SP,#0x30+var_30]
  08039EF6  0023              MOVS    R3, #0
  08039EF8  0A46              MOV     R2, R1
  08039EFA  9DF81010          LDRB.W  R1, [SP,#0x30+var_20]
  08039EFE  05EBC000          ADD.W   R0, R5, R0,LSL#3
  08039F02  D0F8740D          LDR.W   R0, [R0,#0xD74]
  08039F06  10E0              B       loc_8039F2A  ; XREF OUT: 0x08039F2A:loc_8039F2A
loc_8039F08:
  ; XREF IN: 0x08039EEA(Code_Near_Jump)
  08039F08  02EB0121          ADD.W   R1, R2, R1,LSL#8
  08039F0C  01EB8102          ADD.W   R2, R1, R1,LSL#2
  08039F10  05EB8205          ADD.W   R5, R5, R2,LSL#2
  08039F14  6978              LDRB    R1, [R5,#1]
  08039F16  0191              STR     R1, [SP,#0x30+var_2C]
  08039F18  0021              MOVS    R1, #0
  08039F1A  0091              STR     R1, [SP,#0x30+var_30]
  08039F1C  0023              MOVS    R3, #0
  08039F1E  0A46              MOV     R2, R1
  08039F20  9DF81010          LDRB.W  R1, [SP,#0x30+var_20]
  08039F24  05EBC000          ADD.W   R0, R5, R0,LSL#3
  08039F28  4068              LDR     R0, [R0,#4]
loc_8039F2A:
  ; XREF IN: 0x08039F06(Code_Near_Jump)
  08039F2A  06F047F9          BL      sub_80401BC  ; XREF OUT: 0x080401BC:sub_80401BC
  08039F2E  7222              MOVS    R2, #0x72 ; 'r'
  08039F30  0E21              MOVS    R1, #0xE
  08039F32  0020              MOVS    R0, #0
  08039F34  F5F7E1F8          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08039F38  C622              MOVS    R2, #0xC6
  08039F3A  7F21              MOVS    R1, #0x7F
  08039F3C  0120              MOVS    R0, #1
  08039F3E  F4F7B5FF          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  08039F42  7222              MOVS    R2, #0x72 ; 'r'
  08039F44  0E21              MOVS    R1, #0xE
  08039F46  C720              MOVS    R0, #0xC7
  08039F48  F5F7D7F8          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  08039F4C  8920              MOVS    R0, #0x89
  08039F4E  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  08039F52  1E20              MOVS    R0, #0x1E
  08039F54  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  08039F58  1920              MOVS    R0, #0x19
  08039F5A  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
  08039F5E  0C20              MOVS    R0, #0xC
  08039F60  8DF80F00          STRB.W  R0, [SP,#0x30+var_21]
  08039F64  0020              MOVS    R0, #0
  08039F66  8DF81D00          STRB.W  R0, [SP,#0x30+var_13]
  08039F6A  0320              MOVS    R0, #3
  08039F6C  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  08039F70  8DF81C00          STRB.W  R0, [SP,#0x30+var_14]
  08039F74  D6A0              ADR     R0, unk_803A2D0  ; XREF OUT: 0x0803A2D0:unk_803A2D0
  08039F76  0690              STR     R0, [SP,#0x30+var_18]
  08039F78  0022              MOVS    R2, #0
  08039F7A  05A9              ADD     R1, SP, #0x30+var_1C
  08039F7C  03A8              ADD     R0, SP, #0x30+var_24
  08039F7E  00F029FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08039F82  0020              MOVS    R0, #0
  08039F84  0090              STR     R0, [SP,#0x30+var_30]
  08039F86  0023              MOVS    R3, #0
  08039F88  0322              MOVS    R2, #3
  08039F8A  0699              LDR     R1, [SP,#0x30+var_18]
  08039F8C  1046              MOV     R0, R2
  08039F8E  F5F7FBFE          BL      sub_802FD88  ; XREF OUT: 0x0802FD88:sub_802FD88
  08039F92  9DF80C10          LDRB.W  R1, [SP,#0x30+var_24]
  08039F96  4018              ADDS    R0, R0, R1
  08039F98  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  08039F9C  0620              MOVS    R0, #6
  08039F9E  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
  08039FA2  0020              MOVS    R0, #0
  08039FA4  8DF81D00          STRB.W  R0, [SP,#0x30+var_13]
  08039FA8  0720              MOVS    R0, #7
  08039FAA  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  08039FAE  0120              MOVS    R0, #1
  08039FB0  8DF81C00          STRB.W  R0, [SP,#0x30+var_14]
  08039FB4  C8A0              ADR     R0, unk_803A2D8  ; XREF OUT: 0x0803A2D8:unk_803A2D8
  08039FB6  0690              STR     R0, [SP,#0x30+var_18]
  08039FB8  0022              MOVS    R2, #0
  08039FBA  05A9              ADD     R1, SP, #0x30+var_1C
  08039FBC  03A8              ADD     R0, SP, #0x30+var_24
  08039FBE  00F009FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08039FC2  A920              MOVS    R0, #0xA9
  08039FC4  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  08039FC8  1E20              MOVS    R0, #0x1E
  08039FCA  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  08039FCE  1020              MOVS    R0, #0x10
  08039FD0  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
  08039FD4  0C20              MOVS    R0, #0xC
  08039FD6  8DF80F00          STRB.W  R0, [SP,#0x30+var_21]
  08039FDA  0020              MOVS    R0, #0
  08039FDC  8DF81D00          STRB.W  R0, [SP,#0x30+var_13]
  08039FE0  0320              MOVS    R0, #3
  08039FE2  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  08039FE6  04F2C815          ADDW    R5, R4, #0x1C8
  08039FEA  0221              MOVS    R1, #2
  08039FEC  2846              MOV     R0, R5
  08039FEE  F5F79BFE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  08039FF2  8DF81C00          STRB.W  R0, [SP,#0x30+var_14]
  08039FF6  0695              STR     R5, [SP,#0x30+var_18]
loc_8039FF8:
  ; XREF IN: 0x08039EAC(Data_Read)
  08039FF8  0022              MOVS    R2, #0
  08039FFA  05A9              ADD     R1, SP, #0x30+var_1C
  08039FFC  03A8              ADD     R0, SP, #0x30+var_24
  08039FFE  00F0E9FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803A002  7F20              MOVS    R0, #0x7F
  0803A004  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803A008  3720              MOVS    R0, #0x37 ; '7'
  0803A00A  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  0803A00E  3A20              MOVS    R0, #0x3A ; ':'
  0803A010  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
  0803A014  0C20              MOVS    R0, #0xC
  0803A016  8DF80F00          STRB.W  R0, [SP,#0x30+var_21]
  0803A01A  0220              MOVS    R0, #2
  0803A01C  8DF81D00          STRB.W  R0, [SP,#0x30+var_13]
  0803A020  0320              MOVS    R0, #3
  0803A022  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0803A026  04F2CA15          ADDW    R5, R4, #0x1CA
  0803A02A  0821              MOVS    R1, #8
  0803A02C  2846              MOV     R0, R5
  0803A02E  F5F77BFE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803A032  8DF81C00          STRB.W  R0, [SP,#0x30+var_14]
  0803A036  0695              STR     R5, [SP,#0x30+var_18]
  0803A038  0022              MOVS    R2, #0
  0803A03A  05A9              ADD     R1, SP, #0x30+var_1C
  0803A03C  03A8              ADD     R0, SP, #0x30+var_24
  0803A03E  00F0C9FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803A042  7720              MOVS    R0, #0x77 ; 'w'
  0803A044  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803A048  4620              MOVS    R0, #0x46 ; 'F'
  0803A04A  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  0803A04E  4220              MOVS    R0, #0x42 ; 'B'
  0803A050  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
  0803A054  0C20              MOVS    R0, #0xC
  0803A056  8DF80F00          STRB.W  R0, [SP,#0x30+var_21]
  0803A05A  0220              MOVS    R0, #2
  0803A05C  8DF81D00          STRB.W  R0, [SP,#0x30+var_13]
  0803A060  0720              MOVS    R0, #7
  0803A062  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0803A066  04F2D215          ADDW    R5, R4, #0x1D2
  0803A06A  0A21              MOVS    R1, #0xA
  0803A06C  2846              MOV     R0, R5
  0803A06E  F5F75BFE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803A072  8DF81C00          STRB.W  R0, [SP,#0x30+var_14]
  0803A076  0695              STR     R5, [SP,#0x30+var_18]
  0803A078  0022              MOVS    R2, #0
  0803A07A  05A9              ADD     R1, SP, #0x30+var_1C
  0803A07C  03A8              ADD     R0, SP, #0x30+var_24
  0803A07E  00F0A9FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803A082  7720              MOVS    R0, #0x77 ; 'w'
  0803A084  8DF80C00          STRB.W  R0, [SP,#0x30+var_24]
  0803A088  5520              MOVS    R0, #0x55 ; 'U'
  0803A08A  8DF80D00          STRB.W  R0, [SP,#0x30+var_23]
  0803A08E  4220              MOVS    R0, #0x42 ; 'B'
  0803A090  8DF80E00          STRB.W  R0, [SP,#0x30+var_22]
  0803A094  0C20              MOVS    R0, #0xC
  0803A096  8DF80F00          STRB.W  R0, [SP,#0x30+var_21]
  0803A09A  0220              MOVS    R0, #2
  0803A09C  8DF81D00          STRB.W  R0, [SP,#0x30+var_13]
  0803A0A0  0720              MOVS    R0, #7
  0803A0A2  8DF81400          STRB.W  R0, [SP,#0x30+var_1C]
  0803A0A6  04F2DC15          ADDW    R5, R4, #0x1DC
  0803A0AA  0B21              MOVS    R1, #0xB
  0803A0AC  2846              MOV     R0, R5
  0803A0AE  F5F73BFE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803A0B2  8DF81C00          STRB.W  R0, [SP,#0x30+var_14]
  0803A0B6  0695              STR     R5, [SP,#0x30+var_18]
  0803A0B8  0022              MOVS    R2, #0
  0803A0BA  05A9              ADD     R1, SP, #0x30+var_1C
  0803A0BC  03A8              ADD     R0, SP, #0x30+var_24
  0803A0BE  00F089FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803A0C2  1321              MOVS    R1, #0x13
  0803A0C4  0720              MOVS    R0, #7
  0803A0C6  F6F73FF9          BL      sub_8030348  ; XREF OUT: 0x08030348:sub_8030348
  0803A0CA  0520              MOVS    R0, #5
  0803A0CC  0290              STR     R0, [SP,#0x30+var_28]
  0803A0CE  0620              MOVS    R0, #6
  0803A0D0  0190              STR     R0, [SP,#0x30+var_2C]
  0803A0D2  E148              LDR     R0, =unk_804BDCC  ; XREF OUT: 0x0803A458:off_803A458, 0x0804BDCC:unk_804BDCC
  0803A0D4  0090              STR     R0, [SP,#0x30+var_30]
  0803A0D6  1823              MOVS    R3, #0x18
  0803A0D8  1F22              MOVS    R2, #0x1F
  0803A0DA  6521              MOVS    R1, #0x65 ; 'e'
  0803A0DC  A620              MOVS    R0, #0xA6
  0803A0DE  01F0FEFF          BL      sub_803C0DE  ; XREF OUT: 0x0803C0DE:sub_803C0DE
  0803A0E2  94F8E701          LDRB.W  R0, [R4,#(byte_2000122B - 0x20001044)]  ; XREF OUT: 0x2000122B:byte_2000122B
  0803A0E6  0228              CMP     R0, #2
  0803A0E8  0DD1              BNE     loc_803A106  ; XREF OUT: 0x0803A106:loc_803A106
  0803A0EA  0120              MOVS    R0, #1
  0803A0EC  0090              STR     R0, [SP,#0x30+var_30]
  0803A0EE  1423              MOVS    R3, #0x14
  0803A0F0  1B22              MOVS    R2, #0x1B
  0803A0F2  6721              MOVS    R1, #0x67 ; 'g'
  0803A0F4  A820              MOVS    R0, #0xA8
  0803A0F6  F5F777FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0803A0FA  1823              MOVS    R3, #0x18
  0803A0FC  1F22              MOVS    R2, #0x1F
  0803A0FE  6521              MOVS    R1, #0x65 ; 'e'
  0803A100  A620              MOVS    R0, #0xA6
  0803A102  F4F77EFF          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_803A106:
  ; XREF IN: 0x0803A0E8(Code_Near_Jump)
  0803A106  09B0              ADD     SP, SP, #0x24 ; '$'
  0803A108  30BD              POP     {R4,R5,PC}
