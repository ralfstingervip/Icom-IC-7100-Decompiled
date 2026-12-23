; ============================================================================
; Function: sub_FFF6ABEB
; Address:  0xFFF6ABEB - 0xFFF6AC12 (size=39 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF6B365 (sub_FFF6B365) [Code_Near_Call]
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
; ============================================================================

sub_FFF6ABEB:
  ; XREF IN: 0xFFF7FBE0(Data_Offset)
  FFF6ABEB  7EA6              push.l  r6
  FFF6ABED  F81402            mov.b   #2, [r1]
  FFF6ABF0  FB420C210000      mov.l   #byte_210C, r4  ; XREF OUT: 0x0000210C:byte_210C
  FFF6ABF6  EC45              mov.l   [r4], r5
  FFF6ABF8  EF16              mov.l   r1, r6
  FFF6ABFA  6105              cmp     #0, r5
  FFF6ABFC  2B11              ble.b   loc_FFF6AC0D  ; XREF OUT: 0xFFF6AC0D:loc_FFF6AC0D
  FFF6ABFE  754114            mov.l   #14h, r1
  FFF6AC01  396407            bsr.w   sub_FFF6B365  ; XREF OUT: 0xFFF6B365:sub_FFF6B365
  FFF6AC04  39BC07            bsr.w   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF6AC07  6101              cmp     #0, r1
  FFF6AC09  1C                bne.s   loc_FFF6AC0D  ; XREF OUT: 0xFFF6AC0D:loc_FFF6AC0D
  FFF6AC0A  F86401            mov.b   #1, [r6]
loc_FFF6AC0D:
  ; XREF IN: 0xFFF6ABFC(Code_Near_Jump), 0xFFF6AC09(Code_Near_Jump)
  FFF6AC0D  6601              mov.l   #0, r1
  FFF6AC0F  3F6601            rtsd    #4, r6-r6
