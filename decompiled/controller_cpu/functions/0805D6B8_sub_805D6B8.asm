; ============================================================================
; Function: sub_805D6B8
; Address:  0x0805D6B8 - 0x0805E178 (size=2752 bytes, chunks=1)
; Callees (10):
;   -> 0x0803AC5C (sub_803AC5C) [Code_Near_Call]
;   -> 0x0802F0FA (sub_802F0FA) [Code_Near_Call]
;   -> 0x0802EEAC (sub_802EEAC) [Code_Near_Call]
;   -> 0x080403BE (sub_80403BE) [Code_Near_Call]
;   -> 0x080404A6 (sub_80404A6) [Code_Near_Call]
;   -> 0x0803A5D4 (sub_803A5D4) [Code_Near_Call]
;   -> 0x0803E4F4 (sub_803E4F4) [Code_Near_Call]
;   -> 0x0803A65E (sub_803A65E) [Code_Near_Call]
;   -> 0x0802FBE8 (sub_802FBE8) [Code_Near_Call]
;   -> 0x0802F002 (sub_802F002) [Code_Near_Call]
; Strings referenced (17):
;   0x0805E184: 'FREQ  :'
;   0x0805E194: 'MODE  :'
;   0x0805E1AC: 'POWER :'
;   0x0805E1B4: 'S-MET :'
;   0x0805E1C4: 'START :'
;   0x0805E1E4: 'RX POSITION'
;   0x0805E1F0: 'MY POSITION'
;   0x0805E204: 'LAT:'
;   0x0805E214: 'LON:'
;   0x0805E224: 'ALT:'
;   0x0805E22C: 'CALLER:'
;   0x0805E234: 'FROM:'
;   0x0805E23C: 'RXRPT:'
;   0x0805E24C: 'NAME:'
;   0x0805E25C: 'SIZE:'
;   0x0805E26C: 'DATE:'
;   0x0805E27C: 'FILE:'
; ============================================================================

