; ============================================================================
; Function: sub_8044718
; Address:  0x08044718 - 0x080448C6 (size=430 bytes, chunks=1)
; Callers (1):
;   <- 0x0803C664 (sub_803C1F4) [Code_Near_Call]
; Callees (7):
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803071C (sub_803071C) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x08042058 (sub_8041E90) [Code_Near_Jump]
; ============================================================================

sub_8044718:
  ; XREF IN: 0x0803C664(Code_Near_Call)
  08044718  2DE9F84F          PUSH.W  {R3-R11,LR}
  0804471C  84B0              SUB     SP, SP, #0x10
  0804471E  0446              MOV     R4, R0
  08044720  8A46              MOV     R10, R1
  08044722  1546              MOV     R5, R2
  08044724  DDF83890          LDR.W   R9, [SP,#0x38+arg_0]
  08044728  DDF840B0          LDR.W   R11, [SP,#0x38+arg_8]
  0804472C  DFF8CC66          LDR.W   R6, =byte_20001F04  ; XREF OUT: 0x08044DFC:off_8044DFC, 0x20001F04:byte_20001F04
  08044730  02AA              ADD     R2, SP, #0x38+var_30
  08044732  0021              MOVS    R1, #0
  08044734  3046              MOV     R0, R6
  08044736  FBF7B6FE          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0804473A  DFF8BC76          LDR.W   R7, =byte_20001F78  ; XREF OUT: 0x08044DF8:off_8044DF8, 0x20001F78:byte_20001F78
  0804473E  2878              LDRB    R0, [R5]
  08044740  401D              ADDS    R0, R0, #5
  08044742  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  08044744  6878              LDRB    R0, [R5,#1]
  08044746  801C              ADDS    R0, R0, #2
  08044748  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  0804474A  9C20              MOVS    R0, #0x9C
  0804474C  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  0804474E  0020              MOVS    R0, #0
  08044750  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  08044752  9DF81000          LDRB.W  R0, [SP,#0x38+var_28]
  08044756  1921              MOVS    R1, #0x19
  08044758  01FB00F8          MUL.W   R8, R1, R0
  0804475C  4444              ADD     R4, R8
  0804475E  3078              LDRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  08044760  BAF1010F          CMP.W   R10, #1
  08044764  29D1              BNE     loc_80447BA  ; XREF OUT: 0x080447BA:loc_80447BA
  08044766  DFF860A1          LDR.W   R10, =unk_805B75C  ; XREF OUT: 0x080448C8:off_80448C8, 0x0805B75C:unk_805B75C
  0804476A  0728              CMP     R0, #7
  0804476C  0BD1              BNE     loc_8044786  ; XREF OUT: 0x08044786:loc_8044786
  0804476E  E07A              LDRB    R0, [R4,#0xB]
  08044770  A17A              LDRB    R1, [R4,#0xA]
  08044772  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08044776  00EB8001          ADD.W   R1, R0, R0,LSL#2
  0804477A  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  0804477E  8078              LDRB    R0, [R0,#2]
  08044780  08B1              CBZ     R0, loc_8044786  ; XREF OUT: 0x08044786:loc_8044786
  08044782  0620              MOVS    R0, #6
  08044784  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8044786:
  ; XREF IN: 0x0804476C(Code_Near_Jump), 0x08044780(Code_Near_Jump)
  08044786  E07A              LDRB    R0, [R4,#0xB]
  08044788  A17A              LDRB    R1, [R4,#0xA]
  0804478A  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804478E  00EB8001          ADD.W   R1, R0, R0,LSL#2
  08044792  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08044796  00EBC900          ADD.W   R0, R0, R9,LSL#3
  0804479A  8068              LDR     R0, [R0,#8]
  0804479C  EBF7BEFF          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080447A0  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080447A2  E07A              LDRB    R0, [R4,#0xB]
  080447A4  A17A              LDRB    R1, [R4,#0xA]
  080447A6  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080447AA  00EB8001          ADD.W   R1, R0, R0,LSL#2
  080447AE  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  080447B2  00EBC900          ADD.W   R0, R0, R9,LSL#3
  080447B6  8068              LDR     R0, [R0,#8]
  080447B8  4FE0              B       loc_804485A  ; XREF OUT: 0x0804485A:loc_804485A
loc_80447BA:
  ; XREF IN: 0x08044764(Code_Near_Jump)
  080447BA  BAF1020F          CMP.W   R10, #2
  080447BE  23D1              BNE     loc_8044808  ; XREF OUT: 0x08044808:loc_8044808
  080447C0  DFF808A1          LDR.W   R10, =unk_80559A4  ; XREF OUT: 0x080448CC:off_80448CC, 0x080559A4:unk_80559A4
  080447C4  0728              CMP     R0, #7
  080447C6  09D1              BNE     loc_80447DC  ; XREF OUT: 0x080447DC:loc_80447DC
  080447C8  E07A              LDRB    R0, [R4,#0xB]
  080447CA  A17A              LDRB    R1, [R4,#0xA]
  080447CC  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080447D0  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  080447D4  C079              LDRB    R0, [R0,#7]
  080447D6  08B1              CBZ     R0, loc_80447DC  ; XREF OUT: 0x080447DC:loc_80447DC
  080447D8  0620              MOVS    R0, #6
  080447DA  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_80447DC:
  ; XREF IN: 0x080447C6(Code_Near_Jump), 0x080447D6(Code_Near_Jump)
  080447DC  E07A              LDRB    R0, [R4,#0xB]
  080447DE  A17A              LDRB    R1, [R4,#0xA]
  080447E0  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080447E4  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  080447E8  00EBC900          ADD.W   R0, R0, R9,LSL#3
  080447EC  0069              LDR     R0, [R0,#0x10]
  080447EE  EBF795FF          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  080447F2  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080447F4  E07A              LDRB    R0, [R4,#0xB]
  080447F6  A17A              LDRB    R1, [R4,#0xA]
  080447F8  01EB0020          ADD.W   R0, R1, R0,LSL#8
  080447FC  0AEB4010          ADD.W   R0, R10, R0,LSL#5
  08044800  00EBC900          ADD.W   R0, R0, R9,LSL#3
  08044804  0069              LDR     R0, [R0,#0x10]
  08044806  28E0              B       loc_804485A  ; XREF OUT: 0x0804485A:loc_804485A
loc_8044808:
  ; XREF IN: 0x080447BE(Code_Near_Jump)
  08044808  DFF8C4A0          LDR.W   R10, =unk_8065844  ; XREF OUT: 0x080448D0:off_80448D0, 0x08065844:unk_8065844
  0804480C  0728              CMP     R0, #7
  0804480E  0BD1              BNE     loc_8044828  ; XREF OUT: 0x08044828:loc_8044828
  08044810  E07A              LDRB    R0, [R4,#0xB]
  08044812  A17A              LDRB    R1, [R4,#0xA]
  08044814  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08044818  00EB4001          ADD.W   R1, R0, R0,LSL#1
  0804481C  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08044820  4078              LDRB    R0, [R0,#1]
  08044822  08B1              CBZ     R0, loc_8044828  ; XREF OUT: 0x08044828:loc_8044828
  08044824  0620              MOVS    R0, #6
  08044826  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
loc_8044828:
  ; XREF IN: 0x0804480E(Code_Near_Jump), 0x08044822(Code_Near_Jump)
  08044828  E07A              LDRB    R0, [R4,#0xB]
  0804482A  A17A              LDRB    R1, [R4,#0xA]
  0804482C  01EB0020          ADD.W   R0, R1, R0,LSL#8
  08044830  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08044834  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08044838  00EB8900          ADD.W   R0, R0, R9,LSL#2
  0804483C  4068              LDR     R0, [R0,#4]
  0804483E  EBF76DFF          BL      sub_803071C  ; XREF OUT: 0x0803071C:sub_803071C
  08044842  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  08044844  E07A              LDRB    R0, [R4,#0xB]
  08044846  A17A              LDRB    R1, [R4,#0xA]
  08044848  01EB0020          ADD.W   R0, R1, R0,LSL#8
  0804484C  00EB4001          ADD.W   R1, R0, R0,LSL#1
  08044850  0AEB8100          ADD.W   R0, R10, R1,LSL#2
  08044854  00EB8900          ADD.W   R0, R0, R9,LSL#2
  08044858  4068              LDR     R0, [R0,#4]
loc_804485A:
  ; XREF IN: 0x080447B8(Code_Near_Jump), 0x08044806(Code_Near_Jump)
  0804485A  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  0804485C  CDF804B0          STR.W   R11, [SP,#0x38+var_34]
  08044860  0F98              LDR     R0, [SP,#0x38+arg_4]
  08044862  0090              STR     R0, [SP,#0x38+var_38]
  08044864  BB78              LDRB    R3, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044866  3246              MOV     R2, R6
  08044868  9DF81010          LDRB.W  R1, [SP,#0x38+var_28]
  0804486C  0020              MOVS    R0, #0
  0804486E  F9F741FE          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  08044872  9BF80000          LDRB.W  R0, [R11]
  08044876  0090              STR     R0, [SP,#0x38+var_38]
  08044878  0F98              LDR     R0, [SP,#0x38+arg_4]
  0804487A  0378              LDRB    R3, [R0]
  0804487C  0022              MOVS    R2, #0
  0804487E  3146              MOV     R1, R6
  08044880  3846              MOV     R0, R7
  08044882  F5F7ECFE          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  08044886  2878              LDRB    R0, [R5]
  08044888  2730              ADDS    R0, #0x27 ; '''
  0804488A  3870              STRB    R0, [R7]  ; XREF OUT: 0x20001F78:byte_20001F78
  0804488C  6878              LDRB    R0, [R5,#1]
  0804488E  0F30              ADDS    R0, #0xF
  08044890  7870              STRB    R0, [R7,#(byte_20001F79 - 0x20001F78)]  ; XREF OUT: 0x20001F79:byte_20001F79
  08044892  3A20              MOVS    R0, #0x3A ; ':'
  08044894  B870              STRB    R0, [R7,#(byte_20001F7A - 0x20001F78)]  ; XREF OUT: 0x20001F7A:byte_20001F7A
  08044896  0320              MOVS    R0, #3
  08044898  3070              STRB    R0, [R6]  ; XREF OUT: 0x20001F04:byte_20001F04
  0804489A  0020              MOVS    R0, #0
  0804489C  7072              STRB    R0, [R6,#(byte_20001F0D - 0x20001F04)]  ; XREF OUT: 0x20001F0D:byte_20001F0D
  0804489E  DFF86005          LDR.W   R0, =unk_20001044  ; XREF OUT: 0x08044E00:off_8044E00, 0x20001044:unk_20001044
  080448A2  08EB0004          ADD.W   R4, R8, R0
  080448A6  0821              MOVS    R1, #8
  080448A8  04F13300          ADD.W   R0, R4, #0x33 ; '3'
  080448AC  EBF73CFA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  080448B0  3072              STRB    R0, [R6,#(byte_20001F0C - 0x20001F04)]  ; XREF OUT: 0x20001F0C:byte_20001F0C
  080448B2  04F23300          ADDW    R0, R4, #0x33 ; '3'
  080448B6  7060              STR     R0, [R6,#(dword_20001F08 - 0x20001F04)]  ; XREF OUT: 0x20001F08:dword_20001F08
  080448B8  0022              MOVS    R2, #0
  080448BA  3146              MOV     R1, R6
  080448BC  3846              MOV     R0, R7
  080448BE  F5F789FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  080448C2  FDF7C9BB          B.W     loc_8042058  ; XREF OUT: 0x08042058:loc_8042058
