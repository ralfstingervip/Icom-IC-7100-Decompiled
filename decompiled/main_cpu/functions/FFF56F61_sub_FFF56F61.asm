; ============================================================================
; Function: sub_FFF56F61
; Address:  0xFFF56F61 - 0xFFF56F83 (size=34 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF56B4F (sub_FFF56AAE) [Code_Near_Call]
;   <- 0xFFF56C31 (sub_FFF56BF2) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1B259 (sub_FFF1B259) [Code_Near_Call]
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
; ============================================================================

sub_FFF56F61:
  ; XREF IN: 0xFFF56B4F(Code_Near_Call), 0xFFF56C31(Code_Near_Call)
  FFF56F61  EF13              mov.l   r1, r3
  FFF56F63  FB12C9F60000      mov.l   #byte_F6C9, r1  ; XREF OUT: 0x0000F6C9:byte_F6C9
  FFF56F69  754232            mov.l   #32h, r2 ; '2'
  FFF56F6C  5B33              movu.b  r3, r3
  FFF56F6E  05EB42FC          bsr.a   sub_FFF1B259  ; XREF OUT: 0xFFF1B259:sub_FFF1B259
  FFF56F72  6011              sub     #1, r1
  FFF56F74  5B12              movu.b  r1, r2
  FFF56F76  FB12FBF60000      mov.l   #byte_F6FB, r1  ; XREF OUT: 0x0000F6FB:byte_F6FB
  FFF56F7C  050D3BFC          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF56F80  5B11              movu.b  r1, r1
  FFF56F82  02                rts
