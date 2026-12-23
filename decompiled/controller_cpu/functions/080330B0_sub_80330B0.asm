; ============================================================================
; Function: sub_80330B0
; Address:  0x080330B0 - 0x080330CC (size=28 bytes, chunks=1)
; Callers (3):
;   <- 0x08032F18 (sub_8032EE8) [Code_Near_Call]
;   <- 0x08032F32 (sub_8032EE8) [Code_Near_Call]
;   <- 0x08032FEE (sub_8032FE4) [Code_Near_Call]
; Callees (1):
;   -> 0x08033040 (sub_8033040) [Code_Near_Call]
; ============================================================================

sub_80330B0:
  ; XREF IN: 0x08032F18(Code_Near_Call), 0x08032F32(Code_Near_Call), 0x08032FEE(Code_Near_Call)
  080330B0  10B5              PUSH    {R4,LR}
  080330B2  0446              MOV     R4, R0
  080330B4  FFF7C4FF          BL      sub_8033040  ; XREF OUT: 0x08033040:sub_8033040
  080330B8  03E0              B       loc_80330C2  ; XREF OUT: 0x080330C2:loc_80330C2
loc_80330BA:
  ; XREF IN: 0x080330C4(Code_Near_Jump)
  080330BA  2CB1              CBZ     R4, loc_80330C8  ; XREF OUT: 0x080330C8:loc_80330C8
  080330BC  FFF7C0FF          BL      sub_8033040  ; XREF OUT: 0x08033040:sub_8033040
  080330C0  641E              SUBS    R4, R4, #1
loc_80330C2:
  ; XREF IN: 0x080330B8(Code_Near_Jump)
  080330C2  0128              CMP     R0, #1
  080330C4  F9D0              BEQ     loc_80330BA  ; XREF OUT: 0x080330BA:loc_80330BA
  080330C6  04B9              CBNZ    R4, locret_80330CA  ; XREF OUT: 0x080330CA:locret_80330CA
loc_80330C8:
  ; XREF IN: 0x080330BA(Code_Near_Jump)
  080330C8  0520              MOVS    R0, #5
locret_80330CA:
  ; XREF IN: 0x080330C6(Code_Near_Jump)
  080330CA  10BD              POP     {R4,PC}
