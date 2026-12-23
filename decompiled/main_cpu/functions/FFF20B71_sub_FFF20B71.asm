; ============================================================================
; Function: sub_FFF20B71
; Address:  0xFFF20B71 - 0xFFF20BAB (size=58 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF20B71:
  ; XREF IN: 0xFFF7F3B4(Data_Offset)
  FFF20B71  7EA6              push.l  r6
  FFF20B73  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF20B79  6616              mov.l   #1, r6
  FFF20B7B  F457              btst    #7, [r5].b
  FFF20B7D  2015              beq.b   loc_FFF20B92  ; XREF OUT: 0xFFF20B92:loc_FFF20B92
  FFF20B7F  6602              mov.l   #0, r2
  FFF20B81  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF20B87  6614              mov.l   #1, r4
  FFF20B89  EF23              mov.l   r2, r3
  FFF20B8B  39C5E0            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF20B8E  6626              mov.l   #2, r6
  FFF20B90  2E16              bra.b   loc_FFF20BA6  ; XREF OUT: 0xFFF20BA6:loc_FFF20BA6
loc_FFF20B92:
  ; XREF IN: 0xFFF20B7D(Code_Near_Jump)
  FFF20B92  FB22C20BF2FF      mov.l   #sub_FFF20BC2, r2  ; XREF OUT: 0xFFF20BC2:sub_FFF20BC2
  FFF20B98  FB12AB0BF2FF      mov.l   #sub_FFF20BAB, r1  ; XREF OUT: 0xFFF20BAB:sub_FFF20BAB
  FFF20B9E  6604              mov.l   #0, r4
  FFF20BA0  7543C8            mov.l   #-38h, r3
  FFF20BA3  39ADE0            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF20BA6:
  ; XREF IN: 0xFFF20B90(Code_Near_Jump)
  FFF20BA6  EF61              mov.l   r6, r1
  FFF20BA8  3F6601            rtsd    #4, r6-r6
