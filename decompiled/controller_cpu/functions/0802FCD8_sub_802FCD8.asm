; ============================================================================
; Function: sub_802FCD8
; Address:  0x0802FCD8 - 0x0802FD28 (size=80 bytes, chunks=1)
; Callers (2):
;   <- 0x08031DB6 (sub_8031CEE) [Code_Near_Call]
;   <- 0x08031DD0 (sub_8031CEE) [Code_Near_Call]
; Callees (4):
;   -> 0x0802FD28 (sub_802FD28) [Code_Near_Call]
;   -> 0x0802FD98 (sub_802FD98) [Code_Near_Call]
;   -> 0x08004BA0 (sub_8004BA0) [Code_Near_Call]
;   -> 0x08030022 (sub_802FFD2) [Code_Near_Jump]
; ============================================================================

sub_802FCD8:
  ; XREF IN: 0x08031DB6(Code_Near_Call), 0x08031DD0(Code_Near_Call)
  0802FCD8  2DE9F043          PUSH.W  {R4-R9,LR}
  0802FCDC  83B0              SUB     SP, SP, #0xC
  0802FCDE  0546              MOV     R5, R0
  0802FCE0  8846              MOV     R8, R1
  0802FCE2  1146              MOV     R1, R2
  0802FCE4  1F46              MOV     R7, R3
  0802FCE6  9DF92890          LDRSB.W R9, [SP,#0x28+arg_0]
  0802FCEA  0B9C              LDR     R4, [SP,#0x28+arg_4]
  0802FCEC  4046              MOV     R0, R8
  0802FCEE  00F01BF8          BL      sub_802FD28  ; XREF OUT: 0x0802FD28:sub_802FD28
  0802FCF2  0646              MOV     R6, R0
  0802FCF4  BEB1              CBZ     R6, loc_802FD26  ; XREF OUT: 0x0802FD26:loc_802FD26
  0802FCF6  0020              MOVS    R0, #0
  0802FCF8  0190              STR     R0, [SP,#0x28+var_24]
  0802FCFA  0090              STR     R0, [SP,#0x28+var_28]
  0802FCFC  0023              MOVS    R3, #0
  0802FCFE  3246              MOV     R2, R6
  0802FD00  4146              MOV     R1, R8
  0802FD02  2846              MOV     R0, R5
  0802FD04  00F048F8          BL      sub_802FD98  ; XREF OUT: 0x0802FD98:sub_802FD98
  0802FD08  C0B2              UXTB    R0, R0
  0802FD0A  C0F1C900          RSB.W   R0, R0, #0xC9
  0802FD0E  09EB5000          ADD.W   R0, R9, R0,LSR#1
  0802FD12  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0802FD16  0194              STR     R4, [SP,#0x28+var_24]
  0802FD18  0097              STR     R7, [SP,#0x28+var_28]
  0802FD1A  02AB              ADD     R3, SP, #0x28+var_20
  0802FD1C  3246              MOV     R2, R6
  0802FD1E  4146              MOV     R1, R8
  0802FD20  2846              MOV     R0, R5
  0802FD22  D4F73DFF          BL      sub_8004BA0  ; XREF OUT: 0x08004BA0:sub_8004BA0
loc_802FD26:
  ; XREF IN: 0x0802FCF4(Code_Near_Jump)
  0802FD26  7CE1              B       loc_8030022  ; XREF OUT: 0x08030022:loc_8030022
