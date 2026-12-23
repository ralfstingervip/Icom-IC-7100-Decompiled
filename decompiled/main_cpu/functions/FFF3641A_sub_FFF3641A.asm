; ============================================================================
; Function: sub_FFF3641A
; Address:  0xFFF3641A - 0xFFF3642E (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF36301 (sub_FFF362FF) [Code_Near_Call]
; ============================================================================

sub_FFF3641A:
  ; XREF IN: 0xFFF36301(Code_Near_Call)
  FFF3641A  6040              sub     #4, sp
  FFF3641C  FB52CAB10000      mov.l   #byte_B1CA, r5  ; XREF OUT: 0x0000B1CA:byte_B1CA
  FFF36422  C050              mov.b   [r5], 4+var_4[sp]
  FFF36424  F007              bset    #7, [sp].b
  FFF36426  F00E              bclr    #6, [sp].b
  FFF36428  F00D              bclr    #5, [sp].b
  FFF3642A  C005              mov.b   4+var_4[sp], [r5]
  FFF3642C  6701              rtsd    #1
