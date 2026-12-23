; ============================================================================
; Function: sub_803F40C
; Address:  0x0803F40C - 0x0803F45A (size=78 bytes, chunks=1)
; Callers (1):
;   <- 0x08037C4A (sub_8036142) [Code_Near_Call]
; Callees (5):
;   -> 0x0803E6F2 (sub_803E6F2) [Code_Near_Call]
;   -> 0x0803E930 (sub_803E930) [Code_Near_Call]
;   -> 0x0803EC18 (sub_803EC18) [Code_Near_Jump]
;   -> 0x0803EEA4 (sub_803EEA4) [Code_Near_Jump]
;   -> 0x0803F338 (sub_803F338) [Code_Near_Jump]
; ============================================================================

sub_803F40C:
  ; XREF IN: 0x08037C4A(Code_Near_Call)
  0803F40C  38B5              PUSH    {R3-R5,LR}
  0803F40E  0546              MOV     R5, R0
  0803F410  0846              MOV     R0, R1
  0803F412  1146              MOV     R1, R2
  0803F414  1A46              MOV     R2, R3
  0803F416  049B              LDR     R3, [SP,#0x10+arg_0]
  0803F418  059C              LDR     R4, [SP,#0x10+arg_4]
  0803F41A  012D              CMP     R5, #1
  0803F41C  07D0              BEQ     loc_803F42E  ; XREF OUT: 0x0803F42E:loc_803F42E
  0803F41E  1BD3              BCC     locret_803F458  ; XREF OUT: 0x0803F458:locret_803F458
  0803F420  032D              CMP     R5, #3
  0803F422  0CD0              BEQ     loc_803F43E  ; XREF OUT: 0x0803F43E:loc_803F43E
  0803F424  07D3              BCC     loc_803F436  ; XREF OUT: 0x0803F436:loc_803F436
  0803F426  052D              CMP     R5, #5
  0803F428  12D0              BEQ     loc_803F450  ; XREF OUT: 0x0803F450:loc_803F450
  0803F42A  0DD3              BCC     loc_803F448  ; XREF OUT: 0x0803F448:loc_803F448
  0803F42C  31BD              POP     {R0,R4,R5,PC}
loc_803F42E:
  ; XREF IN: 0x0803F41C(Code_Near_Jump)
  0803F42E  0094              STR     R4, [SP,#0x10+var_10]
  0803F430  FFF75FF9          BL      sub_803E6F2  ; XREF OUT: 0x0803E6F2:sub_803E6F2
  0803F434  31BD              POP     {R0,R4,R5,PC}
loc_803F436:
  ; XREF IN: 0x0803F424(Code_Near_Jump)
  0803F436  0094              STR     R4, [SP,#0x10+var_10]
  0803F438  FFF77AFA          BL      sub_803E930  ; XREF OUT: 0x0803E930:sub_803E930
  0803F43C  31BD              POP     {R0,R4,R5,PC}
loc_803F43E:
  ; XREF IN: 0x0803F422(Code_Near_Jump)
  0803F43E  2246              MOV     R2, R4
  0803F440  BDE83840          POP.W   {R3-R5,LR}
  0803F444  FFF7E8BB          B.W     sub_803EC18  ; XREF OUT: 0x0803EC18:sub_803EC18
loc_803F448:
  ; XREF IN: 0x0803F42A(Code_Near_Jump)
  0803F448  2246              MOV     R2, R4
  0803F44A  BDE83840          POP.W   {R3-R5,LR}
  0803F44E  29E5              B       sub_803EEA4  ; XREF OUT: 0x0803EEA4:sub_803EEA4
loc_803F450:
  ; XREF IN: 0x0803F428(Code_Near_Jump)
  0803F450  2246              MOV     R2, R4
  0803F452  BDE83840          POP.W   {R3-R5,LR}
  0803F456  6FE7              B       sub_803F338  ; XREF OUT: 0x0803F338:sub_803F338
locret_803F458:
  ; XREF IN: 0x0803F41E(Code_Near_Jump)
  0803F458  31BD              POP     {R0,R4,R5,PC}
