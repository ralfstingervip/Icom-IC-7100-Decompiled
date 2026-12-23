; ============================================================================
; Function: sub_FFF79E51
; Address:  0xFFF79E51 - 0xFFF79EA8 (size=87 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF768B7 (sub_FFF76841) [Code_Near_Call]
;   <- 0xFFF76921 (sub_FFF76841) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF79E2E (sub_FFF79E2E) [Code_Near_Call]
;   -> 0xFFF7A57D (sub_FFF7A57D) [Code_Near_Call]
; ============================================================================

sub_FFF79E51:
  ; XREF IN: 0xFFF768B7(Code_Near_Call), 0xFFF76921(Code_Near_Call)
  FFF79E51  6E68              pushm   r6-r8
  FFF79E53  7100F0            add     #-10h, sp, sp
  FFF79E56  EF38              mov.l   r3, r8
  FFF79E58  EF27              mov.l   r2, r7
  FFF79E5A  EF16              mov.l   r1, r6
  FFF79E5C  39D2FF            bsr.w   sub_FFF79E2E  ; XREF OUT: 0xFFF79E2E:sub_FFF79E2E
  FFF79E5F  6101              cmp     #0, r1
  FFF79E61  18                bne.s   loc_FFF79E69  ; XREF OUT: 0xFFF79E69:loc_FFF79E69
  FFF79E62  FB1AFAB9          mov.l   #-4606h, r1
  FFF79E66  3F6807            rtsd    #1Ch, r6-r8
loc_FFF79E69:
  ; XREF IN: 0xFFF79E61(Code_Near_Jump)
  FFF79E69  EC15              mov.l   [r1], r5
  FFF79E6B  FB1AE7B9          mov.l   #-4619h, r1
  FFF79E6F  6105              cmp     #0, r5
  FFF79E71  2034              beq.b   loc_FFF79EA5  ; XREF OUT: 0xFFF79EA5:loc_FFF79EA5
  FFF79E73  71040C            add     #10h+var_4, sp, r4
  FFF79E76  7EA4              push.l  r4
  FFF79E78  71040C            add     #14h+var_8, sp, r4
  FFF79E7B  7EA4              push.l  r4
  FFF79E7D  71040C            add     #18h+var_C, sp, r4
  FFF79E80  710308            add     #18h+var_10, sp, r3
  FFF79E83  EF61              mov.l   r6, r1
  FFF79E85  EF72              mov.l   r7, r2
  FFF79E87  7F15              jsr     r5
  FFF79E89  6280              add     #8, sp
  FFF79E8B  711600            add     #0, r1, r6
  FFF79E8E  2115              bne.b   loc_FFF79EA3  ; XREF OUT: 0xFFF79EA3:loc_FFF79EA3
  FFF79E90  EF02              mov.l   sp, r2
  FFF79E92  754310            mov.l   #10h, r3
  FFF79E95  EF81              mov.l   r8, r1
  FFF79E97  05E60600          bsr.a   sub_FFF7A57D  ; XREF OUT: 0xFFF7A57D:sub_FFF7A57D
  FFF79E9B  755110            cmp     #10h, r1
  FFF79E9E  15                beq.s   loc_FFF79EA3  ; XREF OUT: 0xFFF79EA3:loc_FFF79EA3
  FFF79E9F  FB6AEAB9          mov.l   #-4616h, r6
loc_FFF79EA3:
  ; XREF IN: 0xFFF79E8E(Code_Near_Jump), 0xFFF79E9E(Code_Near_Jump)
  FFF79EA3  EF61              mov.l   r6, r1
loc_FFF79EA5:
  ; XREF IN: 0xFFF79E71(Code_Near_Jump)
  FFF79EA5  3F6807            rtsd    #1Ch, r6-r8
