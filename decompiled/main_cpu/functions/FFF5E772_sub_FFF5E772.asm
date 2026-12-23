; ============================================================================
; Function: sub_FFF5E772
; Address:  0xFFF5E772 - 0xFFF5E7DB (size=105 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF5E955 (sub_FFF5E93F) [Code_Near_Call]
;   <- 0xFFF5E9D3 (sub_FFF5E95A) [Code_Near_Call]
;   <- 0xFFF5EF65 (sub_FFF5EED2) [Code_Near_Call]
;   <- 0xFFF5F2EE (sub_FFF5F2D9) [Code_Near_Call]
;   <- 0xFFF5F73B (sub_FFF5F6C0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF616A6 (sub_FFF616A6) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Call]
;   -> 0xFFF5DB66 (sub_FFF5DB66) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F060: 'sd0a'
; ============================================================================

sub_FFF5E772:
  ; XREF IN: 0xFFF5E955(Code_Near_Call), 0xFFF5E9D3(Code_Near_Call), 0xFFF5EF65(Code_Near_Call), 0xFFF5F2EE(Code_Near_Call), 0xFFF5F73B(Code_Near_Call)
  FFF5E772  6E67              pushm   r6-r7
  FFF5E774  720074FF          add     #-8Ch, sp, sp
  FFF5E778  FB2260F0F9FF      mov.l   #aSd0a_0, r2; "sd0a"  ; XREF OUT: 0xFFF9F060:aSd0a_0
  FFF5E77E  EF01              mov.l   sp, r1
  FFF5E780  6653              mov.l   #5, r3
  FFF5E782  7F8F              smovf
  FFF5E784  6616              mov.l   #1, r6
  FFF5E786  710308            add     #8Ch+var_84, sp, r3
  FFF5E789  71020C            add     #8Ch+var_80, sp, r2
  FFF5E78C  EF61              mov.l   r6, r1
  FFF5E78E  39182F            bsr.w   sub_FFF616A6  ; XREF OUT: 0xFFF616A6:sub_FFF616A6
  FFF5E791  754244            mov.l   #44h, r2 ; 'D'
  FFF5E794  39CAE7            bsr.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
  FFF5E797  711700            add     #0, r1, r7
  FFF5E79A  210E              bne.b   loc_FFF5E7A8  ; XREF OUT: 0xFFF5E7A8:loc_FFF5E7A8
  FFF5E79C  710118            add     #8Ch+var_74, sp, r1
  FFF5E79F  EF02              mov.l   sp, r2
  FFF5E7A1  FB36FF            mov.l   #-1, r3
  FFF5E7A4  7F83              scmpu
  FFF5E7A6  200D              beq.b   loc_FFF5E7B3  ; XREF OUT: 0xFFF5E7B3:loc_FFF5E7B3
loc_FFF5E7A8:
  ; XREF IN: 0xFFF5E79A(Code_Near_Jump)
  FFF5E7A8  FB4220140000      mov.l   #byte_1420, r4  ; XREF OUT: 0x00001420:byte_1420
  FFF5E7AE  F84600            mov.l   #0, [r4]
  FFF5E7B1  2E1D              bra.b   loc_FFF5E7CE  ; XREF OUT: 0xFFF5E7CE:loc_FFF5E7CE
loc_FFF5E7B3:
  ; XREF IN: 0xFFF5E7A6(Code_Near_Jump)
  FFF5E7B3  AE02              mov.l   8Ch+var_2C[sp], r2
  FFF5E7B5  AE09              mov.l   8Ch+var_28[sp], r1
  FFF5E7B7  39AFF3            bsr.w   sub_FFF5DB66  ; XREF OUT: 0xFFF5DB66:sub_FFF5DB66
  FFF5E7BA  EF16              mov.l   r1, r6
  FFF5E7BC  AE89              mov.l   8Ch+var_20[sp], r1
  FFF5E7BE  AE02              mov.l   8Ch+var_2C[sp], r2
  FFF5E7C0  39A6F3            bsr.w   sub_FFF5DB66  ; XREF OUT: 0xFFF5DB66:sub_FFF5DB66
  FFF5E7C3  FB4220140000      mov.l   #byte_1420, r4  ; XREF OUT: 0x00001420:byte_1420
  FFF5E7C9  E341              mov.l   r1, [r4]
  FFF5E7CB  6106              cmp     #0, r6
  FFF5E7CD  11                beq.s   loc_FFF5E7D6  ; XREF OUT: 0xFFF5E7D6:loc_FFF5E7D6
loc_FFF5E7CE:
  ; XREF IN: 0xFFF5E7B1(Code_Near_Jump)
  FFF5E7CE  FB4224140000      mov.l   #byte_1424, r4  ; XREF OUT: 0x00001424:byte_1424
  FFF5E7D4  E346              mov.l   r6, [r4]
loc_FFF5E7D6:
  ; XREF IN: 0xFFF5E7CD(Code_Near_Jump)
  FFF5E7D6  EF71              mov.l   r7, r1
  FFF5E7D8  3F6725            rtsd    #94h, r6-r7
