; ============================================================================
; Function: sub_FFF3D89B
; Address:  0xFFF3D89B - 0xFFF3D940 (size=165 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3D785 (sub_FFF3D6F5) [Code_Near_Call]
; ============================================================================

sub_FFF3D89B:
  ; XREF IN: 0xFFF3D785(Code_Near_Call)
  FFF3D89B  FB422FD90000      mov.l   #byte_D92F, r4  ; XREF OUT: 0x0000D92F:byte_D92F
  FFF3D8A1  B3C5              movu.b  0Eh[r4], r5
  FFF3D8A3  EF1F              mov.l   r1, r15
  FFF3D8A5  FB12B2360000      mov.l   #byte_36B2, r1  ; XREF OUT: 0x000036B2:byte_36B2
  FFF3D8AB  6105              cmp     #0, r5
  FFF3D8AD  212C              bne.b   loc_FFF3D8D9  ; XREF OUT: 0xFFF3D8D9:loc_FFF3D8D9
  FFF3D8AF  B34D              movu.b  0Dh[r4], r5
  FFF3D8B1  6105              cmp     #0, r5
  FFF3D8B3  2126              bne.b   loc_FFF3D8D9  ; XREF OUT: 0xFFF3D8D9:loc_FFF3D8D9
  FFF3D8B5  B01C              movu.b  1[r1], r4
  FFF3D8B7  6114              cmp     #1, r4
  FFF3D8B9  201D              beq.b   loc_FFF3D8D6  ; XREF OUT: 0xFFF3D8D6:loc_FFF3D8D6
  FFF3D8BB  591535            movu.b  35h[r1], r5
  FFF3D8BE  6105              cmp     #0, r5
  FFF3D8C0  15                beq.s   loc_FFF3D8C5  ; XREF OUT: 0xFFF3D8C5:loc_FFF3D8C5
  FFF3D8C1  6605              mov.l   #0, r5
  FFF3D8C3  2E18              bra.b   loc_FFF3D8DB  ; XREF OUT: 0xFFF3D8DB:loc_FFF3D8DB
loc_FFF3D8C5:
  ; XREF IN: 0xFFF3D8C0(Code_Near_Jump)
  FFF3D8C5  58F5              movu.b  [r15], r5
  FFF3D8C7  6105              cmp     #0, r5
  FFF3D8C9  1F                bne.s   loc_FFF3D8D0  ; XREF OUT: 0xFFF3D8D0:loc_FFF3D8D0
  FFF3D8CA  6104              cmp     #0, r4
  FFF3D8CC  200D              beq.b   loc_FFF3D8D9  ; XREF OUT: 0xFFF3D8D9:loc_FFF3D8D9
  FFF3D8CE  2E0D              bra.b   loc_FFF3D8DB  ; XREF OUT: 0xFFF3D8DB:loc_FFF3D8DB
loc_FFF3D8D0:
  ; XREF IN: 0xFFF3D8C9(Code_Near_Jump)
  FFF3D8D0  6115              cmp     #1, r5
  FFF3D8D2  14                beq.s   loc_FFF3D8D6  ; XREF OUT: 0xFFF3D8D6:loc_FFF3D8D6
  FFF3D8D3  6645              mov.l   #4, r5
  FFF3D8D5  0E                bra.s   loc_FFF3D8DB  ; XREF OUT: 0xFFF3D8DB:loc_FFF3D8DB
loc_FFF3D8D6:
  ; XREF IN: 0xFFF3D8B9(Code_Near_Jump), 0xFFF3D8D2(Code_Near_Jump)
  FFF3D8D6  6615              mov.l   #1, r5
  FFF3D8D8  0B                bra.s   loc_FFF3D8DB  ; XREF OUT: 0xFFF3D8DB:loc_FFF3D8DB
loc_FFF3D8D9:
  ; XREF IN: 0xFFF3D8AD(Code_Near_Jump), 0xFFF3D8B3(Code_Near_Jump), 0xFFF3D8CC(Code_Near_Jump)
  FFF3D8D9  6635              mov.l   #3, r5
loc_FFF3D8DB:
  ; XREF IN: 0xFFF3D8C3(Code_Near_Jump), 0xFFF3D8CE(Code_Near_Jump), 0xFFF3D8D5(Code_Near_Jump), 0xFFF3D8D8(Code_Near_Jump)
  FFF3D8DB  6105              cmp     #0, r5
  FFF3D8DD  200C              beq.b   loc_FFF3D8E9  ; XREF OUT: 0xFFF3D8E9:loc_FFF3D8E9
  FFF3D8DF  6115              cmp     #1, r5
  FFF3D8E1  2027              beq.b   loc_FFF3D908  ; XREF OUT: 0xFFF3D908:loc_FFF3D908
  FFF3D8E3  6135              cmp     #3, r5
  FFF3D8E5  2034              beq.b   loc_FFF3D919  ; XREF OUT: 0xFFF3D919:loc_FFF3D919
  FFF3D8E7  2E3F              bra.b   loc_FFF3D926  ; XREF OUT: 0xFFF3D926:loc_FFF3D926
loc_FFF3D8E9:
  ; XREF IN: 0xFFF3D8DD(Code_Near_Jump)
  FFF3D8E9  B01A              movu.b  1[r1], r2
  FFF3D8EB  712401            add     #1, r2, r4
  FFF3D8EE  801C              mov.b   r4, 1[r1]
  FFF3D8F0  71141C            add     #1Ch, r1, r4
  FFF3D8F3  FEC243            movu.b  [r2, r4], r3
  FFF3D8F6  F9143501          mov.b   #1, 35h[r1]
  FFF3D8FA  7553FF            cmp     #-1, r3
  FFF3D8FD  2130              bne.b   loc_FFF3D92D  ; XREF OUT: 0xFFF3D92D:loc_FFF3D92D
  FFF3D8FF  3C1100            mov.b   #0, 1[r1]
  FFF3D902  F9143500          mov.b   #0, 35h[r1]
  FFF3D906  2E27              bra.b   loc_FFF3D92D  ; XREF OUT: 0xFFF3D92D:loc_FFF3D92D
loc_FFF3D908:
  ; XREF IN: 0xFFF3D8E1(Code_Near_Jump)
  FFF3D908  FB4262CAF9FF      mov.l   #unk_FFF9CA62, r4  ; XREF OUT: 0xFFF9CA62:unk_FFF9CA62
  FFF3D90E  B04B              movu.b  1[r4], r3
  FFF3D910  3C1100            mov.b   #0, 1[r1]
  FFF3D913  F9143100          mov.b   #0, 31h[r1]
  FFF3D917  2E16              bra.b   loc_FFF3D92D  ; XREF OUT: 0xFFF3D92D:loc_FFF3D92D
loc_FFF3D919:
  ; XREF IN: 0xFFF3D8E5(Code_Near_Jump)
  FFF3D919  B092              movu.b  2[r1], r2
  FFF3D91B  711401            add     #1, r1, r4
  FFF3D91E  FEC243            movu.b  [r2, r4], r3
  FFF3D921  6212              add     #1, r2
  FFF3D923  8092              mov.b   r2, 2[r1]
  FFF3D925  08                bra.s   loc_FFF3D92D  ; XREF OUT: 0xFFF3D92D:loc_FFF3D92D
loc_FFF3D926:
  ; XREF IN: 0xFFF3D8E7(Code_Near_Jump)
  FFF3D926  5812              movu.b  [r1], r2
  FFF3D928  62A1              add     #0Ah, r1
  FFF3D92A  FEC213            movu.b  [r2, r1], r3
loc_FFF3D92D:
  ; XREF IN: 0xFFF3D8FD(Code_Near_Jump), 0xFFF3D906(Code_Near_Jump), 0xFFF3D917(Code_Near_Jump), 0xFFF3D925(Code_Near_Jump)
  FFF3D92D  58F4              movu.b  [r15], r4
  FFF3D92F  6104              cmp     #0, r4
  FFF3D931  200C              beq.b   loc_FFF3D93D  ; XREF OUT: 0xFFF3D93D:loc_FFF3D93D
  FFF3D933  6105              cmp     #0, r5
  FFF3D935  10                beq.s   loc_FFF3D93D  ; XREF OUT: 0xFFF3D93D:loc_FFF3D93D
  FFF3D936  6135              cmp     #3, r5
  FFF3D938  15                beq.s   loc_FFF3D93D  ; XREF OUT: 0xFFF3D93D:loc_FFF3D93D
  FFF3D939  6214              add     #1, r4
  FFF3D93B  C3F4              mov.b   r4, [r15]
loc_FFF3D93D:
  ; XREF IN: 0xFFF3D931(Code_Near_Jump), 0xFFF3D935(Code_Near_Jump), 0xFFF3D938(Code_Near_Jump)
  FFF3D93D  EF31              mov.l   r3, r1
  FFF3D93F  02                rts
