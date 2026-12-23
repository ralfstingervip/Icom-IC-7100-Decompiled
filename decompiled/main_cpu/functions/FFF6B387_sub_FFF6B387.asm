; ============================================================================
; Function: sub_FFF6B387
; Address:  0xFFF6B387 - 0xFFF6B3C0 (size=57 bytes, chunks=1)
; Callers (19):
;   <- 0xFFF0E3D3 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF1CCA7 (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF2913B (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF291F0 (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF684B2 (sub_FFF6846E) [Code_Near_Call]
;   <- 0xFFF69291 (sub_FFF691DF) [Code_Near_Call]
;   <- 0xFFF6958E (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF696B9 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF6983E (sub_FFF697B6) [Code_Near_Call]
;   <- 0xFFF69AB6 (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF69BEC (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF6A112 (sub_FFF6A105) [Code_Near_Call]
;   <- 0xFFF6A473 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A5F4 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A6E0 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A78C (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A855 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6B3C4 (sub_FFF6B3C0) [Code_Near_Call]
;   <- 0xFFF6B3F3 (sub_FFF6B3F3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF659E5 (sub_FFF659E5) [Code_Near_Call]
; ============================================================================

sub_FFF6B387:
  ; XREF IN: 0xFFF0E3D3(Code_Near_Call), 0xFFF1CCA7(Code_Near_Call), 0xFFF2913B(Code_Near_Call), 0xFFF291F0(Code_Near_Call), 0xFFF684B2(Code_Near_Call), 0xFFF69291(Code_Near_Call), 0xFFF6958E(Code_Near_Call), 0xFFF696B9(Code_Near_Call), ... (+11)
  FFF6B387  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF6B38D  5845              movu.b  [r4], r5
  FFF6B38F  6115              cmp     #1, r5
  FFF6B391  2111              bne.b   loc_FFF6B3A2  ; XREF OUT: 0xFFF6B3A2:loc_FFF6B3A2
  FFF6B393  FB52201A0100      mov.l   #byte_11A20, r5  ; XREF OUT: 0x00011A20:byte_11A20
  FFF6B399  6611              mov.l   #1, r1
  FFF6B39B  F55303            btst    #3, 3[r5].b
  FFF6B39E  211E              bne.b   loc_FFF6B3BC  ; XREF OUT: 0xFFF6B3BC:loc_FFF6B3BC
  FFF6B3A0  2E1F              bra.b   loc_FFF6B3BF  ; XREF OUT: 0xFFF6B3BF:loc_FFF6B3BF
loc_FFF6B3A2:
  ; XREF IN: 0xFFF6B391(Code_Near_Jump)
  FFF6B3A2  6125              cmp     #2, r5
  FFF6B3A4  1C                bne.s   loc_FFF6B3A8  ; XREF OUT: 0xFFF6B3A8:loc_FFF6B3A8
  FFF6B3A5  6631              mov.l   #3, r1
  FFF6B3A7  02                rts
loc_FFF6B3A8:
  ; XREF IN: 0xFFF6B3A4(Code_Near_Jump)
  FFF6B3A8  6135              cmp     #3, r5
  FFF6B3AA  15                beq.s   loc_FFF6B3AF  ; XREF OUT: 0xFFF6B3AF:loc_FFF6B3AF
  FFF6B3AB  6145              cmp     #4, r5
  FFF6B3AD  210F              bne.b   loc_FFF6B3BC  ; XREF OUT: 0xFFF6B3BC:loc_FFF6B3BC
loc_FFF6B3AF:
  ; XREF IN: 0xFFF6B3AA(Code_Near_Jump)
  FFF6B3AF  0536A6FF          bsr.a   sub_FFF659E5  ; XREF OUT: 0xFFF659E5:sub_FFF659E5
  FFF6B3B3  6101              cmp     #0, r1
  FFF6B3B5  14                beq.s   loc_FFF6B3B9  ; XREF OUT: 0xFFF6B3B9:loc_FFF6B3B9
  FFF6B3B6  6641              mov.l   #4, r1
  FFF6B3B8  02                rts
loc_FFF6B3B9:
  ; XREF IN: 0xFFF6B3B5(Code_Near_Jump)
  FFF6B3B9  6621              mov.l   #2, r1
  FFF6B3BB  0C                bra.s   loc_FFF6B3BF  ; XREF OUT: 0xFFF6B3BF:loc_FFF6B3BF
loc_FFF6B3BC:
  ; XREF IN: 0xFFF6B39E(Code_Near_Jump), 0xFFF6B3AD(Code_Near_Jump)
  FFF6B3BC  6601              mov.l   #0, r1
  FFF6B3BE  02                rts
loc_FFF6B3BF:
  ; XREF IN: 0xFFF6B3A0(Code_Near_Jump), 0xFFF6B3BB(Code_Near_Jump)
  FFF6B3BF  02                rts
