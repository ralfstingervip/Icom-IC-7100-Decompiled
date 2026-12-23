; ============================================================================
; Function: sub_FFF6B12D
; Address:  0xFFF6B12D - 0xFFF6B167 (size=58 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF6BE3A (sub_FFF6BE3A) [Code_Near_Jump]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Jump]
; ============================================================================

sub_FFF6B12D:
  ; XREF IN: 0xFFF7FBF4(Data_Offset)
  FFF6B12D  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF6B133  5A453001          movu.b  130h[r4], r5
  FFF6B137  6115              cmp     #1, r5
  FFF6B139  2023              beq.b   loc_FFF6B15C  ; XREF OUT: 0xFFF6B15C:loc_FFF6B15C
  FFF6B13B  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF6B141  5845              movu.b  [r4], r5
  FFF6B143  6115              cmp     #1, r5
  FFF6B145  2017              beq.b   loc_FFF6B15C  ; XREF OUT: 0xFFF6B15C:loc_FFF6B15C
  FFF6B147  FB42FBAA0000      mov.l   #byte_AAFB, r4  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF6B14D  5845              movu.b  [r4], r5
  FFF6B14F  FB42461C0100      mov.l   #byte_11C46, r4  ; XREF OUT: 0x00011C46:byte_11C46
  FFF6B155  C345              mov.b   r5, [r4]
  FFF6B157  6621              mov.l   #2, r1
  FFF6B159  38E10C            bra.w   sub_FFF6BE3A  ; XREF OUT: 0xFFF6BE3A:sub_FFF6BE3A
loc_FFF6B15C:
  ; XREF IN: 0xFFF6B139(Code_Near_Jump), 0xFFF6B145(Code_Near_Jump)
  FFF6B15C  6603              mov.l   #0, r3
  FFF6B15E  6612              mov.l   #1, r2
  FFF6B160  754147            mov.l   #47h, r1 ; 'G'
  FFF6B163  044B5EFA          bra.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
