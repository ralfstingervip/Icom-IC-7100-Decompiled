; ============================================================================
; Function: sub_FFF3D6F5
; Address:  0xFFF3D6F5 - 0xFFF3D7FE (size=265 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF1CE1E (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF28D95 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF29077 (sub_FFF28FBC) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF3D613 (sub_FFF3D613) [Code_Near_Call]
;   -> 0xFFF3D0F0 (sub_FFF3D0F0) [Code_Near_Call]
;   -> 0xFFF3D7FE (sub_FFF3D7FE) [Code_Near_Call]
;   -> 0xFFF3D89B (sub_FFF3D89B) [Code_Near_Call]
;   -> 0xFFF3D940 (sub_FFF3D940) [Code_Near_Call]
; ============================================================================

sub_FFF3D6F5:
  ; XREF IN: 0xFFF1CE1E(Code_Near_Call), 0xFFF28D95(Code_Near_Call), 0xFFF29077(Code_Near_Call)
  FFF3D6F5  391EFF            bsr.w   sub_FFF3D613  ; XREF OUT: 0xFFF3D613:sub_FFF3D613
  FFF3D6F8  7EA6              push.l  r6
  FFF3D6FA  FB62B2360000      mov.l   #byte_36B2, r6  ; XREF OUT: 0x000036B2:byte_36B2
  FFF3D700  59642C            movu.b  2Ch[r6], r4
  FFF3D703  6104              cmp     #0, r4
  FFF3D705  3BDF00            bne.w   loc_FFF3D7E4  ; XREF OUT: 0xFFF3D7E4:loc_FFF3D7E4
  FFF3D708  FB522C040000      mov.l   #byte_42C, r5  ; XREF OUT: 0x0000042C:byte_42C
  FFF3D70E  F55002            btst    #0, 2[r5].b
  FFF3D711  3BD300            bne.w   loc_FFF3D7E4  ; XREF OUT: 0xFFF3D7E4:loc_FFF3D7E4
  FFF3D714  5865              movu.b  [r6], r5
  FFF3D716  6105              cmp     #0, r5
  FFF3D718  2136              bne.b   loc_FFF3D74E  ; XREF OUT: 0xFFF3D74E:loc_FFF3D74E
  FFF3D71A  B06D              movu.b  1[r6], r5
  FFF3D71C  6105              cmp     #0, r5
  FFF3D71E  2130              bne.b   loc_FFF3D74E  ; XREF OUT: 0xFFF3D74E:loc_FFF3D74E
  FFF3D720  B0E5              movu.b  2[r6], r5
  FFF3D722  6105              cmp     #0, r5
  FFF3D724  212A              bne.b   loc_FFF3D74E  ; XREF OUT: 0xFFF3D74E:loc_FFF3D74E
  FFF3D726  596534            movu.b  34h[r6], r5
  FFF3D729  6105              cmp     #0, r5
  FFF3D72B  2015              beq.b   loc_FFF3D740  ; XREF OUT: 0xFFF3D740:loc_FFF3D740
  FFF3D72D  6605              mov.l   #0, r5
  FFF3D72F  FB422FD90000      mov.l   #byte_D92F, r4  ; XREF OUT: 0x0000D92F:byte_D92F
  FFF3D735  834D              mov.b   r5, 0Dh[r4]
  FFF3D737  83C5              mov.b   r5, 0Eh[r4]
  FFF3D739  F9643400          mov.b   #0, 34h[r6]
  FFF3D73D  3F6601            rtsd    #4, r6-r6
loc_FFF3D740:
  ; XREF IN: 0xFFF3D72B(Code_Near_Jump)
  FFF3D740  596531            movu.b  31h[r6], r5
  FFF3D743  6105              cmp     #0, r5
  FFF3D745  3AB600            beq.w   loc_FFF3D7FB  ; XREF OUT: 0xFFF3D7FB:loc_FFF3D7FB
  FFF3D748  39A8F9            bsr.w   sub_FFF3D0F0  ; XREF OUT: 0xFFF3D0F0:sub_FFF3D0F0
  FFF3D74B  3F6601            rtsd    #4, r6-r6
loc_FFF3D74E:
  ; XREF IN: 0xFFF3D718(Code_Near_Jump), 0xFFF3D71E(Code_Near_Jump), 0xFFF3D724(Code_Near_Jump)
  FFF3D74E  59652A            movu.b  2Ah[r6], r5
  FFF3D751  6105              cmp     #0, r5
  FFF3D753  2117              bne.b   loc_FFF3D76A  ; XREF OUT: 0xFFF3D76A:loc_FFF3D76A
  FFF3D755  F9642A01          mov.b   #1, 2Ah[r6]
  FFF3D759  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF3D75F  3C5D00            mov.b   #0, 0Dh[r5]
  FFF3D762  399C00            bsr.w   sub_FFF3D7FE  ; XREF OUT: 0xFFF3D7FE:sub_FFF3D7FE
  FFF3D765  94E1              mov.w   r1, 24h[r6]
  FFF3D767  3F6601            rtsd    #4, r6-r6
loc_FFF3D76A:
  ; XREF IN: 0xFFF3D753(Code_Near_Jump)
  FFF3D76A  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF3D770  B35C              movu.b  0Dh[r5], r4
  FFF3D772  BCE5              movu.w  24h[r6], r5
  FFF3D774  6A25              shar    #2, r5
  FFF3D776  5B55              movu.b  r5, r5
  FFF3D778  4754              cmp     r5, r4
  FFF3D77A  2805              bge.b   loc_FFF3D77F  ; XREF OUT: 0xFFF3D77F:loc_FFF3D77F
  FFF3D77C  387F00            bra.w   loc_FFF3D7FB  ; XREF OUT: 0xFFF3D7FB:loc_FFF3D7FB
loc_FFF3D77F:
  ; XREF IN: 0xFFF3D77A(Code_Near_Jump)
  FFF3D77F  F9642A00          mov.b   #0, 2Ah[r6]
  FFF3D783  EF61              mov.l   r6, r1
  FFF3D785  391601            bsr.w   sub_FFF3D89B  ; XREF OUT: 0xFFF3D89B:sub_FFF3D89B
  FFF3D788  C7612B            mov.b   r1, 2Bh[r6]
  FFF3D78B  755110            cmp     #10h, r1
  FFF3D78E  15                beq.s   loc_FFF3D793  ; XREF OUT: 0xFFF3D793:loc_FFF3D793
  FFF3D78F  75513A            cmp     #3Ah, r1 ; ':'
  FFF3D792  1C                bne.s   loc_FFF3D796  ; XREF OUT: 0xFFF3D796:loc_FFF3D796
loc_FFF3D793:
  ; XREF IN: 0xFFF3D78E(Code_Near_Jump)
  FFF3D793  F86400            mov.b   #0, [r6]
loc_FFF3D796:
  ; XREF IN: 0xFFF3D792(Code_Near_Jump)
  FFF3D796  7551C0            cmp     #-40h, r1
  FFF3D799  2111              bne.b   loc_FFF3D7AA  ; XREF OUT: 0xFFF3D7AA:loc_FFF3D7AA
  FFF3D79B  FB423FD90000      mov.l   #byte_D93F, r4  ; XREF OUT: 0x0000D93F:byte_D93F
  FFF3D7A1  F84400            mov.b   #0, [r4]
  FFF3D7A4  F86400            mov.b   #0, [r6]
  FFF3D7A7  3F6601            rtsd    #4, r6-r6
loc_FFF3D7AA:
  ; XREF IN: 0xFFF3D799(Code_Near_Jump)
  FFF3D7AA  7551FF            cmp     #-1, r1
  FFF3D7AD  1F                bne.s   loc_FFF3D7B4  ; XREF OUT: 0xFFF3D7B4:loc_FFF3D7B4
  FFF3D7AE  3C6100            mov.b   #0, 1[r6]
  FFF3D7B1  3F6601            rtsd    #4, r6-r6
loc_FFF3D7B4:
  ; XREF IN: 0xFFF3D7AD(Code_Near_Jump)
  FFF3D7B4  7551BF            cmp     #-41h, r1
  FFF3D7B7  210E              bne.b   loc_FFF3D7C5  ; XREF OUT: 0xFFF3D7C5:loc_FFF3D7C5
  FFF3D7B9  6605              mov.l   #0, r5
  FFF3D7BB  80E5              mov.b   r5, 2[r6]
  FFF3D7BD  D365              mov.w   r5, [r6]
  FFF3D7BF  C76531            mov.b   r5, 31h[r6]
  FFF3D7C2  3F6601            rtsd    #4, r6-r6
loc_FFF3D7C5:
  ; XREF IN: 0xFFF3D7B7(Code_Near_Jump)
  FFF3D7C5  7551BE            cmp     #-42h, r1
  FFF3D7C8  1E                bne.s   loc_FFF3D7CE  ; XREF OUT: 0xFFF3D7CE:loc_FFF3D7CE
  FFF3D7C9  F9643301          mov.b   #1, 33h[r6]
  FFF3D7CD  0A                bra.s   loc_FFF3D7D7  ; XREF OUT: 0xFFF3D7D7:loc_FFF3D7D7
loc_FFF3D7CE:
  ; XREF IN: 0xFFF3D7C8(Code_Near_Jump)
  FFF3D7CE  7551C2            cmp     #-3Eh, r1
  FFF3D7D1  210D              bne.b   loc_FFF3D7DE  ; XREF OUT: 0xFFF3D7DE:loc_FFF3D7DE
  FFF3D7D3  F9643201          mov.b   #1, 32h[r6]
loc_FFF3D7D7:
  ; XREF IN: 0xFFF3D7CD(Code_Near_Jump)
  FFF3D7D7  F9642A00          mov.b   #0, 2Ah[r6]
  FFF3D7DB  3F6601            rtsd    #4, r6-r6
loc_FFF3D7DE:
  ; XREF IN: 0xFFF3D7D1(Code_Near_Jump)
  FFF3D7DE  396201            bsr.w   sub_FFF3D940  ; XREF OUT: 0xFFF3D940:sub_FFF3D940
  FFF3D7E1  3F6601            rtsd    #4, r6-r6
loc_FFF3D7E4:
  ; XREF IN: 0xFFF3D705(Code_Near_Jump), 0xFFF3D711(Code_Near_Jump)
  FFF3D7E4  6104              cmp     #0, r4
  FFF3D7E6  2015              beq.b   loc_FFF3D7FB  ; XREF OUT: 0xFFF3D7FB:loc_FFF3D7FB
  FFF3D7E8  FB422BDA0000      mov.l   #byte_DA2B, r4  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF3D7EE  B34D              movu.b  0Dh[r4], r5
  FFF3D7F0  61C5              cmp     #0Ch, r5
  FFF3D7F2  2909              blt.b   loc_FFF3D7FB  ; XREF OUT: 0xFFF3D7FB:loc_FFF3D7FB
  FFF3D7F4  F9642C00          mov.b   #0, 2Ch[r6]
  FFF3D7F8  3F6601            rtsd    #4, r6-r6
loc_FFF3D7FB:
  ; XREF IN: 0xFFF3D745(Code_Near_Jump), 0xFFF3D77C(Code_Near_Jump), 0xFFF3D7E6(Code_Near_Jump), 0xFFF3D7F2(Code_Near_Jump)
  FFF3D7FB  3F6601            rtsd    #4, r6-r6
