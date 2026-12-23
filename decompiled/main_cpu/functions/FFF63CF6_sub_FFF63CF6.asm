; ============================================================================
; Function: sub_FFF63CF6
; Address:  0xFFF63CF6 - 0xFFF63D4F (size=89 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF63E06 (sub_FFF63D4F) [Code_Near_Call]
;   <- 0xFFF63ED3 (sub_FFF63E27) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF616A6 (sub_FFF616A6) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Call]
;   -> 0xFFF5DB66 (sub_FFF5DB66) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F196: 'sd0a'
; ============================================================================

sub_FFF63CF6:
  ; XREF IN: 0xFFF63E06(Code_Near_Call), 0xFFF63ED3(Code_Near_Call)
  FFF63CF6  6E67              pushm   r6-r7
  FFF63CF8  720074FF          add     #-8Ch, sp, sp
  FFF63CFC  FB2296F1F9FF      mov.l   #aSd0a_2, r2; "sd0a"  ; XREF OUT: 0xFFF9F196:aSd0a_2
  FFF63D02  EF01              mov.l   sp, r1
  FFF63D04  6653              mov.l   #5, r3
  FFF63D06  FB66FC            mov.l   #-4, r6
  FFF63D09  7F8F              smovf
  FFF63D0B  710308            add     #8Ch+var_84, sp, r3
  FFF63D0E  71020C            add     #8Ch+var_80, sp, r2
  FFF63D11  6611              mov.l   #1, r1
  FFF63D13  0593D9FF          bsr.a   sub_FFF616A6  ; XREF OUT: 0xFFF616A6:sub_FFF616A6
  FFF63D17  6607              mov.l   #0, r7
  FFF63D19  6101              cmp     #0, r1
  FFF63D1B  2B27              ble.b   loc_FFF63D42  ; XREF OUT: 0xFFF63D42:loc_FFF63D42
  FFF63D1D  754244            mov.l   #44h, r2 ; 'D'
  FFF63D20  39F7EA            bsr.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
  FFF63D23  711600            add     #0, r1, r6
  FFF63D26  211C              bne.b   loc_FFF63D42  ; XREF OUT: 0xFFF63D42:loc_FFF63D42
  FFF63D28  710118            add     #8Ch+var_74, sp, r1
  FFF63D2B  EF02              mov.l   sp, r2
  FFF63D2D  FB36FF            mov.l   #-1, r3
  FFF63D30  7F83              scmpu
  FFF63D32  210D              bne.b   loc_FFF63D3F  ; XREF OUT: 0xFFF63D3F:loc_FFF63D3F
  FFF63D34  AE02              mov.l   8Ch+var_2C[sp], r2
  FFF63D36  AE89              mov.l   8Ch+var_20[sp], r1
  FFF63D38  052E9EFF          bsr.a   sub_FFF5DB66  ; XREF OUT: 0xFFF5DB66:sub_FFF5DB66
  FFF63D3C  EF17              mov.l   r1, r7
  FFF63D3E  0C                bra.s   loc_FFF63D42  ; XREF OUT: 0xFFF63D42:loc_FFF63D42
loc_FFF63D3F:
  ; XREF IN: 0xFFF63D32(Code_Near_Jump)
  FFF63D3F  FB66FB            mov.l   #-5, r6
loc_FFF63D42:
  ; XREF IN: 0xFFF63D1B(Code_Near_Jump), 0xFFF63D26(Code_Near_Jump), 0xFFF63D3E(Code_Near_Jump)
  FFF63D42  FB4230190000      mov.l   #byte_1930, r4  ; XREF OUT: 0x00001930:byte_1930
  FFF63D48  E347              mov.l   r7, [r4]
  FFF63D4A  EF61              mov.l   r6, r1
  FFF63D4C  3F6725            rtsd    #94h, r6-r7
