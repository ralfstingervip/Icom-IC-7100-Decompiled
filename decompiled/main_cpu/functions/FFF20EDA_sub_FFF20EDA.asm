; ============================================================================
; Function: sub_FFF20EDA
; Address:  0xFFF20EDA - 0xFFF20F0B (size=49 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF20EDA:
  ; XREF IN: 0xFFF7F404(Data_Offset)
  FFF20EDA  7EA6              push.l  r6
  FFF20EDC  FB4220D90000      mov.l   #byte_D920, r4  ; XREF OUT: 0x0000D920:byte_D920
  FFF20EE2  5845              movu.b  [r4], r5
  FFF20EE4  6626              mov.l   #2, r6
  FFF20EE6  6115              cmp     #1, r5
  FFF20EE8  210F              bne.b   loc_FFF20EF7  ; XREF OUT: 0xFFF20EF7:loc_FFF20EF7
  FFF20EEA  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF20EF0  F054              bset    #4, [r5].b
  FFF20EF2  F84400            mov.b   #0, [r4]
  FFF20EF5  6616              mov.l   #1, r6
loc_FFF20EF7:
  ; XREF IN: 0xFFF20EE8(Code_Near_Jump)
  FFF20EF7  6602              mov.l   #0, r2
  FFF20EF9  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF20EFF  6614              mov.l   #1, r4
  FFF20F01  EF23              mov.l   r2, r3
  FFF20F03  394DDD            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF20F06  EF61              mov.l   r6, r1
  FFF20F08  3F6601            rtsd    #4, r6-r6
