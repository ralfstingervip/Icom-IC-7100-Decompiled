; ============================================================================
; Function: sub_FFF686A4
; Address:  0xFFF686A4 - 0xFFF686F4 (size=80 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2D377 (sub_FFF2D34E) [Code_Near_Call]
; ============================================================================

sub_FFF686A4:
  ; XREF IN: 0xFFF2D377(Code_Near_Call)
  FFF686A4  6E69              pushm   r6-r9
  FFF686A6  5B19              movu.b  r1, r9
  FFF686A8  EF95              mov.l   r9, r5
  FFF686AA  FB62A8170000      mov.l   #byte_17A8, r6  ; XREF OUT: 0x000017A8:byte_17A8
  FFF686B0  751518            mul     #18h, r5
  FFF686B3  4B56              add     r5, r6
  FFF686B5  5865              movu.b  [r6], r5
  FFF686B7  EF28              mov.l   r2, r8
  FFF686B9  6607              mov.l   #0, r7
  FFF686BB  6115              cmp     #1, r5
  FFF686BD  2132              bne.b   loc_FFF686EF  ; XREF OUT: 0xFFF686EF:loc_FFF686EF
  FFF686BF  FB421F1C0100      mov.l   #byte_11C1F, r4  ; XREF OUT: 0x00011C1F:byte_11C1F
  FFF686C5  5845              movu.b  [r4], r5
  FFF686C7  6105              cmp     #0, r5
  FFF686C9  2126              bne.b   loc_FFF686EF  ; XREF OUT: 0xFFF686EF:loc_FFF686EF
  FFF686CB  FB12211C0100      mov.l   #byte_11C21, r1  ; XREF OUT: 0x00011C21:byte_11C21
  FFF686D1  754310            mov.l   #10h, r3
  FFF686D4  EF82              mov.l   r8, r2
  FFF686D6  6617              mov.l   #1, r7
  FFF686D8  7F8F              smovf
  FFF686DA  716101            add     #1, r6, r1
  FFF686DD  754310            mov.l   #10h, r3
  FFF686E0  EF82              mov.l   r8, r2
  FFF686E2  7F8F              smovf
  FFF686E4  FB421F1C0100      mov.l   #byte_11C1F, r4  ; XREF OUT: 0x00011C1F:byte_11C1F
  FFF686EA  C347              mov.b   r7, [r4]
  FFF686EC  C74901            mov.b   r9, 1[r4]
loc_FFF686EF:
  ; XREF IN: 0xFFF686BD(Code_Near_Jump), 0xFFF686C9(Code_Near_Jump)
  FFF686EF  EF71              mov.l   r7, r1
  FFF686F1  3F6904            rtsd    #10h, r6-r9
