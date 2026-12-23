; ============================================================================
; Function: sub_FFF4F46F
; Address:  0xFFF4F46F - 0xFFF4F482 (size=67 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF54E87 (sub_FFF54E64) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF4F46F..0xFFF4F482 ---
sub_FFF4F46F:
  ; XREF IN: 0xFFF54E87(Code_Near_Call)
  FFF4F46F  EF15              mov.l   r1, r5
  FFF4F471  EF23              mov.l   r2, r3
  FFF4F473  FB12D2E70000      mov.l   #byte_E7D2, r1  ; XREF OUT: 0x0000E7D2:byte_E7D2
  FFF4F479  7544C8            mov.l   #-38h, r4
  FFF4F47C  EF52              mov.l   r5, r2
  FFF4F47E  5B33              movu.b  r3, r3
  FFF4F480  2EBF              bra.b   loc_FFF4F43F  ; XREF OUT: 0xFFF4F43F:loc_FFF4F43F
; --- Chunk 0xFFF4F43F..0xFFF4F46F ---
loc_FFF4F43F:
  ; XREF IN: 0xFFF4F480(Code_Near_Jump)
  FFF4F43F  7EA6              push.l  r6
  FFF4F441  EF2F              mov.l   r2, r15
  FFF4F443  EF16              mov.l   r1, r6
  FFF4F445  5912C8            movu.b  0C8h[r1], r2
  FFF4F448  6014              sub     #1, r4
  FFF4F44A  6601              mov.l   #0, r1
  FFF4F44C  5B44              movu.b  r4, r4
  FFF4F44E  5B33              movu.b  r3, r3
  FFF4F450  2E15              bra.b   loc_FFF4F465  ; XREF OUT: 0xFFF4F465:loc_FFF4F465
loc_FFF4F452:
  ; XREF IN: 0xFFF4F467(Code_Near_Jump)
  FFF4F452  58F5              movu.b  [r15], r5
  FFF4F454  FE0265            mov.b   r5, [r2, r6]
  FFF4F457  6212              add     #1, r2
  FFF4F459  5B22              movu.b  r2, r2
  FFF4F45B  4742              cmp     r4, r2
  FFF4F45D  2B04              ble.b   loc_FFF4F461  ; XREF OUT: 0xFFF4F461:loc_FFF4F461
  FFF4F45F  6602              mov.l   #0, r2
loc_FFF4F461:
  ; XREF IN: 0xFFF4F45D(Code_Near_Jump)
  FFF4F461  6211              add     #1, r1
  FFF4F463  621F              add     #1, r15
loc_FFF4F465:
  ; XREF IN: 0xFFF4F450(Code_Near_Jump)
  FFF4F465  4731              cmp     r3, r1
  FFF4F467  29EB              blt.b   loc_FFF4F452  ; XREF OUT: 0xFFF4F452:loc_FFF4F452
  FFF4F469  C762C8            mov.b   r2, 0C8h[r6]
  FFF4F46C  3F6601            rtsd    #4, r6-r6
