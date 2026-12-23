; ============================================================================
; Function: sub_FFF0D47F
; Address:  0xFFF0D47F - 0xFFF0D498 (size=25 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0D420 (sub_FFF0D3E6) [Code_Near_Call]
;   <- 0xFFF0D601 (sub_FFF0D598) [Code_Near_Call]
;   <- 0xFFF3F9AE (sub_FFF0D498) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF0D47F:
  ; XREF IN: 0xFFF0D420(Code_Near_Call), 0xFFF0D601(Code_Near_Call), 0xFFF3F9AE(Code_Near_Call)
  FFF0D47F  6040              sub     #4, sp
  FFF0D481  6605              mov.l   #0, r5
  FFF0D483  735152C901        add     #1C952h, r5, r1
  FFF0D488  6604              mov.l   #0, r4
  FFF0D48A  EF02              mov.l   sp, r2
  FFF0D48C  4341              sub     r4, r1
  FFF0D48E  6613              mov.l   #1, r3
  FFF0D490  051EA100          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF0D494  5801              movu.b  4+var_4[sp], r1
  FFF0D496  6701              rtsd    #1
