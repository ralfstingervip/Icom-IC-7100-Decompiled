; ============================================================================
; Function: sub_FFF1F0E6
; Address:  0xFFF1F0E6 - 0xFFF1F0FD (size=23 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF08712 (sub_FFF086D5) [Code_Near_Call]
;   <- 0xFFF1F0C7 (sub_FFF1F09B) [Code_Near_Call]
;   <- 0xFFF235D7 (sub_FFF235A6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF04BFE (sub_FFF04BFE) [Code_Near_Call]
; ============================================================================

sub_FFF1F0E6:
  ; XREF IN: 0xFFF08712(Code_Near_Call), 0xFFF1F0C7(Code_Near_Call), 0xFFF235D7(Code_Near_Call)
  FFF1F0E6  FB52FFD50000      mov.l   #byte_D5FF, r5  ; XREF OUT: 0x0000D5FF:byte_D5FF
  FFF1F0EC  C351              mov.b   r1, [r5]
  FFF1F0EE  05105BFE          bsr.a   sub_FFF04BFE  ; XREF OUT: 0xFFF04BFE:sub_FFF04BFE
  FFF1F0F2  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1F0F8  F056              bset    #6, [r5].b
  FFF1F0FA  F054              bset    #4, [r5].b
  FFF1F0FC  02                rts
