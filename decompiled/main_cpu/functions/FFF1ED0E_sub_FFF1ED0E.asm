; ============================================================================
; Function: sub_FFF1ED0E
; Address:  0xFFF1ED0E - 0xFFF1ED2D (size=31 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1ED0E:
  ; XREF IN: 0xFFF2123D(Data_Offset), 0xFFF7F214(Data_Offset)
  FFF1ED0E  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1ED14  5845              movu.b  [r4], r5
  FFF1ED16  755530            cmp     #30h, r5 ; '0'
  FFF1ED19  2111              bne.b   loc_FFF1ED2A  ; XREF OUT: 0xFFF1ED2A:loc_FFF1ED2A
  FFF1ED1B  6602              mov.l   #0, r2
  FFF1ED1D  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1ED23  6614              mov.l   #1, r4
  FFF1ED25  EF23              mov.l   r2, r3
  FFF1ED27  3929FF            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF1ED2A:
  ; XREF IN: 0xFFF1ED19(Code_Near_Jump)
  FFF1ED2A  6621              mov.l   #2, r1
  FFF1ED2C  02                rts
