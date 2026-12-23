; ============================================================================
; Function: sub_FFF23026
; Address:  0xFFF23026 - 0xFFF2305E (size=56 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23026:
  ; XREF IN: 0xFFF7F51C(Data_Offset)
  FFF23026  7EA6              push.l  r6
  FFF23028  FB42E08C0000      mov.l   #byte_8CE0, r4  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF2302E  B04D              movu.b  1[r4], r5
  FFF23030  6626              mov.l   #2, r6
  FFF23032  6105              cmp     #0, r5
  FFF23034  2116              bne.b   loc_FFF2304A  ; XREF OUT: 0xFFF2304A:loc_FFF2304A
  FFF23036  FB225E30F2FF      mov.l   #sub_FFF2305E, r2  ; XREF OUT: 0xFFF2305E:sub_FFF2305E
  FFF2303C  6604              mov.l   #0, r4
  FFF2303E  754325            mov.l   #25h, r3 ; '%'
  FFF23041  EF21              mov.l   r2, r1
  FFF23043  390DBC            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23046  6616              mov.l   #1, r6
  FFF23048  2E11              bra.b   loc_FFF23059  ; XREF OUT: 0xFFF23059:loc_FFF23059
loc_FFF2304A:
  ; XREF IN: 0xFFF23034(Code_Near_Jump)
  FFF2304A  6602              mov.l   #0, r2
  FFF2304C  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF23052  6614              mov.l   #1, r4
  FFF23054  EF23              mov.l   r2, r3
  FFF23056  39FABB            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF23059:
  ; XREF IN: 0xFFF23048(Code_Near_Jump)
  FFF23059  EF61              mov.l   r6, r1
  FFF2305B  3F6601            rtsd    #4, r6-r6