sub_805D6B8:
  ; XREF IN: 0x08040914(Data_Offset)
  0805D6B8  30B5              PUSH    {R4,R5,LR}
  0805D6BA  87B0              SUB     SP, SP, #0x1C
  0805D6BC  0020              MOVS    R0, #0
  0805D6BE  8DF81A00          STRB.W  R0, [SP,#0x28+var_E]
  0805D6C2  8DF81900          STRB.W  R0, [SP,#0x28+var_F]
  0805D6C6  0620              MOVS    R0, #6
  0805D6C8  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805D6CC  0320              MOVS    R0, #3
  0805D6CE  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805D6D2  BE20              MOVS    R0, #0xBE
  0805D6D4  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805D6D8  7A20              MOVS    R0, #0x7A ; 'z'
  0805D6DA  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805D6DE  0122              MOVS    R2, #1
  0805D6E0  0221              MOVS    R1, #2
  0805D6E2  02A8              ADD     R0, SP, #0x28+var_20
  0805D6E4  DDF7BAFA          BL      sub_803AC5C  ; XREF OUT: 0x0803AC5C:sub_803AC5C
  0805D6E8  7122              MOVS    R2, #0x71 ; 'q'
  0805D6EA  0721              MOVS    R1, #7
  0805D6EC  0A20              MOVS    R0, #0xA
  0805D6EE  D1F704FD          BL      sub_802F0FA  ; XREF OUT: 0x0802F0FA:sub_802F0FA
  0805D6F2  9222              MOVS    R2, #0x92
  0805D6F4  0721              MOVS    R1, #7
  0805D6F6  0A20              MOVS    R0, #0xA
  0805D6F8  D1F7D8FB          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0805D6FC  9222              MOVS    R2, #0x92
  0805D6FE  7721              MOVS    R1, #0x77 ; 'w'
  0805D700  0A20              MOVS    R0, #0xA
  0805D702  D1F7D3FB          BL      sub_802EEAC  ; XREF OUT: 0x0802EEAC:sub_802EEAC
  0805D706  DFF8704A          LDR.W   R4, =unk_20001044  ; XREF OUT: 0x0805E178:off_805E178, 0x20001044:unk_20001044
  0805D70A  04F24F25          ADDW    R5, R4, #0x24F
  0805D70E  94F84F12          LDRB.W  R1, [R4,#(byte_20001293 - 0x20001044)]  ; XREF OUT: 0x20001293:byte_20001293
  0805D712  6878              LDRB    R0, [R5,#(byte_20001294 - 0x20001293)]  ; XREF OUT: 0x20001294:byte_20001294
  0805D714  E2F753FE          BL      sub_80403BE  ; XREF OUT: 0x080403BE:sub_80403BE
  0805D718  06AA              ADD     R2, SP, #0x28+var_10
  0805D71A  0DF11B01          ADD.W   R1, SP, #0x28+var_D
  0805D71E  0020              MOVS    R0, #0
  0805D720  E2F7C1FE          BL      sub_80404A6  ; XREF OUT: 0x080404A6:sub_80404A6
  0805D724  0020              MOVS    R0, #0
  0805D726  8DF81600          STRB.W  R0, [SP,#0x28+var_12]
  0805D72A  A878              LDRB    R0, [R5,#(byte_20001295 - 0x20001293)]  ; XREF OUT: 0x20001295:byte_20001295
  0805D72C  48B1              CBZ     R0, loc_805D742  ; XREF OUT: 0x0805D742:loc_805D742
  0805D72E  0228              CMP     R0, #2
  0805D730  00F03C82          BEQ.W   loc_805DBAC  ; XREF OUT: 0x0805DBAC:loc_805DBAC
  0805D734  C0F02081          BCC.W   loc_805D978  ; XREF OUT: 0x0805D978:loc_805D978
  0805D738  0328              CMP     R0, #3
  0805D73A  00F02683          BEQ.W   loc_805DD8A  ; XREF OUT: 0x0805DD8A:loc_805DD8A
  0805D73E  00F005BC          B.W     loc_805DF4C  ; XREF OUT: 0x0805DF4C:loc_805DF4C
loc_805D742:
  ; XREF IN: 0x0805D72C(Code_Near_Jump)
  0805D742  0720              MOVS    R0, #7
  0805D744  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0805D748  0220              MOVS    R0, #2
  0805D74A  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805D74E  9DF81800          LDRB.W  R0, [SP,#0x28+var_10]
  0805D752  28B1              CBZ     R0, loc_805D760  ; XREF OUT: 0x0805D760:loc_805D760
  0805D754  0720              MOVS    R0, #7
  0805D756  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D75A  0FF62020          ADR.W   R0, unk_805E17C  ; XREF OUT: 0x0805E17C:unk_805E17C
  0805D75E  04E0              B       loc_805D76A  ; XREF OUT: 0x0805D76A:loc_805D76A
loc_805D760:
  ; XREF IN: 0x0805D752(Code_Near_Jump)
  0805D760  0720              MOVS    R0, #7
  0805D762  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D766  0FF61C20          ADR.W   R0, aFreq; "FREQ  :"  ; XREF OUT: 0x0805E184:aFreq
loc_805D76A:
  ; XREF IN: 0x0805D75E(Code_Near_Jump)
  0805D76A  0490              STR     R0, [SP,#0x28+var_18]
  0805D76C  0D20              MOVS    R0, #0xD
  0805D76E  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805D772  0C20              MOVS    R0, #0xC
  0805D774  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805D778  2A20              MOVS    R0, #0x2A ; '*'
  0805D77A  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805D77E  0C20              MOVS    R0, #0xC
  0805D780  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805D784  0022              MOVS    R2, #0
  0805D786  03A9              ADD     R1, SP, #0x28+var_1C
  0805D788  02A8              ADD     R0, SP, #0x28+var_20
  0805D78A  DCF723FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805D78E  3B20              MOVS    R0, #0x3B ; ';'
  0805D790  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805D794  0C20              MOVS    R0, #0xC
  0805D796  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805D79A  5A20              MOVS    R0, #0x5A ; 'Z'
  0805D79C  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805D7A0  0C20              MOVS    R0, #0xC
  0805D7A2  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805D7A6  0020              MOVS    R0, #0
  0805D7A8  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805D7AC  0A20              MOVS    R0, #0xA
  0805D7AE  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D7B2  04F25320          ADDW    R0, R4, #0x253
  0805D7B6  0490              STR     R0, [SP,#0x28+var_18]
  0805D7B8  0022              MOVS    R2, #0
  0805D7BA  03A9              ADD     R1, SP, #0x28+var_1C
  0805D7BC  02A8              ADD     R0, SP, #0x28+var_20
  0805D7BE  DCF709FF          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805D7C2  0220              MOVS    R0, #2
  0805D7C4  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805D7C8  9DF81800          LDRB.W  R0, [SP,#0x28+var_10]
  0805D7CC  28B1              CBZ     R0, loc_805D7DA  ; XREF OUT: 0x0805D7DA:loc_805D7DA
  0805D7CE  0720              MOVS    R0, #7
  0805D7D0  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D7D4  0FF6B410          ADR.W   R0, unk_805E18C  ; XREF OUT: 0x0805E18C:unk_805E18C
  0805D7D8  04E0              B       loc_805D7E4  ; XREF OUT: 0x0805D7E4:loc_805D7E4
loc_805D7DA:
  ; XREF IN: 0x0805D7CC(Code_Near_Jump)
  0805D7DA  0720              MOVS    R0, #7
  0805D7DC  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D7E0  0FF6B010          ADR.W   R0, aMode; "MODE  :"  ; XREF OUT: 0x0805E194:aMode
loc_805D7E4:
  ; XREF IN: 0x0805D7D8(Code_Near_Jump)
  0805D7E4  0490              STR     R0, [SP,#0x28+var_18]
  0805D7E6  0D20              MOVS    R0, #0xD
  0805D7E8  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805D7EC  1C20              MOVS    R0, #0x1C
  0805D7EE  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805D7F2  2A20              MOVS    R0, #0x2A ; '*'
  0805D7F4  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805D7F8  0C20              MOVS    R0, #0xC
  0805D7FA  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805D7FE  0022              MOVS    R2, #0
  0805D800  03A9              ADD     R1, SP, #0x28+var_1C
  0805D802  02A8              ADD     R0, SP, #0x28+var_20
  0805D804  DCF7E6FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805D808  3B20              MOVS    R0, #0x3B ; ';'
  0805D80A  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805D80E  1C20              MOVS    R0, #0x1C
  0805D810  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805D814  5A20              MOVS    R0, #0x5A ; 'Z'
  0805D816  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805D81A  0C20              MOVS    R0, #0xC
  0805D81C  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805D820  0020              MOVS    R0, #0
  0805D822  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805D826  0920              MOVS    R0, #9
  0805D828  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D82C  04F25D20          ADDW    R0, R4, #0x25D
  0805D830  0490              STR     R0, [SP,#0x28+var_18]
  0805D832  0022              MOVS    R2, #0
  0805D834  03A9              ADD     R1, SP, #0x28+var_1C
  0805D836  02A8              ADD     R0, SP, #0x28+var_20
  0805D838  DCF7CCFE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805D83C  0220              MOVS    R0, #2
  0805D83E  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805D842  E878              LDRB    R0, [R5,#(byte_20001296 - 0x20001293)]  ; XREF OUT: 0x20001296:byte_20001296
  0805D844  9DF81810          LDRB.W  R1, [SP,#0x28+var_10]
  0805D848  61B1              CBZ     R1, loc_805D864  ; XREF OUT: 0x0805D864:loc_805D864
  0805D84A  28B1              CBZ     R0, loc_805D858  ; XREF OUT: 0x0805D858:loc_805D858
  0805D84C  0720              MOVS    R0, #7
  0805D84E  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D852  0FF64810          ADR.W   R0, unk_805E19C  ; XREF OUT: 0x0805E19C:unk_805E19C
  0805D856  11E0              B       loc_805D87C  ; XREF OUT: 0x0805D87C:loc_805D87C
loc_805D858:
  ; XREF IN: 0x0805D84A(Code_Near_Jump)
  0805D858  0720              MOVS    R0, #7
  0805D85A  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D85E  0FF64410          ADR.W   R0, unk_805E1A4  ; XREF OUT: 0x0805E1A4:unk_805E1A4
  0805D862  0BE0              B       loc_805D87C  ; XREF OUT: 0x0805D87C:loc_805D87C
loc_805D864:
  ; XREF IN: 0x0805D848(Code_Near_Jump)
  0805D864  28B1              CBZ     R0, loc_805D872  ; XREF OUT: 0x0805D872:loc_805D872
  0805D866  0720              MOVS    R0, #7
  0805D868  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D86C  0FF63C10          ADR.W   R0, aPower; "POWER :"  ; XREF OUT: 0x0805E1AC:aPower
  0805D870  04E0              B       loc_805D87C  ; XREF OUT: 0x0805D87C:loc_805D87C
loc_805D872:
  ; XREF IN: 0x0805D864(Code_Near_Jump)
  0805D872  0720              MOVS    R0, #7
  0805D874  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D878  0FF63810          ADR.W   R0, aSMet; "S-MET :"  ; XREF OUT: 0x0805E1B4:aSMet
loc_805D87C:
  ; XREF IN: 0x0805D856(Code_Near_Jump), 0x0805D862(Code_Near_Jump), 0x0805D870(Code_Near_Jump)
  0805D87C  0490              STR     R0, [SP,#0x28+var_18]
  0805D87E  0D20              MOVS    R0, #0xD
  0805D880  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805D884  2C20              MOVS    R0, #0x2C ; ','
  0805D886  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805D88A  2A20              MOVS    R0, #0x2A ; '*'
  0805D88C  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805D890  0C20              MOVS    R0, #0xC
  0805D892  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805D896  0022              MOVS    R2, #0
  0805D898  03A9              ADD     R1, SP, #0x28+var_1C
  0805D89A  02A8              ADD     R0, SP, #0x28+var_20
  0805D89C  DCF79AFE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805D8A0  3B20              MOVS    R0, #0x3B ; ';'
  0805D8A2  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805D8A6  2C20              MOVS    R0, #0x2C ; ','
  0805D8A8  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805D8AC  5A20              MOVS    R0, #0x5A ; 'Z'
  0805D8AE  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805D8B2  0C20              MOVS    R0, #0xC
  0805D8B4  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805D8B8  0020              MOVS    R0, #0
  0805D8BA  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805D8BE  0520              MOVS    R0, #5
  0805D8C0  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D8C4  04F26620          ADDW    R0, R4, #0x266
  0805D8C8  0490              STR     R0, [SP,#0x28+var_18]
  0805D8CA  0022              MOVS    R2, #0
  0805D8CC  03A9              ADD     R1, SP, #0x28+var_1C
  0805D8CE  02A8              ADD     R0, SP, #0x28+var_20
  0805D8D0  DCF780FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805D8D4  0220              MOVS    R0, #2
  0805D8D6  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805D8DA  9DF81800          LDRB.W  R0, [SP,#0x28+var_10]
  0805D8DE  28B1              CBZ     R0, loc_805D8EC  ; XREF OUT: 0x0805D8EC:loc_805D8EC
  0805D8E0  0720              MOVS    R0, #7
  0805D8E2  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D8E6  0FF6D400          ADR.W   R0, unk_805E1BC  ; XREF OUT: 0x0805E1BC:unk_805E1BC
  0805D8EA  04E0              B       loc_805D8F6  ; XREF OUT: 0x0805D8F6:loc_805D8F6
loc_805D8EC:
  ; XREF IN: 0x0805D8DE(Code_Near_Jump)
  0805D8EC  0720              MOVS    R0, #7
  0805D8EE  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D8F2  0FF6D000          ADR.W   R0, aStart; "START :"  ; XREF OUT: 0x0805E1C4:aStart
loc_805D8F6:
  ; XREF IN: 0x0805D8EA(Code_Near_Jump)
  0805D8F6  0490              STR     R0, [SP,#0x28+var_18]
  0805D8F8  0D20              MOVS    R0, #0xD
  0805D8FA  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805D8FE  3C20              MOVS    R0, #0x3C ; '<'
  0805D900  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805D904  2A20              MOVS    R0, #0x2A ; '*'
  0805D906  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805D90A  0C20              MOVS    R0, #0xC
  0805D90C  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805D910  0022              MOVS    R2, #0
  0805D912  03A9              ADD     R1, SP, #0x28+var_1C
  0805D914  02A8              ADD     R0, SP, #0x28+var_20
  0805D916  DCF75DFE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805D91A  3B20              MOVS    R0, #0x3B ; ';'
  0805D91C  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805D920  3C20              MOVS    R0, #0x3C ; '<'
  0805D922  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805D926  5A20              MOVS    R0, #0x5A ; 'Z'
  0805D928  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805D92C  0C20              MOVS    R0, #0xC
  0805D92E  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805D932  0020              MOVS    R0, #0
  0805D934  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805D938  0A20              MOVS    R0, #0xA
  0805D93A  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D93E  04F26B20          ADDW    R0, R4, #0x26B
  0805D942  0490              STR     R0, [SP,#0x28+var_18]
  0805D944  0022              MOVS    R2, #0
  0805D946  03A9              ADD     R1, SP, #0x28+var_1C
  0805D948  02A8              ADD     R0, SP, #0x28+var_20
  0805D94A  DCF743FE          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805D94E  3B20              MOVS    R0, #0x3B ; ';'
  0805D950  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805D954  4C20              MOVS    R0, #0x4C ; 'L'
  0805D956  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805D95A  5A20              MOVS    R0, #0x5A ; 'Z'
  0805D95C  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805D960  0C20              MOVS    R0, #0xC
  0805D962  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805D966  0020              MOVS    R0, #0
  0805D968  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805D96C  0820              MOVS    R0, #8
  0805D96E  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D972  04F27520          ADDW    R0, R4, #0x275
  0805D976  C9E3              B       loc_805E10C  ; XREF OUT: 0x0805E10C:loc_805E10C
loc_805D978:
  ; XREF IN: 0x0805D734(Code_Near_Jump)
  0805D978  0720              MOVS    R0, #7
  0805D97A  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0805D97E  0020              MOVS    R0, #0
  0805D980  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805D984  E878              LDRB    R0, [R5,#(byte_20001296 - 0x20001293)]  ; XREF OUT: 0x20001296:byte_20001296
  0805D986  9DF81810          LDRB.W  R1, [SP,#0x28+var_10]
  0805D98A  61B1              CBZ     R1, loc_805D9A6  ; XREF OUT: 0x0805D9A6:loc_805D9A6
  0805D98C  28B1              CBZ     R0, loc_805D99A  ; XREF OUT: 0x0805D99A:loc_805D99A
  0805D98E  0A20              MOVS    R0, #0xA
  0805D990  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D994  0FF63400          ADR.W   R0, unk_805E1CC  ; XREF OUT: 0x0805E1CC:unk_805E1CC
  0805D998  11E0              B       loc_805D9BE  ; XREF OUT: 0x0805D9BE:loc_805D9BE
loc_805D99A:
  ; XREF IN: 0x0805D98C(Code_Near_Jump)
  0805D99A  0820              MOVS    R0, #8
  0805D99C  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D9A0  0FF63400          ADR.W   R0, unk_805E1D8  ; XREF OUT: 0x0805E1D8:unk_805E1D8
  0805D9A4  0BE0              B       loc_805D9BE  ; XREF OUT: 0x0805D9BE:loc_805D9BE
loc_805D9A6:
  ; XREF IN: 0x0805D98A(Code_Near_Jump)
  0805D9A6  28B1              CBZ     R0, loc_805D9B4  ; XREF OUT: 0x0805D9B4:loc_805D9B4
  0805D9A8  0B20              MOVS    R0, #0xB
  0805D9AA  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D9AE  0FF63400          ADR.W   R0, aRxPosition; "RX POSITION"  ; XREF OUT: 0x0805E1E4:aRxPosition
  0805D9B2  04E0              B       loc_805D9BE  ; XREF OUT: 0x0805D9BE:loc_805D9BE
loc_805D9B4:
  ; XREF IN: 0x0805D9A6(Code_Near_Jump)
  0805D9B4  0B20              MOVS    R0, #0xB
  0805D9B6  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D9BA  0FF63400          ADR.W   R0, aMyPosition; "MY POSITION"  ; XREF OUT: 0x0805E1F0:aMyPosition
loc_805D9BE:
  ; XREF IN: 0x0805D998(Code_Near_Jump), 0x0805D9A4(Code_Near_Jump), 0x0805D9B2(Code_Near_Jump)
  0805D9BE  0490              STR     R0, [SP,#0x28+var_18]
  0805D9C0  0D20              MOVS    R0, #0xD
  0805D9C2  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805D9C6  0C20              MOVS    R0, #0xC
  0805D9C8  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805D9CC  3020              MOVS    R0, #0x30 ; '0'
  0805D9CE  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805D9D2  0C20              MOVS    R0, #0xC
  0805D9D4  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805D9D8  0022              MOVS    R2, #0
  0805D9DA  03A9              ADD     R1, SP, #0x28+var_1C
  0805D9DC  02A8              ADD     R0, SP, #0x28+var_20
  0805D9DE  DCF7F9FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805D9E2  0220              MOVS    R0, #2
  0805D9E4  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805D9E8  9DF81800          LDRB.W  R0, [SP,#0x28+var_10]
  0805D9EC  28B1              CBZ     R0, loc_805D9FA  ; XREF OUT: 0x0805D9FA:loc_805D9FA
  0805D9EE  0520              MOVS    R0, #5
  0805D9F0  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805D9F4  0FF60400          ADR.W   R0, unk_805E1FC  ; XREF OUT: 0x0805E1FC:unk_805E1FC
  0805D9F8  04E0              B       loc_805DA04  ; XREF OUT: 0x0805DA04:loc_805DA04
loc_805D9FA:
  ; XREF IN: 0x0805D9EC(Code_Near_Jump)
  0805D9FA  0420              MOVS    R0, #4
  0805D9FC  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DA00  0FF60000          ADR.W   R0, aLat; "LAT:"  ; XREF OUT: 0x0805E204:aLat
loc_805DA04:
  ; XREF IN: 0x0805D9F8(Code_Near_Jump)
  0805DA04  0490              STR     R0, [SP,#0x28+var_18]
  0805DA06  1920              MOVS    R0, #0x19
  0805DA08  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DA0C  1C20              MOVS    R0, #0x1C
  0805DA0E  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DA12  1E20              MOVS    R0, #0x1E
  0805DA14  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DA18  0C20              MOVS    R0, #0xC
  0805DA1A  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DA1E  0022              MOVS    R2, #0
  0805DA20  03A9              ADD     R1, SP, #0x28+var_1C
  0805DA22  02A8              ADD     R0, SP, #0x28+var_20
  0805DA24  DCF7D6FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805DA28  4120              MOVS    R0, #0x41 ; 'A'
  0805DA2A  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DA2E  1C20              MOVS    R0, #0x1C
  0805DA30  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DA34  5420              MOVS    R0, #0x54 ; 'T'
  0805DA36  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DA3A  0C20              MOVS    R0, #0xC
  0805DA3C  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DA40  0020              MOVS    R0, #0
  0805DA42  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DA46  0A20              MOVS    R0, #0xA
  0805DA48  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DA4C  04F25320          ADDW    R0, R4, #0x253
  0805DA50  0490              STR     R0, [SP,#0x28+var_18]
  0805DA52  0022              MOVS    R2, #0
  0805DA54  03A9              ADD     R1, SP, #0x28+var_1C
  0805DA56  02A8              ADD     R0, SP, #0x28+var_20
  0805DA58  DCF7BCFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805DA5C  0220              MOVS    R0, #2
  0805DA5E  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DA62  9DF81800          LDRB.W  R0, [SP,#0x28+var_10]
  0805DA66  28B1              CBZ     R0, loc_805DA74  ; XREF OUT: 0x0805DA74:loc_805DA74
  0805DA68  0520              MOVS    R0, #5
  0805DA6A  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DA6E  0FF29C70          ADR.W   R0, unk_805E20C  ; XREF OUT: 0x0805E20C:unk_805E20C
  0805DA72  04E0              B       loc_805DA7E  ; XREF OUT: 0x0805DA7E:loc_805DA7E
loc_805DA74:
  ; XREF IN: 0x0805DA66(Code_Near_Jump)
  0805DA74  0420              MOVS    R0, #4
  0805DA76  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DA7A  0FF29870          ADR.W   R0, aLon; "LON:"  ; XREF OUT: 0x0805E214:aLon
loc_805DA7E:
  ; XREF IN: 0x0805DA72(Code_Near_Jump)
  0805DA7E  0490              STR     R0, [SP,#0x28+var_18]
  0805DA80  1920              MOVS    R0, #0x19
  0805DA82  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DA86  2C20              MOVS    R0, #0x2C ; ','
  0805DA88  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DA8C  1E20              MOVS    R0, #0x1E
  0805DA8E  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DA92  0C20              MOVS    R0, #0xC
  0805DA94  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DA98  0022              MOVS    R2, #0
  0805DA9A  03A9              ADD     R1, SP, #0x28+var_1C
  0805DA9C  02A8              ADD     R0, SP, #0x28+var_20
  0805DA9E  DCF799FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805DAA2  3B20              MOVS    R0, #0x3B ; ';'
  0805DAA4  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DAA8  2C20              MOVS    R0, #0x2C ; ','
  0805DAAA  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DAAE  5A20              MOVS    R0, #0x5A ; 'Z'
  0805DAB0  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DAB4  0C20              MOVS    R0, #0xC
  0805DAB6  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DABA  0020              MOVS    R0, #0
  0805DABC  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DAC0  0B20              MOVS    R0, #0xB
  0805DAC2  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DAC6  04F25D20          ADDW    R0, R4, #0x25D
  0805DACA  0490              STR     R0, [SP,#0x28+var_18]
  0805DACC  0022              MOVS    R2, #0
  0805DACE  03A9              ADD     R1, SP, #0x28+var_1C
  0805DAD0  02A8              ADD     R0, SP, #0x28+var_20
  0805DAD2  DCF77FFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805DAD6  1920              MOVS    R0, #0x19
  0805DAD8  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DADC  3C20              MOVS    R0, #0x3C ; '<'
  0805DADE  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DAE2  1E20              MOVS    R0, #0x1E
  0805DAE4  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DAE8  0C20              MOVS    R0, #0xC
  0805DAEA  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DAEE  0220              MOVS    R0, #2
  0805DAF0  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DAF4  0320              MOVS    R0, #3
  0805DAF6  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DAFA  33A0              ADR     R0, loc_805DBC8  ; XREF OUT: 0x0805DBC8:loc_805DBC8
  0805DAFC  0490              STR     R0, [SP,#0x28+var_18]
  0805DAFE  0022              MOVS    R2, #0
  0805DB00  03A9              ADD     R1, SP, #0x28+var_1C
  0805DB02  02A8              ADD     R0, SP, #0x28+var_20
  0805DB04  DCF766FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805DB08  3B20              MOVS    R0, #0x3B ; ';'
  0805DB0A  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DB0E  3C20              MOVS    R0, #0x3C ; '<'
  0805DB10  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DB14  5A20              MOVS    R0, #0x5A ; 'Z'
  0805DB16  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DB1A  0C20              MOVS    R0, #0xC
  0805DB1C  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DB20  0020              MOVS    R0, #0
  0805DB22  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DB26  0620              MOVS    R0, #6
  0805DB28  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DB2C  04F26820          ADDW    R0, R4, #0x268
  0805DB30  0490              STR     R0, [SP,#0x28+var_18]
  0805DB32  0022              MOVS    R2, #0
  0805DB34  03A9              ADD     R1, SP, #0x28+var_1C
  0805DB36  02A8              ADD     R0, SP, #0x28+var_20
  0805DB38  DCF74CFD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805DB3C  0220              MOVS    R0, #2
  0805DB3E  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DB42  9DF81800          LDRB.W  R0, [SP,#0x28+var_10]
  0805DB46  28B1              CBZ     R0, loc_805DB54  ; XREF OUT: 0x0805DB54:loc_805DB54
  0805DB48  0520              MOVS    R0, #5
  0805DB4A  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DB4E  0FF2CC60          ADR.W   R0, unk_805E21C  ; XREF OUT: 0x0805E21C:unk_805E21C
  0805DB52  04E0              B       loc_805DB5E  ; XREF OUT: 0x0805DB5E:loc_805DB5E
loc_805DB54:
  ; XREF IN: 0x0805DB46(Code_Near_Jump)
  0805DB54  0420              MOVS    R0, #4
  0805DB56  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DB5A  0FF2C860          ADR.W   R0, aAlt; "ALT:"  ; XREF OUT: 0x0805E224:aAlt
loc_805DB5E:
  ; XREF IN: 0x0805DB52(Code_Near_Jump)
  0805DB5E  0490              STR     R0, [SP,#0x28+var_18]
  0805DB60  1920              MOVS    R0, #0x19
  0805DB62  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DB66  4C20              MOVS    R0, #0x4C ; 'L'
  0805DB68  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DB6C  1E20              MOVS    R0, #0x1E
  0805DB6E  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DB72  0C20              MOVS    R0, #0xC
  0805DB74  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DB78  0022              MOVS    R2, #0
  0805DB7A  03A9              ADD     R1, SP, #0x28+var_1C
  0805DB7C  02A8              ADD     R0, SP, #0x28+var_20
  0805DB7E  DCF729FD          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805DB82  3B20              MOVS    R0, #0x3B ; ';'
  0805DB84  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DB88  4C20              MOVS    R0, #0x4C ; 'L'
  0805DB8A  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DB8E  5A20              MOVS    R0, #0x5A ; 'Z'
  0805DB90  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DB94  0C20              MOVS    R0, #0xC
  0805DB96  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DB9A  0020              MOVS    R0, #0
  0805DB9C  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DBA0  0820              MOVS    R0, #8
  0805DBA2  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DBA6  04F26E20          ADDW    R0, R4, #0x26E
  0805DBAA  AFE2              B       loc_805E10C  ; XREF OUT: 0x0805E10C:loc_805E10C
loc_805DBAC:
  ; XREF IN: 0x0805D730(Code_Near_Jump)
  0805DBAC  0720              MOVS    R0, #7
  0805DBAE  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0805DBB2  0020              MOVS    R0, #0
  0805DBB4  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DBB8  E878              LDRB    R0, [R5,#(byte_20001296 - 0x20001293)]  ; XREF OUT: 0x20001296:byte_20001296
  0805DBBA  48B1              CBZ     R0, loc_805DBD0  ; XREF OUT: 0x0805DBD0:loc_805DBD0
  0805DBBC  0320              MOVS    R0, #3
  0805DBBE  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DBC2  02A0              ADR     R0, loc_805DBCC  ; XREF OUT: 0x0805DBCC:loc_805DBCC
  0805DBC4  09E0              B       loc_805DBDA  ; XREF OUT: 0x0805DBDA:loc_805DBDA
loc_805DBC8:
  ; XREF IN: 0x0805DAFA(Data_Offset)
  0805DBC8  474C              LDR     R4, loc_805DCE8  ; XREF OUT: 0x0805DCE8:loc_805DCE8
  0805DBCA  3A00              MOVS    R2, R7
loc_805DBCC:
  ; XREF IN: 0x0805DBC2(Data_Offset)
  0805DBCC  544F              LDR     R7, loc_805DD1E+2  ; XREF OUT: 0x0805DD20
  0805DBCE  3A00              MOVS    R2, R7
loc_805DBD0:
  ; XREF IN: 0x0805DBBA(Code_Near_Jump)
  0805DBD0  0720              MOVS    R0, #7
  0805DBD2  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DBD6  0FF25460          ADR.W   R0, aCaller; "CALLER:"  ; XREF OUT: 0x0805E22C:aCaller
loc_805DBDA:
  ; XREF IN: 0x0805DBC4(Code_Near_Jump)
  0805DBDA  0490              STR     R0, [SP,#0x28+var_18]
  0805DBDC  0D20              MOVS    R0, #0xD
  0805DBDE  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DBE2  0C20              MOVS    R0, #0xC
  0805DBE4  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DBE8  2A20              MOVS    R0, #0x2A ; '*'
  0805DBEA  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DBEE  0C20              MOVS    R0, #0xC
  0805DBF0  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DBF4  0022              MOVS    R2, #0
  0805DBF6  03A9              ADD     R1, SP, #0x28+var_1C
  0805DBF8  02A8              ADD     R0, SP, #0x28+var_20
  0805DBFA  DCF7EBFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805DBFE  1920              MOVS    R0, #0x19
  0805DC00  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DC04  1C20              MOVS    R0, #0x1C
  0805DC06  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DC0A  5820              MOVS    R0, #0x58 ; 'X'
  0805DC0C  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DC10  0C20              MOVS    R0, #0xC
  0805DC12  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DC16  0320              MOVS    R0, #3
  0805DC18  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0805DC1C  0020              MOVS    R0, #0
  0805DC1E  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DC22  0D20              MOVS    R0, #0xD
  0805DC24  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DC28  04F26620          ADDW    R0, R4, #0x266
  0805DC2C  0490              STR     R0, [SP,#0x28+var_18]
  0805DC2E  0022              MOVS    R2, #0
  0805DC30  03A9              ADD     R1, SP, #0x28+var_1C
  0805DC32  02A8              ADD     R0, SP, #0x28+var_20
  0805DC34  DCF7CEFC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805DC38  9DF81B00          LDRB.W  R0, [SP,#0x28+var_D]
  0805DC3C  0328              CMP     R0, #3
  0805DC3E  18BF              IT NE
  0805DC40  0720              MOVNE   R0, #7
  0805DC42  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0805DC46  1920              MOVS    R0, #0x19
  0805DC48  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DC4C  2C20              MOVS    R0, #0x2C ; ','
  0805DC4E  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DC52  7E20              MOVS    R0, #0x7E ; '~'
  0805DC54  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DC58  0C20              MOVS    R0, #0xC
  0805DC5A  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DC5E  0020              MOVS    R0, #0
  0805DC60  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DC64  1220              MOVS    R0, #0x12
  0805DC66  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DC6A  04F25420          ADDW    R0, R4, #0x254
  0805DC6E  0490              STR     R0, [SP,#0x28+var_18]
  0805DC70  0DF11900          ADD.W   R0, SP, #0x28+var_F
  0805DC74  0190              STR     R0, [SP,#0x28+var_24]
  0805DC76  0DF11A00          ADD.W   R0, SP, #0x28+var_E
  0805DC7A  0090              STR     R0, [SP,#0x28+var_28]
  0805DC7C  9DF80A30          LDRB.W  R3, [SP,#0x28+var_1E]
  0805DC80  03AA              ADD     R2, SP, #0x28+var_1C
  0805DC82  0021              MOVS    R1, #0
  0805DC84  0C20              MOVS    R0, #0xC
  0805DC86  E0F735FC          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0805DC8A  9DF81900          LDRB.W  R0, [SP,#0x28+var_F]
  0805DC8E  0090              STR     R0, [SP,#0x28+var_28]
  0805DC90  9DF81A30          LDRB.W  R3, [SP,#0x28+var_E]
  0805DC94  0022              MOVS    R2, #0
  0805DC96  03A9              ADD     R1, SP, #0x28+var_1C
  0805DC98  02A8              ADD     R0, SP, #0x28+var_20
  0805DC9A  DCF7E0FC          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0805DC9E  0720              MOVS    R0, #7
  0805DCA0  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0805DCA4  0020              MOVS    R0, #0
  0805DCA6  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DCAA  E878              LDRB    R0, [R5,#(byte_20001296 - 0x20001293)]  ; XREF OUT: 0x20001296:byte_20001296
  0805DCAC  28B1              CBZ     R0, loc_805DCBA  ; XREF OUT: 0x0805DCBA:loc_805DCBA
  0805DCAE  0520              MOVS    R0, #5
  0805DCB0  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DCB4  0FF27C50          ADR.W   R0, aFrom; "FROM:"  ; XREF OUT: 0x0805E234:aFrom
  0805DCB8  04E0              B       loc_805DCC4  ; XREF OUT: 0x0805DCC4:loc_805DCC4
loc_805DCBA:
  ; XREF IN: 0x0805DCAC(Code_Near_Jump)
  0805DCBA  0620              MOVS    R0, #6
  0805DCBC  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DCC0  0FF27850          ADR.W   R0, aRxrpt; "RXRPT:"  ; XREF OUT: 0x0805E23C:aRxrpt
loc_805DCC4:
  ; XREF IN: 0x0805DCB8(Code_Near_Jump)
  0805DCC4  0490              STR     R0, [SP,#0x28+var_18]
  0805DCC6  0D20              MOVS    R0, #0xD
  0805DCC8  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DCCC  3C20              MOVS    R0, #0x3C ; '<'
  0805DCCE  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DCD2  2420              MOVS    R0, #0x24 ; '$'
  0805DCD4  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DCD8  0C20              MOVS    R0, #0xC
  0805DCDA  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DCDE  0022              MOVS    R2, #0
  0805DCE0  03A9              ADD     R1, SP, #0x28+var_1C
  0805DCE2  02A8              ADD     R0, SP, #0x28+var_20
  0805DCE4  DCF776FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_805DCE8:
  ; XREF IN: 0x0805DBC8(Data_Read)
  0805DCE8  1920              MOVS    R0, #0x19
  0805DCEA  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DCEE  4C20              MOVS    R0, #0x4C ; 'L'
  0805DCF0  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DCF4  5820              MOVS    R0, #0x58 ; 'X'
  0805DCF6  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DCFA  0C20              MOVS    R0, #0xC
  0805DCFC  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DD00  0320              MOVS    R0, #3
  0805DD02  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0805DD06  0020              MOVS    R0, #0
  0805DD08  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DD0C  0D20              MOVS    R0, #0xD
  0805DD0E  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DD12  04F28620          ADDW    R0, R4, #0x286
  0805DD16  0490              STR     R0, [SP,#0x28+var_18]
  0805DD18  0022              MOVS    R2, #0
  0805DD1A  03A9              ADD     R1, SP, #0x28+var_1C
  0805DD1C  02A8              ADD     R0, SP, #0x28+var_20
loc_805DD1E:
  0805DD1E  DCF759FC          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805DD22  9DF81B00          LDRB.W  R0, [SP,#0x28+var_D]
  0805DD26  0328              CMP     R0, #3
  0805DD28  18BF              IT NE
  0805DD2A  0720              MOVNE   R0, #7
  0805DD2C  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0805DD30  1920              MOVS    R0, #0x19
  0805DD32  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DD36  5C20              MOVS    R0, #0x5C ; '\'
  0805DD38  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DD3C  7E20              MOVS    R0, #0x7E ; '~'
  0805DD3E  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DD42  0C20              MOVS    R0, #0xC
  0805DD44  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DD48  0020              MOVS    R0, #0
  0805DD4A  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DD4E  1220              MOVS    R0, #0x12
  0805DD50  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DD54  04F27420          ADDW    R0, R4, #0x274
  0805DD58  0490              STR     R0, [SP,#0x28+var_18]
  0805DD5A  0DF11900          ADD.W   R0, SP, #0x28+var_F
  0805DD5E  0190              STR     R0, [SP,#0x28+var_24]
  0805DD60  0DF11A00          ADD.W   R0, SP, #0x28+var_E
  0805DD64  0090              STR     R0, [SP,#0x28+var_28]
  0805DD66  9DF80A30          LDRB.W  R3, [SP,#0x28+var_1E]
  0805DD6A  03AA              ADD     R2, SP, #0x28+var_1C
  0805DD6C  0021              MOVS    R1, #0
  0805DD6E  0D20              MOVS    R0, #0xD
  0805DD70  E0F7C0FB          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0805DD74  9DF81900          LDRB.W  R0, [SP,#0x28+var_F]
  0805DD78  0090              STR     R0, [SP,#0x28+var_28]
  0805DD7A  9DF81A30          LDRB.W  R3, [SP,#0x28+var_E]
  0805DD7E  0022              MOVS    R2, #0
  0805DD80  03A9              ADD     R1, SP, #0x28+var_1C
  0805DD82  02A8              ADD     R0, SP, #0x28+var_20
  0805DD84  DCF76BFC          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0805DD88  C6E1              B       loc_805E118  ; XREF OUT: 0x0805E118:loc_805E118
loc_805DD8A:
  ; XREF IN: 0x0805D73A(Code_Near_Jump)
  0805DD8A  0720              MOVS    R0, #7
  0805DD8C  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0805DD90  0220              MOVS    R0, #2
  0805DD92  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DD96  9DF81800          LDRB.W  R0, [SP,#0x28+var_10]
  0805DD9A  28B1              CBZ     R0, loc_805DDA8  ; XREF OUT: 0x0805DDA8:loc_805DDA8
  0805DD9C  0520              MOVS    R0, #5
  0805DD9E  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DDA2  0FF2A040          ADR.W   R0, unk_805E244  ; XREF OUT: 0x0805E244:unk_805E244
  0805DDA6  04E0              B       loc_805DDB2  ; XREF OUT: 0x0805DDB2:loc_805DDB2
loc_805DDA8:
  ; XREF IN: 0x0805DD9A(Code_Near_Jump)
  0805DDA8  0520              MOVS    R0, #5
  0805DDAA  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DDAE  0FF29C40          ADR.W   R0, aName; "NAME:"  ; XREF OUT: 0x0805E24C:aName
loc_805DDB2:
  ; XREF IN: 0x0805DDA6(Code_Near_Jump)
  0805DDB2  0490              STR     R0, [SP,#0x28+var_18]
  0805DDB4  0D20              MOVS    R0, #0xD
  0805DDB6  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DDBA  0C20              MOVS    R0, #0xC
  0805DDBC  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DDC0  1E20              MOVS    R0, #0x1E
  0805DDC2  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DDC6  0C20              MOVS    R0, #0xC
  0805DDC8  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DDCC  0022              MOVS    R2, #0
  0805DDCE  03A9              ADD     R1, SP, #0x28+var_1C
  0805DDD0  02A8              ADD     R0, SP, #0x28+var_20
  0805DDD2  DCF7FFFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805DDD6  2F20              MOVS    R0, #0x2F ; '/'
  0805DDD8  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DDDC  0C20              MOVS    R0, #0xC
  0805DDDE  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DDE2  6620              MOVS    R0, #0x66 ; 'f'
  0805DDE4  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DDE8  0C20              MOVS    R0, #0xC
  0805DDEA  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DDEE  0020              MOVS    R0, #0
  0805DDF0  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DDF4  1320              MOVS    R0, #0x13
  0805DDF6  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DDFA  04F25220          ADDW    R0, R4, #0x252
  0805DDFE  0490              STR     R0, [SP,#0x28+var_18]
  0805DE00  0DF11900          ADD.W   R0, SP, #0x28+var_F
  0805DE04  0190              STR     R0, [SP,#0x28+var_24]
  0805DE06  0DF11A00          ADD.W   R0, SP, #0x28+var_E
  0805DE0A  0090              STR     R0, [SP,#0x28+var_28]
  0805DE0C  9DF80A30          LDRB.W  R3, [SP,#0x28+var_1E]
  0805DE10  03AA              ADD     R2, SP, #0x28+var_1C
  0805DE12  0021              MOVS    R1, #0
  0805DE14  0C20              MOVS    R0, #0xC
  0805DE16  E0F76DFB          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0805DE1A  9DF81900          LDRB.W  R0, [SP,#0x28+var_F]
  0805DE1E  0090              STR     R0, [SP,#0x28+var_28]
  0805DE20  9DF81A30          LDRB.W  R3, [SP,#0x28+var_E]
  0805DE24  0022              MOVS    R2, #0
  0805DE26  03A9              ADD     R1, SP, #0x28+var_1C
  0805DE28  02A8              ADD     R0, SP, #0x28+var_20
  0805DE2A  DCF718FC          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0805DE2E  0220              MOVS    R0, #2
  0805DE30  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DE34  9DF81800          LDRB.W  R0, [SP,#0x28+var_10]
  0805DE38  28B1              CBZ     R0, loc_805DE46  ; XREF OUT: 0x0805DE46:loc_805DE46
  0805DE3A  0520              MOVS    R0, #5
  0805DE3C  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DE40  0FF21040          ADR.W   R0, unk_805E254  ; XREF OUT: 0x0805E254:unk_805E254
  0805DE44  04E0              B       loc_805DE50  ; XREF OUT: 0x0805DE50:loc_805DE50
loc_805DE46:
  ; XREF IN: 0x0805DE38(Code_Near_Jump)
  0805DE46  0520              MOVS    R0, #5
  0805DE48  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DE4C  0FF20C40          ADR.W   R0, aSize; "SIZE:"  ; XREF OUT: 0x0805E25C:aSize
loc_805DE50:
  ; XREF IN: 0x0805DE44(Code_Near_Jump)
  0805DE50  0490              STR     R0, [SP,#0x28+var_18]
  0805DE52  0D20              MOVS    R0, #0xD
  0805DE54  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DE58  1C20              MOVS    R0, #0x1C
  0805DE5A  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DE5E  1E20              MOVS    R0, #0x1E
  0805DE60  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DE64  0C20              MOVS    R0, #0xC
  0805DE66  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DE6A  0022              MOVS    R2, #0
  0805DE6C  03A9              ADD     R1, SP, #0x28+var_1C
  0805DE6E  02A8              ADD     R0, SP, #0x28+var_20
  0805DE70  DCF7B0FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805DE74  2F20              MOVS    R0, #0x2F ; '/'
  0805DE76  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DE7A  1C20              MOVS    R0, #0x1C
  0805DE7C  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DE80  6620              MOVS    R0, #0x66 ; 'f'
  0805DE82  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DE86  0C20              MOVS    R0, #0xC
  0805DE88  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DE8C  0020              MOVS    R0, #0
  0805DE8E  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DE92  0620              MOVS    R0, #6
  0805DE94  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DE98  04F26520          ADDW    R0, R4, #0x265
  0805DE9C  0490              STR     R0, [SP,#0x28+var_18]
  0805DE9E  0022              MOVS    R2, #0
  0805DEA0  03A9              ADD     R1, SP, #0x28+var_1C
  0805DEA2  02A8              ADD     R0, SP, #0x28+var_20
  0805DEA4  DCF796FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805DEA8  0220              MOVS    R0, #2
  0805DEAA  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DEAE  9DF81800          LDRB.W  R0, [SP,#0x28+var_10]
  0805DEB2  28B1              CBZ     R0, loc_805DEC0  ; XREF OUT: 0x0805DEC0:loc_805DEC0
  0805DEB4  0520              MOVS    R0, #5
  0805DEB6  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DEBA  0FF2A830          ADR.W   R0, unk_805E264  ; XREF OUT: 0x0805E264:unk_805E264
  0805DEBE  04E0              B       loc_805DECA  ; XREF OUT: 0x0805DECA:loc_805DECA
loc_805DEC0:
  ; XREF IN: 0x0805DEB2(Code_Near_Jump)
  0805DEC0  0520              MOVS    R0, #5
  0805DEC2  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DEC6  0FF2A430          ADR.W   R0, aDate; "DATE:"  ; XREF OUT: 0x0805E26C:aDate
loc_805DECA:
  ; XREF IN: 0x0805DEBE(Code_Near_Jump)
  0805DECA  0490              STR     R0, [SP,#0x28+var_18]
  0805DECC  0D20              MOVS    R0, #0xD
  0805DECE  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DED2  2C20              MOVS    R0, #0x2C ; ','
  0805DED4  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DED8  1E20              MOVS    R0, #0x1E
  0805DEDA  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DEDE  0C20              MOVS    R0, #0xC
  0805DEE0  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DEE4  0022              MOVS    R2, #0
  0805DEE6  03A9              ADD     R1, SP, #0x28+var_1C
  0805DEE8  02A8              ADD     R0, SP, #0x28+var_20
  0805DEEA  DCF773FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805DEEE  2F20              MOVS    R0, #0x2F ; '/'
  0805DEF0  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DEF4  2C20              MOVS    R0, #0x2C ; ','
  0805DEF6  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DEFA  6620              MOVS    R0, #0x66 ; 'f'
  0805DEFC  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DF00  0C20              MOVS    R0, #0xC
  0805DF02  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DF06  0020              MOVS    R0, #0
  0805DF08  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DF0C  0A20              MOVS    R0, #0xA
  0805DF0E  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DF12  04F26B20          ADDW    R0, R4, #0x26B
  0805DF16  0490              STR     R0, [SP,#0x28+var_18]
  0805DF18  0022              MOVS    R2, #0
  0805DF1A  03A9              ADD     R1, SP, #0x28+var_1C
  0805DF1C  02A8              ADD     R0, SP, #0x28+var_20
  0805DF1E  DCF759FB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805DF22  2F20              MOVS    R0, #0x2F ; '/'
  0805DF24  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DF28  3C20              MOVS    R0, #0x3C ; '<'
  0805DF2A  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DF2E  3020              MOVS    R0, #0x30 ; '0'
  0805DF30  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DF34  0C20              MOVS    R0, #0xC
  0805DF36  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DF3A  0020              MOVS    R0, #0
  0805DF3C  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DF40  0820              MOVS    R0, #8
  0805DF42  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DF46  04F27520          ADDW    R0, R4, #0x275
  0805DF4A  DFE0              B       loc_805E10C  ; XREF OUT: 0x0805E10C:loc_805E10C
loc_805DF4C:
  ; XREF IN: 0x0805D73E(Code_Near_Jump)
  0805DF4C  0720              MOVS    R0, #7
  0805DF4E  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0805DF52  0220              MOVS    R0, #2
  0805DF54  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DF58  9DF81800          LDRB.W  R0, [SP,#0x28+var_10]
  0805DF5C  28B1              CBZ     R0, loc_805DF6A  ; XREF OUT: 0x0805DF6A:loc_805DF6A
  0805DF5E  0520              MOVS    R0, #5
  0805DF60  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DF64  0FF2DC20          ADR.W   R0, unk_805E244  ; XREF OUT: 0x0805E244:unk_805E244
  0805DF68  04E0              B       loc_805DF74  ; XREF OUT: 0x0805DF74:loc_805DF74
loc_805DF6A:
  ; XREF IN: 0x0805DF5C(Code_Near_Jump)
  0805DF6A  0520              MOVS    R0, #5
  0805DF6C  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DF70  0FF2D820          ADR.W   R0, aName; "NAME:"  ; XREF OUT: 0x0805E24C:aName
loc_805DF74:
  ; XREF IN: 0x0805DF68(Code_Near_Jump)
  0805DF74  0490              STR     R0, [SP,#0x28+var_18]
  0805DF76  0D20              MOVS    R0, #0xD
  0805DF78  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DF7C  0C20              MOVS    R0, #0xC
  0805DF7E  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DF82  1E20              MOVS    R0, #0x1E
  0805DF84  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DF88  0C20              MOVS    R0, #0xC
  0805DF8A  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DF8E  0022              MOVS    R2, #0
  0805DF90  03A9              ADD     R1, SP, #0x28+var_1C
  0805DF92  02A8              ADD     R0, SP, #0x28+var_20
  0805DF94  DCF71EFB          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805DF98  2F20              MOVS    R0, #0x2F ; '/'
  0805DF9A  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805DF9E  0C20              MOVS    R0, #0xC
  0805DFA0  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805DFA4  6620              MOVS    R0, #0x66 ; 'f'
  0805DFA6  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805DFAA  0C20              MOVS    R0, #0xC
  0805DFAC  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805DFB0  0020              MOVS    R0, #0
  0805DFB2  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DFB6  1320              MOVS    R0, #0x13
  0805DFB8  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805DFBC  04F25220          ADDW    R0, R4, #0x252
  0805DFC0  0490              STR     R0, [SP,#0x28+var_18]
  0805DFC2  0DF11900          ADD.W   R0, SP, #0x28+var_F
  0805DFC6  0190              STR     R0, [SP,#0x28+var_24]
  0805DFC8  0DF11A00          ADD.W   R0, SP, #0x28+var_E
  0805DFCC  0090              STR     R0, [SP,#0x28+var_28]
  0805DFCE  9DF80A30          LDRB.W  R3, [SP,#0x28+var_1E]
  0805DFD2  03AA              ADD     R2, SP, #0x28+var_1C
  0805DFD4  0021              MOVS    R1, #0
  0805DFD6  0C20              MOVS    R0, #0xC
  0805DFD8  E0F78CFA          BL      sub_803E4F4  ; XREF OUT: 0x0803E4F4:sub_803E4F4
  0805DFDC  9DF81900          LDRB.W  R0, [SP,#0x28+var_F]
  0805DFE0  0090              STR     R0, [SP,#0x28+var_28]
  0805DFE2  9DF81A30          LDRB.W  R3, [SP,#0x28+var_E]
  0805DFE6  0022              MOVS    R2, #0
  0805DFE8  03A9              ADD     R1, SP, #0x28+var_1C
  0805DFEA  02A8              ADD     R0, SP, #0x28+var_20
  0805DFEC  DCF737FB          BL      sub_803A65E  ; XREF OUT: 0x0803A65E:sub_803A65E
  0805DFF0  0220              MOVS    R0, #2
  0805DFF2  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805DFF6  9DF81800          LDRB.W  R0, [SP,#0x28+var_10]
  0805DFFA  28B1              CBZ     R0, loc_805E008  ; XREF OUT: 0x0805E008:loc_805E008
  0805DFFC  0520              MOVS    R0, #5
  0805DFFE  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805E002  0FF27020          ADR.W   R0, unk_805E274  ; XREF OUT: 0x0805E274:unk_805E274
  0805E006  04E0              B       loc_805E012  ; XREF OUT: 0x0805E012:loc_805E012
loc_805E008:
  ; XREF IN: 0x0805DFFA(Code_Near_Jump)
  0805E008  0520              MOVS    R0, #5
  0805E00A  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805E00E  0FF26C20          ADR.W   R0, aFile; "FILE:"  ; XREF OUT: 0x0805E27C:aFile
loc_805E012:
  ; XREF IN: 0x0805E006(Code_Near_Jump)
  0805E012  0490              STR     R0, [SP,#0x28+var_18]
  0805E014  0D20              MOVS    R0, #0xD
  0805E016  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805E01A  1C20              MOVS    R0, #0x1C
  0805E01C  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805E020  1E20              MOVS    R0, #0x1E
  0805E022  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805E026  0C20              MOVS    R0, #0xC
  0805E028  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805E02C  0022              MOVS    R2, #0
  0805E02E  03A9              ADD     R1, SP, #0x28+var_1C
  0805E030  02A8              ADD     R0, SP, #0x28+var_20
  0805E032  DCF7CFFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805E036  2F20              MOVS    R0, #0x2F ; '/'
  0805E038  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805E03C  1C20              MOVS    R0, #0x1C
  0805E03E  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805E042  6620              MOVS    R0, #0x66 ; 'f'
  0805E044  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805E048  0C20              MOVS    R0, #0xC
  0805E04A  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805E04E  0020              MOVS    R0, #0
  0805E050  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805E054  0C20              MOVS    R0, #0xC
  0805E056  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805E05A  04F26520          ADDW    R0, R4, #0x265
  0805E05E  0490              STR     R0, [SP,#0x28+var_18]
  0805E060  0022              MOVS    R2, #0
  0805E062  03A9              ADD     R1, SP, #0x28+var_1C
  0805E064  02A8              ADD     R0, SP, #0x28+var_20
  0805E066  DCF7B5FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805E06A  0220              MOVS    R0, #2
  0805E06C  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805E070  9DF81800          LDRB.W  R0, [SP,#0x28+var_10]
  0805E074  28B1              CBZ     R0, loc_805E082  ; XREF OUT: 0x0805E082:loc_805E082
  0805E076  0520              MOVS    R0, #5
  0805E078  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805E07C  0FF2E410          ADR.W   R0, unk_805E264  ; XREF OUT: 0x0805E264:unk_805E264
  0805E080  04E0              B       loc_805E08C  ; XREF OUT: 0x0805E08C:loc_805E08C
loc_805E082:
  ; XREF IN: 0x0805E074(Code_Near_Jump)
  0805E082  0520              MOVS    R0, #5
  0805E084  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805E088  0FF2E010          ADR.W   R0, aDate; "DATE:"  ; XREF OUT: 0x0805E26C:aDate
loc_805E08C:
  ; XREF IN: 0x0805E080(Code_Near_Jump)
  0805E08C  0490              STR     R0, [SP,#0x28+var_18]
  0805E08E  0D20              MOVS    R0, #0xD
  0805E090  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805E094  2C20              MOVS    R0, #0x2C ; ','
  0805E096  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805E09A  1E20              MOVS    R0, #0x1E
  0805E09C  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805E0A0  0C20              MOVS    R0, #0xC
  0805E0A2  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805E0A6  0022              MOVS    R2, #0
  0805E0A8  03A9              ADD     R1, SP, #0x28+var_1C
  0805E0AA  02A8              ADD     R0, SP, #0x28+var_20
  0805E0AC  DCF792FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805E0B0  2F20              MOVS    R0, #0x2F ; '/'
  0805E0B2  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805E0B6  2C20              MOVS    R0, #0x2C ; ','
  0805E0B8  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805E0BC  6620              MOVS    R0, #0x66 ; 'f'
  0805E0BE  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805E0C2  0C20              MOVS    R0, #0xC
  0805E0C4  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805E0C8  0020              MOVS    R0, #0
  0805E0CA  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805E0CE  0A20              MOVS    R0, #0xA
  0805E0D0  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805E0D4  04F27120          ADDW    R0, R4, #0x271
  0805E0D8  0490              STR     R0, [SP,#0x28+var_18]
  0805E0DA  0022              MOVS    R2, #0
  0805E0DC  03A9              ADD     R1, SP, #0x28+var_1C
  0805E0DE  02A8              ADD     R0, SP, #0x28+var_20
  0805E0E0  DCF778FA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
  0805E0E4  2F20              MOVS    R0, #0x2F ; '/'
  0805E0E6  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0805E0EA  3C20              MOVS    R0, #0x3C ; '<'
  0805E0EC  8DF80900          STRB.W  R0, [SP,#0x28+var_1F]
  0805E0F0  3020              MOVS    R0, #0x30 ; '0'
  0805E0F2  8DF80A00          STRB.W  R0, [SP,#0x28+var_1E]
  0805E0F6  0C20              MOVS    R0, #0xC
  0805E0F8  8DF80B00          STRB.W  R0, [SP,#0x28+var_1D]
  0805E0FC  0020              MOVS    R0, #0
  0805E0FE  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0805E102  0820              MOVS    R0, #8
  0805E104  8DF81400          STRB.W  R0, [SP,#0x28+var_14]
  0805E108  04F27B20          ADDW    R0, R4, #0x27B
loc_805E10C:
  ; XREF IN: 0x0805D976(Code_Near_Jump), 0x0805DBAA(Code_Near_Jump), 0x0805DF4A(Code_Near_Jump)
  0805E10C  0490              STR     R0, [SP,#0x28+var_18]
  0805E10E  0022              MOVS    R2, #0
  0805E110  03A9              ADD     R1, SP, #0x28+var_1C
  0805E112  02A8              ADD     R0, SP, #0x28+var_20
  0805E114  DCF75EFA          BL      sub_803A5D4  ; XREF OUT: 0x0803A5D4:sub_803A5D4
loc_805E118:
  ; XREF IN: 0x0805DD88(Code_Near_Jump)
  0805E118  94F89302          LDRB.W  R0, [R4,#0x293]  ; XREF OUT: 0x200012D7:byte_200012D7
  0805E11C  6628              CMP     R0, #0x66 ; 'f'
  0805E11E  0BD1              BNE     loc_805E138  ; XREF OUT: 0x0805E138:loc_805E138
  0805E120  0120              MOVS    R0, #1
  0805E122  0090              STR     R0, [SP,#0x28+var_28]
  0805E124  2323              MOVS    R3, #0x23 ; '#'
  0805E126  1922              MOVS    R2, #0x19
  0805E128  0921              MOVS    R1, #9
  0805E12A  A420              MOVS    R0, #0xA4
  0805E12C  D1F75CFD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805E130  2723              MOVS    R3, #0x27 ; '''
  0805E132  1D22              MOVS    R2, #0x1D
  0805E134  0721              MOVS    R1, #7
  0805E136  1AE0              B       loc_805E16E  ; XREF OUT: 0x0805E16E:loc_805E16E
loc_805E138:
  ; XREF IN: 0x0805E11E(Code_Near_Jump)
  0805E138  6728              CMP     R0, #0x67 ; 'g'
  0805E13A  0BD1              BNE     loc_805E154  ; XREF OUT: 0x0805E154:loc_805E154
  0805E13C  0120              MOVS    R0, #1
  0805E13E  0090              STR     R0, [SP,#0x28+var_28]
  0805E140  2323              MOVS    R3, #0x23 ; '#'
  0805E142  1922              MOVS    R2, #0x19
  0805E144  3521              MOVS    R1, #0x35 ; '5'
  0805E146  A420              MOVS    R0, #0xA4
  0805E148  D1F74EFD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805E14C  2723              MOVS    R3, #0x27 ; '''
  0805E14E  1D22              MOVS    R2, #0x1D
  0805E150  3321              MOVS    R1, #0x33 ; '3'
  0805E152  0CE0              B       loc_805E16E  ; XREF OUT: 0x0805E16E:loc_805E16E
loc_805E154:
  ; XREF IN: 0x0805E13A(Code_Near_Jump)
  0805E154  6828              CMP     R0, #0x68 ; 'h'
  0805E156  0DD1              BNE     loc_805E174  ; XREF OUT: 0x0805E174:loc_805E174
  0805E158  0120              MOVS    R0, #1
  0805E15A  0090              STR     R0, [SP,#0x28+var_28]
  0805E15C  1323              MOVS    R3, #0x13
  0805E15E  1922              MOVS    R2, #0x19
  0805E160  6321              MOVS    R1, #0x63 ; 'c'
  0805E162  A420              MOVS    R0, #0xA4
  0805E164  D1F740FD          BL      sub_802FBE8  ; XREF OUT: 0x0802FBE8:sub_802FBE8
  0805E168  1723              MOVS    R3, #0x17
  0805E16A  1D22              MOVS    R2, #0x1D
  0805E16C  6121              MOVS    R1, #0x61 ; 'a'
loc_805E16E:
  ; XREF IN: 0x0805E136(Code_Near_Jump), 0x0805E152(Code_Near_Jump)
  0805E16E  A220              MOVS    R0, #0xA2
  0805E170  D0F747FF          BL      sub_802F002  ; XREF OUT: 0x0802F002:sub_802F002
loc_805E174:
  ; XREF IN: 0x0805E156(Code_Near_Jump)
  0805E174  07B0              ADD     SP, SP, #0x1C
  0805E176  30BD              POP     {R4,R5,PC}
