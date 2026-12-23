; ============================================================================
; Function: sub_FFF6BEAA
; Address:  0xFFF6BEAA - 0xFFF6BECB (size=33 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1E967 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1FE36 (sub_FFF1FE36) [Code_Near_Call]
;   <- 0xFFF33DA1 (sub_FFF33C9F) [Code_Near_Call]
;   <- 0xFFF6BEFC (sub_FFF6BEEC) [Code_Near_Call]
; ============================================================================

sub_FFF6BEAA:
  ; XREF IN: 0xFFF1E967(Code_Near_Call), 0xFFF1FE36(Code_Near_Call), 0xFFF33DA1(Code_Near_Call), 0xFFF6BEFC(Code_Near_Call)
  FFF6BEAA  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF6BEB0  B04D              movu.b  1[r4], r5
  FFF6BEB2  6601              mov.l   #0, r1
  FFF6BEB4  6115              cmp     #1, r5
  FFF6BEB6  2114              bne.b   loc_FFF6BECA  ; XREF OUT: 0xFFF6BECA:loc_FFF6BECA
  FFF6BEB8  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6BEBE  B94D              movu.w  0Ah[r4], r5
  FFF6BEC0  755538            cmp     #38h, r5 ; '8'
  FFF6BEC3  15                beq.s   loc_FFF6BEC8  ; XREF OUT: 0xFFF6BEC8:loc_FFF6BEC8
  FFF6BEC4  75553C            cmp     #3Ch, r5 ; '<'
  FFF6BEC7  1B                bne.s   loc_FFF6BECA  ; XREF OUT: 0xFFF6BECA:loc_FFF6BECA
loc_FFF6BEC8:
  ; XREF IN: 0xFFF6BEC3(Code_Near_Jump)
  FFF6BEC8  6611              mov.l   #1, r1
loc_FFF6BECA:
  ; XREF IN: 0xFFF6BEB6(Code_Near_Jump), 0xFFF6BEC7(Code_Near_Jump)
  FFF6BECA  02                rts
