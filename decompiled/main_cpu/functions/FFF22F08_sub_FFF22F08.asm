; ============================================================================
; Function: sub_FFF22F08
; Address:  0xFFF22F08 - 0xFFF22F2B (size=35 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22F08:
  ; XREF IN: 0xFFF7F5FC(Data_Offset)
  FFF22F08  05EE5904          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF22F0C  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF22F12  5845              movu.b  [r4], r5
  FFF22F14  755530            cmp     #30h, r5 ; '0'
  FFF22F17  2111              bne.b   loc_FFF22F28  ; XREF OUT: 0xFFF22F28:loc_FFF22F28
  FFF22F19  6602              mov.l   #0, r2
  FFF22F1B  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF22F21  6614              mov.l   #1, r4
  FFF22F23  EF23              mov.l   r2, r3
  FFF22F25  392BBD            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF22F28:
  ; XREF IN: 0xFFF22F17(Code_Near_Jump)
  FFF22F28  6641              mov.l   #4, r1
  FFF22F2A  02                rts
