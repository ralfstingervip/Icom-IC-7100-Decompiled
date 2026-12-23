; ============================================================================
; Function: sub_FFF1AB07
; Address:  0xFFF1AB07 - 0xFFF1AB13 (size=12 bytes, chunks=1)
; Callers (52):
;   <- 0xFFF0E747 (sub_FFF0E6FF) [Code_Near_Call]
;   <- 0xFFF17A72 (sub_FFF17A50) [Code_Near_Call]
;   <- 0xFFF269E6 (sub_FFF26956) [Code_Near_Call]
;   <- 0xFFF26A25 (sub_FFF26956) [Code_Near_Call]
;   <- 0xFFF27220 (sub_FFF27052) [Code_Near_Call]
;   <- 0xFFF27230 (sub_FFF27052) [Code_Near_Call]
;   <- 0xFFF2736C (sub_FFF27237) [Code_Near_Call]
;   <- 0xFFF27386 (sub_FFF27237) [Code_Near_Call]
;   <- 0xFFF27393 (sub_FFF27237) [Code_Near_Call]
;   <- 0xFFF275CC (sub_FFF27572) [Code_Near_Call]
;   <- 0xFFF275D9 (sub_FFF27572) [Code_Near_Call]
;   <- 0xFFF275E7 (sub_FFF27572) [Code_Near_Call]
;   <- 0xFFF275FB (sub_FFF27572) [Code_Near_Call]
;   <- 0xFFF27638 (sub_FFF27572) [Code_Near_Call]
;   <- 0xFFF27645 (sub_FFF27572) [Code_Near_Call]
;   <- 0xFFF27653 (sub_FFF27572) [Code_Near_Call]
;   <- 0xFFF27667 (sub_FFF27572) [Code_Near_Call]
;   <- 0xFFF27A3D (sub_FFF27959) [Code_Near_Call]
;   <- 0xFFF27A4A (sub_FFF27959) [Code_Near_Call]
;   <- 0xFFF27AF1 (sub_FFF27A65) [Code_Near_Call]
;   <- 0xFFF27D0B (sub_FFF27CCA) [Code_Near_Call]
;   <- 0xFFF27E66 (sub_FFF27E22) [Code_Near_Call]
;   <- 0xFFF2825C (sub_FFF283AD) [Code_Near_Call]
;   <- 0xFFF2828B (sub_FFF28281) [Code_Near_Call]
;   <- 0xFFF282AF (sub_FFF2829F) [Code_Near_Call]
;   <- 0xFFF282DF (sub_FFF282D5) [Code_Near_Call]
;   <- 0xFFF282FD (sub_FFF282F3) [Code_Near_Call]
;   <- 0xFFF28320 (sub_FFF28311) [Code_Near_Call]
;   <- 0xFFF28384 (sub_FFF283D4) [Code_Near_Call]
;   <- 0xFFF28562 (sub_FFF284F7) [Code_Near_Call]
;   <- 0xFFF31754 (sub_FFF316AD) [Code_Near_Call]
;   <- 0xFFF3192D (sub_FFF318D0) [Code_Near_Call]
;   <- 0xFFF31960 (sub_FFF318D0) [Code_Near_Call]
;   <- 0xFFF31A3C (sub_FFF31981) [Code_Near_Call]
;   <- 0xFFF31D27 (sub_FFF31CBC) [Code_Near_Call]
;   <- 0xFFF31EFD (sub_FFF31EE6) [Code_Near_Call]
;   <- 0xFFF32246 (sub_FFF32222) [Code_Near_Call]
;   <- 0xFFF32259 (sub_FFF32222) [Code_Near_Call]
;   <- 0xFFF3231E (sub_FFF322FB) [Code_Near_Call]
;   <- 0xFFF32336 (sub_FFF322FB) [Code_Near_Call]
;   <- 0xFFF32B97 (sub_FFF32B4F) [Code_Near_Call]
;   <- 0xFFF32BEE (sub_FFF32B9E) [Code_Near_Call]
;   <- 0xFFF32BFD (sub_FFF32B9E) [Code_Near_Call]
;   <- 0xFFF33235 (sub_FFF331AB) [Code_Near_Call]
;   <- 0xFFF33F4F (sub_FFF33EE9) [Code_Near_Call]
;   <- 0xFFF33FD2 (sub_FFF33F63) [Code_Near_Call]
;   <- 0xFFF33FE2 (sub_FFF33F63) [Code_Near_Call]
;   <- 0xFFF3400B (sub_FFF33F63) [Code_Near_Call]
;   <- 0xFFF3401C (sub_FFF33F63) [Code_Near_Call]
;   <- 0xFFF37D3A (sub_FFF37CA1) [Code_Near_Call]
;   ... (2 more callers)
; ============================================================================

sub_FFF1AB07:
  ; XREF IN: 0xFFF0E747(Code_Near_Call), 0xFFF17A72(Code_Near_Call), 0xFFF269E6(Code_Near_Call), 0xFFF26A25(Code_Near_Call), 0xFFF27220(Code_Near_Call), 0xFFF27230(Code_Near_Call), 0xFFF2736C(Code_Near_Call), 0xFFF27386(Code_Near_Call), ... (+44)
  FFF1AB07  0C                bra.s   loc_FFF1AB0B  ; XREF OUT: 0xFFF1AB0B:loc_FFF1AB0B
loc_FFF1AB08:
  ; XREF IN: 0xFFF1AB10(Code_Near_Jump)
  FFF1AB08  FD2015            mov.b   r5, [r1+]
loc_FFF1AB0B:
  ; XREF IN: 0xFFF1AB07(Code_Near_Jump)
  FFF1AB0B  FD3825            movu.b  [r2+], r5
  FFF1AB0E  6105              cmp     #0, r5
  FFF1AB10  21F8              bne.b   loc_FFF1AB08  ; XREF OUT: 0xFFF1AB08:loc_FFF1AB08
  FFF1AB12  02                rts
