; ============================================================================
; Function: sub_80017CC
; Address:  0x080017CC - 0x080017EC (size=32 bytes, chunks=1)
; Callers (2):
;   <- 0x080016FE (sub_80016F0) [Code_Near_Call]
;   <- 0x0800171E (sub_80016F0) [Code_Near_Call]
; Callees (1):
;   -> 0x0800176C (sub_800176C) [Code_Near_Call]
; ============================================================================

sub_80017CC:
  ; XREF IN: 0x080016FE(Code_Near_Call), 0x0800171E(Code_Near_Call)
  080017CC  10B5              PUSH    {R4,LR}
  080017CE  0446              MOV     R4, R0
  080017D0  FFF7CCFF          BL      sub_800176C  ; XREF OUT: 0x0800176C:sub_800176C
  080017D4  03E0              B       loc_80017DE  ; XREF OUT: 0x080017DE:loc_80017DE
loc_80017D6:
  ; XREF IN: 0x080017E2(Code_Near_Jump)
  080017D6  34B1              CBZ     R4, loc_80017E6  ; XREF OUT: 0x080017E6:loc_80017E6
  080017D8  FFF7C8FF          BL      sub_800176C  ; XREF OUT: 0x0800176C:sub_800176C
  080017DC  641E              SUBS    R4, R4, #1
loc_80017DE:
  ; XREF IN: 0x080017D4(Code_Near_Jump)
  080017DE  C0B2              UXTB    R0, R0
  080017E0  0128              CMP     R0, #1
  080017E2  F8D0              BEQ     loc_80017D6  ; XREF OUT: 0x080017D6:loc_80017D6
  080017E4  04B9              CBNZ    R4, loc_80017E8  ; XREF OUT: 0x080017E8:loc_80017E8
loc_80017E6:
  ; XREF IN: 0x080017D6(Code_Near_Jump)
  080017E6  0520              MOVS    R0, #5
loc_80017E8:
  ; XREF IN: 0x080017E4(Code_Near_Jump)
  080017E8  40B2              SXTB    R0, R0
  080017EA  10BD              POP     {R4,PC}
