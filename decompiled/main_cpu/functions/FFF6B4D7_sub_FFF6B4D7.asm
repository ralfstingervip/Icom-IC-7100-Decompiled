; ============================================================================
; Function: sub_FFF6B4D7
; Address:  0xFFF6B4D7 - 0xFFF6B502 (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2BB79 (sub_FFF2B8AD) [Code_Near_Call]
; ============================================================================

sub_FFF6B4D7:
  ; XREF IN: 0xFFF2BB79(Code_Near_Call)
  FFF6B4D7  FB320C210000      mov.l   #byte_210C, r3  ; XREF OUT: 0x0000210C:byte_210C
  FFF6B4DD  EC34              mov.l   [r3], r4
  FFF6B4DF  6104              cmp     #0, r4
  FFF6B4E1  2B20              ble.b   loc_FFF6B501  ; XREF OUT: 0xFFF6B501:loc_FFF6B501
  FFF6B4E3  FB32581C0100      mov.l   #byte_11C58, r3  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B4E9  5834              movu.b  [r3], r4
  FFF6B4EB  755411            cmp     #11h, r4
  FFF6B4EE  2013              beq.b   loc_FFF6B501  ; XREF OUT: 0xFFF6B501:loc_FFF6B501
  FFF6B4F0  5F25              movu.w  r2, r5
  FFF6B4F2  FB4284220000      mov.l   #byte_2284, r4  ; XREF OUT: 0x00002284:byte_2284
  FFF6B4F8  6A25              shar    #2, r5
  FFF6B4FA  904D              mov.w   r5, 2[r4]
  FFF6B4FC  D341              mov.w   r1, [r4]
  FFF6B4FE  F14708            bset    #7, 8[r4].b
loc_FFF6B501:
  ; XREF IN: 0xFFF6B4E1(Code_Near_Jump), 0xFFF6B4EE(Code_Near_Jump)
  FFF6B501  02                rts
