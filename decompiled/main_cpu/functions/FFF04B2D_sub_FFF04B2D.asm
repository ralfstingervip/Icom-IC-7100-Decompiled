; ============================================================================
; Function: sub_FFF04B2D
; Address:  0xFFF04B2D - 0xFFF04B41 (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF106DA (sub_FFF104E2) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF04812 (sub_FFF04812) [Code_Near_Call]
; ============================================================================

sub_FFF04B2D:
  ; XREF IN: 0xFFF106DA(Code_Near_Call)
  FFF04B2D  FB52202C0000      mov.l   #byte_2C20, r5  ; XREF OUT: 0x00002C20:byte_2C20
  FFF04B33  5851              movu.b  [r5], r1
  FFF04B35  39DDFC            bsr.w   sub_FFF04812  ; XREF OUT: 0xFFF04812:sub_FFF04812
  FFF04B38  FB52202C0000      mov.l   #byte_2C20, r5  ; XREF OUT: 0x00002C20:byte_2C20
  FFF04B3E  8059              mov.b   r1, 1[r5]
  FFF04B40  02                rts
