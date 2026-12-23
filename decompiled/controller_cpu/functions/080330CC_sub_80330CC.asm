; ============================================================================
; Function: sub_80330CC
; Address:  0x080330CC - 0x080330EC (size=32 bytes, chunks=1)
; Callers (6):
;   <- 0x08032E84 (sub_8032E74) [Code_Near_Call]
;   <- 0x08032EA6 (sub_8032E74) [Code_Near_Call]
;   <- 0x08032EFE (sub_8032EE8) [Code_Near_Call]
;   <- 0x08032F52 (sub_8032EE8) [Code_Near_Call]
;   <- 0x08032F6C (sub_8032EE8) [Code_Near_Call]
;   <- 0x0803300C (sub_8032FE4) [Code_Near_Call]
; Callees (1):
;   -> 0x08033040 (sub_8033040) [Code_Near_Call]
; ============================================================================

sub_80330CC:
  ; XREF IN: 0x08032E84(Code_Near_Call), 0x08032EA6(Code_Near_Call), 0x08032EFE(Code_Near_Call), 0x08032F52(Code_Near_Call), 0x08032F6C(Code_Near_Call), 0x0803300C(Code_Near_Call)
  080330CC  10B5              PUSH    {R4,LR}
  080330CE  0446              MOV     R4, R0
  080330D0  FFF7B6FF          BL      sub_8033040  ; XREF OUT: 0x08033040:sub_8033040
  080330D4  03E0              B       loc_80330DE  ; XREF OUT: 0x080330DE:loc_80330DE
loc_80330D6:
  ; XREF IN: 0x080330E2(Code_Near_Jump)
  080330D6  34B1              CBZ     R4, loc_80330E6  ; XREF OUT: 0x080330E6:loc_80330E6
  080330D8  FFF7B2FF          BL      sub_8033040  ; XREF OUT: 0x08033040:sub_8033040
  080330DC  641E              SUBS    R4, R4, #1
loc_80330DE:
  ; XREF IN: 0x080330D4(Code_Near_Jump)
  080330DE  C0B2              UXTB    R0, R0
  080330E0  0128              CMP     R0, #1
  080330E2  F8D0              BEQ     loc_80330D6  ; XREF OUT: 0x080330D6:loc_80330D6
  080330E4  04B9              CBNZ    R4, loc_80330E8  ; XREF OUT: 0x080330E8:loc_80330E8
loc_80330E6:
  ; XREF IN: 0x080330D6(Code_Near_Jump)
  080330E6  0520              MOVS    R0, #5
loc_80330E8:
  ; XREF IN: 0x080330E4(Code_Near_Jump)
  080330E8  40B2              SXTB    R0, R0
  080330EA  10BD              POP     {R4,PC}
