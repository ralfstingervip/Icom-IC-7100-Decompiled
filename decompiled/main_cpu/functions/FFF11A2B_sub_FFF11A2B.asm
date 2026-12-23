; ============================================================================
; Function: sub_FFF11A2B
; Address:  0xFFF11A2B - 0xFFF11A3B (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BB96 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF122CA (sub_FFF122CA) [Code_Near_Jump]
; ============================================================================

sub_FFF11A2B:
  ; XREF IN: 0xFFF1BB96(Code_Near_Call)
  FFF11A2B  FB12362C0000      mov.l   #byte_2C36, r1  ; XREF OUT: 0x00002C36:byte_2C36
  FFF11A31  75438C            mov.l   #-74h, r3
  FFF11A34  6602              mov.l   #0, r2
  FFF11A36  7F88              sstr.b
  FFF11A38  389208            bra.w   sub_FFF122CA  ; XREF OUT: 0xFFF122CA:sub_FFF122CA
