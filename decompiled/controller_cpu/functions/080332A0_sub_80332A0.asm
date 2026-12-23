; ============================================================================
; Function: sub_80332A0
; Address:  0x080332A0 - 0x08033318 (size=120 bytes, chunks=1)
; Callers (1):
;   <- 0x08040C94 (sub_8040C7A) [Code_Near_Call]
; Callees (3):
;   -> 0x0803343A (sub_803343A) [Code_Near_Call]
;   -> 0x08033266 (sub_8033266) [Code_Near_Call]
;   -> 0x08033282 (sub_8033282) [Code_Near_Call]
; ============================================================================

sub_80332A0:
  ; XREF IN: 0x08040C94(Code_Near_Call)
  080332A0  2DE9F041          PUSH.W  {R4-R8,LR}
  080332A4  0446              MOV     R4, R0
  080332A6  0025              MOVS    R5, #0
  080332A8  0126              MOVS    R6, #1
  080332AA  17E0              B       loc_80332DC  ; XREF OUT: 0x080332DC:loc_80332DC
loc_80332AC:
  ; XREF IN: 0x0803330E(Code_Near_Jump)
  080332AC  0120              MOVS    R0, #1
  080332AE  00F0C4F8          BL      sub_803343A  ; XREF OUT: 0x0803343A:sub_803343A
  080332B2  4046              MOV     R0, R8
  080332B4  FFF7D7FF          BL      sub_8033266  ; XREF OUT: 0x08033266:sub_8033266
  080332B8  6069              LDR     R0, [R4,#0x14]
  080332BA  50F82800          LDR.W   R0, [R0,R8,LSL#2]
  080332BE  2221              MOVS    R1, #0x22 ; '"'
  080332C0  8171              STRB    R1, [R0,#6]
  080332C2  6069              LDR     R0, [R4,#0x14]
  080332C4  50F82800          LDR.W   R0, [R0,R8,LSL#2]
  080332C8  0772              STRB    R7, [R0,#8]
  080332CA  4146              MOV     R1, R8
  080332CC  3846              MOV     R0, R7
  080332CE  FFF7D8FF          BL      sub_8033282  ; XREF OUT: 0x08033282:sub_8033282
  080332D2  0020              MOVS    R0, #0
  080332D4  00F0B1F8          BL      sub_803343A  ; XREF OUT: 0x0803343A:sub_803343A
loc_80332D8:
  ; XREF IN: 0x080332EA(Code_Near_Jump)
  080332D8  761C              ADDS    R6, R6, #1
  080332DA  F6B2              UXTB    R6, R6
loc_80332DC:
  ; XREF IN: 0x080332AA(Code_Near_Jump)
  080332DC  A07E              LDRB    R0, [R4,#0x1A]
  080332DE  B042              CMP     R0, R6
  080332E0  17DB              BLT     loc_8033312  ; XREF OUT: 0x08033312:loc_8033312
  080332E2  2069              LDR     R0, [R4,#0x10]
  080332E4  10F81680          LDRB.W  R8, [R0,R6,LSL#1]
  080332E8  B045              CMP     R8, R6
  080332EA  F5D0              BEQ     loc_80332D8  ; XREF OUT: 0x080332D8:loc_80332D8
  080332EC  6068              LDR     R0, [R4,#4]
  080332EE  50F82800          LDR.W   R0, [R0,R8,LSL#2]
  080332F2  077C              LDRB    R7, [R0,#0x10]
  080332F4  67B1              CBZ     R7, loc_8033310  ; XREF OUT: 0x08033310:loc_8033310
  080332F6  6069              LDR     R0, [R4,#0x14]
  080332F8  50F82710          LDR.W   R1, [R0,R7,LSL#2]
  080332FC  0978              LDRB    R1, [R1]
  080332FE  0029              CMP     R1, #0
  08033300  50F82700          LDR.W   R0, [R0,R7,LSL#2]
  08033304  08BF              IT EQ
  08033306  80F80080          STRBEQ.W R8, [R0]
  0803330A  18BF              IT NE
  0803330C  4145              CMPNE   R1, R8
  0803330E  CDD1              BNE     loc_80332AC  ; XREF OUT: 0x080332AC:loc_80332AC
loc_8033310:
  ; XREF IN: 0x080332F4(Code_Near_Jump)
  08033310  4546              MOV     R5, R8
loc_8033312:
  ; XREF IN: 0x080332E0(Code_Near_Jump)
  08033312  2846              MOV     R0, R5
  08033314  BDE8F081          POP.W   {R4-R8,PC}
