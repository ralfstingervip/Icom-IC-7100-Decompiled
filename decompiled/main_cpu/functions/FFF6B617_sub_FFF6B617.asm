; ============================================================================
; Function: sub_FFF6B617
; Address:  0xFFF6B617 - 0xFFF6B630 (size=25 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF2B564 (sub_FFF2B535) [Code_Near_Call]
;   <- 0xFFF2B5AC (sub_FFF2B535) [Code_Near_Call]
;   <- 0xFFF2B919 (sub_FFF2B8AD) [Code_Near_Call]
;   <- 0xFFF2F118 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF3B18C (sub_FFF3B164) [Code_Near_Call]
;   <- 0xFFF3B231 (sub_FFF3B1FD) [Code_Near_Call]
;   <- 0xFFF68DB5 (sub_FFF68CE0) [Code_Near_Call]
; ============================================================================

sub_FFF6B617:
  ; XREF IN: 0xFFF2B564(Code_Near_Call), 0xFFF2B5AC(Code_Near_Call), 0xFFF2B919(Code_Near_Call), 0xFFF2F118(Code_Near_Call), 0xFFF3B18C(Code_Near_Call), 0xFFF3B231(Code_Near_Call), 0xFFF68DB5(Code_Near_Call)
  FFF6B617  FB4210210000      mov.l   #byte_2110, r4  ; XREF OUT: 0x00002110:byte_2110
  FFF6B61D  EC45              mov.l   [r4], r5
  FFF6B61F  6601              mov.l   #0, r1
  FFF6B621  6105              cmp     #0, r5
  FFF6B623  290A              blt.b   loc_FFF6B62D  ; XREF OUT: 0xFFF6B62D:loc_FFF6B62D
  FFF6B625  FD7C55FFFF00      min     #0FFFFh, r5
  FFF6B62B  EF51              mov.l   r5, r1
loc_FFF6B62D:
  ; XREF IN: 0xFFF6B623(Code_Near_Jump)
  FFF6B62D  5F11              movu.w  r1, r1
  FFF6B62F  02                rts
