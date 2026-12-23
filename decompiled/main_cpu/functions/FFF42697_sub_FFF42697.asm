; ============================================================================
; Function: sub_FFF42697
; Address:  0xFFF42697 - 0xFFF426A9 (size=18 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD57 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4296E (sub_FFF42956) [Code_Near_Call]
; ============================================================================

sub_FFF42697:
  ; XREF IN: 0xFFF1BD57(Code_Near_Call)
  FFF42697  39D702            bsr.w   loc_FFF4296E  ; XREF OUT: 0xFFF4296E:loc_FFF4296E
  FFF4269A  FB4292DA0000      mov.l   #byte_DA92, r4  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF426A0  5845              movu.b  [r4], r5
  FFF426A2  6455              and     #5, r5
  FFF426A4  C345              mov.b   r5, [r4]
  FFF426A6  F040              bset    #0, [r4].b
  FFF426A8  02                rts
