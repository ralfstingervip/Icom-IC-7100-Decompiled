; ============================================================================
; Function: sub_294C5
; Address:  0x000294C5 - 0x000294E6 (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0x00022D27 (sub_22BEB) [Code_Near_Call]
; Callees (1):
;   -> 0x00029413 (sub_29413) [Code_Near_Call]
; ============================================================================

sub_294C5:
  ; XREF IN: 0x00022D27(Code_Near_Call)
  000294C5  4EFF              aadd    #-1, SP
  000294C7  040011            bcc     loc_294DB, AC0 == #0  ; XREF OUT: 0x000294DB:loc_294DB
  000294CA  5240              mov     T0, hi(AC0)
  000294CC  9E81              xccpart AC1 == #0
  000294CE  6481              bcc     loc_294D9, AC1 == #0  ; XREF OUT: 0x000294D9:loc_294D9
  000294D0  2241              mov     T0, AC1
  000294D2  2250              mov     T1, AC0
  000294D4  2410              add     AC1, AC0
  000294D6  10050F            sfts    AC0, #15
loc_294D9:
  ; XREF IN: 0x000294CE(Code_Near_Jump)
  000294D9  4405              mov     hi(AC0), T1
loc_294DB:
  ; XREF IN: 0x000294C7(Code_Near_Jump)
  000294DB  2254              mov     T1, T0
  000294DD  22A5              mov     AR2, T1
  000294DF  08FF31            call    sub_29413  ; XREF OUT: 0x00029413:sub_29413
  000294E2  4E01              aadd    #1, SP
  000294E4  4804              ret
