; ============================================================================
; Function: sub_FFF35534
; Address:  0xFFF35534 - 0xFFF3557A (size=70 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF34D96 (sub_FFF34D73) [Code_Near_Call]
;   <- 0xFFF34DD1 (sub_FFF34DB4) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF43A56 (sub_FFF43A56) [Code_Near_Call]
;   -> 0xFFF3569F (sub_FFF3569F) [Code_Near_Call]
;   -> 0xFFF35692 (sub_FFF35692) [Code_Near_Call]
;   -> 0xFFF43A28 (sub_FFF43A28) [Code_Near_Call]
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Jump]
; ============================================================================

sub_FFF35534:
  ; XREF IN: 0xFFF34D96(Code_Near_Call), 0xFFF34DD1(Code_Near_Call)
  FFF35534  6E67              pushm   r6-r7
  FFF35536  0520E500          bsr.a   sub_FFF43A56  ; XREF OUT: 0xFFF43A56:sub_FFF43A56
  FFF3553A  6191              cmp     #9, r1
  FFF3553C  210F              bne.b   loc_FFF3554B  ; XREF OUT: 0xFFF3554B:loc_FFF3554B
  FFF3553E  396101            bsr.w   sub_FFF3569F  ; XREF OUT: 0xFFF3569F:sub_FFF3569F
  FFF35541  EF17              mov.l   r1, r7
  FFF35543  FB2233D50000      mov.l   #byte_D533, r2  ; XREF OUT: 0x0000D533:byte_D533
  FFF35549  2E21              bra.b   loc_FFF3556A  ; XREF OUT: 0xFFF3556A:loc_FFF3556A
loc_FFF3554B:
  ; XREF IN: 0xFFF3553C(Code_Near_Jump)
  FFF3554B  394701            bsr.w   sub_FFF35692  ; XREF OUT: 0xFFF35692:sub_FFF35692
  FFF3554E  EF17              mov.l   r1, r7
  FFF35550  05D8E400          bsr.a   sub_FFF43A28  ; XREF OUT: 0xFFF43A28:sub_FFF43A28
  FFF35554  6C41              shll    #4, r1
  FFF35556  FB42D473F8FF      mov.l   #unk_FFF873D4, r4  ; XREF OUT: 0xFFF873D4:unk_FFF873D4
  FFF3555C  FEC144            movu.b  [r1, r4], r4
  FFF3555F  FB6221D50000      mov.l   #byte_D521, r6  ; XREF OUT: 0x0000D521:byte_D521
  FFF35565  6364              mul     #6, r4
  FFF35567  FF2264            add     r6, r4, r2
loc_FFF3556A:
  ; XREF IN: 0xFFF35549(Code_Near_Jump)
  FFF3556A  FB3246CAF8FF      mov.l   #unk_FFF8CA46, r3  ; XREF OUT: 0xFFF8CA46:unk_FFF8CA46
  FFF35570  6634              mov.l   #3, r4
  FFF35572  EF71              mov.l   r7, r1
  FFF35574  6F67              popm    r6-r7
  FFF35576  042456FE          bra.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
