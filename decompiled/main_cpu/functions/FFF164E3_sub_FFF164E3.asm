; ============================================================================
; Function: sub_FFF164E3
; Address:  0xFFF164E3 - 0xFFF164FB (size=24 bytes, chunks=1)
; ============================================================================

sub_FFF164E3:
  ; XREF IN: 0xFFF23EE9(Data_Offset)
  FFF164E3  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF164E9  594597            movu.b  97h[r4], r5
  FFF164EC  6125              cmp     #2, r5
  FFF164EE  2A0A              bgt.b   loc_FFF164F8  ; XREF OUT: 0xFFF164F8:loc_FFF164F8
  FFF164F0  F944A901          mov.b   #1, 0A9h[r4]
  FFF164F4  C544A7A8          mov.b   0A7h[r4], 0A8h[r4]
loc_FFF164F8:
  ; XREF IN: 0xFFF164EE(Code_Near_Jump)
  FFF164F8  6601              mov.l   #0, r1
  FFF164FA  02                rts
