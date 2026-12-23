; ============================================================================
; Function: sub_80330EC
; Address:  0x080330EC - 0x0803310C (size=32 bytes, chunks=1)
; Callers (8):
;   <- 0x08032EB6 (sub_8032E74) [Code_Near_Call]
;   <- 0x08032ED8 (sub_8032E74) [Code_Near_Call]
;   <- 0x08032F7A (sub_8032EE8) [Code_Near_Call]
;   <- 0x08032F9A (sub_8032EE8) [Code_Near_Call]
;   <- 0x08032FA4 (sub_8032EE8) [Code_Near_Call]
;   <- 0x08032FBE (sub_8032EE8) [Code_Near_Call]
;   <- 0x08032FD8 (sub_8032EE8) [Code_Near_Call]
;   <- 0x08033030 (sub_8032FE4) [Code_Near_Call]
; Callees (1):
;   -> 0x08033062 (sub_8033062) [Code_Near_Call]
; ============================================================================

sub_80330EC:
  ; XREF IN: 0x08032EB6(Code_Near_Call), 0x08032ED8(Code_Near_Call), 0x08032F7A(Code_Near_Call), 0x08032F9A(Code_Near_Call), 0x08032FA4(Code_Near_Call), 0x08032FBE(Code_Near_Call), 0x08032FD8(Code_Near_Call), 0x08033030(Code_Near_Call)
  080330EC  10B5              PUSH    {R4,LR}
  080330EE  0446              MOV     R4, R0
  080330F0  FFF7B7FF          BL      sub_8033062  ; XREF OUT: 0x08033062:sub_8033062
  080330F4  03E0              B       loc_80330FE  ; XREF OUT: 0x080330FE:loc_80330FE
loc_80330F6:
  ; XREF IN: 0x08033102(Code_Near_Jump)
  080330F6  34B1              CBZ     R4, loc_8033106  ; XREF OUT: 0x08033106:loc_8033106
  080330F8  FFF7B3FF          BL      sub_8033062  ; XREF OUT: 0x08033062:sub_8033062
  080330FC  641E              SUBS    R4, R4, #1
loc_80330FE:
  ; XREF IN: 0x080330F4(Code_Near_Jump)
  080330FE  C0B2              UXTB    R0, R0
  08033100  0128              CMP     R0, #1
  08033102  F8D0              BEQ     loc_80330F6  ; XREF OUT: 0x080330F6:loc_80330F6
  08033104  04B9              CBNZ    R4, loc_8033108  ; XREF OUT: 0x08033108:loc_8033108
loc_8033106:
  ; XREF IN: 0x080330F6(Code_Near_Jump)
  08033106  0520              MOVS    R0, #5
loc_8033108:
  ; XREF IN: 0x08033104(Code_Near_Jump)
  08033108  40B2              SXTB    R0, R0
  0803310A  10BD              POP     {R4,PC}
