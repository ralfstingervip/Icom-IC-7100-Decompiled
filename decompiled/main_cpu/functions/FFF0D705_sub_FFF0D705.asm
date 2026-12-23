; ============================================================================
; Function: sub_FFF0D705
; Address:  0xFFF0D705 - 0xFFF0D71F (size=26 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0D4F6 (sub_FFF0D4CA) [Code_Near_Jump]
;   <- 0xFFF1C7B4 (sub_FFF1C774) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
; ============================================================================

sub_FFF0D705:
  ; XREF IN: 0xFFF0D4F6(Code_Near_Jump), 0xFFF1C7B4(Code_Near_Call)
  FFF0D705  6040              sub     #4, sp
  FFF0D707  6605              mov.l   #0, r5
  FFF0D709  735185C301        add     #1C385h, r5, r1
  FFF0D70E  6604              mov.l   #0, r4
  FFF0D710  F80402            mov.b   #2, 4+var_4[sp]
  FFF0D713  EF02              mov.l   sp, r2
  FFF0D715  4341              sub     r4, r1
  FFF0D717  6613              mov.l   #1, r3
  FFF0D719  05349E00          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF0D71D  6701              rtsd    #1
