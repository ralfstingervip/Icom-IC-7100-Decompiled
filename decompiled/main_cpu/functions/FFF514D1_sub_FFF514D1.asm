; ============================================================================
; Function: sub_FFF514D1
; Address:  0xFFF514D1 - 0xFFF514F1 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B9DA (sub_FFF3B9DA) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF15617 (sub_FFF15617) [Code_Near_Call]
; ============================================================================

sub_FFF514D1:
  ; XREF IN: 0xFFF3B9DA(Code_Near_Jump)
  FFF514D1  FB522222F5FF      mov.l   #sub_FFF52222, r5  ; XREF OUT: 0xFFF52222:sub_FFF52222
  FFF514D7  7EA5              push.l  r5
  FFF514D9  6040              sub     #4, sp
  FFF514DB  F80400            mov.b   #0, 4+var_4[sp]
  FFF514DE  FB327A0D0000      mov.l   #byte_D7A, r3  ; XREF OUT: 0x00000D7A:byte_D7A
  FFF514E4  754410            mov.l   #10h, r4
  FFF514E7  6602              mov.l   #0, r2
  FFF514E9  6641              mov.l   #4, r1
  FFF514EB  052C41FC          bsr.a   sub_FFF15617  ; XREF OUT: 0xFFF15617:sub_FFF15617
  FFF514EF  6702              rtsd    #2
