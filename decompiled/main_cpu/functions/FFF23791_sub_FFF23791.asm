; ============================================================================
; Function: sub_FFF23791
; Address:  0xFFF23791 - 0xFFF237C0 (size=47 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF23791:
  ; XREF IN: 0xFFF7F674(Data_Offset)
  FFF23791  FB4262340000      mov.l   #byte_3462, r4  ; XREF OUT: 0x00003462:byte_3462
  FFF23797  5845              movu.b  [r4], r5
  FFF23799  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF2379F  6115              cmp     #1, r5
  FFF237A1  2113              bne.b   loc_FFF237B4  ; XREF OUT: 0xFFF237B4:loc_FFF237B4
  FFF237A3  FB22C037F2FF      mov.l   #sub_FFF237C0, r2  ; XREF OUT: 0xFFF237C0:sub_FFF237C0
  FFF237A9  6604              mov.l   #0, r4
  FFF237AB  7543C8            mov.l   #-38h, r3
  FFF237AE  39A2B4            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF237B1  6611              mov.l   #1, r1
  FFF237B3  02                rts
loc_FFF237B4:
  ; XREF IN: 0xFFF237A1(Code_Near_Jump)
  FFF237B4  6602              mov.l   #0, r2
  FFF237B6  6614              mov.l   #1, r4
  FFF237B8  EF23              mov.l   r2, r3
  FFF237BA  3996B4            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF237BD  6621              mov.l   #2, r1
  FFF237BF  02                rts
