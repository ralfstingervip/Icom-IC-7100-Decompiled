; ============================================================================
; Function: sub_FFF5450E
; Address:  0xFFF5450E - 0xFFF54525 (size=23 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2E644 (sub_FFF38DF2) [Code_Near_Jump]
;   <- 0xFFF544FE (sub_FFF544F5) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2C70E (sub_FFF2C70E) [Code_Near_Call]
; ============================================================================

sub_FFF5450E:
  ; XREF IN: 0xFFF2E644(Code_Near_Jump), 0xFFF544FE(Code_Near_Call)
  FFF5450E  60C0              sub     #0Ch, sp
  FFF54510  F8064E            mov.l   #4Eh, 0Ch+var_C[sp] ; 'N'
  FFF54513  3E0145            mov.l   #45h, 0Ch+var_8[sp] ; 'E'
  FFF54516  F90202FFFFFF7F    mov.l   #7FFFFFFFh, 0Ch+var_4[sp]
  FFF5451D  EF01              mov.l   sp, r1
  FFF5451F  05EF81FD          bsr.a   sub_FFF2C70E  ; XREF OUT: 0xFFF2C70E:sub_FFF2C70E
  FFF54523  6703              rtsd    #3
