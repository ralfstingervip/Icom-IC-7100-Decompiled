; ============================================================================
; Function: sub_FFF28759
; Address:  0xFFF28759 - 0xFFF287BA (size=97 bytes, chunks=1)
; Callers (36):
;   <- 0xFFF1F78E (sub_FFF1F761) [Code_Near_Call]
;   <- 0xFFF1F7DE (sub_FFF1F7F5) [Code_Near_Call]
;   <- 0xFFF242C1 (sub_FFF2428F) [Code_Near_Call]
;   <- 0xFFF28B99 (sub_FFF28A97) [Code_Near_Call]
;   <- 0xFFF2AC32 (sub_FFF2AB96) [Code_Near_Call]
;   <- 0xFFF2ACF8 (sub_FFF2ACDD) [Code_Near_Call]
;   <- 0xFFF2AD1A (sub_FFF2ACDD) [Code_Near_Call]
;   <- 0xFFF2AD56 (sub_FFF2AD40) [Code_Near_Call]
;   <- 0xFFF2AD9A (sub_FFF2AD84) [Code_Near_Call]
;   <- 0xFFF2BB54 (sub_FFF2B8AD) [Code_Near_Call]
;   <- 0xFFF2BDF6 (sub_FFF2BC7E) [Code_Near_Call]
;   <- 0xFFF2C018 (sub_FFF2BEFF) [Code_Near_Call]
;   <- 0xFFF2C0C6 (sub_FFF2C025) [Code_Near_Call]
;   <- 0xFFF2CAA1 (sub_FFF2CA39) [Code_Near_Call]
;   <- 0xFFF30F06 (sub_FFF30DE9) [Code_Near_Call]
;   <- 0xFFF30F63 (sub_FFF30F0D) [Code_Near_Call]
;   <- 0xFFF370E4 (sub_FFF36FF1) [Code_Near_Call]
;   <- 0xFFF3717C (sub_FFF3711F) [Code_Near_Call]
;   <- 0xFFF37340 (sub_FFF372A8) [Code_Near_Call]
;   <- 0xFFF38587 (sub_FFF38574) [Code_Near_Call]
;   <- 0xFFF385AF (sub_FFF3859C) [Code_Near_Call]
;   <- 0xFFF38EBA (sub_FFF38E96) [Code_Near_Jump]
;   <- 0xFFF38EE5 (sub_FFF38ED3) [Code_Near_Call]
;   <- 0xFFF3B033 (sub_FFF3B031) [Code_Near_Jump]
;   <- 0xFFF3B0A3 (sub_FFF3B0A1) [Code_Near_Call]
;   <- 0xFFF3B1F1 (sub_FFF3B1BC) [Code_Near_Jump]
;   <- 0xFFF4B34F (sub_FFF3B62C) [Code_Near_Jump]
;   <- 0xFFF4B35D (sub_FFF4B353) [Code_Near_Jump]
;   <- 0xFFF4B39A (sub_FFF4B361) [Code_Near_Call]
;   <- 0xFFF4B3D5 (sub_FFF4B3A5) [Code_Near_Call]
;   <- 0xFFF4B4DE (sub_FFF4B46E) [Code_Near_Call]
;   <- 0xFFF4C151 (sub_FFF4C0BF) [Code_Near_Call]
;   <- 0xFFF4C600 (sub_FFF4C5F2) [Code_Near_Jump]
;   <- 0xFFF5131E (sub_FFF3B9AE) [Code_Near_Jump]
;   <- 0xFFF5328F (sub_FFF53238) [Code_Near_Call]
;   <- 0xFFF56998 (sub_FFF56933) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF28801 (sub_FFF28801) [Code_Near_Call]
; ============================================================================

sub_FFF28759:
  ; XREF IN: 0xFFF1F78E(Code_Near_Call), 0xFFF1F7DE(Code_Near_Call), 0xFFF242C1(Code_Near_Call), 0xFFF28B99(Code_Near_Call), 0xFFF2AC32(Code_Near_Call), 0xFFF2ACF8(Code_Near_Call), 0xFFF2AD1A(Code_Near_Call), 0xFFF2AD56(Code_Near_Call), ... (+28)
  FFF28759  6E68              pushm   r6-r8
  FFF2875B  5B11              movu.b  r1, r1
  FFF2875D  6101              cmp     #0, r1
  FFF2875F  2010              beq.b   loc_FFF2876F  ; XREF OUT: 0xFFF2876F:loc_FFF2876F
  FFF28761  6111              cmp     #1, r1
  FFF28763  2012              beq.b   loc_FFF28775  ; XREF OUT: 0xFFF28775:loc_FFF28775
  FFF28765  6121              cmp     #2, r1
  FFF28767  2011              beq.b   loc_FFF28778  ; XREF OUT: 0xFFF28778:loc_FFF28778
  FFF28769  6151              cmp     #5, r1
  FFF2876B  2010              beq.b   loc_FFF2877B  ; XREF OUT: 0xFFF2877B:loc_FFF2877B
  FFF2876D  2E13              bra.b   loc_FFF28780  ; XREF OUT: 0xFFF28780:loc_FFF28780
