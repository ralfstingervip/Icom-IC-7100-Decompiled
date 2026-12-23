; ============================================================================
; Function: sub_FFF231CF
; Address:  0xFFF231CF - 0xFFF23204 (size=53 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF231CF:
  ; XREF IN: 0xFFF7F52C(Data_Offset)
  FFF231CF  7EA6              push.l  r6
  FFF231D1  FB42E08C0000      mov.l   #byte_8CE0, r4  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF231D7  B04D              movu.b  1[r4], r5
  FFF231D9  6626              mov.l   #2, r6
  FFF231DB  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF231E1  6105              cmp     #0, r5
  FFF231E3  2113              bne.b   loc_FFF231F6  ; XREF OUT: 0xFFF231F6:loc_FFF231F6
  FFF231E5  FB220432F2FF      mov.l   #sub_FFF23204, r2  ; XREF OUT: 0xFFF23204:sub_FFF23204
  FFF231EB  6604              mov.l   #0, r4
  FFF231ED  7543C8            mov.l   #-38h, r3
  FFF231F0  3960BA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF231F3  6616              mov.l   #1, r6
  FFF231F5  0A                bra.s   loc_FFF231FF  ; XREF OUT: 0xFFF231FF:loc_FFF231FF
loc_FFF231F6:
  ; XREF IN: 0xFFF231E3(Code_Near_Jump)
  FFF231F6  6602              mov.l   #0, r2
  FFF231F8  6614              mov.l   #1, r4
  FFF231FA  EF23              mov.l   r2, r3
  FFF231FC  3954BA            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF231FF:
  ; XREF IN: 0xFFF231F5(Code_Near_Jump)
  FFF231FF  EF61              mov.l   r6, r1
  FFF23201  3F6601            rtsd    #4, r6-r6
