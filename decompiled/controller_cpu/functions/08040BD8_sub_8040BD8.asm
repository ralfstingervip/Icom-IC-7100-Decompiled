; ============================================================================
; Function: sub_8040BD8
; Address:  0x08040BD8 - 0x08040C22 (size=74 bytes, chunks=1)
; Callers (2):
;   <- 0x08066B32 (sub_8066AB6) [Code_Near_Call]
;   <- 0x08066B38 (sub_8066AB6) [Code_Near_Call]
; Callees (4):
;   -> 0x08033318 (sub_8033318) [Code_Near_Call]
;   -> 0x080333F0 (sub_80333F0) [Code_Near_Call]
;   -> 0x08040BB4 (sub_8040BB4) [Code_Near_Call]
;   -> 0x0803340E (sub_803340E) [Code_Near_Call]
; ============================================================================

sub_8040BD8:
  ; XREF IN: 0x08066B32(Code_Near_Call), 0x08066B38(Code_Near_Call)
  08040BD8  F8B5              PUSH    {R3-R7,LR}
  08040BDA  0024              MOVS    R4, #0
  08040BDC  F2F79CFB          BL      sub_8033318  ; XREF OUT: 0x08033318:sub_8033318
  08040BE0  0600              MOVS    R6, R0
  08040BE2  1CD4              BMI     loc_8040C1E  ; XREF OUT: 0x08040C1E:loc_8040C1E
  08040BE4  0F48              LDR     R0, =off_8066FA4  ; XREF OUT: 0x08040C24:off_8040C24, 0x08066FA4:off_8066FA4
  08040BE6  4169              LDR     R1, [R0,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  08040BE8  51F82650          LDR.W   R5, [R1,R6,LSL#2]
  08040BEC  4068              LDR     R0, [R0,#(off_8066FA8 - 0x8066FA4)]; unk_8066F60  ; XREF OUT: 0x08066F60:unk_8066F60, 0x08066FA8:off_8066FA8
  08040BEE  50F82670          LDR.W   R7, [R0,R6,LSL#2]
  08040BF2  F2F7FDFB          BL      sub_80333F0  ; XREF OUT: 0x080333F0:sub_80333F0
  08040BF6  A879              LDRB    R0, [R5,#6]
  08040BF8  1028              CMP     R0, #0x10
  08040BFA  05D1              BNE     loc_8040C08  ; XREF OUT: 0x08040C08:loc_8040C08
  08040BFC  3A46              MOV     R2, R7
  08040BFE  2946              MOV     R1, R5
  08040C00  F0B2              UXTB    R0, R6
  08040C02  FFF7D7FF          BL      sub_8040BB4  ; XREF OUT: 0x08040BB4:sub_8040BB4
  08040C06  06E0              B       loc_8040C16  ; XREF OUT: 0x08040C16:loc_8040C16
loc_8040C08:
  ; XREF IN: 0x08040BFA(Code_Near_Jump)
  08040C08  E87A              LDRB    R0, [R5,#0xB]
  08040C0A  FF28              CMP     R0, #0xFF
  08040C0C  1ABF              ITTE NE
  08040C0E  401C              ADDNE   R0, R0, #1
  08040C10  E872              STRBNE  R0, [R5,#0xB]
  08040C12  6FF02A04          MOVEQ   R4, #0xFFFFFFD5
loc_8040C16:
  ; XREF IN: 0x08040C06(Code_Near_Jump)
  08040C16  2046              MOV     R0, R4
  08040C18  F2F7F9FB          BL      sub_803340E  ; XREF OUT: 0x0803340E:sub_803340E
  08040C1C  0646              MOV     R6, R0
loc_8040C1E:
  ; XREF IN: 0x08040BE2(Code_Near_Jump)
  08040C1E  3046              MOV     R0, R6
  08040C20  F2BD              POP     {R1,R4-R7,PC}