loc_FFF2876F:
  ; XREF IN: 0xFFF2875F(Code_Near_Jump)
  FFF2876F  6603              mov.l   #0, r3
  FFF28771  6614              mov.l   #1, r4
  FFF28773  2E12              bra.b   loc_FFF28785  ; XREF OUT: 0xFFF28785:loc_FFF28785
loc_FFF28775:
  ; XREF IN: 0xFFF28763(Code_Near_Jump)
  FFF28775  6624              mov.l   #2, r4
  FFF28777  0E                bra.s   loc_FFF2877D  ; XREF OUT: 0xFFF2877D:loc_FFF2877D
loc_FFF28778:
  ; XREF IN: 0xFFF28767(Code_Near_Jump)
  FFF28778  6634              mov.l   #3, r4
  FFF2877A  0B                bra.s   loc_FFF2877D  ; XREF OUT: 0xFFF2877D:loc_FFF2877D
loc_FFF2877B:
  ; XREF IN: 0xFFF2876B(Code_Near_Jump)
  FFF2877B  6644              mov.l   #4, r4
loc_FFF2877D:
  ; XREF IN: 0xFFF28777(Code_Near_Jump), 0xFFF2877A(Code_Near_Jump)
  FFF2877D  EF43              mov.l   r4, r3
  FFF2877F  0E                bra.s   loc_FFF28785  ; XREF OUT: 0xFFF28785:loc_FFF28785
loc_FFF28780:
  ; XREF IN: 0xFFF2876D(Code_Near_Jump)
  FFF28780  7543FF            mov.l   #-1, r3
  FFF28783  EF34              mov.l   r3, r4
loc_FFF28785:
  ; XREF IN: 0xFFF28773(Code_Near_Jump), 0xFFF2877F(Code_Near_Jump)
  FFF28785  7553FF            cmp     #-1, r3
  FFF28788  202F              beq.b   loc_FFF287B7  ; XREF OUT: 0xFFF287B7:loc_FFF287B7
  FFF2878A  5B48              movu.b  r4, r8
  FFF2878C  7558FF            cmp     #-1, r8
  FFF2878F  2028              beq.b   loc_FFF287B7  ; XREF OUT: 0xFFF287B7:loc_FFF287B7
  FFF28791  EF37              mov.l   r3, r7
  FFF28793  2E13              bra.b   loc_FFF287A6  ; XREF OUT: 0xFFF287A6:loc_FFF287A6
loc_FFF28795:
  ; XREF IN: 0xFFF287AA(Code_Near_Jump)
  FFF28795  6606              mov.l   #0, r6
loc_FFF28797:
  ; XREF IN: 0xFFF287A2(Code_Near_Jump)
  FFF28797  EF71              mov.l   r7, r1
  FFF28799  EF62              mov.l   r6, r2
  FFF2879B  6216              add     #1, r6
  FFF2879D  396400            bsr.w   sub_FFF28801  ; XREF OUT: 0xFFF28801:sub_FFF28801
  FFF287A0  6146              cmp     #4, r6
  FFF287A2  29F5              blt.b   loc_FFF28797  ; XREF OUT: 0xFFF28797:loc_FFF28797
  FFF287A4  6217              add     #1, r7
loc_FFF287A6:
  ; XREF IN: 0xFFF28793(Code_Near_Jump)
  FFF287A6  5B77              movu.b  r7, r7
  FFF287A8  4787              cmp     r8, r7
  FFF287AA  2BEB              ble.b   loc_FFF28795  ; XREF OUT: 0xFFF28795:loc_FFF28795
  FFF287AC  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF287B2  F054              bset    #4, [r5].b
  FFF287B4  3F6803            rtsd    #0Ch, r6-r8
loc_FFF287B7:
  ; XREF IN: 0xFFF28788(Code_Near_Jump), 0xFFF2878F(Code_Near_Jump)
  FFF287B7  3F6803            rtsd    #0Ch, r6-r8
