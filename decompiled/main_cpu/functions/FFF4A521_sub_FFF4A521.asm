; ============================================================================
; Function: sub_FFF4A521
; Address:  0xFFF4A521 - 0xFFF4A55E (size=61 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF30C3E (sub_FFF30BDD) [Code_Near_Call]
;   <- 0xFFF4A6C1 (sub_FFF4A675) [Code_Near_Call]
; ============================================================================

sub_FFF4A521:
  ; XREF IN: 0xFFF30C3E(Code_Near_Call), 0xFFF4A6C1(Code_Near_Call)
  FFF4A521  B01C              movu.b  1[r1], r4
  FFF4A523  6605              mov.l   #0, r5
  FFF4A525  5813              movu.b  [r1], r3
  FFF4A527  7554FF            cmp     #-1, r4
  FFF4A52A  2016              beq.b   loc_FFF4A540  ; XREF OUT: 0xFFF4A540:loc_FFF4A540
  FFF4A52C  755331            cmp     #31h, r3 ; '1'
  FFF4A52F  212C              bne.b   loc_FFF4A55B  ; XREF OUT: 0xFFF4A55B:loc_FFF4A55B
  FFF4A531  755430            cmp     #30h, r4 ; '0'
  FFF4A534  2927              blt.b   loc_FFF4A55B  ; XREF OUT: 0xFFF4A55B:loc_FFF4A55B
  FFF4A536  755435            cmp     #35h, r4 ; '5'
  FFF4A539  2A22              bgt.b   loc_FFF4A55B  ; XREF OUT: 0xFFF4A55B:loc_FFF4A55B
  FFF4A53B  7145DB            add     #-25h, r4, r5
  FFF4A53E  2E1D              bra.b   loc_FFF4A55B  ; XREF OUT: 0xFFF4A55B:loc_FFF4A55B
loc_FFF4A540:
  ; XREF IN: 0xFFF4A52A(Code_Near_Jump)
  FFF4A540  755330            cmp     #30h, r3 ; '0'
  FFF4A543  2918              blt.b   loc_FFF4A55B  ; XREF OUT: 0xFFF4A55B:loc_FFF4A55B
  FFF4A545  755339            cmp     #39h, r3 ; '9'
  FFF4A548  2B10              ble.b   loc_FFF4A558  ; XREF OUT: 0xFFF4A558:loc_FFF4A558
  FFF4A54A  755341            cmp     #41h, r3 ; 'A'
  FFF4A54D  290E              blt.b   loc_FFF4A55B  ; XREF OUT: 0xFFF4A55B:loc_FFF4A55B
  FFF4A54F  75535A            cmp     #5Ah, r3 ; 'Z'
  FFF4A552  2A09              bgt.b   loc_FFF4A55B  ; XREF OUT: 0xFFF4A55B:loc_FFF4A55B
  FFF4A554  7135D0            add     #-30h, r3, r5
  FFF4A557  0C                bra.s   loc_FFF4A55B  ; XREF OUT: 0xFFF4A55B:loc_FFF4A55B
loc_FFF4A558:
  ; XREF IN: 0xFFF4A548(Code_Near_Jump)
  FFF4A558  7135D1            add     #-2Fh, r3, r5
loc_FFF4A55B:
  ; XREF IN: 0xFFF4A52F(Code_Near_Jump), 0xFFF4A534(Code_Near_Jump), 0xFFF4A539(Code_Near_Jump), 0xFFF4A53E(Code_Near_Jump), 0xFFF4A543(Code_Near_Jump), 0xFFF4A54D(Code_Near_Jump), 0xFFF4A552(Code_Near_Jump), 0xFFF4A557(Code_Near_Jump)
  FFF4A55B  5B51              movu.b  r5, r1
  FFF4A55D  02                rts
