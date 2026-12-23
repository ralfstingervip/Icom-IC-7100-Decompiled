; ============================================================================
; Function: sub_FFF3ABC5
; Address:  0xFFF3ABC5 - 0xFFF3AC07 (size=66 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF3ABC5:
  ; XREF IN: 0xFFF7F48C(Data_Offset)
  FFF3ABC5  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3ABCB  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF3ABD1  F457              btst    #7, [r5].b
  FFF3ABD3  2127              bne.b   loc_FFF3ABFA  ; XREF OUT: 0xFFF3ABFA:loc_FFF3ABFA
  FFF3ABD5  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3ABDB  5845              movu.b  [r4], r5
  FFF3ABDD  6105              cmp     #0, r5
  FFF3ABDF  211B              bne.b   loc_FFF3ABFA  ; XREF OUT: 0xFFF3ABFA:loc_FFF3ABFA
  FFF3ABE1  A8CD              mov.l   0Ch[r4], r5
  FFF3ABE3  7505FF            cmp     #-1, r5
  FFF3ABE6  2014              beq.b   loc_FFF3ABFA  ; XREF OUT: 0xFFF3ABFA:loc_FFF3ABFA
  FFF3ABE8  FB2207ACF3FF      mov.l   #sub_FFF3AC07, r2  ; XREF OUT: 0xFFF3AC07:sub_FFF3AC07
  FFF3ABEE  6604              mov.l   #0, r4
  FFF3ABF0  7543C8            mov.l   #-38h, r3
  FFF3ABF3  055D40FE          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF3ABF7  6611              mov.l   #1, r1
  FFF3ABF9  02                rts
loc_FFF3ABFA:
  ; XREF IN: 0xFFF3ABD3(Code_Near_Jump), 0xFFF3ABDF(Code_Near_Jump), 0xFFF3ABE6(Code_Near_Jump)
  FFF3ABFA  6602              mov.l   #0, r2
  FFF3ABFC  6614              mov.l   #1, r4
  FFF3ABFE  EF23              mov.l   r2, r3
  FFF3AC00  055040FE          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF3AC04  6621              mov.l   #2, r1
  FFF3AC06  02                rts
