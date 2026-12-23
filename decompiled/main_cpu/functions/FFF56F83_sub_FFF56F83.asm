; ============================================================================
; Function: sub_FFF56F83
; Address:  0xFFF56F83 - 0xFFF56FA5 (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF56C38 (sub_FFF56BF2) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1B259 (sub_FFF1B259) [Code_Near_Call]
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
; ============================================================================

sub_FFF56F83:
  ; XREF IN: 0xFFF56C38(Code_Near_Call)
  FFF56F83  EF13              mov.l   r1, r3
  FFF56F85  FB12C9F60000      mov.l   #byte_F6C9, r1  ; XREF OUT: 0x0000F6C9:byte_F6C9
  FFF56F8B  754232            mov.l   #32h, r2 ; '2'
  FFF56F8E  5B33              movu.b  r3, r3
  FFF56F90  05C942FC          bsr.a   sub_FFF1B259  ; XREF OUT: 0xFFF1B259:sub_FFF1B259
  FFF56F94  6011              sub     #1, r1
  FFF56F96  5B12              movu.b  r1, r2
  FFF56F98  FB1202F70000      mov.l   #byte_F702, r1  ; XREF OUT: 0x0000F702:byte_F702
  FFF56F9E  05EB3AFC          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF56FA2  5B11              movu.b  r1, r1
  FFF56FA4  02                rts
