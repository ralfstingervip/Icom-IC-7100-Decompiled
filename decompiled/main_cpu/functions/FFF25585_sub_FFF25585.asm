; ============================================================================
; Function: sub_FFF25585
; Address:  0xFFF25585 - 0xFFF255AC (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26618 (sub_FFF2652E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF25502 (sub_FFF25502) [Code_Near_Call]
; ============================================================================

sub_FFF25585:
  ; XREF IN: 0xFFF26618(Code_Near_Call)
  FFF25585  6040              sub     #4, sp
  FFF25587  EF0F              mov.l   sp, r15
  FFF25589  3979FF            bsr.w   sub_FFF25502  ; XREF OUT: 0xFFF25502:sub_FFF25502
  FFF2558C  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25592  F400              btst    #0, [sp].b
  FFF25594  FCED5255          bmgeu   #3, 55h[r5].b
  FFF25598  F401              btst    #1, [sp].b
  FFF2559A  FCF15255          bmgeu   #4, 55h[r5].b
  FFF2559E  F402              btst    #2, [sp].b
  FFF255A0  FCF55255          bmgeu   #5, 55h[r5].b
  FFF255A4  F403              btst    #3, [sp].b
  FFF255A6  FCF95255          bmgeu   #6, 55h[r5].b
  FFF255AA  6701              rtsd    #1
