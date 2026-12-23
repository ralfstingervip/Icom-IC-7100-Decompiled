; ============================================================================
; Function: sub_FFF23881
; Address:  0xFFF23881 - 0xFFF238A3 (size=34 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF238F8 (sub_FFF238F8) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23881:
  ; XREF IN: 0xFFF7F5A4(Data_Offset)
  FFF23881  397700            bsr.w   sub_FFF238F8  ; XREF OUT: 0xFFF238F8:sub_FFF238F8
  FFF23884  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF2388A  5845              movu.b  [r4], r5
  FFF2388C  755530            cmp     #30h, r5 ; '0'
  FFF2388F  2111              bne.b   loc_FFF238A0  ; XREF OUT: 0xFFF238A0:loc_FFF238A0
  FFF23891  6602              mov.l   #0, r2
  FFF23893  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF23899  6614              mov.l   #1, r4
  FFF2389B  EF23              mov.l   r2, r3
  FFF2389D  39B3B3            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF238A0:
  ; XREF IN: 0xFFF2388F(Code_Near_Jump)
  FFF238A0  6621              mov.l   #2, r1
  FFF238A2  02                rts
