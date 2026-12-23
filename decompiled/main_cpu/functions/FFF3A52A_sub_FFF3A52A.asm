; ============================================================================
; Function: sub_FFF3A52A
; Address:  0xFFF3A52A - 0xFFF3A59C (size=114 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF3A0AF (sub_FFF39FB2) [Code_Near_Call]
;   <- 0xFFF3A2E3 (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF3A524 (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF3A8CF (sub_FFF2B1FC) [Code_Near_Jump]
; Callees (6):
;   -> 0xFFF3A690 (sub_FFF3A690) [Code_Near_Call]
;   -> 0xFFF3A786 (sub_FFF3A786) [Code_Near_Call]
;   -> 0xFFF3A7DD (sub_FFF3A7DD) [Code_Near_Call]
;   -> 0xFFF3A59C (sub_FFF3A59C) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Jump]
; ============================================================================

sub_FFF3A52A:
  ; XREF IN: 0xFFF3A0AF(Code_Near_Call), 0xFFF3A2E3(Code_Near_Call), 0xFFF3A524(Code_Near_Call), 0xFFF3A8CF(Code_Near_Jump)
  FFF3A52A  6605              mov.l   #0, r5
  FFF3A52C  FB421DD90000      mov.l   #byte_D91D, r4  ; XREF OUT: 0x0000D91D:byte_D91D
  FFF3A532  C345              mov.b   r5, [r4]
  FFF3A534  FB421ED90000      mov.l   #byte_D91E, r4  ; XREF OUT: 0x0000D91E:byte_D91E
  FFF3A53A  C345              mov.b   r5, [r4]
  FFF3A53C  FB42C0D50000      mov.l   #byte_D5C0, r4  ; XREF OUT: 0x0000D5C0:byte_D5C0
  FFF3A542  F84400            mov.b   #0, [r4]
  FFF3A545  FB4288080000      mov.l   #byte_888, r4  ; XREF OUT: 0x00000888:byte_888
  FFF3A54B  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A551  3D4701            mov.w   #1, 0Eh[r4]
  FFF3A554  593432            movu.b  32h[r3], r4
  FFF3A557  FB5224DA0000      mov.l   #byte_DA24, r5  ; XREF OUT: 0x0000DA24:byte_DA24
  FFF3A55D  6D94              shll    #19h, r4
  FFF3A55F  69C4              shlr    #1Ch, r4
  FFF3A561  5B44              movu.b  r4, r4
  FFF3A563  3C5100            mov.b   #0, 1[r5]
  FFF3A566  EF45              mov.l   r4, r5
  FFF3A568  6435              and     #3, r5
  FFF3A56A  6125              cmp     #2, r5
  FFF3A56C  1E                bne.s   loc_FFF3A572  ; XREF OUT: 0xFFF3A572:loc_FFF3A572
  FFF3A56D  392301            bsr.w   sub_FFF3A690  ; XREF OUT: 0xFFF3A690:sub_FFF3A690
  FFF3A570  2E14              bra.b   loc_FFF3A584  ; XREF OUT: 0xFFF3A584:loc_FFF3A584
loc_FFF3A572:
  ; XREF IN: 0xFFF3A56C(Code_Near_Jump)
  FFF3A572  6134              cmp     #3, r4
  FFF3A574  1E                bne.s   loc_FFF3A57A  ; XREF OUT: 0xFFF3A57A:loc_FFF3A57A
  FFF3A575  391102            bsr.w   sub_FFF3A786  ; XREF OUT: 0xFFF3A786:sub_FFF3A786
  FFF3A578  2E0C              bra.b   loc_FFF3A584  ; XREF OUT: 0xFFF3A584:loc_FFF3A584
loc_FFF3A57A:
  ; XREF IN: 0xFFF3A574(Code_Near_Jump)
  FFF3A57A  6174              cmp     #7, r4
  FFF3A57C  1D                bne.s   loc_FFF3A581  ; XREF OUT: 0xFFF3A581:loc_FFF3A581
  FFF3A57D  396002            bsr.w   sub_FFF3A7DD  ; XREF OUT: 0xFFF3A7DD:sub_FFF3A7DD
  FFF3A580  0C                bra.s   loc_FFF3A584  ; XREF OUT: 0xFFF3A584:loc_FFF3A584
loc_FFF3A581:
  ; XREF IN: 0xFFF3A57C(Code_Near_Jump)
  FFF3A581  391B00            bsr.w   sub_FFF3A59C  ; XREF OUT: 0xFFF3A59C:sub_FFF3A59C
loc_FFF3A584:
  ; XREF IN: 0xFFF3A570(Code_Near_Jump), 0xFFF3A578(Code_Near_Jump), 0xFFF3A580(Code_Near_Jump)
  FFF3A584  6101              cmp     #0, r1
  FFF3A586  2015              beq.b   loc_FFF3A59B  ; XREF OUT: 0xFFF3A59B:loc_FFF3A59B
  FFF3A588  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A58E  F53732            btst    #7, 32h[r3].b
  FFF3A591  12                beq.s   loc_FFF3A59B  ; XREF OUT: 0xFFF3A59B:loc_FFF3A59B
  FFF3A592  39F9FB            bsr.w   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF3A595  6621              mov.l   #2, r1
  FFF3A597  0439B6FC          bra.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF3A59B:
  ; XREF IN: 0xFFF3A586(Code_Near_Jump), 0xFFF3A591(Code_Near_Jump)
  FFF3A59B  02                rts
