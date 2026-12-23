; ============================================================================
; Function: sub_FFF05483
; Address:  0xFFF05483 - 0xFFF05499 (size=22 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0567F (sub_FFF05600) [Code_Near_Call]
;   <- 0xFFF05689 (sub_FFF05600) [Code_Near_Call]
;   <- 0xFFF1C345 (sub_FFF1C305) [Code_Near_Call]
;   <- 0xFFF1C78C (sub_FFF1C774) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Jump]
; ============================================================================

sub_FFF05483:
  ; XREF IN: 0xFFF0567F(Code_Near_Call), 0xFFF05689(Code_Near_Call), 0xFFF1C345(Code_Near_Call), 0xFFF1C78C(Code_Near_Call)
  FFF05483  6605              mov.l   #0, r5
  FFF05485  73515FB600        add     #0B65Fh, r5, r1
  FFF0548A  FB2252890000      mov.l   #byte_8952, r2  ; XREF OUT: 0x00008952:byte_8952
  FFF05490  4351              sub     r5, r1
  FFF05492  75436C            mov.l   #6Ch, r3 ; 'l'
  FFF05495  04B82001          bra.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
