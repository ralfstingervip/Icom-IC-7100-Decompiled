; ============================================================================
; Function: sub_FFF1A6AC
; Address:  0xFFF1A6AC - 0xFFF1A734 (size=136 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF08C1E (sub_FFF08BBB) [Code_Near_Call]
;   <- 0xFFF102F2 (sub_FFF10269) [Code_Near_Call]
;   <- 0xFFF1A8C1 (sub_FFF1A89B) [Code_Near_Call]
;   <- 0xFFF23803 (sub_FFF237C0) [Code_Near_Call]
;   <- 0xFFF3F514 (sub_FFF3F511) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
;   -> 0xFFF1A581 (sub_FFF1A581) [Code_Near_Call]
;   -> 0xFFF1A5C4 (sub_FFF1A5C4) [Code_Near_Call]
;   -> 0xFFF1A58D (sub_FFF1A58D) [Code_Near_Call]
;   -> 0xFFF1A79B (sub_FFF1A79B) [Code_Near_Jump]
; ============================================================================

sub_FFF1A6AC:
  ; XREF IN: 0xFFF08C1E(Code_Near_Call), 0xFFF102F2(Code_Near_Call), 0xFFF1A8C1(Code_Near_Call), 0xFFF23803(Code_Near_Call), 0xFFF3F514(Code_Near_Call)
  FFF1A6AC  6E68              pushm   r6-r8
  FFF1A6AE  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1A6B4  B241              movu.b  8[r4], r1
  FFF1A6B6  F54709            btst    #7, 9[r4].b
  FFF1A6B9  FCDB22            scgeu.l r2
  FFF1A6BC  64F1              and     #0Fh, r1
  FFF1A6BE  05C93DFF          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF1A6C2  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1A6C8  B245              movu.b  8[r4], r5
  FFF1A6CA  EF16              mov.l   r1, r6
  FFF1A6CC  6845              shlr    #4, r5
  FFF1A6CE  5B57              movu.b  r5, r7
  FFF1A6D0  39B1FE            bsr.w   sub_FFF1A581  ; XREF OUT: 0xFFF1A581:sub_FFF1A581
  FFF1A6D3  FBF262340000      mov.l   #byte_3462, r15  ; XREF OUT: 0x00003462:byte_3462
  FFF1A6D9  C3F1              mov.b   r1, [r15]
  FFF1A6DB  6101              cmp     #0, r1
  FFF1A6DD  210F              bne.b   loc_FFF1A6EC  ; XREF OUT: 0xFFF1A6EC:loc_FFF1A6EC
  FFF1A6DF  EF71              mov.l   r7, r1
  FFF1A6E1  39E3FE            bsr.w   sub_FFF1A5C4  ; XREF OUT: 0xFFF1A5C4:sub_FFF1A5C4
  FFF1A6E4  6603              mov.l   #0, r3
  FFF1A6E6  EF34              mov.l   r3, r4
  FFF1A6E8  EF38              mov.l   r3, r8
  FFF1A6EA  2E34              bra.b   loc_FFF1A71E  ; XREF OUT: 0xFFF1A71E:loc_FFF1A71E
loc_FFF1A6EC:
  ; XREF IN: 0xFFF1A6DD(Code_Near_Jump)
  FFF1A6EC  EF61              mov.l   r6, r1
  FFF1A6EE  EF72              mov.l   r7, r2
  FFF1A6F0  399DFE            bsr.w   sub_FFF1A58D  ; XREF OUT: 0xFFF1A58D:sub_FFF1A58D
  FFF1A6F3  6608              mov.l   #0, r8
  FFF1A6F5  EF14              mov.l   r1, r4
  FFF1A6F7  7543C8            mov.l   #-38h, r3
  FFF1A6FA  6146              cmp     #4, r6
  FFF1A6FC  201B              beq.b   loc_FFF1A717  ; XREF OUT: 0xFFF1A717:loc_FFF1A717
  FFF1A6FE  754332            mov.l   #32h, r3 ; '2'
  FFF1A701  6126              cmp     #2, r6
  FFF1A703  2114              bne.b   loc_FFF1A717  ; XREF OUT: 0xFFF1A717:loc_FFF1A717
  FFF1A705  76045802          cmp     #258h, r4
  FFF1A709  290E              blt.b   loc_FFF1A717  ; XREF OUT: 0xFFF1A717:loc_FFF1A717
  FFF1A70B  7218A8FD          add     #-258h, r1, r8
  FFF1A70F  FD748832          div     #32h, r8 ; '2'
  FFF1A713  FD748802          div     #2, r8
loc_FFF1A717:
  ; XREF IN: 0xFFF1A6FC(Code_Near_Jump), 0xFFF1A703(Code_Near_Jump), 0xFFF1A709(Code_Near_Jump)
  FFF1A717  FC2334            div     r3, r4
  FFF1A71A  FD748402          div     #2, r4
loc_FFF1A71E:
  ; XREF IN: 0xFFF1A6EA(Code_Near_Jump)
  FFF1A71E  FBF262340000      mov.l   #byte_3462, r15  ; XREF OUT: 0x00003462:byte_3462
  FFF1A724  D7F101            mov.w   r1, 2[r15]
  FFF1A727  C7F304            mov.b   r3, 4[r15]
  FFF1A72A  C7F405            mov.b   r4, 5[r15]
  FFF1A72D  C7F806            mov.b   r8, 6[r15]
  FFF1A730  6F68              popm    r6-r8
  FFF1A732  2E69              bra.b   sub_FFF1A79B  ; XREF OUT: 0xFFF1A79B:sub_FFF1A79B
