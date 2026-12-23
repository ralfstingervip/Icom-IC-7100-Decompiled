; ============================================================================
; Function: sub_FFF2CBB1
; Address:  0xFFF2CBB1 - 0xFFF2CBC6 (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2C38C (sub_FFF2C2D2) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF2CCBC (sub_FFF2CCBC) [Code_Near_Jump]
; ============================================================================

sub_FFF2CBB1:
  ; XREF IN: 0xFFF2C38C(Code_Near_Call)
  FFF2CBB1  EF14              mov.l   r1, r4
  FFF2CBB3  EF25              mov.l   r2, r5
  FFF2CBB5  EF32              mov.l   r3, r2
  FFF2CBB7  FB1252B10000      mov.l   #byte_B152, r1  ; XREF OUT: 0x0000B152:byte_B152
  FFF2CBBD  5B44              movu.b  r4, r4
  FFF2CBBF  5B53              movu.b  r5, r3
  FFF2CBC1  5B22              movu.b  r2, r2
  FFF2CBC3  38F900            bra.w   sub_FFF2CCBC  ; XREF OUT: 0xFFF2CCBC:sub_FFF2CCBC
