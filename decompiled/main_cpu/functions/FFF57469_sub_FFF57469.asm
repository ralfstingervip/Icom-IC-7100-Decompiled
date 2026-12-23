; ============================================================================
; Function: sub_FFF57469
; Address:  0xFFF57469 - 0xFFF57583 (size=282 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF4D295 (sub_FFF4D28F) [Code_Near_Call]
;   <- 0xFFF5765B (sub_FFF5763B) [Code_Near_Call]
;   <- 0xFFF576A4 (sub_FFF57661) [Code_Near_Call]
;   <- 0xFFF57705 (sub_FFF576AD) [Code_Near_Call]
;   <- 0xFFF57769 (sub_FFF5772B) [Code_Near_Call]
;   <- 0xFFF577BC (sub_FFF4D2AB) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF58FDE (sub_FFF58FDE) [Code_Near_Call]
;   -> 0xFFF5AE35 (sub_FFF5AE35) [Code_Near_Call]
;   -> 0xFFF5AE5E (sub_FFF5AE5E) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD45: 'CQCQCQ  '
; ============================================================================

sub_FFF57469:
  ; XREF IN: 0xFFF4D295(Code_Near_Call), 0xFFF5765B(Code_Near_Call), 0xFFF576A4(Code_Near_Call), 0xFFF57705(Code_Near_Call), 0xFFF57769(Code_Near_Call), 0xFFF577BC(Code_Near_Call)
  FFF57469  7EA6              push.l  r6
  FFF5746B  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57471  A8CD              mov.l   0Ch[r4], r5
  FFF57473  595446            movu.b  46h[r5], r4
  FFF57476  6104              cmp     #0, r4
  FFF57478  2020              beq.b   loc_FFF57498  ; XREF OUT: 0xFFF57498:loc_FFF57498
  FFF5747A  6114              cmp     #1, r4
  FFF5747C  2041              beq.b   loc_FFF574BD  ; XREF OUT: 0xFFF574BD:loc_FFF574BD
  FFF5747E  6124              cmp     #2, r4
  FFF57480  2054              beq.b   loc_FFF574D4  ; XREF OUT: 0xFFF574D4:loc_FFF574D4
  FFF57482  6134              cmp     #3, r4
  FFF57484  2071              beq.b   loc_FFF574F5  ; XREF OUT: 0xFFF574F5:loc_FFF574F5
  FFF57486  6144              cmp     #4, r4
  FFF57488  3A9200            beq.w   loc_FFF5751A  ; XREF OUT: 0xFFF5751A:loc_FFF5751A
  FFF5748B  6154              cmp     #5, r4
  FFF5748D  3AB200            beq.w   loc_FFF5753F  ; XREF OUT: 0xFFF5753F:loc_FFF5753F
  FFF57490  6164              cmp     #6, r4
  FFF57492  3ACF00            beq.w   loc_FFF57561  ; XREF OUT: 0xFFF57561:loc_FFF57561
  FFF57495  38EB00            bra.w   loc_FFF57580  ; XREF OUT: 0xFFF57580:loc_FFF57580
loc_FFF57498:
  ; XREF IN: 0xFFF57478(Code_Near_Jump)
  FFF57498  FB62B40F0000      mov.l   #byte_FB4, r6  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF5749E  A8ED              mov.l   0Ch[r6], r5
  FFF574A0  FB2245CDF9FF      mov.l   #aCqcqcq_0, r2; "CQCQCQ  "  ; XREF OUT: 0xFFF9CD45:aCqcqcq_0
  FFF574A6  71517D            add     #7Dh, r5, r1 ; '}'
  FFF574A9  6683              mov.l   #8, r3
  FFF574AB  7F8F              smovf
  FFF574AD  754310            mov.l   #10h, r3
  FFF574B0  A8ED              mov.l   0Ch[r6], r5
  FFF574B2  754220            mov.l   #20h, r2 ; ' '
  FFF574B5  715165            add     #65h, r5, r1 ; 'e'
  FFF574B8  7F88              sstr.b
  FFF574BA  3F6601            rtsd    #4, r6-r6
loc_FFF574BD:
  ; XREF IN: 0xFFF5747C(Code_Near_Jump)
  FFF574BD  FB62B40F0000      mov.l   #byte_FB4, r6  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF574C3  A8EC              mov.l   0Ch[r6], r4
  FFF574C5  714549            add     #49h, r4, r5 ; 'I'
  FFF574C8  5C52              movu.w  [r5], r2
  FFF574CA  71415B            add     #5Bh, r4, r1 ; '['
  FFF574CD  05111B00          bsr.a   sub_FFF58FDE  ; XREF OUT: 0xFFF58FDE:sub_FFF58FDE
  FFF574D1  3F6601            rtsd    #4, r6-r6
loc_FFF574D4:
  ; XREF IN: 0xFFF57480(Code_Near_Jump)
  FFF574D4  FB62B40F0000      mov.l   #byte_FB4, r6  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF574DA  A8ED              mov.l   0Ch[r6], r5
  FFF574DC  595248            movu.b  48h[r5], r2
  FFF574DF  71517D            add     #7Dh, r5, r1 ; '}'
  FFF574E2  05533900          bsr.a   sub_FFF5AE35  ; XREF OUT: 0xFFF5AE35:sub_FFF5AE35
  FFF574E6  A8ED              mov.l   0Ch[r6], r5
  FFF574E8  595248            movu.b  48h[r5], r2
  FFF574EB  715165            add     #65h, r5, r1 ; 'e'
  FFF574EE  05703900          bsr.a   sub_FFF5AE5E  ; XREF OUT: 0xFFF5AE5E:sub_FFF5AE5E
  FFF574F2  3F6601            rtsd    #4, r6-r6
loc_FFF574F5:
  ; XREF IN: 0xFFF57484(Code_Near_Jump)
  FFF574F5  FB62B40F0000      mov.l   #byte_FB4, r6  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF574FB  A8ED              mov.l   0Ch[r6], r5
  FFF574FD  FB2209F70000      mov.l   #byte_F709, r2  ; XREF OUT: 0x0000F709:byte_F709
  FFF57503  71517D            add     #7Dh, r5, r1 ; '}'
  FFF57506  6683              mov.l   #8, r3
  FFF57508  7F8F              smovf
  FFF5750A  754310            mov.l   #10h, r3
  FFF5750D  A8ED              mov.l   0Ch[r6], r5
  FFF5750F  754220            mov.l   #20h, r2 ; ' '
  FFF57512  715165            add     #65h, r5, r1 ; 'e'
  FFF57515  7F88              sstr.b
  FFF57517  3F6601            rtsd    #4, r6-r6
loc_FFF5751A:
  ; XREF IN: 0xFFF57488(Code_Near_Jump)
  FFF5751A  FB62B40F0000      mov.l   #byte_FB4, r6  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57520  A8ED              mov.l   0Ch[r6], r5
  FFF57522  FB2209F70000      mov.l   #byte_F709, r2  ; XREF OUT: 0x0000F709:byte_F709
  FFF57528  71517D            add     #7Dh, r5, r1 ; '}'
  FFF5752B  6683              mov.l   #8, r3
  FFF5752D  7F8F              smovf
  FFF5752F  754310            mov.l   #10h, r3
  FFF57532  A8ED              mov.l   0Ch[r6], r5
  FFF57534  754220            mov.l   #20h, r2 ; ' '
  FFF57537  715165            add     #65h, r5, r1 ; 'e'
  FFF5753A  7F88              sstr.b
  FFF5753C  3F6601            rtsd    #4, r6-r6
loc_FFF5753F:
  ; XREF IN: 0xFFF5748D(Code_Near_Jump)
  FFF5753F  FB62B40F0000      mov.l   #byte_FB4, r6  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57545  A8ED              mov.l   0Ch[r6], r5
  FFF57547  6683              mov.l   #8, r3
  FFF57549  71517D            add     #7Dh, r5, r1 ; '}'
  FFF5754C  71524B            add     #4Bh, r5, r2 ; 'K'
  FFF5754F  7F8F              smovf
  FFF57551  754310            mov.l   #10h, r3
  FFF57554  A8ED              mov.l   0Ch[r6], r5
  FFF57556  754220            mov.l   #20h, r2 ; ' '
  FFF57559  715165            add     #65h, r5, r1 ; 'e'
  FFF5755C  7F88              sstr.b
  FFF5755E  3F6601            rtsd    #4, r6-r6
loc_FFF57561:
  ; XREF IN: 0xFFF57492(Code_Near_Jump)
  FFF57561  FB62B40F0000      mov.l   #byte_FB4, r6  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF57567  A8ED              mov.l   0Ch[r6], r5
  FFF57569  6683              mov.l   #8, r3
  FFF5756B  71517D            add     #7Dh, r5, r1 ; '}'
  FFF5756E  715253            add     #53h, r5, r2 ; 'S'
  FFF57571  7F8F              smovf
  FFF57573  754310            mov.l   #10h, r3
  FFF57576  A8ED              mov.l   0Ch[r6], r5
  FFF57578  754220            mov.l   #20h, r2 ; ' '
  FFF5757B  715165            add     #65h, r5, r1 ; 'e'
  FFF5757E  7F88              sstr.b
loc_FFF57580:
  ; XREF IN: 0xFFF57495(Code_Near_Jump)
  FFF57580  3F6601            rtsd    #4, r6-r6
