; ============================================================================
; Function: sub_802FC9C
; Address:  0x0802FC9C - 0x0802FCD8 (size=60 bytes, chunks=1)
; Callers (4):
;   <- 0x08040288 (sub_8040234) [Code_Near_Call]
;   <- 0x080402B4 (sub_8040234) [Code_Near_Call]
;   <- 0x08040412 (sub_80403BE) [Code_Near_Call]
;   <- 0x0804043E (sub_80403BE) [Code_Near_Call]
; Callees (4):
;   -> 0x08030648 (sub_8030648) [Code_Near_Call]
;   -> 0x08030688 (sub_8030688) [Code_Near_Call]
;   -> 0x0803002E (sub_803002E) [Code_Near_Call]
;   -> 0x08004BA0 (sub_8004BA0) [Code_Near_Call]
; ============================================================================

sub_802FC9C:
  ; XREF IN: 0x08040288(Code_Near_Call), 0x080402B4(Code_Near_Call), 0x08040412(Code_Near_Call), 0x0804043E(Code_Near_Call)
  0802FC9C  71B5              PUSH    {R0,R4-R6,LR}
  0802FC9E  85B0              SUB     SP, SP, #0x14
  0802FCA0  0C46              MOV     R4, R1
  0802FCA2  1546              MOV     R5, R2
  0802FCA4  1E46              MOV     R6, R3
  0802FCA6  0521              MOVS    R1, #5
  0802FCA8  02A8              ADD     R0, SP, #0x28+var_20
  0802FCAA  00F0CDFC          BL      sub_8030648  ; XREF OUT: 0x08030648:sub_8030648
  0802FCAE  3246              MOV     R2, R6
  0802FCB0  2946              MOV     R1, R5
  0802FCB2  02A8              ADD     R0, SP, #0x28+var_20
  0802FCB4  00F0E8FC          BL      sub_8030688  ; XREF OUT: 0x08030688:sub_8030688
  0802FCB8  0521              MOVS    R1, #5
  0802FCBA  02A8              ADD     R0, SP, #0x28+var_20
  0802FCBC  00F0B7F9          BL      sub_803002E  ; XREF OUT: 0x0803002E:sub_803002E
  0802FCC0  0020              MOVS    R0, #0
  0802FCC2  0190              STR     R0, [SP,#0x28+var_24]
  0802FCC4  64B2              SXTB    R4, R4
  0802FCC6  0094              STR     R4, [SP,#0x28+var_28]
  0802FCC8  05AB              ADD     R3, SP, #0x28+var_14
  0802FCCA  0522              MOVS    R2, #5
  0802FCCC  02A9              ADD     R1, SP, #0x28+var_20
  0802FCCE  0320              MOVS    R0, #3
  0802FCD0  D4F766FF          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
  0802FCD4  06B0              ADD     SP, SP, #0x18
  0802FCD6  70BD              POP     {R4-R6,PC}
