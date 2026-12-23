; ============================================================================
; Function: sub_8041E90
; Address:  0x08041E90 - 0x0804205E (size=462 bytes, chunks=1)
; Callers (22):
;   <- 0x0803C454 (sub_803C1F4) [Code_Near_Call]
;   <- 0x08041334 (sub_80410E0) [Code_Near_Jump]
;   <- 0x0804150C (sub_8041338) [Code_Near_Jump]
;   <- 0x08041742 (sub_8041510) [Code_Near_Jump]
;   <- 0x08041DE8 (sub_8041C5C) [Code_Near_Jump]
;   <- 0x0804242E (sub_804229C) [Code_Near_Jump]
;   <- 0x080425BC (sub_8042430) [Code_Near_Jump]
;   <- 0x080427B4 (sub_80425C8) [Code_Near_Jump]
;   <- 0x0804293E (sub_80427B6) [Code_Near_Jump]
;   <- 0x08042B4A (sub_8042950) [Code_Near_Jump]
;   <- 0x08042D3E (sub_8042B58) [Code_Near_Jump]
;   <- 0x08042F6A (sub_8042D42) [Code_Near_Jump]
;   <- 0x08043122 (sub_8042F78) [Code_Near_Jump]
;   <- 0x0804349C (sub_80432BE) [Code_Near_Jump]
;   <- 0x0804367C (sub_80434A4) [Code_Near_Jump]
;   <- 0x08043B0A (sub_8043A00) [Code_Near_Jump]
;   <- 0x08043CB4 (sub_8043B1C) [Code_Near_Jump]
;   <- 0x08043F08 (sub_8043CC4) [Code_Near_Jump]
;   <- 0x08044346 (sub_804414C) [Code_Near_Jump]
;   <- 0x0804450C (sub_8044354) [Code_Near_Jump]
;   <- 0x080448C2 (sub_8044718) [Code_Near_Jump]
;   <- 0x08044C66 (sub_80448D4) [Code_Near_Jump]
; Callees (5):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
; ============================================================================

