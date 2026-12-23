; ============================================================================
; Function: sub_FFF42614
; Address:  0xFFF42614 - 0xFFF42629 (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD5B (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF04E33 (sub_FFF04E33) [Code_Near_Jump]
; ============================================================================

sub_FFF42614:
  ; XREF IN: 0xFFF1BD5B(Code_Near_Call)
  FFF42614  FB4213890000      mov.l   #byte_8913, r4  ; XREF OUT: 0x00008913:byte_8913
  FFF4261A  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF42620  F84400            mov.b   #0, [r4]
  FFF42623  F05F              bclr    #7, [r5].b
  FFF42625  040E28FC          bra.a   sub_FFF04E33  ; XREF OUT: 0xFFF04E33:sub_FFF04E33
