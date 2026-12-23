; ============================================================================
; Function: sub_FFF56F36
; Address:  0xFFF56F36 - 0xFFF56F61 (size=43 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF56625 (sub_FFF565B0) [Code_Near_Call]
;   <- 0xFFF56C4A (sub_FFF56BF2) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1B259 (sub_FFF1B259) [Code_Near_Call]
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Jump]
; ============================================================================

sub_FFF56F36:
  ; XREF IN: 0xFFF56625(Code_Near_Call), 0xFFF56C4A(Code_Near_Call)
  FFF56F36  7EA6              push.l  r6
  FFF56F38  EF23              mov.l   r2, r3
  FFF56F3A  EF16              mov.l   r1, r6
  FFF56F3C  FB12C9F60000      mov.l   #byte_F6C9, r1  ; XREF OUT: 0x0000F6C9:byte_F6C9
  FFF56F42  754232            mov.l   #32h, r2 ; '2'
  FFF56F45  5B33              movu.b  r3, r3
  FFF56F47  051243FC          bsr.a   sub_FFF1B259  ; XREF OUT: 0xFFF1B259:sub_FFF1B259
  FFF56F4B  6011              sub     #1, r1
  FFF56F4D  5B15              movu.b  r1, r5
  FFF56F4F  FB226BF50000      mov.l   #byte_F56B, r2  ; XREF OUT: 0x0000F56B:byte_F56B
  FFF56F55  6375              mul     #7, r5
  FFF56F57  4B52              add     r5, r2
  FFF56F59  EF61              mov.l   r6, r1
  FFF56F5B  7EB6              pop     r6
  FFF56F5D  04100C00          bra.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
