; ============================================================================
; Function: sub_8033536
; Address:  0x08033536 - 0x080335EA (size=180 bytes, chunks=1)
; Callers (1):
;   <- 0x08033624 (sub_80335EA) [Code_Near_Call]
; Callees (5):
;   -> 0x08033266 (sub_8033266) [Code_Near_Call]
;   -> 0x08033356 (sub_8033356) [Code_Near_Call]
;   -> 0x0803340E (sub_803340E) [Code_Near_Call]
;   -> 0x080333F0 (sub_80333F0) [Code_Near_Call]
;   -> 0x08033490 (sub_8033490) [Code_Near_Call]
; ============================================================================

sub_8033536:
  ; XREF IN: 0x08033624(Code_Near_Call)
  08033536  2DE9FC47          PUSH.W  {R2-R10,LR}
  0803353A  8046              MOV     R8, R0
  0803353C  0D46              MOV     R5, R1
  0803353E  9146              MOV     R9, R2
  08033540  4948              LDR     R0, =off_8066FA4  ; XREF OUT: 0x08033668:off_8033668, 0x08066FA4:off_8066FA4
  08033542  0169              LDR     R1, [R0,#(off_8066FB4 - 0x8066FA4)]; byte_20013464  ; XREF OUT: 0x08066FB4:off_8066FB4, 0x20013464:byte_20013464
  08033544  2A79              LDRB    R2, [R5,#4]
  08033546  0A70              STRB    R2, [R1]  ; XREF OUT: 0x20013464:byte_20013464
  08033548  2979              LDRB    R1, [R5,#4]
  0803354A  21B1              CBZ     R1, loc_8033556  ; XREF OUT: 0x08033556:loc_8033556
  0803354C  4269              LDR     R2, [R0,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  0803354E  52F82110          LDR.W   R1, [R2,R1,LSL#2]
  08033552  0022              MOVS    R2, #0
  08033554  4A71              STRB    R2, [R1,#5]
loc_8033556:
  ; XREF IN: 0x0803354A(Code_Near_Jump)
  08033556  4646              MOV     R6, R8
  08033558  0768              LDR     R7, [R0]; unk_8066F14  ; XREF OUT: 0x08066F14:unk_8066F14, 0x08066FA4:off_8066FA4
  0803355A  F15D              LDRB    R1, [R6,R7]
  0803355C  01F0F001          AND.W   R1, R1, #0xF0
  08033560  4029              CMP     R1, #0x40 ; '@'
  08033562  11D1              BNE     loc_8033588  ; XREF OUT: 0x08033588:loc_8033588
  08033564  6FF03106          MOV     R6, #0xFFFFFFCE
  08033568  287A              LDRB    R0, [R5,#8]
  0803356A  18B1              CBZ     R0, loc_8033574  ; XREF OUT: 0x08033574:loc_8033574
  0803356C  4046              MOV     R0, R8
  0803356E  FFF77AFE          BL      sub_8033266  ; XREF OUT: 0x08033266:sub_8033266
  08033572  02E0              B       loc_803357A  ; XREF OUT: 0x0803357A:loc_803357A
loc_8033574:
  ; XREF IN: 0x0803356A(Code_Near_Jump)
  08033574  A879              LDRB    R0, [R5,#6]
  08033576  4006              LSLS    R0, R0, #0x19
  08033578  01D5              BPL     loc_803357E  ; XREF OUT: 0x0803357E:loc_803357E
loc_803357A:
  ; XREF IN: 0x08033572(Code_Near_Jump)
  0803357A  E868              LDR     R0, [R5,#0xC]
  0803357C  8662              STR     R6, [R0,#0x28]
loc_803357E:
  ; XREF IN: 0x08033578(Code_Near_Jump)
  0803357E  4146              MOV     R1, R8
  08033580  2846              MOV     R0, R5
  08033582  FFF7E8FE          BL      sub_8033356  ; XREF OUT: 0x08033356:sub_8033356
  08033586  2EE0              B       locret_80335E6  ; XREF OUT: 0x080335E6:locret_80335E6
loc_8033588:
  ; XREF IN: 0x08033562(Code_Near_Jump)
  08033588  4068              LDR     R0, [R0,#(off_8066FA8 - 0x8066FA4)]; unk_8066F60  ; XREF OUT: 0x08066F60:unk_8066F60, 0x08066FA8:off_8066FA8
  0803358A  50F82640          LDR.W   R4, [R0,R6,LSL#2]
  0803358E  A879              LDRB    R0, [R5,#6]
  08033590  C007              LSLS    R0, R0, #0x1F
  08033592  08D5              BPL     loc_80335A6  ; XREF OUT: 0x080335A6:loc_80335A6
  08033594  D4F804A0          LDR.W   R10, [R4,#4]
  08033598  0020              MOVS    R0, #0
  0803359A  FFF738FF          BL      sub_803340E  ; XREF OUT: 0x0803340E:sub_803340E
  0803359E  2068              LDR     R0, [R4]
  080335A0  D047              BLX     R10
  080335A2  FFF725FF          BL      sub_80333F0  ; XREF OUT: 0x080333F0:sub_80333F0
loc_80335A6:
  ; XREF IN: 0x08033592(Code_Near_Jump)
  080335A6  D9F80000          LDR.W   R0, [R9]
  080335AA  0090              STR     R0, [SP,#0x28+var_28]
  080335AC  2868              LDR     R0, [R5]
  080335AE  0190              STR     R0, [SP,#0x28+var_24]
  080335B0  0098              LDR     R0, [SP,#0x28+var_28]
  080335B2  00F00100          AND.W   R0, R0, #1
  080335B6  A979              LDRB    R1, [R5,#6]
  080335B8  C908              LSRS    R1, R1, #3
  080335BA  01F00101          AND.W   R1, R1, #1
  080335BE  8842              CMP     R0, R1
  080335C0  02D0              BEQ     loc_80335C8  ; XREF OUT: 0x080335C8:loc_80335C8
  080335C2  0098              LDR     R0, [SP,#0x28+var_28]
  080335C4  401C              ADDS    R0, R0, #1
  080335C6  0090              STR     R0, [SP,#0x28+var_28]
loc_80335C8:
  ; XREF IN: 0x080335C0(Code_Near_Jump)
  080335C8  A879              LDRB    R0, [R5,#6]
  080335CA  00F00100          AND.W   R0, R0, #1
  080335CE  A871              STRB    R0, [R5,#6]
  080335D0  F15D              LDRB    R1, [R6,R7]
  080335D2  4907              LSLS    R1, R1, #0x1D
  080335D4  01D4              BMI     loc_80335DA  ; XREF OUT: 0x080335DA:loc_80335DA
  080335D6  0128              CMP     R0, #1
  080335D8  05D1              BNE     locret_80335E6  ; XREF OUT: 0x080335E6:locret_80335E6
loc_80335DA:
  ; XREF IN: 0x080335D4(Code_Near_Jump)
  080335DA  A368              LDR     R3, [R4,#8]
  080335DC  00AA              ADD     R2, SP, #0x28+var_28
  080335DE  2946              MOV     R1, R5
  080335E0  4046              MOV     R0, R8
  080335E2  FFF755FF          BL      sub_8033490  ; XREF OUT: 0x08033490:sub_8033490
locret_80335E6:
  ; XREF IN: 0x08033586(Code_Near_Jump), 0x080335D8(Code_Near_Jump)
  080335E6  BDE8F387          POP.W   {R0,R1,R4-R10,PC}
