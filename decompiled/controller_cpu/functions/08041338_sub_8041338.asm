; ============================================================================
; Function: sub_8041338
; Address:  0x08041338 - 0x08041510 (size=472 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C382 (sub_803C1F4) [Code_Near_Call]
; Callees (8):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0803A7F6 (sub_803A7F6) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x08042058 (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_8041338:
  ; XREF IN: 0x0803C382(Code_Near_Call)
  08041338  2DE9F84F          PUSH.W  {R3-R11,LR}
  0804133C  84B0              SUB     SP, SP, #0x10
  0804133E  0446              MOV     R4, R0
  08041340  8A46              MOV     R10, R1
  08041342  1546              MOV     R5, R2
  08041344  DDF83890          LDR.W   R9, [SP,#0x38+arg_0]
  08041348  DDF840B0          LDR.W   R11, [SP,#0x38+arg_8]
  0804134C  DFF80069          LDR.W   R6, =byte_20001F04  ; XREF OUT: 0x08041C50:off_8041C50, 0x20001F04:byte_20001F04
  08041350  02AA              ADD     R2, SP, #0x38+var_30
  08041352  0021              MOVS    R1, #0
  08041354  3046              MOV     R0, R6
  08041356  FFF7A6F8          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0804135A  DFF8F078          LDR.W   R7, =byte_20001F78  ; XREF OUT: 0x08041C4C:off_8041C4C, 0x20001F78:byte_20001F78
  0804135E  2878              LDRB    R0, [R5]
  08041360  401D              ADDS    R0, R0, #5
  08041362  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08041364  6878              LDRB    R0, [R5,#1]
  08041366  801C              ADDS    R0, R0, #2
  08041368  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  0804136A  9C20              MOVS    R0, #0x9C
  0804136C  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804136E  0C20              MOVS    R0, #0xC
  08041370  F870              STRB    R0, [R7,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  08041372  0020              MOVS    R0, #0
  08041374  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08041376  9DF81080          LDRB.W  R8, [SP,#0x38+var_28]
  0804137A  1920              MOVS    R0, #0x19
  0804137C  00FB0844          MLA.W   R4, R0, R8, R4
  08041380  3078              LDRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08041382  BAF1010F          CMP.W   R10, #1
  08041386  29D1              BNE     loc_80413DC  ; XREF OUT: 0x080413DC:loc_80413DC
  08041388  DFF860AA          LDR.W   R10, =unk_805B75C  ; XREF OUT: 0x08041DEC:off_8041DEC, 0x0805B75C:unk_805B75C
  0804138C  0728              CMP     R0, #7
  0804138E  0BD1              BNE     loc_80413A8  ; XREF OUT: 0x080413A8:loc_80413A8
  08041390  E07A              LDRB    R0, [R4,#0xB]
  08041392  A17A              LDRB    R1, [R4,#0xA]
  08041394  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041398  00EB8001          ADD.W   R1, R0, R0,LSL#2
  0804139C  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080413A0  8078              LDRB    R0, [R0,#2]
  080413A2  08B1              CBZ     R0, loc_80413A8  ; XREF OUT: 0x080413A8:loc_80413A8
  080413A4  0620              MOVS    R0, #6
  080413A6  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_80413A8:
  ; XREF IN: 0x0804138E(Code_Near_Jump), 0x080413A2(Code_Near_Jump)
  080413A8  E07A              LDRB    R0, [R4,#0xB]
  080413AA  A17A              LDRB    R1, [R4,#0xA]
  080413AC  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080413B0  00EB8001          ADD.W   R1, R0, R0,LSL#2
  080413B4  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080413B8  00EBC900          ADD.W   R0, R0, R9,LSL#3
  080413BC  8068              LDR     R0, [R0,#8]
  080413BE  EFF7ADF9          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080413C2  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080413C4  E07A              LDRB    R0, [R4,#0xB]
  080413C6  A17A              LDRB    R1, [R4,#0xA]
  080413C8  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080413CC  00EB8001          ADD.W   R1, R0, R0,LSL#2
  080413D0  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080413D4  00EBC900          ADD.W   R0, R0, R9,LSL#3
  080413D8  8068              LDR     R0, [R0,#8]
  080413DA  4FE0              B       loc_804147C  ; XREF OUT: 0x0804147C:loc_804147C
loc_80413DC:
  ; XREF IN: 0x08041386(Code_Near_Jump)
  080413DC  BAF1020F          CMP.W   R10, #2
  080413E0  23D1              BNE     loc_804142A  ; XREF OUT: 0x0804142A:loc_804142A
  080413E2  DFF874A8          LDR.W   R10, =unk_80559A4  ; XREF OUT: 0x08041C58:off_8041C58, 0x080559A4:unk_80559A4
  080413E6  0728              CMP     R0, #7
  080413E8  09D1              BNE     loc_80413FE  ; XREF OUT: 0x080413FE:loc_80413FE
  080413EA  E07A              LDRB    R0, [R4,#0xB]
  080413EC  A17A              LDRB    R1, [R4,#0xA]
  080413EE  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080413F2  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  080413F6  C079              LDRB    R0, [R0,#7]
  080413F8  08B1              CBZ     R0, loc_80413FE  ; XREF OUT: 0x080413FE:loc_80413FE
  080413FA  0620              MOVS    R0, #6
  080413FC  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_80413FE:
  ; XREF IN: 0x080413E8(Code_Near_Jump), 0x080413F8(Code_Near_Jump)
  080413FE  E07A              LDRB    R0, [R4,#0xB]
  08041400  A17A              LDRB    R1, [R4,#0xA]
  08041402  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041406  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  0804140A  00EBC900          ADD.W   R0, R0, R9,LSL#3
  0804140E  0069              LDR     R0, [R0,#0x10]
  08041410  EFF784F9          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08041414  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041416  E07A              LDRB    R0, [R4,#0xB]
  08041418  A17A              LDRB    R1, [R4,#0xA]
  0804141A  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804141E  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08041422  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08041426  0069              LDR     R0, [R0,#0x10]
  08041428  28E0              B       loc_804147C  ; XREF OUT: 0x0804147C:loc_804147C
loc_804142A:
  ; XREF IN: 0x080413E0(Code_Near_Jump)
  0804142A  DFF828A8          LDR.W   R10, =unk_8065844  ; XREF OUT: 0x08041C54:off_8041C54, 0x08065844:unk_8065844
  0804142E  0728              CMP     R0, #7
  08041430  0BD1              BNE     loc_804144A  ; XREF OUT: 0x0804144A:loc_804144A
  08041432  E07A              LDRB    R0, [R4,#0xB]
  08041434  A17A              LDRB    R1, [R4,#0xA]
  08041436  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804143A  00EB4001          ADD.W   R1, R0, R0,LSL#1
  0804143E  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041442  4078              LDRB    R0, [R0,#1]
  08041444  08B1              CBZ     R0, loc_804144A  ; XREF OUT: 0x0804144A:loc_804144A
  08041446  0620              MOVS    R0, #6
  08041448  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_804144A:
  ; XREF IN: 0x08041430(Code_Near_Jump), 0x08041444(Code_Near_Jump)
  0804144A  E07A              LDRB    R0, [R4,#0xB]
  0804144C  A17A              LDRB    R1, [R4,#0xA]
  0804144E  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08041452  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08041456  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  0804145A  00EB8900          ADD.W   R0, R0, R9,LSL#2
  0804145E  4068              LDR     R0, [R0,#4]
  08041460  EFF75CF9          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08041464  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08041466  E07A              LDRB    R0, [R4,#0xB]
  08041468  A17A              LDRB    R1, [R4,#0xA]
  0804146A  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804146E  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08041472  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08041476  00EB8900          ADD.W   R0, R0, R9,LSL#2
  0804147A  4068              LDR     R0, [R0,#4]
loc_804147C:
  ; XREF IN: 0x080413DA(Code_Near_Jump), 0x08041428(Code_Near_Jump)
  0804147C  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  0804147E  CDF804B0          STR.W   R11, [SP,#0x38+var_34]
  08041482  0F98              LDR     R0, [SP,#0x38+arg_4]
  08041484  0090              STR     R0, [SP,#0x38+var_38]
  08041486  BB78              LDRB    R3, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08041488  3246              MOV     R2, R6
  0804148A  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  0804148E  0020              MOVS    R0, #0
  08041490  FDF730F8          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08041494  9BF80000          LDRB.W  R0, [R11]
  08041498  0090              STR     R0, [SP,#0x38+var_38]
  0804149A  0F98              LDR     R0, [SP,#0x38+arg_4]
  0804149C  0378              LDRB    R3, [R0]
  0804149E  0022              MOVS    R2, #0
  080414A0  3146              MOV     R1, R6
  080414A2  3846              MOV     R0, R7
  080414A4  F9F7DBF8          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  080414A8  2878              LDRB    R0, [R5]
  080414AA  3930              ADDS    R0, #0x39 ; '9'
  080414AC  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  080414AE  6878              LDRB    R0, [R5,#1]
  080414B0  1230              ADDS    R0, #0x12
  080414B2  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080414B4  3E20              MOVS    R0, #0x3E ; '>'
  080414B6  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080414B8  0720              MOVS    R0, #7
  080414BA  F870              STRB    R0, [R7,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  080414BC  4E20              MOVS    R0, #0x4E ; 'N'
  080414BE  DFF8D01D          LDR.W   R1, =unk_20001044  ; XREF OUT: 0x08042290:off_8042290, 0x20001044:unk_20001044
  080414C2  00FB0819          MLA.W   R9, R0, R8, R1
  080414C6  0123              MOVS    R3, #1
  080414C8  99F81221          LDRB.W  R2, [R9,#0x112]
  080414CC  0021              MOVS    R1, #0
  080414CE  3846              MOV     R0, R7
  080414D0  F9F791F9          BL      sub_803A7F6  ; XREF OUT: 0x0803A7F6:sub_803A7F6
  080414D4  2878              LDRB    R0, [R5]
  080414D6  7930              ADDS    R0, #0x79 ; 'y'
  080414D8  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  080414DA  6878              LDRB    R0, [R5,#1]
  080414DC  0F30              ADDS    R0, #0xF
  080414DE  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  080414E0  2820              MOVS    R0, #0x28 ; '('
  080414E2  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  080414E4  0C20              MOVS    R0, #0xC
  080414E6  F870              STRB    R0, [R7,#(byte_20001F7B - 0x20001F78)]  ; XREF OUT: 0x20001F7B:byte_20001F7B
  080414E8  0320              MOVS    R0, #3
  080414EA  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  080414EC  0220              MOVS    R0, #2
  080414EE  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  080414F0  09F21319          ADDW    R9, R9, #0x113
  080414F4  0421              MOVS    R1, #4
  080414F6  4846              MOV     R0, R9
  080414F8  EEF716FC          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080414FC  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080414FE  C6F80490          STR.W   R9, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08041502  0022              MOVS    R2, #0
  08041504  3146              MOV     R1, R6
  08041506  3846              MOV     R0, R7
  08041508  F9F764F8          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0804150C  00F0A4BD          B.W     loc_8042058  ; XREF OUT: 0x08042058:loc_8042058
