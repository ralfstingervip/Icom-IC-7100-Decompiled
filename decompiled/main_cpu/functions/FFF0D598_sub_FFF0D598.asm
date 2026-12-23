; ============================================================================
; Function: sub_FFF0D598
; Address:  0xFFF0D598 - 0xFFF0D661 (size=201 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0C362 (sub_FFF0C33E) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
;   -> 0xFFF0D444 (sub_FFF0D444) [Code_Near_Call]
;   -> 0xFFF29B8A (sub_FFF29B8A) [Code_Near_Call]
;   -> 0xFFF0D47F (sub_FFF0D47F) [Code_Near_Call]
;   -> 0xFFF1D4BD (sub_FFF1D4BD) [Code_Near_Call]
;   -> 0xFFF1D516 (sub_FFF1D516) [Code_Near_Call]
; ============================================================================

sub_FFF0D598:
  ; XREF IN: 0xFFF0C362(Code_Near_Call)
  FFF0D598  7EA6              push.l  r6
  FFF0D59A  6080              sub     #8, sp
  FFF0D59C  6606              mov.l   #0, r6
  FFF0D59E  736101CB01        add     #1CB01h, r6, r1
  FFF0D5A3  8106              mov.b   r6, 8+var_4[sp]
  FFF0D5A5  C306              mov.b   r6, 8+var_8[sp]
  FFF0D5A7  EF02              mov.l   sp, r2
  FFF0D5A9  4361              sub     r6, r1
  FFF0D5AB  6613              mov.l   #1, r3
  FFF0D5AD  0501A000          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF0D5B1  F00B              bclr    #3, [sp].b
  FFF0D5B3  736101CB01        add     #1CB01h, r6, r1
  FFF0D5B8  EF02              mov.l   sp, r2
  FFF0D5BA  4361              sub     r6, r1
  FFF0D5BC  6613              mov.l   #1, r3
  FFF0D5BE  058F9F00          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF0D5C2  736130CE01        add     #1CE30h, r6, r1
  FFF0D5C7  710204            add     #8+var_4, sp, r2
  FFF0D5CA  4361              sub     r6, r1
  FFF0D5CC  6613              mov.l   #1, r3
  FFF0D5CE  057F9F00          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF0D5D2  FB426F8B0000      mov.l   #byte_8B6F, r4  ; XREF OUT: 0x00008B6F:byte_8B6F
  FFF0D5D8  5845              movu.b  [r4], r5
  FFF0D5DA  6115              cmp     #1, r5
  FFF0D5DC  211D              bne.b   loc_FFF0D5F9  ; XREF OUT: 0xFFF0D5F9:loc_FFF0D5F9
  FFF0D5DE  FB42C08A0000      mov.l   #byte_8AC0, r4  ; XREF OUT: 0x00008AC0:byte_8AC0
  FFF0D5E4  5845              movu.b  [r4], r5
  FFF0D5E6  6125              cmp     #2, r5
  FFF0D5E8  2111              bne.b   loc_FFF0D5F9  ; XREF OUT: 0xFFF0D5F9:loc_FFF0D5F9
  FFF0D5EA  395AFE            bsr.w   sub_FFF0D444  ; XREF OUT: 0xFFF0D444:sub_FFF0D444
  FFF0D5ED  6101              cmp     #0, r1
  FFF0D5EF  12                beq.s   loc_FFF0D5F9  ; XREF OUT: 0xFFF0D5F9:loc_FFF0D5F9
  FFF0D5F0  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0D5F6  F15012            bset    #0, 12h[r5].b
loc_FFF0D5F9:
  ; XREF IN: 0xFFF0D5DC(Code_Near_Jump), 0xFFF0D5E8(Code_Near_Jump), 0xFFF0D5EF(Code_Near_Jump)
  FFF0D5F9  0591C501          bsr.a   sub_FFF29B8A  ; XREF OUT: 0xFFF29B8A:sub_FFF29B8A
  FFF0D5FD  6101              cmp     #0, r1
  FFF0D5FF  2123              bne.b   loc_FFF0D622  ; XREF OUT: 0xFFF0D622:loc_FFF0D622
  FFF0D601  397EFE            bsr.w   sub_FFF0D47F  ; XREF OUT: 0xFFF0D47F:sub_FFF0D47F
  FFF0D604  6101              cmp     #0, r1
  FFF0D606  12                beq.s   loc_FFF0D610  ; XREF OUT: 0xFFF0D610:loc_FFF0D610
  FFF0D607  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0D60D  F15012            bset    #0, 12h[r5].b
loc_FFF0D610:
  ; XREF IN: 0xFFF0D606(Code_Near_Jump)
  FFF0D610  6605              mov.l   #0, r5
  FFF0D612  735154C901        add     #1C954h, r5, r1
  FFF0D617  710204            add     #8+var_4, sp, r2
  FFF0D61A  4361              sub     r6, r1
  FFF0D61C  6613              mov.l   #1, r3
  FFF0D61E  052F9F00          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
loc_FFF0D622:
  ; XREF IN: 0xFFF0D5FF(Code_Near_Jump)
  FFF0D622  6605              mov.l   #0, r5
  FFF0D624  73517BCE01        add     #1CE7Bh, r5, r1
  FFF0D629  FB22C98A0000      mov.l   #byte_8AC9, r2  ; XREF OUT: 0x00008AC9:byte_8AC9
  FFF0D62F  4361              sub     r6, r1
  FFF0D631  6613              mov.l   #1, r3
  FFF0D633  051A9F00          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF0D637  6605              mov.l   #0, r5
  FFF0D639  73517CCE01        add     #1CE7Ch, r5, r1
  FFF0D63E  FB22CA8A0000      mov.l   #byte_8ACA, r2  ; XREF OUT: 0x00008ACA:byte_8ACA
  FFF0D644  4361              sub     r6, r1
  FFF0D646  6613              mov.l   #1, r3
  FFF0D648  05059F00          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
  FFF0D64C  0571FE00          bsr.a   sub_FFF1D4BD  ; XREF OUT: 0xFFF1D4BD:sub_FFF1D4BD
  FFF0D650  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0D656  F55012            btst    #0, 12h[r5].b
  FFF0D659  15                beq.s   loc_FFF0D65E  ; XREF OUT: 0xFFF0D65E:loc_FFF0D65E
  FFF0D65A  05BCFE00          bsr.a   sub_FFF1D516  ; XREF OUT: 0xFFF1D516:sub_FFF1D516
loc_FFF0D65E:
  ; XREF IN: 0xFFF0D659(Code_Near_Jump)
  FFF0D65E  3F6603            rtsd    #0Ch, r6-r6
