; ============================================================================
; Function: sub_FFF34D73
; Address:  0xFFF34D73 - 0xFFF34DAA (size=55 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF34ECD (sub_FFF34ECA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF35534 (sub_FFF35534) [Code_Near_Call]
; ============================================================================

sub_FFF34D73:
  ; XREF IN: 0xFFF34ECD(Code_Near_Call)
  FFF34D73  6E67              pushm   r6-r7
  FFF34D75  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF34D7B  B245              movu.b  8[r4], r5
  FFF34D7D  6607              mov.l   #0, r7
  FFF34D7F  64F5              and     #0Fh, r5
  FFF34D81  6185              cmp     #8, r5
  FFF34D83  211C              bne.b   loc_FFF34D9F  ; XREF OUT: 0xFFF34D9F:loc_FFF34D9F
  FFF34D85  FB42B2D50000      mov.l   #byte_D5B2, r4  ; XREF OUT: 0x0000D5B2:byte_D5B2
  FFF34D8B  5845              movu.b  [r4], r5
  FFF34D8D  754616            mov.l   #16h, r6
  FFF34D90  6105              cmp     #0, r5
  FFF34D92  1C                bne.s   loc_FFF34D96  ; XREF OUT: 0xFFF34D96:loc_FFF34D96
  FFF34D93  75462C            mov.l   #2Ch, r6 ; ','
loc_FFF34D96:
  ; XREF IN: 0xFFF34D92(Code_Near_Jump)
  FFF34D96  399E07            bsr.w   sub_FFF35534  ; XREF OUT: 0xFFF35534:sub_FFF35534
  FFF34D99  4761              cmp     r6, r1
  FFF34D9B  2B04              ble.b   loc_FFF34D9F  ; XREF OUT: 0xFFF34D9F:loc_FFF34D9F
  FFF34D9D  6617              mov.l   #1, r7
loc_FFF34D9F:
  ; XREF IN: 0xFFF34D83(Code_Near_Jump), 0xFFF34D9B(Code_Near_Jump)
  FFF34D9F  FB42B2D50000      mov.l   #byte_D5B2, r4  ; XREF OUT: 0x0000D5B2:byte_D5B2
  FFF34DA5  C347              mov.b   r7, [r4]
  FFF34DA7  3F6702            rtsd    #8, r6-r7
