; ============================================================================
; Function: sub_803C09A
; Address:  0x0803C09A - 0x0803C0DE (size=68 bytes, chunks=1)
; Callers (4):
;   <- 0x080346A6 (sub_80343B4) [Code_Near_Call]
;   <- 0x080346BC (sub_80343B4) [Code_Near_Call]
;   <- 0x080346D0 (sub_80343B4) [Code_Near_Call]
;   <- 0x08034D12 (sub_80348F4) [Code_Near_Call]
; Callees (1):
;   -> 0x0803AA9A (sub_803AA9A) [Code_Near_Call]
; ============================================================================

sub_803C09A:
  ; XREF IN: 0x080346A6(Code_Near_Call), 0x080346BC(Code_Near_Call), 0x080346D0(Code_Near_Call), 0x08034D12(Code_Near_Call)
  0803C09A  30B5              PUSH    {R4,R5,LR}
  0803C09C  87B0              SUB     SP, SP, #0x1C
  0803C09E  0A9D              LDR     R5, [SP,#0x28+arg_0]
  0803C0A0  0B9C              LDR     R4, [SP,#0x28+arg_4]
  0803C0A2  8DF80800          STRB.W  R0, [SP,#0x28+var_20]
  0803C0A6  8DF80910          STRB.W  R1, [SP,#0x28+var_1F]
  0803C0AA  8DF80A20          STRB.W  R2, [SP,#0x28+var_1E]
  0803C0AE  8DF80B30          STRB.W  R3, [SP,#0x28+var_1D]
  0803C0B2  0320              MOVS    R0, #3
  0803C0B4  8DF80C00          STRB.W  R0, [SP,#0x28+var_1C]
  0803C0B8  8DF81440          STRB.W  R4, [SP,#0x28+var_14]
  0803C0BC  0495              STR     R5, [SP,#0x28+var_18]
  0803C0BE  0120              MOVS    R0, #1
  0803C0C0  8DF81500          STRB.W  R0, [SP,#0x28+var_13]
  0803C0C4  0020              MOVS    R0, #0
  0803C0C6  8DF81600          STRB.W  R0, [SP,#0x28+var_12]
  0803C0CA  0190              STR     R0, [SP,#0x28+var_24]
  0803C0CC  0090              STR     R0, [SP,#0x28+var_28]
  0803C0CE  0023              MOVS    R3, #0
  0803C0D0  03AA              ADD     R2, SP, #0x28+var_1C
  0803C0D2  2A21              MOVS    R1, #0x2A ; '*'
  0803C0D4  02A8              ADD     R0, SP, #0x28+var_20
  0803C0D6  FEF7E0FC          BL      sub_803AA9A  ; XREF OUT: 0x0803AA9A:sub_803AA9A
  0803C0DA  07B0              ADD     SP, SP, #0x1C
  0803C0DC  30BD              POP     {R4,R5,PC}
