; ============================================================================
; Function: sub_FFF0D353
; Address:  0xFFF0D353 - 0xFFF0D3B1 (size=94 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0C940 (sub_FFF0C94B) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF0C192 (sub_FFF0C192) [Code_Near_Call]
;   -> 0xFFF0C186 (sub_FFF0C186) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF0C19B (sub_FFF0C19B) [Code_Near_Jump]
;   -> 0xFFF0C249 (sub_FFF0C249) [Code_Near_Call]
; ============================================================================

sub_FFF0D353:
  ; XREF IN: 0xFFF0C940(Code_Near_Call)
  FFF0D353  393FEE            bsr.w   sub_FFF0C192  ; XREF OUT: 0xFFF0C192:sub_FFF0C192
  FFF0D356  6101              cmp     #0, r1
  FFF0D358  2158              bne.b   loc_FFF0D3B0  ; XREF OUT: 0xFFF0D3B0:loc_FFF0D3B0
  FFF0D35A  FB4274030000      mov.l   #byte_374, r4  ; XREF OUT: 0x00000374:byte_374
  FFF0D360  5845              movu.b  [r4], r5
  FFF0D362  6135              cmp     #3, r5
  FFF0D364  214C              bne.b   loc_FFF0D3B0  ; XREF OUT: 0xFFF0D3B0:loc_FFF0D3B0
  FFF0D366  F54411            btst    #4, 11h[r4].b
  FFF0D369  FCDB52            scgeu.l r5
  FFF0D36C  2044              beq.b   loc_FFF0D3B0  ; XREF OUT: 0xFFF0D3B0:loc_FFF0D3B0
  FFF0D36E  F14C11            bclr    #4, 11h[r4].b
  FFF0D371  F54311            btst    #3, 11h[r4].b
  FFF0D374  FCDB52            scgeu.l r5
  FFF0D377  202E              beq.b   loc_FFF0D3A5  ; XREF OUT: 0xFFF0D3A5:loc_FFF0D3A5
  FFF0D379  F54712            btst    #7, 12h[r4].b
  FFF0D37C  FCDB52            scgeu.l r5
  FFF0D37F  15                beq.s   loc_FFF0D384  ; XREF OUT: 0xFFF0D384:loc_FFF0D384
  FFF0D380  6651              mov.l   #5, r1
  FFF0D382  2E0E              bra.b   loc_FFF0D390  ; XREF OUT: 0xFFF0D390:loc_FFF0D390
loc_FFF0D384:
  ; XREF IN: 0xFFF0D37F(Code_Near_Jump)
  FFF0D384  F54011            btst    #0, 11h[r4].b
  FFF0D387  FCDB52            scgeu.l r5
  FFF0D38A  14                beq.s   loc_FFF0D38E  ; XREF OUT: 0xFFF0D38E:loc_FFF0D38E
  FFF0D38B  6641              mov.l   #4, r1
  FFF0D38D  0B                bra.s   loc_FFF0D390  ; XREF OUT: 0xFFF0D390:loc_FFF0D390
loc_FFF0D38E:
  ; XREF IN: 0xFFF0D38A(Code_Near_Jump)
  FFF0D38E  6611              mov.l   #1, r1
loc_FFF0D390:
  ; XREF IN: 0xFFF0D382(Code_Near_Jump), 0xFFF0D38D(Code_Near_Jump)
  FFF0D390  39F6ED            bsr.w   sub_FFF0C186  ; XREF OUT: 0xFFF0C186:sub_FFF0C186
  FFF0D393  754111            mov.l   #11h, r1
  FFF0D396  053A88FF          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF0D39A  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0D3A0  F054              bset    #4, [r5].b
  FFF0D3A2  38F9ED            bra.w   sub_FFF0C19B  ; XREF OUT: 0xFFF0C19B:sub_FFF0C19B
loc_FFF0D3A5:
  ; XREF IN: 0xFFF0D377(Code_Near_Jump)
  FFF0D3A5  39A4EE            bsr.w   sub_FFF0C249  ; XREF OUT: 0xFFF0C249:sub_FFF0C249
  FFF0D3A8  FB5206D90000      mov.l   #byte_D906, r5  ; XREF OUT: 0x0000D906:byte_D906
  FFF0D3AE  F057              bset    #7, [r5].b
loc_FFF0D3B0:
  ; XREF IN: 0xFFF0D358(Code_Near_Jump), 0xFFF0D364(Code_Near_Jump), 0xFFF0D36C(Code_Near_Jump)
  FFF0D3B0  02                rts
