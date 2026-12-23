; ============================================================================
; Function: sub_FFF71556
; Address:  0xFFF71556 - 0xFFF715A6 (size=80 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF719E5 (sub_FFF718BC) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF7057E (sub_FFF7057E) [Code_Near_Call]
;   -> 0xFFF706E6 (sub_FFF706E6) [Code_Near_Call]
;   -> 0xFFF71609 (sub_FFF71609) [Code_Near_Call]
;   -> 0xFFF70245 (sub_FFF70245) [Code_Near_Call]
; ============================================================================

sub_FFF71556:
  ; XREF IN: 0xFFF719E5(Code_Near_Call)
  FFF71556  6E67              pushm   r6-r7
  FFF71558  6040              sub     #4, sp
  FFF7155A  EF17              mov.l   r1, r7
  FFF7155C  F809FEFF          mov.w   #-2, 4+var_4[sp]
  FFF71560  EF02              mov.l   sp, r2
  FFF71562  6621              mov.l   #2, r1
  FFF71564  051AF0FF          bsr.a   sub_FFF7057E  ; XREF OUT: 0xFFF7057E:sub_FFF7057E
  FFF71568  711600            add     #0, r1, r6
  FFF7156B  280A              bge.b   loc_FFF71575  ; XREF OUT: 0xFFF71575:loc_FFF71575
  FFF7156D  FB12005B44C0      mov.l   #-3FBBA500h, r1
  FFF71573  2E2A              bra.b   loc_FFF7159D  ; XREF OUT: 0xFFF7159D:loc_FFF7159D
loc_FFF71575:
  ; XREF IN: 0xFFF7156B(Code_Near_Jump)
  FFF71575  EF71              mov.l   r7, r1
  FFF71577  056FF1FF          bsr.a   sub_FFF706E6  ; XREF OUT: 0xFFF706E6:sub_FFF706E6
  FFF7157B  711600            add     #0, r1, r6
  FFF7157E  280A              bge.b   loc_FFF71588  ; XREF OUT: 0xFFF71588:loc_FFF71588
  FFF71580  FB12006344C0      mov.l   #-3FBB9D00h, r1
  FFF71586  2E17              bra.b   loc_FFF7159D  ; XREF OUT: 0xFFF7159D:loc_FFF7159D
loc_FFF71588:
  ; XREF IN: 0xFFF7157E(Code_Near_Jump)
  FFF71588  398100            bsr.w   sub_FFF71609  ; XREF OUT: 0xFFF71609:sub_FFF71609
  FFF7158B  EF16              mov.l   r1, r6
  FFF7158D  6101              cmp     #0, r1
  FFF7158F  2809              bge.b   loc_FFF71598  ; XREF OUT: 0xFFF71598:loc_FFF71598
  FFF71591  FB12006B44C0      mov.l   #-3FBB9500h, r1
  FFF71597  0E                bra.s   loc_FFF7159D  ; XREF OUT: 0xFFF7159D:loc_FFF7159D
loc_FFF71598:
  ; XREF IN: 0xFFF7158F(Code_Near_Jump)
  FFF71598  6601              mov.l   #0, r1
  FFF7159A  3F6703            rtsd    #0Ch, r6-r7
loc_FFF7159D:
  ; XREF IN: 0xFFF71573(Code_Near_Jump), 0xFFF71586(Code_Near_Jump), 0xFFF71597(Code_Near_Jump)
  FFF7159D  05A8ECFF          bsr.a   sub_FFF70245  ; XREF OUT: 0xFFF70245:sub_FFF70245
  FFF715A1  EF61              mov.l   r6, r1
  FFF715A3  3F6703            rtsd    #0Ch, r6-r7
