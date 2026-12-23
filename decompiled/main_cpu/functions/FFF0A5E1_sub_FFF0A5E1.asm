; ============================================================================
; Function: sub_FFF0A5E1
; Address:  0xFFF0A5E1 - 0xFFF0A61C (size=59 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0A62F (sub_FFF0A61C) [Code_Near_Call]
;   <- 0xFFF0A69D (sub_FFF0A686) [Code_Near_Call]
;   <- 0xFFF0A994 (sub_FFF0A984) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF2B06D (sub_FFF2B06D) [Code_Near_Call]
; ============================================================================

sub_FFF0A5E1:
  ; XREF IN: 0xFFF0A62F(Code_Near_Call), 0xFFF0A69D(Code_Near_Call), 0xFFF0A994(Code_Near_Call)
  FFF0A5E1  7EA6              push.l  r6
  FFF0A5E3  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF0A5E9  5A45B105          movu.b  5B1h[r4], r5
  FFF0A5ED  6606              mov.l   #0, r6
  FFF0A5EF  6105              cmp     #0, r5
  FFF0A5F1  2124              bne.b   loc_FFF0A615  ; XREF OUT: 0xFFF0A615:loc_FFF0A615
  FFF0A5F3  05B78F03          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0A5F7  6101              cmp     #0, r1
  FFF0A5F9  211C              bne.b   loc_FFF0A615  ; XREF OUT: 0xFFF0A615:loc_FFF0A615
  FFF0A5FB  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0A601  F5574A            btst    #7, 4Ah[r5].b
  FFF0A604  2113              bne.b   loc_FFF0A617  ; XREF OUT: 0xFFF0A617:loc_FFF0A617
  FFF0A606  F5564A            btst    #6, 4Ah[r5].b
  FFF0A609  200E              beq.b   loc_FFF0A617  ; XREF OUT: 0xFFF0A617:loc_FFF0A617
  FFF0A60B  59514B            movu.b  4Bh[r5], r1
  FFF0A60E  055F0A02          bsr.a   sub_FFF2B06D  ; XREF OUT: 0xFFF2B06D:sub_FFF2B06D
  FFF0A612  6101              cmp     #0, r1
  FFF0A614  1B                bne.s   loc_FFF0A617  ; XREF OUT: 0xFFF0A617:loc_FFF0A617
loc_FFF0A615:
  ; XREF IN: 0xFFF0A5F1(Code_Near_Jump), 0xFFF0A5F9(Code_Near_Jump)
  FFF0A615  6616              mov.l   #1, r6
loc_FFF0A617:
  ; XREF IN: 0xFFF0A604(Code_Near_Jump), 0xFFF0A609(Code_Near_Jump), 0xFFF0A614(Code_Near_Jump)
  FFF0A617  EF61              mov.l   r6, r1
  FFF0A619  3F6601            rtsd    #4, r6-r6
