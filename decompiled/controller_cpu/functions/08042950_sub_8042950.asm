; ============================================================================
; Function: sub_8042950
; Address:  0x08042950 - 0x08042B4E (size=510 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C510 (sub_803C1F4) [Code_Near_Call]
; Callees (7):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0803310C (sub_803310C) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x08042058 (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_8042950:
  ; XREF IN: 0x0803C510(Code_Near_Call)
  08042950  2DE9F84F          PUSH.W  {R3-R11,LR}
  08042954  84B0              SUB     SP, SP, #0x10
  08042956  0646              MOV     R6, R0
  08042958  8A46              MOV     R10, R1
  0804295A  1546              MOV     R5, R2
  0804295C  DDF83880          LDR.W   R8, [SP,#0x38+arg_0]
  08042960  DDF83CB0          LDR.W   R11, [SP,#0x38+arg_4]
  08042964  DDF84090          LDR.W   R9, [SP,#0x38+arg_8]
  08042968  DFF8147D          LDR.W   R7, =byte_20001F04  ; XREF OUT: 0x08043680:off_8043680, 0x20001F04:byte_20001F04
  0804296C  02AA              ADD     R2, SP, #0x38+var_30
  0804296E  0021              MOVS    R1, #0
  08042970  3846              MOV     R0, R7
  08042972  FDF798FD          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  08042976  DFF80C4D          LDR.W   R4, =byte_20001F78  ; XREF OUT: 0x08043684:off_8043684, 0x20001F78:byte_20001F78
  0804297A  2878              LDRB    R0, [R5]
  0804297C  401D              ADDS    R0, R0, #5
  0804297E  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042980  6878              LDRB    R0, [R5,#1]
  08042982  801C              ADDS    R0, R0, #2
  08042984  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08042986  9C20              MOVS    R0, #0x9C
  08042988  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804298A  0020              MOVS    R0, #0
  0804298C  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  0804298E  9DF81000          LDRB.W  R0, [SP,#0x38+var_28]
  08042992  1921              MOVS    R1, #0x19
  08042994  01FB0066          MLA.W   R6, R1, R0, R6
  08042998  3878              LDRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
  0804299A  BAF1010F          CMP.W   R10, #1
  0804299E  29D1              BNE     loc_80429F4  ; XREF OUT: 0x080429F4:loc_80429F4
  080429A0  DFF8B0A1          LDR.W   R10, =unk_805B75C  ; XREF OUT: 0x08042B54:off_8042B54, 0x0805B75C:unk_805B75C
  080429A4  0728              CMP     R0, #7
  080429A6  0BD1              BNE     loc_80429C0  ; XREF OUT: 0x080429C0:loc_80429C0
  080429A8  F07A              LDRB    R0, [R6,#0xB]
  080429AA  B17A              LDRB    R1, [R6,#0xA]
  080429AC  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080429B0  00EB8001          ADD.W   R1, R0, R0,LSL#2
  080429B4  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080429B8  8078              LDRB    R0, [R0,#2]
  080429BA  08B1              CBZ     R0, loc_80429C0  ; XREF OUT: 0x080429C0:loc_80429C0
  080429BC  0620              MOVS    R0, #6
  080429BE  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_80429C0:
  ; XREF IN: 0x080429A6(Code_Near_Jump), 0x080429BA(Code_Near_Jump)
  080429C0  F07A              LDRB    R0, [R6,#0xB]
  080429C2  B17A              LDRB    R1, [R6,#0xA]
  080429C4  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080429C8  00EB8001          ADD.W   R1, R0, R0,LSL#2
  080429CC  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080429D0  00EBC800          ADD.W   R0, R0, R8,LSL#3
  080429D4  8068              LDR     R0, [R0,#8]
  080429D6  EDF7A1FE          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080429DA  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080429DC  F07A              LDRB    R0, [R6,#0xB]
  080429DE  B17A              LDRB    R1, [R6,#0xA]
  080429E0  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080429E4  00EB8001          ADD.W   R1, R0, R0,LSL#2
  080429E8  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080429EC  00EBC800          ADD.W   R0, R0, R8,LSL#3
  080429F0  8068              LDR     R0, [R0,#8]
  080429F2  4FE0              B       loc_8042A94  ; XREF OUT: 0x08042A94:loc_8042A94
loc_80429F4:
  ; XREF IN: 0x0804299E(Code_Near_Jump)
  080429F4  BAF1020F          CMP.W   R10, #2
  080429F8  23D1              BNE     loc_8042A42  ; XREF OUT: 0x08042A42:loc_8042A42
  080429FA  DFF810AD          LDR.W   R10, =unk_80559A4  ; XREF OUT: 0x0804370C:off_804370C, 0x080559A4:unk_80559A4
  080429FE  0728              CMP     R0, #7
  08042A00  09D1              BNE     loc_8042A16  ; XREF OUT: 0x08042A16:loc_8042A16
  08042A02  F07A              LDRB    R0, [R6,#0xB]
  08042A04  B17A              LDRB    R1, [R6,#0xA]
  08042A06  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042A0A  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08042A0E  C079              LDRB    R0, [R0,#7]
  08042A10  08B1              CBZ     R0, loc_8042A16  ; XREF OUT: 0x08042A16:loc_8042A16
  08042A12  0620              MOVS    R0, #6
  08042A14  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8042A16:
  ; XREF IN: 0x08042A00(Code_Near_Jump), 0x08042A10(Code_Near_Jump)
  08042A16  F07A              LDRB    R0, [R6,#0xB]
  08042A18  B17A              LDRB    R1, [R6,#0xA]
  08042A1A  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042A1E  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08042A22  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08042A26  0069              LDR     R0, [R0,#0x10]
  08042A28  EDF778FE          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08042A2C  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042A2E  F07A              LDRB    R0, [R6,#0xB]
  08042A30  B17A              LDRB    R1, [R6,#0xA]
  08042A32  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042A36  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08042A3A  00EBC800          ADD.W   R0, R0, R8,LSL#3
  08042A3E  0069              LDR     R0, [R0,#0x10]
  08042A40  28E0              B       loc_8042A94  ; XREF OUT: 0x08042A94:loc_8042A94
loc_8042A42:
  ; XREF IN: 0x080429F8(Code_Near_Jump)
  08042A42  DFF80CA1          LDR.W   R10, =unk_8065844  ; XREF OUT: 0x08042B50:off_8042B50, 0x08065844:unk_8065844
  08042A46  0728              CMP     R0, #7
  08042A48  0BD1              BNE     loc_8042A62  ; XREF OUT: 0x08042A62:loc_8042A62
  08042A4A  F07A              LDRB    R0, [R6,#0xB]
  08042A4C  B17A              LDRB    R1, [R6,#0xA]
  08042A4E  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042A52  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08042A56  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042A5A  4078              LDRB    R0, [R0,#1]
  08042A5C  08B1              CBZ     R0, loc_8042A62  ; XREF OUT: 0x08042A62:loc_8042A62
  08042A5E  0620              MOVS    R0, #6
  08042A60  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8042A62:
  ; XREF IN: 0x08042A48(Code_Near_Jump), 0x08042A5C(Code_Near_Jump)
  08042A62  F07A              LDRB    R0, [R6,#0xB]
  08042A64  B17A              LDRB    R1, [R6,#0xA]
  08042A66  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042A6A  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08042A6E  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042A72  00EB8800          ADD.W   R0, R0, R8,LSL#2
  08042A76  4068              LDR     R0, [R0,#4]
  08042A78  EDF750FE          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08042A7C  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042A7E  F07A              LDRB    R0, [R6,#0xB]
  08042A80  B17A              LDRB    R1, [R6,#0xA]
  08042A82  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08042A86  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08042A8A  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08042A8E  00EB8800          ADD.W   R0, R0, R8,LSL#2
  08042A92  4068              LDR     R0, [R0,#4]
loc_8042A94:
  ; XREF IN: 0x080429F2(Code_Near_Jump), 0x08042A40(Code_Near_Jump)
  08042A94  7860              STR     R0, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08042A96  CDF80490          STR.W   R9, [SP,#0x38+var_34]
  08042A9A  CDF800B0          STR.W   R11, [SP,#0x38+var_38]
  08042A9E  A378              LDRB    R3, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042AA0  3A46              MOV     R2, R7
  08042AA2  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  08042AA6  0020              MOVS    R0, #0
  08042AA8  FBF724FD          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08042AAC  99F80000          LDRB.W  R0, [R9]
  08042AB0  0090              STR     R0, [SP,#0x38+var_38]
  08042AB2  9BF80030          LDRB.W  R3, [R11]
  08042AB6  0022              MOVS    R2, #0
  08042AB8  3946              MOV     R1, R7
  08042ABA  2046              MOV     R0, R4
  08042ABC  F7F7CFFD          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08042AC0  DFF89C8C          LDR.W   R8, =unk_20001F80  ; XREF OUT: 0x08043760:off_8043760, 0x20001F80:unk_20001F80
  08042AC4  0321              MOVS    R1, #3
  08042AC6  4046              MOV     R0, R8
  08042AC8  F0F720FB          BL      sub_803310C  ; XREF OUT: 0x0803310C:sub_803310C
  08042ACC  4046              MOV     R0, R8
  08042ACE  3146              MOV     R1, R6
  08042AD0  0322              MOVS    R2, #3
loc_8042AD2:
  ; XREF IN: 0x08042ADC(Code_Near_Jump)
  08042AD2  0B7B              LDRB    R3, [R1,#0xC]
  08042AD4  00F8013B          STRB.W  R3, [R0],#1
  08042AD8  491C              ADDS    R1, R1, #1
  08042ADA  521E              SUBS    R2, R2, #1
  08042ADC  F9D1              BNE     loc_8042AD2  ; XREF OUT: 0x08042AD2:loc_8042AD2
  08042ADE  2878              LDRB    R0, [R5]
  08042AE0  1130              ADDS    R0, #0x11
  08042AE2  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042AE4  6878              LDRB    R0, [R5,#1]
  08042AE6  0F30              ADDS    R0, #0xF
  08042AE8  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08042AEA  1820              MOVS    R0, #0x18
  08042AEC  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042AEE  0320              MOVS    R0, #3
  08042AF0  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F04:byte_20001F04
  08042AF2  0220              MOVS    R0, #2
  08042AF4  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08042AF6  0320              MOVS    R0, #3
  08042AF8  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042AFA  C7F80480          STR.W   R8, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08042AFE  0022              MOVS    R2, #0
  08042B00  3946              MOV     R1, R7
  08042B02  2046              MOV     R0, R4
  08042B04  F7F766FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08042B08  DFF8688E          LDR.W   R8, =unk_20001F3C  ; XREF OUT: 0x08043974:off_8043974, 0x20001F3C:unk_20001F3C
  08042B0C  0821              MOVS    R1, #8
  08042B0E  4046              MOV     R0, R8
  08042B10  F0F7FCFA          BL      sub_803310C  ; XREF OUT: 0x0803310C:sub_803310C
  08042B14  4046              MOV     R0, R8
  08042B16  0821              MOVS    R1, #8
loc_8042B18:
  ; XREF IN: 0x08042B22(Code_Near_Jump)
  08042B18  F27B              LDRB    R2, [R6,#0xF]
  08042B1A  00F8012B          STRB.W  R2, [R0],#1
  08042B1E  761C              ADDS    R6, R6, #1
  08042B20  491E              SUBS    R1, R1, #1
  08042B22  F9D1              BNE     loc_8042B18  ; XREF OUT: 0x08042B18:loc_8042B18
  08042B24  2878              LDRB    R0, [R5]
  08042B26  2930              ADDS    R0, #0x29 ; ')'
  08042B28  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F78:byte_20001F78
  08042B2A  6878              LDRB    R0, [R5,#1]
  08042B2C  0F30              ADDS    R0, #0xF
  08042B2E  6070              STRB    R0, [R4,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08042B30  7820              MOVS    R0, #0x78 ; 'x'
  08042B32  A070              STRB    R0, [R4,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08042B34  0020              MOVS    R0, #0
  08042B36  7872              STRB    R0, [R7,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08042B38  0820              MOVS    R0, #8
  08042B3A  3872              STRB    R0, [R7,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08042B3C  C7F80480          STR.W   R8, [R7,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  08042B40  0022              MOVS    R2, #0
  08042B42  3946              MOV     R1, R7
  08042B44  2046              MOV     R0, R4
  08042B46  F7F745FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  08042B4A  FFF785BA          B.W     loc_8042058  ; XREF OUT: 0x08042058:loc_8042058
