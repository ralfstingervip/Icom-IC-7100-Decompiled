; ============================================================================
; Function: sub_FFF1F69A
; Address:  0xFFF1F69A - 0xFFF1F72D (size=147 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF24565 (sub_FFF24565) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF1F72D (sub_FFF1F72D) [Code_Near_Call]
;   -> 0xFFF22226 (sub_FFF22226) [Code_Near_Call]
;   -> 0xFFF2A711 (sub_FFF2A711) [Code_Near_Call]
;   -> 0xFFF14568 (sub_FFF14568) [Code_Near_Call]
; ============================================================================

sub_FFF1F69A:
  ; XREF IN: 0xFFF7F6D4(Data_Offset)
  FFF1F69A  6E68              pushm   r6-r8
  FFF1F69C  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1F6A2  5845              movu.b  [r4], r5
  FFF1F6A4  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F6AA  755530            cmp     #30h, r5 ; '0'
  FFF1F6AD  FCDB50            sceq.l  r5
  FFF1F6B0  EF58              mov.l   r5, r8
  FFF1F6B2  B94D              movu.w  0Ah[r4], r5
  FFF1F6B4  6617              mov.l   #1, r7
  FFF1F6B6  6606              mov.l   #0, r6
  FFF1F6B8  755524            cmp     #24h, r5 ; '$'
  FFF1F6BB  2024              beq.b   loc_FFF1F6DF  ; XREF OUT: 0xFFF1F6DF:loc_FFF1F6DF
  FFF1F6BD  39A84E            bsr.w   sub_FFF24565  ; XREF OUT: 0xFFF24565:sub_FFF24565
  FFF1F6C0  6101              cmp     #0, r1
  FFF1F6C2  2151              bne.b   loc_FFF1F713  ; XREF OUT: 0xFFF1F713:loc_FFF1F713
  FFF1F6C4  6108              cmp     #0, r8
  FFF1F6C6  2014              beq.b   loc_FFF1F6DA  ; XREF OUT: 0xFFF1F6DA:loc_FFF1F6DA
  FFF1F6C8  FB222DF7F1FF      mov.l   #sub_FFF1F72D, r2  ; XREF OUT: 0xFFF1F72D:sub_FFF1F72D
  FFF1F6CE  6604              mov.l   #0, r4
  FFF1F6D0  754325            mov.l   #25h, r3 ; '%'
  FFF1F6D3  EF21              mov.l   r2, r1
  FFF1F6D5  397BF5            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1F6D8  2E37              bra.b   loc_FFF1F70F  ; XREF OUT: 0xFFF1F70F:loc_FFF1F70F
loc_FFF1F6DA:
  ; XREF IN: 0xFFF1F6C6(Code_Near_Jump)
  FFF1F6DA  395300            bsr.w   sub_FFF1F72D  ; XREF OUT: 0xFFF1F72D:sub_FFF1F72D
  FFF1F6DD  2E32              bra.b   loc_FFF1F70F  ; XREF OUT: 0xFFF1F70F:loc_FFF1F70F
loc_FFF1F6DF:
  ; XREF IN: 0xFFF1F6BB(Code_Near_Jump)
  FFF1F6DF  39472B            bsr.w   sub_FFF22226  ; XREF OUT: 0xFFF22226:sub_FFF22226
  FFF1F6E2  6612              mov.l   #1, r2
  FFF1F6E4  052DB000          bsr.a   sub_FFF2A711  ; XREF OUT: 0xFFF2A711:sub_FFF2A711
  FFF1F6E8  6101              cmp     #0, r1
  FFF1F6EA  211D              bne.b   loc_FFF1F707  ; XREF OUT: 0xFFF1F707:loc_FFF1F707
  FFF1F6EC  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1F6F2  FB2237F7F1FF      mov.l   #sub_FFF1F737, r2  ; XREF OUT: 0xFFF1F737:sub_FFF1F737
  FFF1F6F8  6604              mov.l   #0, r4
  FFF1F6FA  75437D            mov.l   #7Dh, r3 ; '}'
  FFF1F6FD  6108              cmp     #0, r8
  FFF1F6FF  14                beq.s   loc_FFF1F703  ; XREF OUT: 0xFFF1F703:loc_FFF1F703
  FFF1F700  7543C8            mov.l   #-38h, r3
loc_FFF1F703:
  ; XREF IN: 0xFFF1F6FF(Code_Near_Jump)
  FFF1F703  394DF5            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1F706  0B                bra.s   loc_FFF1F709  ; XREF OUT: 0xFFF1F709:loc_FFF1F709
loc_FFF1F707:
  ; XREF IN: 0xFFF1F6EA(Code_Near_Jump)
  FFF1F707  6616              mov.l   #1, r6
loc_FFF1F709:
  ; XREF IN: 0xFFF1F706(Code_Near_Jump)
  FFF1F709  6611              mov.l   #1, r1
  FFF1F70B  055D4EFF          bsr.a   sub_FFF14568  ; XREF OUT: 0xFFF14568:sub_FFF14568
loc_FFF1F70F:
  ; XREF IN: 0xFFF1F6D8(Code_Near_Jump), 0xFFF1F6DD(Code_Near_Jump)
  FFF1F70F  6106              cmp     #0, r6
  FFF1F711  2017              beq.b   loc_FFF1F728  ; XREF OUT: 0xFFF1F728:loc_FFF1F728
loc_FFF1F713:
  ; XREF IN: 0xFFF1F6C2(Code_Near_Jump)
  FFF1F713  6627              mov.l   #2, r7
  FFF1F715  6108              cmp     #0, r8
  FFF1F717  2011              beq.b   loc_FFF1F728  ; XREF OUT: 0xFFF1F728:loc_FFF1F728
  FFF1F719  6602              mov.l   #0, r2
  FFF1F71B  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF1F721  6614              mov.l   #1, r4
  FFF1F723  EF23              mov.l   r2, r3
  FFF1F725  392BF5            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF1F728:
  ; XREF IN: 0xFFF1F711(Code_Near_Jump), 0xFFF1F717(Code_Near_Jump)
  FFF1F728  EF71              mov.l   r7, r1
  FFF1F72A  3F6803            rtsd    #0Ch, r6-r8
