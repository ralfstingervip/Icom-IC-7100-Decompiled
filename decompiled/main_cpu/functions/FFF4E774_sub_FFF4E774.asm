; ============================================================================
; Function: sub_FFF4E774
; Address:  0xFFF4E774 - 0xFFF4E840 (size=204 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4ECE1 (sub_FFF4EBC0) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF4DCA1 (sub_FFF4DCA1) [Code_Near_Call]
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF4E732 (sub_FFF4E732) [Code_Near_Call]
;   -> 0xFFF4E753 (sub_FFF4E753) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
;   -> 0xFFF4E840 (sub_FFF4E840) [Code_Near_Call]
; ============================================================================

sub_FFF4E774:
  ; XREF IN: 0xFFF4ECE1(Code_Near_Call)
  FFF4E774  7EA6              push.l  r6
  FFF4E776  052BF5FF          bsr.a   sub_FFF4DCA1  ; XREF OUT: 0xFFF4DCA1:sub_FFF4DCA1
  FFF4E77A  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF4E780  F456              btst    #6, [r5].b
  FFF4E782  3AAB00            beq.w   loc_FFF4E82D  ; XREF OUT: 0xFFF4E82D:loc_FFF4E82D
  FFF4E785  EF16              mov.l   r1, r6
  FFF4E787  6611              mov.l   #1, r1
  FFF4E789  05A150FF          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF4E78D  6101              cmp     #0, r1
  FFF4E78F  2161              bne.b   loc_FFF4E7F0  ; XREF OUT: 0xFFF4E7F0:loc_FFF4E7F0
  FFF4E791  6186              cmp     #8, r6
  FFF4E793  2161              bne.b   loc_FFF4E7F4  ; XREF OUT: 0xFFF4E7F4:loc_FFF4E7F4
  FFF4E795  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF4E79B  5845              movu.b  [r4], r5
  FFF4E79D  6105              cmp     #0, r5
  FFF4E79F  2055              beq.b   loc_FFF4E7F4  ; XREF OUT: 0xFFF4E7F4:loc_FFF4E7F4
  FFF4E7A1  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF4E7A7  F450              btst    #0, [r5].b
  FFF4E7A9  200E              beq.b   loc_FFF4E7B7  ; XREF OUT: 0xFFF4E7B7:loc_FFF4E7B7
  FFF4E7AB  6601              mov.l   #0, r1
  FFF4E7AD  3985FF            bsr.w   sub_FFF4E732  ; XREF OUT: 0xFFF4E732:sub_FFF4E732
  FFF4E7B0  6601              mov.l   #0, r1
  FFF4E7B2  39A1FF            bsr.w   sub_FFF4E753  ; XREF OUT: 0xFFF4E753:sub_FFF4E753
  FFF4E7B5  2E50              bra.b   loc_FFF4E805  ; XREF OUT: 0xFFF4E805:loc_FFF4E805
loc_FFF4E7B7:
  ; XREF IN: 0xFFF4E7A9(Code_Near_Jump)
  FFF4E7B7  F452              btst    #2, [r5].b
  FFF4E7B9  2115              bne.b   loc_FFF4E7CE  ; XREF OUT: 0xFFF4E7CE:loc_FFF4E7CE
  FFF4E7BB  FB22CA3F0000      mov.l   #byte_3FCA, r2  ; XREF OUT: 0x00003FCA:byte_3FCA
  FFF4E7C1  5C24              movu.w  [r2], r4
  FFF4E7C3  76047102          cmp     #271h, r4
  FFF4E7C7  2A07              bgt.b   loc_FFF4E7CE  ; XREF OUT: 0xFFF4E7CE:loc_FFF4E7CE
  FFF4E7C9  6611              mov.l   #1, r1
  FFF4E7CB  3967FF            bsr.w   sub_FFF4E732  ; XREF OUT: 0xFFF4E732:sub_FFF4E732
loc_FFF4E7CE:
  ; XREF IN: 0xFFF4E7B9(Code_Near_Jump), 0xFFF4E7C7(Code_Near_Jump)
  FFF4E7CE  FB22CA3F0000      mov.l   #byte_3FCA, r2  ; XREF OUT: 0x00003FCA:byte_3FCA
  FFF4E7D4  5C24              movu.w  [r2], r4
  FFF4E7D6  6104              cmp     #0, r4
  FFF4E7D8  210C              bne.b   loc_FFF4E7E4  ; XREF OUT: 0xFFF4E7E4:loc_FFF4E7E4
  FFF4E7DA  6611              mov.l   #1, r1
  FFF4E7DC  3956FF            bsr.w   sub_FFF4E732  ; XREF OUT: 0xFFF4E732:sub_FFF4E732
  FFF4E7DF  6611              mov.l   #1, r1
  FFF4E7E1  3972FF            bsr.w   sub_FFF4E753  ; XREF OUT: 0xFFF4E753:sub_FFF4E753
loc_FFF4E7E4:
  ; XREF IN: 0xFFF4E7D8(Code_Near_Jump)
  FFF4E7E4  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF4E7EA  F451              btst    #1, [r5].b
  FFF4E7EC  2119              bne.b   loc_FFF4E805  ; XREF OUT: 0xFFF4E805:loc_FFF4E805
  FFF4E7EE  2E4F              bra.b   loc_FFF4E83D  ; XREF OUT: 0xFFF4E83D:loc_FFF4E83D
loc_FFF4E7F0:
  ; XREF IN: 0xFFF4E78F(Code_Near_Jump)
  FFF4E7F0  6186              cmp     #8, r6
  FFF4E7F2  204B              beq.b   loc_FFF4E83D  ; XREF OUT: 0xFFF4E83D:loc_FFF4E83D
loc_FFF4E7F4:
  ; XREF IN: 0xFFF4E793(Code_Near_Jump), 0xFFF4E79F(Code_Near_Jump)
  FFF4E7F4  6601              mov.l   #0, r1
  FFF4E7F6  393CFF            bsr.w   sub_FFF4E732  ; XREF OUT: 0xFFF4E732:sub_FFF4E732
  FFF4E7F9  FB42E3E90000      mov.l   #byte_E9E3, r4  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF4E7FF  F441              btst    #1, [r4].b
  FFF4E801  2111              bne.b   loc_FFF4E812  ; XREF OUT: 0xFFF4E812:loc_FFF4E812
  FFF4E803  F049              bclr    #1, [r4].b
loc_FFF4E805:
  ; XREF IN: 0xFFF4E7B5(Code_Near_Jump), 0xFFF4E7EC(Code_Near_Jump)
  FFF4E805  FB22CA3F0000      mov.l   #byte_3FCA, r2  ; XREF OUT: 0x00003FCA:byte_3FCA
  FFF4E80B  F829EE02          mov.w   #2EEh, [r2]
  FFF4E80F  3F6601            rtsd    #4, r6-r6
loc_FFF4E812:
  ; XREF IN: 0xFFF4E801(Code_Near_Jump)
  FFF4E812  FB22CA3F0000      mov.l   #byte_3FCA, r2  ; XREF OUT: 0x00003FCA:byte_3FCA
  FFF4E818  5C25              movu.w  [r2], r5
  FFF4E81A  6105              cmp     #0, r5
  FFF4E81C  2121              bne.b   loc_FFF4E83D  ; XREF OUT: 0xFFF4E83D:loc_FFF4E83D
  FFF4E81E  F049              bclr    #1, [r4].b
  FFF4E820  F048              bclr    #0, [r4].b
  FFF4E822  F829EE02          mov.w   #2EEh, [r2]
  FFF4E826  05E2F5FF          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF4E82A  3F6601            rtsd    #4, r6-r6
loc_FFF4E82D:
  ; XREF IN: 0xFFF4E782(Code_Near_Jump)
  FFF4E82D  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF4E833  F05D              bclr    #5, [r5].b
  FFF4E835  F05C              bclr    #4, [r5].b
  FFF4E837  390900            bsr.w   sub_FFF4E840  ; XREF OUT: 0xFFF4E840:sub_FFF4E840
  FFF4E83A  3F6601            rtsd    #4, r6-r6
loc_FFF4E83D:
  ; XREF IN: 0xFFF4E7EE(Code_Near_Jump), 0xFFF4E7F2(Code_Near_Jump), 0xFFF4E81C(Code_Near_Jump)
  FFF4E83D  3F6601            rtsd    #4, r6-r6
