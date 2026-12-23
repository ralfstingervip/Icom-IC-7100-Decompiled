; ============================================================================
; Function: sub_FFF23553
; Address:  0xFFF23553 - 0xFFF23576 (size=35 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF17D3C (sub_FFF17D3C) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23553:
  ; XREF IN: 0xFFF7F904(Data_Offset)
  FFF23553  05E947FF          bsr.a   sub_FFF17D3C  ; XREF OUT: 0xFFF17D3C:sub_FFF17D3C
  FFF23557  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF2355D  5845              movu.b  [r4], r5
  FFF2355F  755530            cmp     #30h, r5 ; '0'
  FFF23562  2111              bne.b   loc_FFF23573  ; XREF OUT: 0xFFF23573:loc_FFF23573
  FFF23564  6602              mov.l   #0, r2
  FFF23566  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF2356C  6614              mov.l   #1, r4
  FFF2356E  EF23              mov.l   r2, r3
  FFF23570  39E0B6            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF23573:
  ; XREF IN: 0xFFF23562(Code_Near_Jump)
  FFF23573  6641              mov.l   #4, r1
  FFF23575  02                rts
