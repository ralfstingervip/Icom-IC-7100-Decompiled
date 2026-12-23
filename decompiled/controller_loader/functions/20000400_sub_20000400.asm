; ============================================================================
; Function: sub_20000400
; Address:  0x20000400 - 0x20000420 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0x20000340 (sub_20000318) [Code_Near_Call]
; Callees (1):
;   -> 0x20000382 (sub_20000382) [Code_Near_Call]
; ============================================================================

sub_20000400:
  ; XREF IN: 0x20000340(Code_Near_Call)
  20000400  10B5              PUSH    {R4,LR}
  20000402  0446              MOV     R4, R0
  20000404  FFF7BDFF          BL      sub_20000382  ; XREF OUT: 0x20000382:sub_20000382
  20000408  03E0              B       loc_20000412  ; XREF OUT: 0x20000412:loc_20000412
loc_2000040A:
  ; XREF IN: 0x20000416(Code_Near_Jump)
  2000040A  34B1              CBZ     R4, loc_2000041A  ; XREF OUT: 0x2000041A:loc_2000041A
  2000040C  FFF7B9FF          BL      sub_20000382  ; XREF OUT: 0x20000382:sub_20000382
  20000410  641E              SUBS    R4, R4, #1
loc_20000412:
  ; XREF IN: 0x20000408(Code_Near_Jump)
  20000412  C0B2              UXTB    R0, R0
  20000414  0128              CMP     R0, #1
  20000416  F8D0              BEQ     loc_2000040A  ; XREF OUT: 0x2000040A:loc_2000040A
  20000418  04B9              CBNZ    R4, loc_2000041C  ; XREF OUT: 0x2000041C:loc_2000041C
loc_2000041A:
  ; XREF IN: 0x2000040A(Code_Near_Jump)
  2000041A  0520              MOVS    R0, #5
loc_2000041C:
  ; XREF IN: 0x20000418(Code_Near_Jump)
  2000041C  40B2              SXTB    R0, R0
  2000041E  10BD              POP     {R4,PC}
