; ============================================================================
; Function: sub_FFF3B0A1
; Address:  0xFFF3B0A1 - 0xFFF3B0D7 (size=54 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
;   -> 0xFFF2AF36 (sub_FFF2AF36) [Code_Near_Call]
;   -> 0xFFF2B0FD (sub_FFF2B0FD) [Code_Near_Call]
;   -> 0xFFF14568 (sub_FFF14568) [Code_Near_Jump]
; ============================================================================

sub_FFF3B0A1:
  ; XREF IN: 0xFFF86238(Data_Offset)
  FFF3B0A1  6611              mov.l   #1, r1
  FFF3B0A3  05B6D6FE          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF3B0A7  FB42B7BB0000      mov.l   #byte_BBB7, r4  ; XREF OUT: 0x0000BBB7:byte_BBB7
  FFF3B0AD  5842              movu.b  [r4], r2
  FFF3B0AF  B049              movu.b  1[r4], r1
  FFF3B0B1  FB3254080000      mov.l   #byte_854, r3  ; XREF OUT: 0x00000854:byte_854
  FFF3B0B7  85B2              mov.b   r2, 16h[r3]
  FFF3B0B9  85B9              mov.b   r1, 17h[r3]
  FFF3B0BB  057BFEFE          bsr.a   sub_FFF2AF36  ; XREF OUT: 0xFFF2AF36:sub_FFF2AF36
  FFF3B0BF  6101              cmp     #0, r1
  FFF3B0C1  2110              bne.b   loc_FFF3B0D1  ; XREF OUT: 0xFFF3B0D1:loc_FFF3B0D1
  FFF3B0C3  FB3254080000      mov.l   #byte_854, r3  ; XREF OUT: 0x00000854:byte_854
  FFF3B0C9  B5B2              movu.b  16h[r3], r2
  FFF3B0CB  B5B9              movu.b  17h[r3], r1
  FFF3B0CD  053000FF          bsr.a   sub_FFF2B0FD  ; XREF OUT: 0xFFF2B0FD:sub_FFF2B0FD
loc_FFF3B0D1:
  ; XREF IN: 0xFFF3B0C1(Code_Near_Jump)
  FFF3B0D1  6601              mov.l   #0, r1
  FFF3B0D3  049594FD          bra.a   sub_FFF14568  ; XREF OUT: 0xFFF14568:sub_FFF14568
