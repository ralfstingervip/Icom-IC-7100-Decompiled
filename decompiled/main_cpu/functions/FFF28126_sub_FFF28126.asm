; ============================================================================
; Function: sub_FFF28126
; Address:  0xFFF28126 - 0xFFF28176 (size=80 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
; ============================================================================

sub_FFF28126:
  ; XREF IN: 0xFFF849E4(Data_Offset)
  FFF28126  7EA6              push.l  r6
  FFF28128  FB52988D0000      mov.l   #byte_8D98, r5  ; XREF OUT: 0x00008D98:byte_8D98
  FFF2812E  FB62A2B20000      mov.l   #byte_B2A2, r6  ; XREF OUT: 0x0000B2A2:byte_B2A2
  FFF28134  F457              btst    #7, [r5].b
  FFF28136  203D              beq.b   loc_FFF28173  ; XREF OUT: 0xFFF28173:loc_FFF28173
  FFF28138  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2813E  59453D            movu.b  3Dh[r4], r5
  FFF28141  6105              cmp     #0, r5
  FFF28143  2030              beq.b   loc_FFF28173  ; XREF OUT: 0xFFF28173:loc_FFF28173
  FFF28145  FB42968D0000      mov.l   #byte_8D96, r4  ; XREF OUT: 0x00008D96:byte_8D96
  FFF2814B  5845              movu.b  [r4], r5
  FFF2814D  FB32958D0000      mov.l   #byte_8D95, r3  ; XREF OUT: 0x00008D95:byte_8D95
  FFF28153  4035              sub     [r3], r5
  FFF28155  5B53              movu.b  r5, r3
  FFF28157  FB522C050000      mov.l   #byte_52C, r5  ; XREF OUT: 0x0000052C:byte_52C
  FFF2815D  EC52              mov.l   [r5], r2
  FFF2815F  3CE801            mov.b   #1, 18h[r6]
  FFF28162  EF61              mov.l   r6, r1
  FFF28164  7F8F              smovf
  FFF28166  EF61              mov.l   r6, r1
  FFF28168  66F4              mov.l   #0Fh, r4
  FFF2816A  754330            mov.l   #30h, r3 ; '0'
  FFF2816D  754218            mov.l   #18h, r2
  FFF28170  39E3FE            bsr.w   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
loc_FFF28173:
  ; XREF IN: 0xFFF28136(Code_Near_Jump), 0xFFF28143(Code_Near_Jump)
  FFF28173  3F6601            rtsd    #4, r6-r6