sub_8041E90:
  ; XREF IN: 0x0803C454(Code_Near_Call)
  08041E90  2DE9F84F          PUSH.W  {R3-R11,LR}
  08041E94  84B0              SUB     SP, SP, #0x10
  08041E96  0646              MOV     R6, R0
  08041E98  8A46              MOV     R10, R1
  08041E9A  9346              MOV     R11, R2
  08041E9C  DDF83880          LDR.W   R8, [SP,#0x38+arg_0]
  08041EA0  0F9D              LDR     R5, [SP,#0x38+arg_4]
  08041EA2  DDF84090          LDR.W   R9, [SP,#0x38+arg_8]
  08041EA6  DFF89C7A          LDR.W   R7, =byte_20001F04  ; XREF OUT: 0x08042944:off_8042944, 0x20001F04:byte_20001F04
  08041EAA  02AA              ADD     R2, SP, #0x38+var_30
  08041EAC  0021              MOVS    R1, #0
  08041EAE  3846              MOV     R0, R7
  08041EB0  FEF7F9FA          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08041EB4  DFF8904A          LDR.W   R4, =byte_20001F78  ; XREF OUT: 0x08042948:off_8042948, 0x20001F78:byte_20001F78
  08041EB8  9BF80000          LDRB.W  R0, [R11]
  08041EBC  401D              ADDS    R0, R0, #5
  08041EBE  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  08041EC0  9BF80100          LDRB.W  R0, [R11,#1]
  08041EC4  801C              ADDS    R0, R0, #2
  08041EC6  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08041EC8  9C20              MOVS    R0, #0x9C
  08041ECA  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041ECC  0020              MOVS    R0, #0
  08041ECE  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041ED0  9DF81000          LDRB.W  R0, [SP,#0x38+var_28]
  08041ED4  1921              MOVS    R1, #0x19
  08041ED6  01FB0066          MLA.W   R6, R1, R0, R6
  08041EDA  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
  08041EDC  BAF1010F          CMP.W   R10, #1
  08041EE0  29D1              BNE     loc_8041F36  ; XREF OUT: 0x08041F36:loc_8041F36
  08041EE2  DFF870AC          LDR.W   R10, =unk_805B75C  ; XREF OUT: 0x08042B54:off_8042B54, 0x0805B75C:unk_805B75C
  08041EE6  0728              CMP     R0, #7
  08041EE8  0BD1              BNE     loc_8041F02  ; XREF OUT: 0x08041F02:loc_8041F02
  08041EEA  F07A              LDRB    R0, [R6,#0xB]
  08041EEC  B17A              LDRB    R1, [R6,#0xA]
  08041EEE  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041EF2  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08041EF6  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041EFA  8078              LDRB    R0, [R0,#2]
  08041EFC  08B1              CBZ     R0, loc_8041F02  ; XREF OUT: 0x08041F02:loc_8041F02
  08041EFE  0620              MOVS    R0, #6
  08041F00  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8041F02:
  ; XREF IN: 0x08041EE8(Code_Near_Jump), 0x08041EFC(Code_Near_Jump)
  08041F02  F07A              LDRB    R0, [R6,#0xB]
  08041F04  B17A              LDRB    R1, [R6,#0xA]
  08041F06  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041F0A  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08041F0E  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041F12  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08041F16  8068              LDR     R0, [R0,#8]
  08041F18  EEF700FC          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08041F1C  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041F1E  F07A              LDRB    R0, [R6,#0xB]
  08041F20  B17A              LDRB    R1, [R6,#0xA]
  08041F22  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041F26  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08041F2A  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041F2E  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08041F32  8068              LDR     R0, [R0,#8]
  08041F34  4FE0              B       loc_8041FD6  ; XREF OUT: 0x08041FD6:loc_8041FD6
loc_8041F36:
  ; XREF IN: 0x08041EE0(Code_Near_Jump)
  08041F36  BAF1020F          CMP.W   R10, #2
  08041F3A  23D1              BNE     loc_8041F84  ; XREF OUT: 0x08041F84:loc_8041F84
  08041F3C  DFF80CAA          LDR.W   R10, =unk_80559A4  ; XREF OUT: 0x0804294C:off_804294C, 0x080559A4:unk_80559A4
  08041F40  0728              CMP     R0, #7
  08041F42  09D1              BNE     loc_8041F58  ; XREF OUT: 0x08041F58:loc_8041F58
  08041F44  F07A              LDRB    R0, [R6,#0xB]
  08041F46  B17A              LDRB    R1, [R6,#0xA]
  08041F48  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041F4C  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08041F50  C079              LDRB    R0, [R0,#7]
  08041F52  08B1              CBZ     R0, loc_8041F58  ; XREF OUT: 0x08041F58:loc_8041F58
  08041F54  0620              MOVS    R0, #6
  08041F56  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8041F58:
  ; XREF IN: 0x08041F42(Code_Near_Jump), 0x08041F52(Code_Near_Jump)
  08041F58  F07A              LDRB    R0, [R6,#0xB]
  08041F5A  B17A              LDRB    R1, [R6,#0xA]
  08041F5C  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041F60  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08041F64  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08041F68  0069              LDR     R0, [R0,#0x10]
  08041F6A  EEF7D7FB          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08041F6E  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041F70  F07A              LDRB    R0, [R6,#0xB]
  08041F72  B17A              LDRB    R1, [R6,#0xA]
  08041F74  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041F78  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08041F7C  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08041F80  0069              LDR     R0, [R0,#0x10]
  08041F82  28E0              B       loc_8041FD6  ; XREF OUT: 0x08041FD6:loc_8041FD6
loc_8041F84:
  ; XREF IN: 0x08041F3A(Code_Near_Jump)
  08041F84  DFF8C8AB          LDR.W   R10, =unk_8065844  ; XREF OUT: 0x08042B50:off_8042B50, 0x08065844:unk_8065844
  08041F88  0728              CMP     R0, #7
  08041F8A  0BD1              BNE     loc_8041FA4  ; XREF OUT: 0x08041FA4:loc_8041FA4
  08041F8C  F07A              LDRB    R0, [R6,#0xB]
  08041F8E  B17A              LDRB    R1, [R6,#0xA]
  08041F90  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041F94  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08041F98  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041F9C  4078              LDRB    R0, [R0,#1]
  08041F9E  08B1              CBZ     R0, loc_8041FA4  ; XREF OUT: 0x08041FA4:loc_8041FA4
  08041FA0  0620              MOVS    R0, #6
  08041FA2  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8041FA4:
  ; XREF IN: 0x08041F8A(Code_Near_Jump), 0x08041F9E(Code_Near_Jump)
  08041FA4  F07A              LDRB    R0, [R6,#0xB]
  08041FA6  B17A              LDRB    R1, [R6,#0xA]
  08041FA8  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041FAC  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08041FB0  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041FB4  00EB8800          ADD.W   R0, R0, R8,LSL#2
  08041FB8  4068              LDR     R0, [R0,#4]
  08041FBA  EEF7AFFB          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08041FBE  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041FC0  F07A              LDRB    R0, [R6,#0xB]
  08041FC2  B17A              LDRB    R1, [R6,#0xA]
  08041FC4  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041FC8  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08041FCC  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041FD0  00EB8800          ADD.W   R0, R0, R8,LSL#2
  08041FD4  4068              LDR     R0, [R0,#4]
loc_8041FD6:
  ; XREF IN: 0x08041F34(Code_Near_Jump), 0x08041F82(Code_Near_Jump)
  08041FD6  7860              STR     R0, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08041FD8  CDF80490          STR.W   R9, [SP,#0x38+var_34]
  08041FDC  0095              STR     R5, [SP,#0x38+var_38]
  08041FDE  A378              LDRB    R3, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041FE0  3A46              MOV     R2, R7
  08041FE2  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  08041FE6  0020              MOVS    R0, #0
  08041FE8  FCF784FA          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08041FEC  99F80000          LDRB.W  R0, [R9]
  08041FF0  0090              STR     R0, [SP,#0x38+var_38]
  08041FF2  2B78              LDRB    R3, [R5]
  08041FF4  0022              MOVS    R2, #0
  08041FF6  3946              MOV     R1, R7
  08041FF8  2046              MOV     R0, R4
  08041FFA  F8F730FB          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08041FFE  0022              MOVS    R2, #0
  08042000  3946              MOV     R1, R7
  08042002  0020              MOVS    R0, #0
  08042004  FEF74FFA          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08042008  9BF80000          LDRB.W  R0, [R11]
  0804200C  401D              ADDS    R0, R0, #5
  0804200E  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042010  9BF80100          LDRB.W  R0, [R11,#1]
  08042014  0F30              ADDS    R0, #0xF
  08042016  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08042018  9C20              MOVS    R0, #0x9C
  0804201A  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804201C  0220              MOVS    R0, #2
  0804201E  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08042020  1421              MOVS    R1, #0x14
loc_8042022:
  ; XREF IN: 0x08041DE8(Code_Near_Jump)
  08042022  06F10C00          ADD.W   R0, R6, #0xC
  08042026  EDF77FFE          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
loc_804202A:
  ; XREF IN: 0x0804242E(Code_Near_Jump), 0x080425BC(Code_Near_Jump), 0x0804293E(Code_Near_Jump)
  0804202A  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  0804202C  06F20C00          ADDW    R0, R6, #0xC
  08042030  7860              STR     R0, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08042032  CDF80490          STR.W   R9, [SP,#0x38+var_34]
  08042036  0095              STR     R5, [SP,#0x38+var_38]
  08042038  A378              LDRB    R3, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804203A  3A46              MOV     R2, R7
  0804203C  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  08042040  0420              MOVS    R0, #4
  08042042  FCF757FA          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08042046  99F80000          LDRB.W  R0, [R9]
  0804204A  0090              STR     R0, [SP,#0x38+var_38]
  0804204C  2B78              LDRB    R3, [R5]
  0804204E  0022              MOVS    R2, #0
  08042050  3946              MOV     R1, R7
  08042052  2046              MOV     R0, R4
loc_8042054:
  ; XREF IN: 0x08041334(Code_Near_Jump), 0x080427B4(Code_Near_Jump), 0x0804367C(Code_Near_Jump)
  08042054  F8F703FB          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_8042058:
  ; XREF IN: 0x0804150C(Code_Near_Jump), 0x08041742(Code_Near_Jump), 0x08042B4A(Code_Near_Jump), 0x08042D3E(Code_Near_Jump), 0x08042F6A(Code_Near_Jump), 0x08043122(Code_Near_Jump), 0x0804349C(Code_Near_Jump), 0x08043B0A(Code_Near_Jump), ... (+6)
  08042058  05B0              ADD     SP, SP, #0x14
  0804205A  BDE8F08F          POP.W   {R4-R11,PC}
