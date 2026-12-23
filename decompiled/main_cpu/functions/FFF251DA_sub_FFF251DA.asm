; ============================================================================
; Function: sub_FFF251DA
; Address:  0xFFF251DA - 0xFFF251F8 (size=30 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2ED45 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF520D7 (sub_FFF52032) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2509E (sub_FFF2509E) [Code_Near_Call]
;   -> 0xFFF2513C (sub_FFF2513C) [Code_Near_Call]
; ============================================================================

sub_FFF251DA:
  ; XREF IN: 0xFFF2ED45(Code_Near_Call), 0xFFF520D7(Code_Near_Call)
  FFF251DA  5B33              movu.b  r3, r3
  FFF251DC  5B44              movu.b  r4, r4
  FFF251DE  B105              movu.b  arg_0[sp], r5
  FFF251E0  6040              sub     #4, sp
  FFF251E2  740200CA9A3B      cmp     #3B9ACA00h, r2
  FFF251E8  2209              bgeu.b  loc_FFF251F1  ; XREF OUT: 0xFFF251F1:loc_FFF251F1
  FFF251EA  C305              mov.b   r5, 4+var_4[sp]
  FFF251EC  39B2FE            bsr.w   sub_FFF2509E  ; XREF OUT: 0xFFF2509E:sub_FFF2509E
  FFF251EF  6701              rtsd    #1
loc_FFF251F1:
  ; XREF IN: 0xFFF251E8(Code_Near_Jump)
  FFF251F1  C305              mov.b   r5, 4+var_4[sp]
  FFF251F3  3949FF            bsr.w   sub_FFF2513C  ; XREF OUT: 0xFFF2513C:sub_FFF2513C
  FFF251F6  6701              rtsd    #1
