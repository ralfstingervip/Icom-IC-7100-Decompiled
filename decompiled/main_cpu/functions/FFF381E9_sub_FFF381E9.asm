; ============================================================================
; Function: sub_FFF381E9
; Address:  0xFFF381E9 - 0xFFF381F7 (size=14 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4B9FF (sub_FFF4B9FF) [Code_Near_Jump]
; ============================================================================

sub_FFF381E9:
  ; XREF IN: 0xFFF38213(Data_Offset)
  FFF381E9  FB52AC070000      mov.l   #byte_7AC, r5  ; XREF OUT: 0x000007AC:byte_7AC
  FFF381EF  B0D9              movu.b  3[r5], r1
  FFF381F1  6612              mov.l   #1, r2
  FFF381F3  040C3801          bra.a   sub_FFF4B9FF  ; XREF OUT: 0xFFF4B9FF:sub_FFF4B9FF
