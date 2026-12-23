; ============================================================================
; Function: sub_FFF6B6E0
; Address:  0xFFF6B6E0 - 0xFFF6B70A (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2BB9D (sub_FFF2B8AD) [Code_Near_Call]
; ============================================================================

sub_FFF6B6E0:
  ; XREF IN: 0xFFF2BB9D(Code_Near_Call)
  FFF6B6E0  FB3210210000      mov.l   #byte_2110, r3  ; XREF OUT: 0x00002110:byte_2110
  FFF6B6E6  EC34              mov.l   [r3], r4
  FFF6B6E8  6104              cmp     #0, r4
  FFF6B6EA  2B1F              ble.b   loc_FFF6B709  ; XREF OUT: 0xFFF6B709:loc_FFF6B709
  FFF6B6EC  FB32581C0100      mov.l   #byte_11C58, r3  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B6F2  5834              movu.b  [r3], r4
  FFF6B6F4  6124              cmp     #2, r4
  FFF6B6F6  2013              beq.b   loc_FFF6B709  ; XREF OUT: 0xFFF6B709:loc_FFF6B709
  FFF6B6F8  5F25              movu.w  r2, r5
  FFF6B6FA  FB4284220000      mov.l   #byte_2284, r4  ; XREF OUT: 0x00002284:byte_2284
  FFF6B700  6A25              shar    #2, r5
  FFF6B702  90CD              mov.w   r5, 6[r4]
  FFF6B704  F14778            bset    #7, 78h[r4].b
  FFF6B707  90C1              mov.w   r1, 4[r4]
loc_FFF6B709:
  ; XREF IN: 0xFFF6B6EA(Code_Near_Jump), 0xFFF6B6F6(Code_Near_Jump)
  FFF6B709  02                rts
