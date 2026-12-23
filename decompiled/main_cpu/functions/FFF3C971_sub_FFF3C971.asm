; ============================================================================
; Function: sub_FFF3C971
; Address:  0xFFF3C971 - 0xFFF3C9A1 (size=48 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF5C68F (sub_FFF5C68F) [Code_Near_Call]
; ============================================================================

sub_FFF3C971:
  ; XREF IN: 0xFFF86DAC(Data_Offset)
  FFF3C971  7EA6              push.l  r6
  FFF3C973  EF16              mov.l   r1, r6
  FFF3C975  05C18401          bsr.a   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF3C979  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3C97F  594597            movu.b  97h[r4], r5
  FFF3C982  6105              cmp     #0, r5
  FFF3C984  200D              beq.b   loc_FFF3C991  ; XREF OUT: 0xFFF3C991:loc_FFF3C991
  FFF3C986  6101              cmp     #0, r1
  FFF3C988  2111              bne.b   loc_FFF3C999  ; XREF OUT: 0xFFF3C999:loc_FFF3C999
  FFF3C98A  0505FD01          bsr.a   sub_FFF5C68F  ; XREF OUT: 0xFFF5C68F:sub_FFF5C68F
  FFF3C98E  6101              cmp     #0, r1
  FFF3C990  19                bne.s   loc_FFF3C999  ; XREF OUT: 0xFFF3C999:loc_FFF3C999
loc_FFF3C991:
  ; XREF IN: 0xFFF3C984(Code_Near_Jump)
  FFF3C991  F86402            mov.b   #2, [r6]
  FFF3C994  6611              mov.l   #1, r1
  FFF3C996  3F6601            rtsd    #4, r6-r6
loc_FFF3C999:
  ; XREF IN: 0xFFF3C988(Code_Near_Jump), 0xFFF3C990(Code_Near_Jump)
  FFF3C999  F86401            mov.b   #1, [r6]
  FFF3C99C  6601              mov.l   #0, r1
  FFF3C99E  3F6601            rtsd    #4, r6-r6
