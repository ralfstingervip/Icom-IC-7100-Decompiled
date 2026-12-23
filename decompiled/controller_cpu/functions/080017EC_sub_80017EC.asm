; ============================================================================
; Function: sub_80017EC
; Address:  0x080017EC - 0x0800180C (size=32 bytes, chunks=1)
; Callers (2):
;   <- 0x0800172E (sub_80016F0) [Code_Near_Call]
;   <- 0x0800174E (sub_80016F0) [Code_Near_Call]
; Callees (1):
;   -> 0x0800178E (sub_800178E) [Code_Near_Call]
; ============================================================================

sub_80017EC:
  ; XREF IN: 0x0800172E(Code_Near_Call), 0x0800174E(Code_Near_Call)
  080017EC  10B5              PUSH    {R4,LR}
  080017EE  0446              MOV     R4, R0
  080017F0  FFF7CDFF          BL      sub_800178E  ; XREF OUT: 0x0800178E:sub_800178E
  080017F4  03E0              B       loc_80017FE  ; XREF OUT: 0x080017FE:loc_80017FE
loc_80017F6:
  ; XREF IN: 0x08001802(Code_Near_Jump)
  080017F6  34B1              CBZ     R4, loc_8001806  ; XREF OUT: 0x08001806:loc_8001806
  080017F8  FFF7C9FF          BL      sub_800178E  ; XREF OUT: 0x0800178E:sub_800178E
  080017FC  641E              SUBS    R4, R4, #1
loc_80017FE:
  ; XREF IN: 0x080017F4(Code_Near_Jump)
  080017FE  C0B2              UXTB    R0, R0
  08001800  0128              CMP     R0, #1
  08001802  F8D0              BEQ     loc_80017F6  ; XREF OUT: 0x080017F6:loc_80017F6
  08001804  04B9              CBNZ    R4, loc_8001808  ; XREF OUT: 0x08001808:loc_8001808
loc_8001806:
  ; XREF IN: 0x080017F6(Code_Near_Jump)
  08001806  0520              MOVS    R0, #5
loc_8001808:
  ; XREF IN: 0x08001804(Code_Near_Jump)
  08001808  40B2              SXTB    R0, R0
  0800180A  10BD              POP     {R4,PC}
