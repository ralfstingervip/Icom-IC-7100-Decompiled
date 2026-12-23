; ============================================================================
; Function: sub_FFF7A755
; Address:  0xFFF7A755 - 0xFFF7A7AD (size=88 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF79322 (sub_FFF79322) [Code_Near_Call]
; ============================================================================

sub_FFF7A755:
  FFF7A755  6E67              pushm   r6-r7
  FFF7A757  711250            add     #50h, r1, r2 ; 'P'
  FFF7A75A  711704            add     #4, r1, r7
  FFF7A75D  E5220C0B          mov.l   30h[r2], 2Ch[r2]
  FFF7A761  717514            add     #14h, r7, r5
  FFF7A764  A0A5              mov.l   r5, 8[r2]
  FFF7A766  3D2637            mov.w   #37h, 0Ch[r2] ; '7'
  FFF7A769  EC11              mov.l   [r1], r1
  FFF7A76B  EF26              mov.l   r2, r6
  FFF7A76D  05B5EBFF          bsr.a   sub_FFF79322  ; XREF OUT: 0xFFF79322:sub_FFF79322
  FFF7A771  6101              cmp     #0, r1
  FFF7A773  2B35              ble.b   loc_FFF7A7A8  ; XREF OUT: 0xFFF7A7A8:loc_FFF7A7A8
  FFF7A775  99E5              mov.w   0Ch[r6], r5
  FFF7A777  A175              mov.l   r5, 10h[r7]
  FFF7A779  E5670102          mov.l   4[r6], 8[r7]
  FFF7A77D  E067              mov.l   [r6], [r7]
  FFF7A77F  E5670503          mov.l   14h[r6], 0Ch[r7]
  FFF7A783  B3E5              movu.b  0Eh[r6], r5
  FFF7A785  6115              cmp     #1, r5
  FFF7A787  200C              beq.b   loc_FFF7A793  ; XREF OUT: 0xFFF7A793:loc_FFF7A793
  FFF7A789  6125              cmp     #2, r5
  FFF7A78B  200D              beq.b   loc_FFF7A798  ; XREF OUT: 0xFFF7A798:loc_FFF7A798
  FFF7A78D  6135              cmp     #3, r5
  FFF7A78F  200D              beq.b   loc_FFF7A79C  ; XREF OUT: 0xFFF7A79C:loc_FFF7A79C
  FFF7A791  2E0F              bra.b   loc_FFF7A7A0  ; XREF OUT: 0xFFF7A7A0:loc_FFF7A7A0
loc_FFF7A793:
  ; XREF IN: 0xFFF7A787(Code_Near_Jump)
  FFF7A793  3E7101            mov.l   #1, 4[r7]
  FFF7A796  2E0D              bra.b   loc_FFF7A7A3  ; XREF OUT: 0xFFF7A7A3:loc_FFF7A7A3
loc_FFF7A798:
  ; XREF IN: 0xFFF7A78B(Code_Near_Jump)
  FFF7A798  3E7102            mov.l   #2, 4[r7]
  FFF7A79B  08                bra.s   loc_FFF7A7A3  ; XREF OUT: 0xFFF7A7A3:loc_FFF7A7A3
loc_FFF7A79C:
  ; XREF IN: 0xFFF7A78F(Code_Near_Jump)
  FFF7A79C  3E7103            mov.l   #3, 4[r7]
  FFF7A79F  0C                bra.s   loc_FFF7A7A3  ; XREF OUT: 0xFFF7A7A3:loc_FFF7A7A3
loc_FFF7A7A0:
  ; XREF IN: 0xFFF7A791(Code_Near_Jump)
  FFF7A7A0  3E7100            mov.l   #0, 4[r7]
loc_FFF7A7A3:
  ; XREF IN: 0xFFF7A796(Code_Near_Jump), 0xFFF7A79B(Code_Near_Jump), 0xFFF7A79F(Code_Near_Jump)
  FFF7A7A3  EF71              mov.l   r7, r1
  FFF7A7A5  3F6702            rtsd    #8, r6-r7
loc_FFF7A7A8:
  ; XREF IN: 0xFFF7A773(Code_Near_Jump)
  FFF7A7A8  6601              mov.l   #0, r1
  FFF7A7AA  3F6702            rtsd    #8, r6-r7
