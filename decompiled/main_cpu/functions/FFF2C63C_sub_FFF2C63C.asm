; ============================================================================
; Function: sub_FFF2C63C
; Address:  0xFFF2C63C - 0xFFF2C64A (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38E41 (sub_FFF38E3D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2C5E3 (sub_FFF2C5E3) [Code_Near_Jump]
; ============================================================================

sub_FFF2C63C:
  ; XREF IN: 0xFFF38E41(Code_Near_Call)
  FFF2C63C  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF2C642  5C45              movu.w  [r4], r5
  FFF2C644  6602              mov.l   #0, r2
  FFF2C646  5B51              movu.b  r5, r1
  FFF2C648  2E9B              bra.b   sub_FFF2C5E3  ; XREF OUT: 0xFFF2C5E3:sub_FFF2C5E3
