; ============================================================================
; Function: sub_80326E8
; Address:  0x080326E8 - 0x080327AC (size=196 bytes, chunks=1)
; Callers (1):
;   <- 0x08032690 (sub_803264A) [Code_Near_Jump]
; ============================================================================

sub_80326E8:
  ; XREF IN: 0x08032690(Code_Near_Jump)
  080326E8  F0B5              PUSH    {R4-R7,LR}
  080326EA  0023              MOVS    R3, #0
  080326EC  7449              LDR     R1, =word_20001F88  ; XREF OUT: 0x080328C0:off_80328C0, 0x20001F88:word_20001F88
  080326EE  724C              LDR     R4, =byte_20001F90  ; XREF OUT: 0x080328B8:off_80328B8, 0x20001F90:byte_20001F90
  080326F0  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F90:byte_20001F90
  080326F2  8007              LSLS    R0, R0, #0x1E
  080326F4  42D5              BPL     loc_803277C  ; XREF OUT: 0x0803277C:loc_803277C
  080326F6  8B70              STRB    R3, [R1,#(word_20001F8A - 0x20001F88)]  ; XREF OUT: 0x20001F8A:word_20001F8A
  080326F8  0027              MOVS    R7, #0
  080326FA  704A              LDR     R2, =byte_20001E8C  ; XREF OUT: 0x080328BC:off_80328BC, 0x20001E8C:byte_20001E8C
  080326FC  1546              MOV     R5, R2
  080326FE  02F10806          ADD.W   R6, R2, #8
loc_8032702:
  ; XREF IN: 0x08032750(Code_Near_Jump)
  08032702  B6F800C0          LDRH.W  R12, [R6]
  08032706  4FF0210E          MOV.W   LR, #0x21 ; '!'
  0803270A  1CEA0E0F          TST.W   R12, LR
  0803270E  18BF              IT NE
  08032710  0123              MOVNE   R3, #1
  08032712  4FEA5C00          MOV.W   R0, R12,LSR#1
  08032716  4FEA500C          MOV.W   R12, R0,LSR#1
  0803271A  0CF0F00C          AND.W   R12, R12, #0xF0
  0803271E  00F00F00          AND.W   R0, R0, #0xF
  08032722  6044              ADD     R0, R12
  08032724  2870              STRB    R0, [R5]
  08032726  7F1C              ADDS    R7, R7, #1
  08032728  B6F802C0          LDRH.W  R12, [R6,#2]
  0803272C  1CEA0E0F          TST.W   R12, LR
  08032730  18BF              IT NE
  08032732  0123              MOVNE   R3, #1
  08032734  4FEA5C00          MOV.W   R0, R12,LSR#1
  08032738  4FEA500C          MOV.W   R12, R0,LSR#1
  0803273C  0CF0F00C          AND.W   R12, R12, #0xF0
  08032740  00F00F00          AND.W   R0, R0, #0xF
  08032744  6044              ADD     R0, R12
  08032746  6870              STRB    R0, [R5,#1]
  08032748  7F1C              ADDS    R7, R7, #1
  0803274A  361D              ADDS    R6, R6, #4
  0803274C  AD1C              ADDS    R5, R5, #2
  0803274E  042F              CMP     R7, #4
  08032750  D7DB              BLT     loc_8032702  ; XREF OUT: 0x08032702:loc_8032702
  08032752  2078              LDRB    R0, [R4]  ; XREF OUT: 0x20001F90:byte_20001F90
  08032754  00F0FD00          AND.W   R0, R0, #0xFD
  08032758  2070              STRB    R0, [R4]  ; XREF OUT: 0x20001F90:byte_20001F90
  0803275A  1478              LDRB    R4, [R2]  ; XREF OUT: 0x20001E8C:byte_20001E8C
  0803275C  9078              LDRB    R0, [R2,#(byte_20001E8E - 0x20001E8C)]  ; XREF OUT: 0x20001E8E:byte_20001E8E
  0803275E  8442              CMP     R4, R0
  08032760  02BF              ITTT EQ
  08032762  5578              LDRBEQ  R5, [R2,#(byte_20001E8D - 0x20001E8C)]  ; XREF OUT: 0x20001E8D:byte_20001E8D
  08032764  D078              LDRBEQ  R0, [R2,#(byte_20001E8F - 0x20001E8C)]  ; XREF OUT: 0x20001E8F:byte_20001E8F
  08032766  8542              CMPEQ   R5, R0
  08032768  04D1              BNE     loc_8032774  ; XREF OUT: 0x08032774:loc_8032774
  0803276A  1BB9              CBNZ    R3, loc_8032774  ; XREF OUT: 0x08032774:loc_8032774
  0803276C  5148              LDR     R0, =byte_20001E24  ; XREF OUT: 0x080328B4:off_80328B4, 0x20001E24:byte_20001E24
  0803276E  8477              STRB    R4, [R0,#(byte_20001E42 - 0x20001E24)]  ; XREF OUT: 0x20001E42:byte_20001E42
  08032770  C577              STRB    R5, [R0,#(byte_20001E43 - 0x20001E24)]  ; XREF OUT: 0x20001E43:byte_20001E43
  08032772  03E0              B       loc_803277C  ; XREF OUT: 0x0803277C:loc_803277C
loc_8032774:
  ; XREF IN: 0x08032768(Code_Near_Jump), 0x0803276A(Code_Near_Jump)
  08032774  4F48              LDR     R0, =byte_20001E24  ; XREF OUT: 0x080328B4:off_80328B4, 0x20001E24:byte_20001E24
  08032776  0022              MOVS    R2, #0
  08032778  8277              STRB    R2, [R0,#(byte_20001E42 - 0x20001E24)]  ; XREF OUT: 0x20001E42:byte_20001E42
  0803277A  C277              STRB    R2, [R0,#(byte_20001E43 - 0x20001E24)]  ; XREF OUT: 0x20001E43:byte_20001E43
loc_803277C:
  ; XREF IN: 0x080326F4(Code_Near_Jump), 0x08032772(Code_Near_Jump)
  0803277C  4D48              LDR     R0, =byte_20001E24  ; XREF OUT: 0x080328B4:off_80328B4, 0x20001E24:byte_20001E24
  0803277E  8A78              LDRB    R2, [R1,#(word_20001F8A - 0x20001F88)]  ; XREF OUT: 0x20001F8A:word_20001F8A
  08032780  192A              CMP     R2, #0x19
  08032782  0ED3              BCC     loc_80327A2  ; XREF OUT: 0x080327A2:loc_80327A2
  08032784  1922              MOVS    R2, #0x19
  08032786  8A70              STRB    R2, [R1,#(word_20001F8A - 0x20001F88)]  ; XREF OUT: 0x20001F8A:word_20001F8A
  08032788  417C              LDRB    R1, [R0,#(byte_20001E35 - 0x20001E24)]  ; XREF OUT: 0x20001E35:byte_20001E35
  0803278A  01F07F01          AND.W   R1, R1, #0x7F
  0803278E  4174              STRB    R1, [R0,#(byte_20001E35 - 0x20001E24)]  ; XREF OUT: 0x20001E35:byte_20001E35
  08032790  817F              LDRB    R1, [R0,#(byte_20001E42 - 0x20001E24)]  ; XREF OUT: 0x20001E42:byte_20001E42
  08032792  01F08001          AND.W   R1, R1, #0x80
  08032796  8177              STRB    R1, [R0,#(byte_20001E42 - 0x20001E24)]  ; XREF OUT: 0x20001E42:byte_20001E42
  08032798  C17F              LDRB    R1, [R0,#(byte_20001E43 - 0x20001E24)]  ; XREF OUT: 0x20001E43:byte_20001E43
  0803279A  01F08001          AND.W   R1, R1, #0x80
  0803279E  C177              STRB    R1, [R0,#(byte_20001E43 - 0x20001E24)]  ; XREF OUT: 0x20001E43:byte_20001E43
  080327A0  F0BD              POP     {R4-R7,PC}
loc_80327A2:
  ; XREF IN: 0x08032782(Code_Near_Jump)
  080327A2  417C              LDRB    R1, [R0,#(byte_20001E35 - 0x20001E24)]  ; XREF OUT: 0x20001E35:byte_20001E35
  080327A4  41F08001          ORR.W   R1, R1, #0x80
  080327A8  4174              STRB    R1, [R0,#(byte_20001E35 - 0x20001E24)]  ; XREF OUT: 0x20001E35:byte_20001E35
  080327AA  F0BD              POP     {R4-R7,PC}
