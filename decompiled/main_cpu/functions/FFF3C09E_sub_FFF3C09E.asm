; ============================================================================
; Function: sub_FFF3C09E
; Address:  0xFFF3C09E - 0xFFF3C0CE (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BFEF (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF3C09E:
  ; XREF IN: 0xFFF1BFEF(Code_Near_Call)
  FFF3C09E  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C0A4  71350F            add     #0Fh, r3, r5
  FFF3C0A7  5C54              movu.w  [r5], r4
  FFF3C0A9  FB52A8360000      mov.l   #byte_36A8, r5  ; XREF OUT: 0x000036A8:byte_36A8
  FFF3C0AF  5B11              movu.b  r1, r1
  FFF3C0B1  905C              mov.w   r4, 2[r5]
  FFF3C0B3  6101              cmp     #0, r1
  FFF3C0B5  210F              bne.b   loc_FFF3C0C4  ; XREF OUT: 0xFFF3C0C4:loc_FFF3C0C4
  FFF3C0B7  B93D              movu.w  0Ah[r3], r5
  FFF3C0B9  755524            cmp     #24h, r5 ; '$'
  FFF3C0BC  2B08              ble.b   loc_FFF3C0C4  ; XREF OUT: 0xFFF3C0C4:loc_FFF3C0C4
  FFF3C0BE  913C              mov.w   r4, 0Ah[r3]
  FFF3C0C0  F9342500          mov.b   #0, 25h[r3]
loc_FFF3C0C4:
  ; XREF IN: 0xFFF3C0B5(Code_Near_Jump), 0xFFF3C0BC(Code_Near_Jump)
  FFF3C0C4  FB4221D90000      mov.l   #byte_D921, r4  ; XREF OUT: 0x0000D921:byte_D921
  FFF3C0CA  F84400            mov.b   #0, [r4]
  FFF3C0CD  02                rts
