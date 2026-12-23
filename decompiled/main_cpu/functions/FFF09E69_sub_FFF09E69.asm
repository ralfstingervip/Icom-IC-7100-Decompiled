; ============================================================================
; Function: sub_FFF09E69
; Address:  0xFFF09E69 - 0xFFF09EB9 (size=80 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
; ============================================================================

sub_FFF09E69:
  ; XREF IN: 0xFFF7DC44(Data_Offset)
  FFF09E69  6E67              pushm   r6-r7
  FFF09E6B  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF09E71  B0DF              movu.b  3[r5], r7
  FFF09E73  6626              mov.l   #2, r6
  FFF09E75  6117              cmp     #1, r7
  FFF09E77  2A3D              bgt.b   loc_FFF09EB4  ; XREF OUT: 0xFFF09EB4:loc_FFF09EB4
  FFF09E79  6107              cmp     #0, r7
  FFF09E7B  202C              beq.b   loc_FFF09EA7  ; XREF OUT: 0xFFF09EA7:loc_FFF09EA7
  FFF09E7D  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF09E83  B34D              movu.b  0Dh[r4], r5
  FFF09E85  6105              cmp     #0, r5
  FFF09E87  212D              bne.b   loc_FFF09EB4  ; XREF OUT: 0xFFF09EB4:loc_FFF09EB4
  FFF09E89  05219703          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF09E8D  6101              cmp     #0, r1
  FFF09E8F  2125              bne.b   loc_FFF09EB4  ; XREF OUT: 0xFFF09EB4:loc_FFF09EB4
  FFF09E91  FB4287DA0000      mov.l   #byte_DA87, r4  ; XREF OUT: 0x0000DA87:byte_DA87
  FFF09E97  5845              movu.b  [r4], r5
  FFF09E99  6125              cmp     #2, r5
  FFF09E9B  2019              beq.b   loc_FFF09EB4  ; XREF OUT: 0xFFF09EB4:loc_FFF09EB4
  FFF09E9D  FB52E6E90000      mov.l   #byte_E9E6, r5  ; XREF OUT: 0x0000E9E6:byte_E9E6
  FFF09EA3  F457              btst    #7, [r5].b
  FFF09EA5  210F              bne.b   loc_FFF09EB4  ; XREF OUT: 0xFFF09EB4:loc_FFF09EB4
loc_FFF09EA7:
  ; XREF IN: 0xFFF09E7B(Code_Near_Jump)
  FFF09EA7  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF09EAD  7C07              btst    #0, r7
  FFF09EAF  FCF452            bmgeu   #5, [r5].b
  FFF09EB2  6606              mov.l   #0, r6
loc_FFF09EB4:
  ; XREF IN: 0xFFF09E77(Code_Near_Jump), 0xFFF09E87(Code_Near_Jump), 0xFFF09E8F(Code_Near_Jump), 0xFFF09E9B(Code_Near_Jump), 0xFFF09EA5(Code_Near_Jump)
  FFF09EB4  EF61              mov.l   r6, r1
  FFF09EB6  3F6702            rtsd    #8, r6-r7
