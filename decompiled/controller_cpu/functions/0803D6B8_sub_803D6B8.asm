; ============================================================================
; Function: sub_803D6B8
; Address:  0x0803D6B8 - 0x0803DAAE (size=1014 bytes, chunks=1)
; Callers (1):
;   <- 0x0803BDEC (sub_803BDA6) [Code_Near_Call]
; Callees (7):
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x08030046 (sub_8030046) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
; ============================================================================

sub_803D6B8:
  ; XREF IN: 0x0803BDEC(Code_Near_Call)
  0803D6B8  30B5              PUSH    {R4,R5,LR}
  0803D6BA  89B0              SUB     SP, SP, #0x24
  0803D6BC  0020              MOVS    R0, #0
  0803D6BE  ADF80C00          STRH.W  R0, [SP,#0x30+var_24]
  0803D6C2  0120              MOVS    R0, #1
  0803D6C4  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D6C8  1720              MOVS    R0, #0x17
  0803D6CA  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D6CE  0020              MOVS    R0, #0
  0803D6D0  ADF80A00          STRH.W  R0, [SP,#0x30+var_26]
  0803D6D4  DFF8380A          LDR.W   R0, =unk_804CB38  ; XREF OUT: 0x0803E110:off_803E110, 0x0804CB38:unk_804CB38
  0803D6D8  0790              STR     R0, [SP,#0x30+var_14]
  0803D6DA  0022              MOVS    R2, #0
  0803D6DC  07A9              ADD     R1, SP, #0x30+var_14
  0803D6DE  02A8              ADD     R0, SP, #0x30+var_28
  0803D6E0  FDF733F8          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803D6E4  0120              MOVS    R0, #1
  0803D6E6  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D6EA  2020              MOVS    R0, #0x20 ; ' '
  0803D6EC  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D6F0  DFF8EC4D          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x0803E4E0:off_803E4E0, 0x20001044:unk_20001044
  0803D6F4  04F23605          ADDW    R5, R4, #0x36 ; '6'
  0803D6F8  6878              LDRB    R0, [R5,#(byte_2000107B - 0x2000107A)]  ; XREF OUT: 0x2000107B:byte_2000107B
  0803D6FA  0128              CMP     R0, #1
  0803D6FC  06D0              BEQ     loc_803D70C  ; XREF OUT: 0x0803D70C:loc_803D70C
  0803D6FE  16D3              BCC     loc_803D72E  ; XREF OUT: 0x0803D72E:loc_803D72E
  0803D700  0328              CMP     R0, #3
  0803D702  09D0              BEQ     loc_803D718  ; XREF OUT: 0x0803D718:loc_803D718
  0803D704  05D3              BCC     loc_803D712  ; XREF OUT: 0x0803D712:loc_803D712
  0803D706  0428              CMP     R0, #4
  0803D708  09D0              BEQ     loc_803D71E  ; XREF OUT: 0x0803D71E:loc_803D71E
  0803D70A  10E0              B       loc_803D72E  ; XREF OUT: 0x0803D72E:loc_803D72E
loc_803D70C:
  ; XREF IN: 0x0803D6FC(Code_Near_Jump)
  0803D70C  DFF8D40D          LDR.W   R0, =unk_804CCD4  ; XREF OUT: 0x0803E4E4:off_803E4E4, 0x0804CCD4:unk_804CCD4
  0803D710  07E0              B       loc_803D722  ; XREF OUT: 0x0803D722:loc_803D722
loc_803D712:
  ; XREF IN: 0x0803D704(Code_Near_Jump)
  0803D712  DFF8D40D          LDR.W   R0, =unk_804CCDC  ; XREF OUT: 0x0803E4E8:off_803E4E8, 0x0804CCDC:unk_804CCDC
  0803D716  04E0              B       loc_803D722  ; XREF OUT: 0x0803D722:loc_803D722
loc_803D718:
  ; XREF IN: 0x0803D702(Code_Near_Jump)
  0803D718  DFF8D00D          LDR.W   R0, =unk_804CCEC  ; XREF OUT: 0x0803E4EC:off_803E4EC, 0x0804CCEC:unk_804CCEC
  0803D71C  01E0              B       loc_803D722  ; XREF OUT: 0x0803D722:loc_803D722
loc_803D71E:
  ; XREF IN: 0x0803D708(Code_Near_Jump)
  0803D71E  DFF8D00D          LDR.W   R0, =unk_804CCE4  ; XREF OUT: 0x0803E4F0:off_803E4F0, 0x0804CCE4:unk_804CCE4
loc_803D722:
  ; XREF IN: 0x0803D710(Code_Near_Jump), 0x0803D716(Code_Near_Jump), 0x0803D71C(Code_Near_Jump)
  0803D722  0790              STR     R0, [SP,#0x30+var_14]
  0803D724  0022              MOVS    R2, #0
  0803D726  07A9              ADD     R1, SP, #0x30+var_14
  0803D728  02A8              ADD     R0, SP, #0x30+var_28
  0803D72A  FDF70EF8          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_803D72E:
  ; XREF IN: 0x0803D6FE(Code_Near_Jump), 0x0803D70A(Code_Near_Jump)
  0803D72E  2120              MOVS    R0, #0x21 ; '!'
  0803D730  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D734  1920              MOVS    R0, #0x19
  0803D736  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D73A  9C20              MOVS    R0, #0x9C
  0803D73C  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803D740  0020              MOVS    R0, #0
  0803D742  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  0803D746  8DF81A00          STRB.W  R0, [SP,#0x30+var_16]
  0803D74A  A878              LDRB    R0, [R5,#(byte_2000107C - 0x2000107A)]  ; XREF OUT: 0x2000107C:byte_2000107C
  0803D74C  F8B9              CBNZ    R0, loc_803D78E  ; XREF OUT: 0x0803D78E:loc_803D78E
  0803D74E  607A              LDRB    R0, [R4,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0803D750  0106              LSLS    R1, R0, #0x18
  0803D752  04D5              BPL     loc_803D75E  ; XREF OUT: 0x0803D75E:loc_803D75E
  0803D754  8006              LSLS    R0, R0, #0x1A
  0803D756  54BF              ITE PL
  0803D758  0720              MOVPL   R0, #7
  0803D75A  0820              MOVMI   R0, #8
  0803D75C  0BE0              B       loc_803D776  ; XREF OUT: 0x0803D776:loc_803D776
loc_803D75E:
  ; XREF IN: 0x0803D752(Code_Near_Jump)
  0803D75E  8006              LSLS    R0, R0, #0x1A
  0803D760  08D5              BPL     loc_803D774  ; XREF OUT: 0x0803D774:loc_803D774
  0803D762  0420              MOVS    R0, #4
  0803D764  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  0803D768  9DF80900          LDRB.W  R0, [SP,#0x30+var_27]
  0803D76C  C01E              SUBS    R0, R0, #3
  0803D76E  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D772  02E0              B       loc_803D77A  ; XREF OUT: 0x0803D77A:loc_803D77A
loc_803D774:
  ; XREF IN: 0x0803D760(Code_Near_Jump)
  0803D774  0320              MOVS    R0, #3
loc_803D776:
  ; XREF IN: 0x0803D75C(Code_Near_Jump)
  0803D776  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
loc_803D77A:
  ; XREF IN: 0x0803D772(Code_Near_Jump)
  0803D77A  1021              MOVS    R1, #0x10
  0803D77C  04F13900          ADD.W   R0, R4, #0x39 ; '9'
  0803D780  F2F7D2FA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D784  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803D788  04F23900          ADDW    R0, R4, #0x39 ; '9'
  0803D78C  19E0              B       loc_803D7C2  ; XREF OUT: 0x0803D7C2:loc_803D7C2
loc_803D78E:
  ; XREF IN: 0x0803D74C(Code_Near_Jump)
  0803D78E  0128              CMP     R0, #1
  0803D790  2ED1              BNE     loc_803D7F0  ; XREF OUT: 0x0803D7F0:loc_803D7F0
  0803D792  607A              LDRB    R0, [R4,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0803D794  8006              LSLS    R0, R0, #0x1A
  0803D796  08D5              BPL     loc_803D7AA  ; XREF OUT: 0x0803D7AA:loc_803D7AA
  0803D798  0420              MOVS    R0, #4
  0803D79A  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  0803D79E  9DF80900          LDRB.W  R0, [SP,#0x30+var_27]
  0803D7A2  C01E              SUBS    R0, R0, #3
  0803D7A4  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D7A8  02E0              B       loc_803D7B0  ; XREF OUT: 0x0803D7B0:loc_803D7B0
loc_803D7AA:
  ; XREF IN: 0x0803D796(Code_Near_Jump)
  0803D7AA  0320              MOVS    R0, #3
  0803D7AC  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
loc_803D7B0:
  ; XREF IN: 0x0803D7A8(Code_Near_Jump)
  0803D7B0  0821              MOVS    R1, #8
  0803D7B2  04F14900          ADD.W   R0, R4, #0x49 ; 'I'
  0803D7B6  F2F7B7FA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D7BA  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803D7BE  04F24900          ADDW    R0, R4, #0x49 ; 'I'
loc_803D7C2:
  ; XREF IN: 0x0803D78C(Code_Near_Jump)
  0803D7C2  0590              STR     R0, [SP,#0x30+var_1C]
  0803D7C4  03A8              ADD     R0, SP, #0x30+var_24
  0803D7C6  0190              STR     R0, [SP,#0x30+var_2C]
  0803D7C8  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803D7CC  0090              STR     R0, [SP,#0x30+var_30]
  0803D7CE  9DF80A30          LDRB.W  R3, [SP,#0x30+var_26]
  0803D7D2  04AA              ADD     R2, SP, #0x30+var_20
  0803D7D4  0021              MOVS    R1, #0
  0803D7D6  0020              MOVS    R0, #0
  0803D7D8  00F08CFE          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803D7DC  9DF80C00          LDRB.W  R0, [SP,#0x30+var_24]
  0803D7E0  0090              STR     R0, [SP,#0x30+var_30]
  0803D7E2  9DF80D30          LDRB.W  R3, [SP,#0x30+var_24+1]
  0803D7E6  0022              MOVS    R2, #0
  0803D7E8  04A9              ADD     R1, SP, #0x30+var_20
  0803D7EA  02A8              ADD     R0, SP, #0x30+var_28
  0803D7EC  FCF737FF          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
loc_803D7F0:
  ; XREF IN: 0x0803D790(Code_Near_Jump)
  0803D7F0  E87E              LDRB    R0, [R5,#(byte_20001095 - 0x2000107A)]  ; XREF OUT: 0x20001095:byte_20001095
  0803D7F2  80B1              CBZ     R0, loc_803D816  ; XREF OUT: 0x0803D816:loc_803D816
  0803D7F4  0120              MOVS    R0, #1
  0803D7F6  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D7FA  3220              MOVS    R0, #0x32 ; '2'
  0803D7FC  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D800  0020              MOVS    R0, #0
  0803D802  ADF80A00          STRH.W  R0, [SP,#0x30+var_26]
  0803D806  DFF81C09          LDR.W   R0, =unk_804CB5C  ; XREF OUT: 0x0803E124:off_803E124, 0x0804CB5C:unk_804CB5C
  0803D80A  0790              STR     R0, [SP,#0x30+var_14]
  0803D80C  0022              MOVS    R2, #0
  0803D80E  07A9              ADD     R1, SP, #0x30+var_14
  0803D810  02A8              ADD     R0, SP, #0x30+var_28
  0803D812  FCF79AFF          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_803D816:
  ; XREF IN: 0x0803D7F2(Code_Near_Jump)
  0803D816  0020              MOVS    R0, #0
  0803D818  8DF80B00          STRB.W  R0, [SP,#0x30+var_26+1]
  0803D81C  8DF81A00          STRB.W  R0, [SP,#0x30+var_16]
  0803D820  287F              LDRB    R0, [R5,#(byte_20001096 - 0x2000107A)]  ; XREF OUT: 0x20001096:byte_20001096
  0803D822  28B1              CBZ     R0, loc_803D830  ; XREF OUT: 0x0803D830:loc_803D830
  0803D824  0228              CMP     R0, #2
  0803D826  00F0D680          BEQ.W   loc_803D9D6  ; XREF OUT: 0x0803D9D6:loc_803D9D6
  0803D82A  C0F08180          BCC.W   loc_803D930  ; XREF OUT: 0x0803D930:loc_803D930
  0803D82E  FDE0              B       loc_803DA2C  ; XREF OUT: 0x0803DA2C:loc_803DA2C
loc_803D830:
  ; XREF IN: 0x0803D822(Code_Near_Jump)
  0803D830  607A              LDRB    R0, [R4,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0803D832  0106              LSLS    R1, R0, #0x18
  0803D834  04D5              BPL     loc_803D840  ; XREF OUT: 0x0803D840:loc_803D840
  0803D836  8006              LSLS    R0, R0, #0x1A
  0803D838  54BF              ITE PL
  0803D83A  0720              MOVPL   R0, #7
  0803D83C  0820              MOVMI   R0, #8
  0803D83E  07E0              B       loc_803D850  ; XREF OUT: 0x0803D850:loc_803D850
loc_803D840:
  ; XREF IN: 0x0803D834(Code_Near_Jump)
  0803D840  8006              LSLS    R0, R0, #0x1A
  0803D842  42BF              ITTT MI
  0803D844  0420              MOVMI   R0, #4
  0803D846  8DF81000          STRBMI.W R0, [SP,#0x30+var_20]
  0803D84A  2820              MOVMI   R0, #0x28 ; '('
  0803D84C  03D4              BMI     loc_803D856  ; XREF OUT: 0x0803D856:loc_803D856
  0803D84E  0320              MOVS    R0, #3
loc_803D850:
  ; XREF IN: 0x0803D83E(Code_Near_Jump)
  0803D850  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  0803D854  2B20              MOVS    R0, #0x2B ; '+'
loc_803D856:
  ; XREF IN: 0x0803D84C(Code_Near_Jump)
  0803D856  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D85A  94F87500          LDRB.W  R0, [R4,#(byte_200010B9 - 0x20001044)]  ; XREF OUT: 0x200010B9:byte_200010B9
  0803D85E  0028              CMP     R0, #0
  0803D860  14BF              ITE NE
  0803D862  8420              MOVNE   R0, #0x84
  0803D864  9C20              MOVEQ   R0, #0x9C
  0803D866  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803D86A  2120              MOVS    R0, #0x21 ; '!'
  0803D86C  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D870  1021              MOVS    R1, #0x10
  0803D872  04F15300          ADD.W   R0, R4, #0x53 ; 'S'
  0803D876  F2F757FA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D87A  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803D87E  04F25300          ADDW    R0, R4, #0x53 ; 'S'
  0803D882  0590              STR     R0, [SP,#0x30+var_1C]
  0803D884  0020              MOVS    R0, #0
  0803D886  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  0803D88A  03A8              ADD     R0, SP, #0x30+var_24
  0803D88C  0190              STR     R0, [SP,#0x30+var_2C]
  0803D88E  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803D892  0090              STR     R0, [SP,#0x30+var_30]
  0803D894  9DF80A30          LDRB.W  R3, [SP,#0x30+var_26]
  0803D898  04AA              ADD     R2, SP, #0x30+var_20
  0803D89A  0121              MOVS    R1, #1
  0803D89C  0020              MOVS    R0, #0
  0803D89E  00F029FE          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803D8A2  9DF80C00          LDRB.W  R0, [SP,#0x30+var_24]
  0803D8A6  0090              STR     R0, [SP,#0x30+var_30]
  0803D8A8  9DF80D30          LDRB.W  R3, [SP,#0x30+var_24+1]
  0803D8AC  0022              MOVS    R2, #0
  0803D8AE  04A9              ADD     R1, SP, #0x30+var_20
  0803D8B0  02A8              ADD     R0, SP, #0x30+var_28
  0803D8B2  FCF7D4FE          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0803D8B6  2120              MOVS    R0, #0x21 ; '!'
  0803D8B8  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D8BC  3820              MOVS    R0, #0x38 ; '8'
  0803D8BE  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D8C2  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803D8C6  0220              MOVS    R0, #2
  0803D8C8  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  0803D8CC  0A21              MOVS    R1, #0xA
  0803D8CE  04F16B00          ADD.W   R0, R4, #0x6B ; 'k'
  0803D8D2  F2F729FA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D8D6  0146              MOV     R1, R0
  0803D8D8  8DF81810          STRB.W  R1, [SP,#0x30+var_18]
  0803D8DC  04F26B00          ADDW    R0, R4, #0x6B ; 'k'
  0803D8E0  0590              STR     R0, [SP,#0x30+var_1C]
  0803D8E2  0220              MOVS    R0, #2
  0803D8E4  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  0803D8E8  04F16B00          ADD.W   R0, R4, #0x6B ; 'k'
  0803D8EC  F2F7ABFB          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  0803D8F0  0022              MOVS    R2, #0
  0803D8F2  04A9              ADD     R1, SP, #0x30+var_20
  0803D8F4  02A8              ADD     R0, SP, #0x30+var_28
  0803D8F6  FCF76DFE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0803D8FA  6720              MOVS    R0, #0x67 ; 'g'
  0803D8FC  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D900  3920              MOVS    R0, #0x39 ; '9'
  0803D902  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D906  3020              MOVS    R0, #0x30 ; '0'
  0803D908  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803D90C  0120              MOVS    R0, #1
  0803D90E  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  0803D912  0821              MOVS    R1, #8
  0803D914  04F16300          ADD.W   R0, R4, #0x63 ; 'c'
  0803D918  F2F706FA          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D91C  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803D920  04F26300          ADDW    R0, R4, #0x63 ; 'c'
  0803D924  0590              STR     R0, [SP,#0x30+var_1C]
  0803D926  0020              MOVS    R0, #0
  0803D928  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  0803D92C  0022              MOVS    R2, #0
  0803D92E  79E0              B       loc_803DA24  ; XREF OUT: 0x0803DA24:loc_803DA24
loc_803D930:
  ; XREF IN: 0x0803D82A(Code_Near_Jump)
  0803D930  607A              LDRB    R0, [R4,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0803D932  8006              LSLS    R0, R0, #0x1A
  0803D934  42BF              ITTT MI
  0803D936  0420              MOVMI   R0, #4
  0803D938  8DF81000          STRBMI.W R0, [SP,#0x30+var_20]
  0803D93C  2820              MOVMI   R0, #0x28 ; '('
  0803D93E  03D4              BMI     loc_803D948  ; XREF OUT: 0x0803D948:loc_803D948
  0803D940  0320              MOVS    R0, #3
  0803D942  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  0803D946  2B20              MOVS    R0, #0x2B ; '+'
loc_803D948:
  ; XREF IN: 0x0803D93E(Code_Near_Jump)
  0803D948  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D94C  94F87500          LDRB.W  R0, [R4,#(byte_200010B9 - 0x20001044)]  ; XREF OUT: 0x200010B9:byte_200010B9
  0803D950  0028              CMP     R0, #0
  0803D952  14BF              ITE NE
  0803D954  8420              MOVNE   R0, #0x84
  0803D956  9C20              MOVEQ   R0, #0x9C
  0803D958  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803D95C  2120              MOVS    R0, #0x21 ; '!'
  0803D95E  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D962  0821              MOVS    R1, #8
  0803D964  04F16300          ADD.W   R0, R4, #0x63 ; 'c'
  0803D968  F2F7DEF9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D96C  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803D970  04F26300          ADDW    R0, R4, #0x63 ; 'c'
  0803D974  0590              STR     R0, [SP,#0x30+var_1C]
  0803D976  0020              MOVS    R0, #0
  0803D978  8DF81900          STRB.W  R0, [SP,#0x30+var_17]
  0803D97C  03A8              ADD     R0, SP, #0x30+var_24
  0803D97E  0190              STR     R0, [SP,#0x30+var_2C]
  0803D980  0DF10D00          ADD.W   R0, SP, #0x30+var_24+1
  0803D984  0090              STR     R0, [SP,#0x30+var_30]
  0803D986  9DF80A30          LDRB.W  R3, [SP,#0x30+var_26]
  0803D98A  04AA              ADD     R2, SP, #0x30+var_20
  0803D98C  0121              MOVS    R1, #1
  0803D98E  0020              MOVS    R0, #0
  0803D990  00F0B0FD          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0803D994  9DF80C00          LDRB.W  R0, [SP,#0x30+var_24]
  0803D998  0090              STR     R0, [SP,#0x30+var_30]
  0803D99A  9DF80D30          LDRB.W  R3, [SP,#0x30+var_24+1]
  0803D99E  0022              MOVS    R2, #0
  0803D9A0  04A9              ADD     R1, SP, #0x30+var_20
  0803D9A2  02A8              ADD     R0, SP, #0x30+var_28
  0803D9A4  FCF75BFE          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0803D9A8  2120              MOVS    R0, #0x21 ; '!'
  0803D9AA  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D9AE  3820              MOVS    R0, #0x38 ; '8'
  0803D9B0  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D9B4  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803D9B8  0220              MOVS    R0, #2
  0803D9BA  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  0803D9BE  0A21              MOVS    R1, #0xA
  0803D9C0  04F16B00          ADD.W   R0, R4, #0x6B ; 'k'
  0803D9C4  F2F7B0F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803D9C8  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803D9CC  04F26B01          ADDW    R1, R4, #0x6B ; 'k'
  0803D9D0  0591              STR     R1, [SP,#0x30+var_1C]
  0803D9D2  0221              MOVS    R1, #2
  0803D9D4  1EE0              B       loc_803DA14  ; XREF OUT: 0x0803DA14:loc_803DA14
loc_803D9D6:
  ; XREF IN: 0x0803D826(Code_Near_Jump)
  0803D9D6  607A              LDRB    R0, [R4,#(byte_2000104D - 0x20001044)]  ; XREF OUT: 0x2000104D:byte_2000104D
  0803D9D8  8006              LSLS    R0, R0, #0x1A
  0803D9DA  42BF              ITTT MI
  0803D9DC  0420              MOVMI   R0, #4
  0803D9DE  8DF81000          STRBMI.W R0, [SP,#0x30+var_20]
  0803D9E2  2D20              MOVMI   R0, #0x2D ; '-'
  0803D9E4  03D4              BMI     loc_803D9EE  ; XREF OUT: 0x0803D9EE:loc_803D9EE
  0803D9E6  0320              MOVS    R0, #3
  0803D9E8  8DF81000          STRB.W  R0, [SP,#0x30+var_20]
  0803D9EC  3020              MOVS    R0, #0x30 ; '0'
loc_803D9EE:
  ; XREF IN: 0x0803D9E4(Code_Near_Jump)
  0803D9EE  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803D9F2  2120              MOVS    R0, #0x21 ; '!'
  0803D9F4  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803D9F8  8420              MOVS    R0, #0x84
  0803D9FA  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803D9FE  0A21              MOVS    R1, #0xA
  0803DA00  04F16B00          ADD.W   R0, R4, #0x6B ; 'k'
  0803DA04  F2F790F9          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0803DA08  8DF81800          STRB.W  R0, [SP,#0x30+var_18]
  0803DA0C  04F26B01          ADDW    R1, R4, #0x6B ; 'k'
  0803DA10  0591              STR     R1, [SP,#0x30+var_1C]
  0803DA12  0021              MOVS    R1, #0
loc_803DA14:
  ; XREF IN: 0x0803D9D4(Code_Near_Jump)
  0803DA14  8DF81910          STRB.W  R1, [SP,#0x30+var_17]
  0803DA18  0146              MOV     R1, R0
  0803DA1A  04F16B00          ADD.W   R0, R4, #0x6B ; 'k'
  0803DA1E  F2F712FB          BL      sub_8030046  ; XREF OUT: 0x08030046:sub_8030046
  0803DA22  0022              MOVS    R2, #0
loc_803DA24:
  ; XREF IN: 0x0803D92E(Code_Near_Jump)
  0803DA24  04A9              ADD     R1, SP, #0x30+var_20
  0803DA26  02A8              ADD     R0, SP, #0x30+var_28
  0803DA28  FCF7D4FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_803DA2C:
  ; XREF IN: 0x0803D82E(Code_Near_Jump)
  0803DA2C  94F87500          LDRB.W  R0, [R4,#(byte_200010B9 - 0x20001044)]  ; XREF OUT: 0x200010B9:byte_200010B9
  0803DA30  80B1              CBZ     R0, loc_803DA54  ; XREF OUT: 0x0803DA54:loc_803DA54
  0803DA32  AE20              MOVS    R0, #0xAE
  0803DA34  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803DA38  2C20              MOVS    R0, #0x2C ; ','
  0803DA3A  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803DA3E  0020              MOVS    R0, #0
  0803DA40  ADF80A00          STRH.W  R0, [SP,#0x30+var_26]
  0803DA44  DFF8EC09          LDR.W   R0, =unk_804CD24  ; XREF OUT: 0x0803E434:off_803E434, 0x0804CD24:unk_804CD24
  0803DA48  0790              STR     R0, [SP,#0x30+var_14]
  0803DA4A  0022              MOVS    R2, #0
  0803DA4C  07A9              ADD     R1, SP, #0x30+var_14
  0803DA4E  02A8              ADD     R0, SP, #0x30+var_28
  0803DA50  FCF77BFE          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_803DA54:
  ; XREF IN: 0x0803DA30(Code_Near_Jump)
  0803DA54  94F83600          LDRB.W  R0, [R4,#(byte_2000107A - 0x20001044)]  ; XREF OUT: 0x2000107A:byte_2000107A
  0803DA58  C0F34110          UBFX.W  R0, R0, #5, #2
  0803DA5C  0128              CMP     R0, #1
  0803DA5E  0FD1              BNE     loc_803DA80  ; XREF OUT: 0x0803DA80:loc_803DA80
  0803DA60  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803DA64  2920              MOVS    R0, #0x29 ; ')'
  0803DA66  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803DA6A  1C20              MOVS    R0, #0x1C
  0803DA6C  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803DA70  1920              MOVS    R0, #0x19
  0803DA72  8DF80B00          STRB.W  R0, [SP,#0x30+var_26+1]
  0803DA76  0120              MOVS    R0, #1
  0803DA78  0090              STR     R0, [SP,#0x30+var_30]
  0803DA7A  1923              MOVS    R3, #0x19
  0803DA7C  1C22              MOVS    R2, #0x1C
  0803DA7E  11E0              B       loc_803DAA4  ; XREF OUT: 0x0803DAA4:loc_803DAA4
loc_803DA80:
  ; XREF IN: 0x0803DA5E(Code_Near_Jump)
  0803DA80  0228              CMP     R0, #2
  0803DA82  12D1              BNE     loc_803DAAA  ; XREF OUT: 0x0803DAAA:loc_803DAAA
  0803DA84  0120              MOVS    R0, #1
  0803DA86  8DF80800          STRB.W  R0, [SP,#0x30+var_28]
  0803DA8A  2920              MOVS    R0, #0x29 ; ')'
  0803DA8C  8DF80900          STRB.W  R0, [SP,#0x30+var_27]
  0803DA90  C620              MOVS    R0, #0xC6
  0803DA92  8DF80A00          STRB.W  R0, [SP,#0x30+var_26]
  0803DA96  1920              MOVS    R0, #0x19
  0803DA98  8DF80B00          STRB.W  R0, [SP,#0x30+var_26+1]
  0803DA9C  0120              MOVS    R0, #1
  0803DA9E  0090              STR     R0, [SP,#0x30+var_30]
  0803DAA0  1923              MOVS    R3, #0x19
  0803DAA2  C622              MOVS    R2, #0xC6
loc_803DAA4:
  ; XREF IN: 0x0803DA7E(Code_Near_Jump)
  0803DAA4  2921              MOVS    R1, #0x29 ; ')'
  0803DAA6  F2F79FF8          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
loc_803DAAA:
  ; XREF IN: 0x0803DA82(Code_Near_Jump)
  0803DAAA  09B0              ADD     SP, SP, #0x24 ; '$'
  0803DAAC  30BD              POP     {R4,R5,PC}
