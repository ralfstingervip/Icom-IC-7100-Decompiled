; ============================================================================
; Function: sub_FFF6DDEA
; Address:  0xFFF6DDEA - 0xFFF6DE3F (size=85 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF6D402 (sub_FFF6D3AB) [Code_Near_Call]
;   <- 0xFFF6D766 (sub_FFF6D753) [Code_Near_Call]
;   <- 0xFFF6E771 (sub_FFF6E71A) [Code_Near_Call]
;   <- 0xFFF6EAD5 (sub_FFF6EAC2) [Code_Near_Call]
;   <- 0xFFF6F85E (sub_FFF6F81B) [Code_Near_Call]
;   <- 0xFFF6FD25 (sub_FFF6FD12) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF616A6 (sub_FFF616A6) [Code_Near_Call]
;   -> 0xFFF6E406 (sub_FFF6E406) [Code_Near_Call]
;   -> 0xFFF5DB66 (sub_FFF5DB66) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F602: 'sd0a'
; ============================================================================

sub_FFF6DDEA:
  ; XREF IN: 0xFFF6D402(Code_Near_Call), 0xFFF6D766(Code_Near_Call), 0xFFF6E771(Code_Near_Call), 0xFFF6EAD5(Code_Near_Call), 0xFFF6F85E(Code_Near_Call), 0xFFF6FD25(Code_Near_Call)
  FFF6DDEA  6E68              pushm   r6-r8
  FFF6DDEC  720074FF          add     #-8Ch, sp, sp
  FFF6DDF0  EF18              mov.l   r1, r8
  FFF6DDF2  FB2202F6F9FF      mov.l   #aSd0a_1, r2; "sd0a"  ; XREF OUT: 0xFFF9F602:aSd0a_1
  FFF6DDF8  EF01              mov.l   sp, r1
  FFF6DDFA  6653              mov.l   #5, r3
  FFF6DDFC  FB66FC            mov.l   #-4, r6
  FFF6DDFF  7F8F              smovf
  FFF6DE01  710308            add     #8Ch+var_84, sp, r3
  FFF6DE04  71020C            add     #8Ch+var_80, sp, r2
  FFF6DE07  6611              mov.l   #1, r1
  FFF6DE09  059D38FF          bsr.a   sub_FFF616A6  ; XREF OUT: 0xFFF616A6:sub_FFF616A6
  FFF6DE0D  6607              mov.l   #0, r7
  FFF6DE0F  6101              cmp     #0, r1
  FFF6DE11  2B27              ble.b   loc_FFF6DE38  ; XREF OUT: 0xFFF6DE38:loc_FFF6DE38
  FFF6DE13  754244            mov.l   #44h, r2 ; 'D'
  FFF6DE16  39F005            bsr.w   sub_FFF6E406  ; XREF OUT: 0xFFF6E406:sub_FFF6E406
  FFF6DE19  711600            add     #0, r1, r6
  FFF6DE1C  211C              bne.b   loc_FFF6DE38  ; XREF OUT: 0xFFF6DE38:loc_FFF6DE38
  FFF6DE1E  710118            add     #8Ch+var_74, sp, r1
  FFF6DE21  EF02              mov.l   sp, r2
  FFF6DE23  FB36FF            mov.l   #-1, r3
  FFF6DE26  7F83              scmpu
  FFF6DE28  210D              bne.b   loc_FFF6DE35  ; XREF OUT: 0xFFF6DE35:loc_FFF6DE35
  FFF6DE2A  AE02              mov.l   8Ch+var_2C[sp], r2
  FFF6DE2C  AE89              mov.l   8Ch+var_20[sp], r1
  FFF6DE2E  0538FDFE          bsr.a   sub_FFF5DB66  ; XREF OUT: 0xFFF5DB66:sub_FFF5DB66
  FFF6DE32  EF17              mov.l   r1, r7
  FFF6DE34  0C                bra.s   loc_FFF6DE38  ; XREF OUT: 0xFFF6DE38:loc_FFF6DE38
loc_FFF6DE35:
  ; XREF IN: 0xFFF6DE28(Code_Near_Jump)
  FFF6DE35  FB66FB            mov.l   #-5, r6
loc_FFF6DE38:
  ; XREF IN: 0xFFF6DE11(Code_Near_Jump), 0xFFF6DE1C(Code_Near_Jump), 0xFFF6DE34(Code_Near_Jump)
  FFF6DE38  E387              mov.l   r7, [r8]
  FFF6DE3A  EF61              mov.l   r6, r1
  FFF6DE3C  3F6826            rtsd    #98h, r6-r8
