; ============================================================================
; Function: sub_FFF21795
; Address:  0xFFF21795 - 0xFFF217A8 (size=19 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF21440 (sub_FFF213F4) [Code_Near_Call]
;   <- 0xFFF2175F (sub_FFF21736) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF10BE0 (sub_FFF10BE0) [Code_Near_Call]
; ============================================================================

sub_FFF21795:
  ; XREF IN: 0xFFF21440(Code_Near_Call), 0xFFF2175F(Code_Near_Jump)
  FFF21795  6601              mov.l   #0, r1
  FFF21797  0549F4FE          bsr.a   sub_FFF10BE0  ; XREF OUT: 0xFFF10BE0:sub_FFF10BE0
  FFF2179B  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF217A1  F057              bset    #7, [r5].b
  FFF217A3  F054              bset    #4, [r5].b
  FFF217A5  6631              mov.l   #3, r1
  FFF217A7  02                rts
