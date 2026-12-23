; ============================================================================
; Function: sub_FFF65480
; Address:  0xFFF65480 - 0xFFF654BE (size=65 bytes, chunks=2)
; Callees (3):
;   -> 0xFFF5CFC9 (sub_FFF5CFC9) [Code_Near_Call]
;   -> 0xFFF6577D (sub_FFF64DFE) [Code_Near_Jump]
;   -> 0xFFF5DC84 (sub_FFF5DC84) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF65480..0xFFF654BE ---
sub_FFF65480:
  FFF65480  FB42B81A0100      mov.l   #byte_11AB8, r4  ; XREF OUT: 0x00011AB8:byte_11AB8
  FFF65486  5845              movu.b  [r4], r5
  FFF65488  6105              cmp     #0, r5
  FFF6548A  2013              beq.b   loc_FFF6549D  ; XREF OUT: 0xFFF6549D:loc_FFF6549D
  FFF6548C  FBF22A1A0100      mov.l   #byte_11A2A, r15  ; XREF OUT: 0x00011A2A:byte_11A2A
  FFF65492  58F5              movu.b  [r15], r5
  FFF65494  6105              cmp     #0, r5
  FFF65496  1F                bne.s   loc_FFF6549D  ; XREF OUT: 0xFFF6549D:loc_FFF6549D
  FFF65497  F87403            mov.b   #3, [r7]
  FFF6549A  3F6703            rtsd    #0Ch, r6-r7
loc_FFF6549D:
  ; XREF IN: 0xFFF6548A(Code_Near_Jump), 0xFFF65496(Code_Near_Jump)
  FFF6549D  052C7BFF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF654A1  6101              cmp     #0, r1
  FFF654A3  3ADA02            beq.w   loc_FFF6577D  ; XREF OUT: 0xFFF6577D:loc_FFF6577D
  FFF654A6  FB42441A0000      mov.l   #byte_1A44, r4  ; XREF OUT: 0x00001A44:byte_1A44
  FFF654AC  EC42              mov.l   [r4], r2
  FFF654AE  FB12681A0100      mov.l   #byte_11A68, r1  ; XREF OUT: 0x00011A68:byte_11A68
  FFF654B4  05D087FF          bsr.a   sub_FFF5DC84  ; XREF OUT: 0xFFF5DC84:sub_FFF5DC84
  FFF654B8  F87402            mov.b   #2, [r7]
  FFF654BB  3F6703            rtsd    #0Ch, r6-r7
; --- Chunk 0xFFF6577D..0xFFF65780 ---
loc_FFF6577D:
  ; XREF IN: 0xFFF65472(Code_Near_Jump), 0xFFF654A3(Code_Near_Jump), 0xFFF65512(Code_Near_Jump), 0xFFF65529(Code_Near_Jump), 0xFFF65571(Code_Near_Jump), 0xFFF65671(Code_Near_Jump), 0xFFF6569E(Code_Near_Jump), 0xFFF65717(Code_Near_Jump), ... (+2)
  FFF6577D  3F6703            rtsd    #0Ch, r6-r7
