; ============================================================================
; Function: sub_FFF20F0B
; Address:  0xFFF20F0B - 0xFFF20F3B (size=48 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF20F0B:
  ; XREF IN: 0xFFF7F40C(Data_Offset)
  FFF20F0B  7EA6              push.l  r6
  FFF20F0D  FB4220D90000      mov.l   #byte_D920, r4  ; XREF OUT: 0x0000D920:byte_D920
  FFF20F13  5845              movu.b  [r4], r5
  FFF20F15  6626              mov.l   #2, r6
  FFF20F17  6105              cmp     #0, r5
  FFF20F19  210E              bne.b   loc_FFF20F27  ; XREF OUT: 0xFFF20F27:loc_FFF20F27
  FFF20F1B  6616              mov.l   #1, r6
  FFF20F1D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF20F23  C346              mov.b   r6, [r4]
  FFF20F25  F054              bset    #4, [r5].b
loc_FFF20F27:
  ; XREF IN: 0xFFF20F19(Code_Near_Jump)
  FFF20F27  6602              mov.l   #0, r2
  FFF20F29  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF20F2F  6614              mov.l   #1, r4
  FFF20F31  EF23              mov.l   r2, r3
  FFF20F33  391DDD            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF20F36  EF61              mov.l   r6, r1
  FFF20F38  3F6601            rtsd    #4, r6-r6
