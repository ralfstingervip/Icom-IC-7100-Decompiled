; ============================================================================
; Function: sub_FFF1F036
; Address:  0xFFF1F036 - 0xFFF1F04E (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1EFEE (sub_FFF1EFDD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF366E3 (sub_FFF366E3) [Code_Near_Call]
; ============================================================================

sub_FFF1F036:
  ; XREF IN: 0xFFF1EFEE(Code_Near_Call), 0xFFF1EFF3(Data_Offset)
  FFF1F036  FB5200D60000      mov.l   #byte_D600, r5  ; XREF OUT: 0x0000D600:byte_D600
  FFF1F03C  F455              btst    #5, [r5].b
  FFF1F03E  FCDB52            scgeu.l r5
  FFF1F041  FD74D501          xor     #1, r5
  FFF1F045  EF51              mov.l   r5, r1
  FFF1F047  059C7601          bsr.a   sub_FFF366E3  ; XREF OUT: 0xFFF366E3:sub_FFF366E3
  FFF1F04B  6641              mov.l   #4, r1
  FFF1F04D  02                rts
