; ============================================================================
; Function: sub_FFF79F3B
; Address:  0xFFF79F3B - 0xFFF79FC9 (size=142 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF79E2E (sub_FFF79E2E) [Code_Near_Call]
;   -> 0xFFF7A894 (sub_FFF7A894) [Code_Near_Call]
;   -> 0xFFF7A572 (sub_FFF7A572) [Code_Near_Call]
;   -> 0xFFF7A57D (sub_FFF7A57D) [Code_Near_Call]
;   -> 0xFFF7A897 (sub_FFF7A897) [Code_Near_Call]
; ============================================================================

sub_FFF79F3B:
  FFF79F3B  6E6B              pushm   r6-r11
  FFF79F3D  710080            add     #-80h, sp, sp
  FFF79F40  EF3B              mov.l   r3, r11
  FFF79F42  EF29              mov.l   r2, r9
  FFF79F44  EF1A              mov.l   r1, r10
  FFF79F46  39E8FE            bsr.w   sub_FFF79E2E  ; XREF OUT: 0xFFF79E2E:sub_FFF79E2E
  FFF79F49  711600            add     #0, r1, r6
  FFF79F4C  2076              beq.b   loc_FFF79FC2  ; XREF OUT: 0xFFF79FC2:loc_FFF79FC2
  FFF79F4E  A965              mov.l   10h[r6], r5
  FFF79F50  6105              cmp     #0, r5
  FFF79F52  18                bne.s   loc_FFF79F5A  ; XREF OUT: 0xFFF79F5A:loc_FFF79F5A
  FFF79F53  FB1AE7B9          mov.l   #-4619h, r1
  FFF79F57  3F6B26            rtsd    #98h, r6-r11
loc_FFF79F5A:
  ; XREF IN: 0xFFF79F52(Code_Near_Jump)
  FFF79F5A  5F98              movu.w  r9, r8
  FFF79F5C  EF07              mov.l   sp, r7
  FFF79F5E  755880            cmp     #-80h, r8
  FFF79F61  2513              bleu.b  loc_FFF79F74  ; XREF OUT: 0xFFF79F74:loc_FFF79F74
  FFF79F63  EF81              mov.l   r8, r1
  FFF79F65  052F0900          bsr.a   sub_FFF7A894  ; XREF OUT: 0xFFF7A894:sub_FFF7A894
  FFF79F69  711700            add     #0, r1, r7
  FFF79F6C  18                bne.s   loc_FFF79F74  ; XREF OUT: 0xFFF79F74:loc_FFF79F74
  FFF79F6D  FB1AFCB9          mov.l   #-4604h, r1
  FFF79F71  3F6B26            rtsd    #98h, r6-r11
loc_FFF79F74:
  ; XREF IN: 0xFFF79F61(Code_Near_Jump), 0xFFF79F6C(Code_Near_Jump)
  FFF79F74  6108              cmp     #0, r8
  FFF79F76  2014              beq.b   loc_FFF79F8A  ; XREF OUT: 0xFFF79F8A:loc_FFF79F8A
  FFF79F78  7DE9              btst    #1Eh, r9
  FFF79F7A  2010              beq.b   loc_FFF79F8A  ; XREF OUT: 0xFFF79F8A:loc_FFF79F8A
  FFF79F7C  EFB2              mov.l   r11, r2
  FFF79F7E  EF83              mov.l   r8, r3
  FFF79F80  EF71              mov.l   r7, r1
  FFF79F82  05F00500          bsr.a   sub_FFF7A572  ; XREF OUT: 0xFFF7A572:sub_FFF7A572
  FFF79F86  4781              cmp     r8, r1
  FFF79F88  2126              bne.b   loc_FFF79FAE  ; XREF OUT: 0xFFF79FAE:loc_FFF79FAE
loc_FFF79F8A:
  ; XREF IN: 0xFFF79F76(Code_Near_Jump), 0xFFF79F7A(Code_Near_Jump)
  FFF79F8A  A965              mov.l   10h[r6], r5
  FFF79F8C  EFA1              mov.l   r10, r1
  FFF79F8E  EF92              mov.l   r9, r2
  FFF79F90  EF73              mov.l   r7, r3
  FFF79F92  7F15              jsr     r5
  FFF79F94  711600            add     #0, r1, r6
  FFF79F97  211B              bne.b   loc_FFF79FB2  ; XREF OUT: 0xFFF79FB2:loc_FFF79FB2
  FFF79F99  6108              cmp     #0, r8
  FFF79F9B  2017              beq.b   loc_FFF79FB2  ; XREF OUT: 0xFFF79FB2:loc_FFF79FB2
  FFF79F9D  7DF9              btst    #1Fh, r9
  FFF79F9F  2013              beq.b   loc_FFF79FB2  ; XREF OUT: 0xFFF79FB2:loc_FFF79FB2
  FFF79FA1  EFB1              mov.l   r11, r1
  FFF79FA3  EF83              mov.l   r8, r3
  FFF79FA5  EF72              mov.l   r7, r2
  FFF79FA7  05D60500          bsr.a   sub_FFF7A57D  ; XREF OUT: 0xFFF7A57D:sub_FFF7A57D
  FFF79FAB  4781              cmp     r8, r1
  FFF79FAD  15                beq.s   loc_FFF79FB2  ; XREF OUT: 0xFFF79FB2:loc_FFF79FB2
loc_FFF79FAE:
  ; XREF IN: 0xFFF79F88(Code_Near_Jump)
  FFF79FAE  FB6AEAB9          mov.l   #-4616h, r6
loc_FFF79FB2:
  ; XREF IN: 0xFFF79F97(Code_Near_Jump), 0xFFF79F9B(Code_Near_Jump), 0xFFF79F9F(Code_Near_Jump), 0xFFF79FAD(Code_Near_Jump)
  FFF79FB2  755880            cmp     #-80h, r8
  FFF79FB5  2508              bleu.b  loc_FFF79FBD  ; XREF OUT: 0xFFF79FBD:loc_FFF79FBD
  FFF79FB7  EF71              mov.l   r7, r1
  FFF79FB9  05DE0800          bsr.a   sub_FFF7A897  ; XREF OUT: 0xFFF7A897:sub_FFF7A897
loc_FFF79FBD:
  ; XREF IN: 0xFFF79FB5(Code_Near_Jump)
  FFF79FBD  EF61              mov.l   r6, r1
  FFF79FBF  3F6B26            rtsd    #98h, r6-r11
loc_FFF79FC2:
  ; XREF IN: 0xFFF79F4C(Code_Near_Jump)
  FFF79FC2  FB1AFAB9          mov.l   #-4606h, r1
  FFF79FC6  3F6B26            rtsd    #98h, r6-r11
