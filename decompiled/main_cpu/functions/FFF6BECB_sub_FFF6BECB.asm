; ============================================================================
; Function: sub_FFF6BECB
; Address:  0xFFF6BECB - 0xFFF6BEEC (size=33 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1E976 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF6BF06 (sub_FFF6BEEC) [Code_Near_Call]
; ============================================================================

sub_FFF6BECB:
  ; XREF IN: 0xFFF1E976(Code_Near_Call), 0xFFF6BF06(Code_Near_Call)
  FFF6BECB  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6BED1  B94D              movu.w  0Ah[r4], r5
  FFF6BED3  6601              mov.l   #0, r1
  FFF6BED5  755538            cmp     #38h, r5 ; '8'
  FFF6BED8  16                beq.s   loc_FFF6BEDE  ; XREF OUT: 0xFFF6BEDE:loc_FFF6BEDE
  FFF6BED9  75553C            cmp     #3Ch, r5 ; '<'
  FFF6BEDC  210F              bne.b   loc_FFF6BEEB  ; XREF OUT: 0xFFF6BEEB:loc_FFF6BEEB
loc_FFF6BEDE:
  ; XREF IN: 0xFFF6BED8(Code_Near_Jump)
  FFF6BEDE  FB42B61C0100      mov.l   #byte_11CB6, r4  ; XREF OUT: 0x00011CB6:byte_11CB6
  FFF6BEE4  5845              movu.b  [r4], r5
  FFF6BEE6  6105              cmp     #0, r5
  FFF6BEE8  13                beq.s   loc_FFF6BEEB  ; XREF OUT: 0xFFF6BEEB:loc_FFF6BEEB
  FFF6BEE9  6611              mov.l   #1, r1
loc_FFF6BEEB:
  ; XREF IN: 0xFFF6BEDC(Code_Near_Jump), 0xFFF6BEE8(Code_Near_Jump)
  FFF6BEEB  02                rts
