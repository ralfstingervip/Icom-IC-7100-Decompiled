; ============================================================================
; Function: sub_803B380
; Address:  0x0803B380 - 0x0803B48E (size=270 bytes, chunks=1)
; Callers (2):
;   <- 0x08033EC0 (sub_8033990) [Code_Near_Call]
;   <- 0x080342F6 (sub_8034050) [Code_Near_Call]
; Callees (1):
;   -> 0x0803A74A (sub_803A74A) [Code_Near_Call]
; ============================================================================

sub_803B380:
  ; XREF IN: 0x08033EC0(Code_Near_Call), 0x080342F6(Code_Near_Call)
  0803B380  2DE9FC41          PUSH.W  {R2-R8,LR}
  0803B384  0546              MOV     R5, R0
  0803B386  0C46              MOV     R4, R1
  0803B388  1646              MOV     R6, R2
  0803B38A  002D              CMP     R5, #0
  0803B38C  18BF              IT NE
  0803B38E  002C              CMPNE   R4, #0
  0803B390  7BD0              BEQ     locret_803B48A  ; XREF OUT: 0x0803B48A:locret_803B48A
  0803B392  701E              SUBS    R0, R6, #1
  0803B394  0328              CMP     R0, #3
  0803B396  78D8              BHI     locret_803B48A  ; XREF OUT: 0x0803B48A:locret_803B48A
  0803B398  DFF8200E          LDR.W   R0, =unk_804C474  ; XREF OUT: 0x0803C1BC:off_803C1BC, 0x0804C474:unk_804C474
  0803B39C  0190              STR     R0, [SP,#0x20+var_1C]
  0803B39E  0022              MOVS    R2, #0
  0803B3A0  01A9              ADD     R1, SP, #0x20+var_1C
  0803B3A2  2846              MOV     R0, R5
  0803B3A4  FFF7D1F9          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B3A8  2878              LDRB    R0, [R5]
  0803B3AA  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0803B3AE  6878              LDRB    R0, [R5,#1]
  0803B3B0  0D30              ADDS    R0, #0xD
  0803B3B2  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0803B3B6  A878              LDRB    R0, [R5,#2]
  0803B3B8  8DF80200          STRB.W  R0, [SP,#0x20+var_1E]
  0803B3BC  E878              LDRB    R0, [R5,#3]
  0803B3BE  8DF80300          STRB.W  R0, [SP,#0x20+var_1D]
  0803B3C2  DFF8000E          LDR.W   R0, =unk_804C6E0  ; XREF OUT: 0x0803C1C4:off_803C1C4, 0x0804C6E0:unk_804C6E0
  0803B3C6  00EBC600          ADD.W   R0, R0, R6,LSL#3
  0803B3CA  0838              SUBS    R0, #8
  0803B3CC  0190              STR     R0, [SP,#0x20+var_1C]
  0803B3CE  0022              MOVS    R2, #0
  0803B3D0  01A9              ADD     R1, SP, #0x20+var_1C
  0803B3D2  00A8              ADD     R0, SP, #0x20+var_20
  0803B3D4  FFF7B9F9          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B3D8  2878              LDRB    R0, [R5]
  0803B3DA  0A30              ADDS    R0, #0xA
  0803B3DC  8DF80000          STRB.W  R0, [SP,#0x20+var_20]
  0803B3E0  6878              LDRB    R0, [R5,#1]
  0803B3E2  801D              ADDS    R0, R0, #6
  0803B3E4  8DF80100          STRB.W  R0, [SP,#0x20+var_1F]
  0803B3E8  9DF80000          LDRB.W  R0, [SP,#0x20+var_20]
  0803B3EC  00F10A05          ADD.W   R5, R0, #0xA
  0803B3F0  EDB2              UXTB    R5, R5
  0803B3F2  2078              LDRB    R0, [R4]
  0803B3F4  D8B1              CBZ     R0, loc_803B42E  ; XREF OUT: 0x0803B42E:loc_803B42E
  0803B3F6  0026              MOVS    R6, #0
  0803B3F8  DFF8CC7D          LDR.W   R7, =unk_804C498  ; XREF OUT: 0x0803C1C8:off_803C1C8, 0x0804C498:unk_804C498
  0803B3FC  0FF2D058          ADR.W   R8, unk_803B9D0  ; XREF OUT: 0x0803B9D0:unk_803B9D0
  0803B400  0128              CMP     R0, #1
  0803B402  14DB              BLT     loc_803B42E  ; XREF OUT: 0x0803B42E:loc_803B42E
loc_803B404:
  ; XREF IN: 0x0803B42C(Code_Near_Jump)
  0803B404  18F81600          LDRB.W  R0, [R8,R6,LSL#1]
  0803B408  08EB4601          ADD.W   R1, R8, R6,LSL#1
  0803B40C  4978              LDRB    R1, [R1,#1]
  0803B40E  4919              ADDS    R1, R1, R5
  0803B410  8DF80010          STRB.W  R1, [SP,#0x20+var_20]
  0803B414  07EBC000          ADD.W   R0, R7, R0,LSL#3
  0803B418  0190              STR     R0, [SP,#0x20+var_1C]
  0803B41A  0022              MOVS    R2, #0
  0803B41C  01A9              ADD     R1, SP, #0x20+var_1C
  0803B41E  00A8              ADD     R0, SP, #0x20+var_20
  0803B420  FFF793F9          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
  0803B424  761C              ADDS    R6, R6, #1
  0803B426  F6B2              UXTB    R6, R6
  0803B428  2078              LDRB    R0, [R4]
  0803B42A  8642              CMP     R6, R0
  0803B42C  EADB              BLT     loc_803B404  ; XREF OUT: 0x0803B404:loc_803B404
loc_803B42E:
  ; XREF IN: 0x0803B3F4(Code_Near_Jump), 0x0803B402(Code_Near_Jump)
  0803B42E  6078              LDRB    R0, [R4,#1]
  0803B430  A0B1              CBZ     R0, loc_803B45C  ; XREF OUT: 0x0803B45C:loc_803B45C
  0803B432  0FF29C52          ADR.W   R2, unk_803B9D0  ; XREF OUT: 0x0803B9D0:unk_803B9D0
  0803B436  02EB4001          ADD.W   R1, R2, R0,LSL#1
  0803B43A  11F8020C          LDRB.W  R0, [R1,#-2]
  0803B43E  11F8011C          LDRB.W  R1, [R1,#-1]
  0803B442  4919              ADDS    R1, R1, R5
  0803B444  8DF80010          STRB.W  R1, [SP,#0x20+var_20]
  0803B448  DFF87C1D          LDR.W   R1, =unk_804C498  ; XREF OUT: 0x0803C1C8:off_803C1C8, 0x0804C498:unk_804C498
  0803B44C  01EBC000          ADD.W   R0, R1, R0,LSL#3
  0803B450  0190              STR     R0, [SP,#0x20+var_1C]
  0803B452  0022              MOVS    R2, #0
  0803B454  01A9              ADD     R1, SP, #0x20+var_1C
  0803B456  00A8              ADD     R0, SP, #0x20+var_20
  0803B458  FFF777F9          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
loc_803B45C:
  ; XREF IN: 0x0803B430(Code_Near_Jump)
  0803B45C  A078              LDRB    R0, [R4,#2]
  0803B45E  A0B1              CBZ     R0, locret_803B48A  ; XREF OUT: 0x0803B48A:locret_803B48A
  0803B460  0FF26C52          ADR.W   R2, unk_803B9D0  ; XREF OUT: 0x0803B9D0:unk_803B9D0
  0803B464  02EB4001          ADD.W   R1, R2, R0,LSL#1
  0803B468  11F8020C          LDRB.W  R0, [R1,#-2]
  0803B46C  11F8011C          LDRB.W  R1, [R1,#-1]
  0803B470  4919              ADDS    R1, R1, R5
  0803B472  8DF80010          STRB.W  R1, [SP,#0x20+var_20]
  0803B476  DFF8501D          LDR.W   R1, =unk_804C498  ; XREF OUT: 0x0803C1C8:off_803C1C8, 0x0804C498:unk_804C498
  0803B47A  01EBC000          ADD.W   R0, R1, R0,LSL#3
  0803B47E  0190              STR     R0, [SP,#0x20+var_1C]
  0803B480  0022              MOVS    R2, #0
  0803B482  01A9              ADD     R1, SP, #0x20+var_1C
  0803B484  00A8              ADD     R0, SP, #0x20+var_20
  0803B486  FFF760F9          BL      sub_803A74A  ; XREF OUT: 0x0803A74A:sub_803A74A
locret_803B48A:
  ; XREF IN: 0x0803B390(Code_Near_Jump), 0x0803B396(Code_Near_Jump), 0x0803B45E(Code_Near_Jump)
  0803B48A  BDE8F381          POP.W   {R0,R1,R4-R8,PC}
