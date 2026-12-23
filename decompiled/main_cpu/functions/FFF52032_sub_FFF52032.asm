; ============================================================================
; Function: sub_FFF52032
; Address:  0xFFF52032 - 0xFFF521EF (size=445 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF306CB (sub_FFF306CB) [Code_Near_Call]
;   <- 0xFFF306D2 (sub_FFF306D2) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF50945 (sub_FFF50945) [Code_Near_Call]
;   -> 0xFFF251DA (sub_FFF251DA) [Code_Near_Call]
;   -> 0xFFF251F8 (sub_FFF251F8) [Code_Near_Call]
;   -> 0xFFF2F9C5 (sub_FFF2F9C5) [Code_Near_Call]
;   -> 0xFFF2FA3C (sub_FFF2FA3C) [Code_Near_Call]
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9EEF6: '   .   .    '
;   0xFFF9EF03: ' --:--'
; ============================================================================

sub_FFF52032:
  ; XREF IN: 0xFFF306CB(Code_Near_Call), 0xFFF306D2(Code_Near_Call)
  FFF52032  6E68              pushm   r6-r8
  FFF52034  6040              sub     #4, sp
  FFF52036  FB1204090000      mov.l   #byte_904, r1  ; XREF OUT: 0x00000904:byte_904
  FFF5203C  FB227A0D0000      mov.l   #byte_D7A, r2  ; XREF OUT: 0x00000D7A:byte_D7A
  FFF52042  754310            mov.l   #10h, r3
  FFF52045  7F8F              smovf
  FFF52047  FB6214090000      mov.l   #byte_914, r6  ; XREF OUT: 0x00000914:byte_914
  FFF5204D  EF61              mov.l   r6, r1
  FFF5204F  754310            mov.l   #10h, r3
  FFF52052  754220            mov.l   #20h, r2 ; ' '
  FFF52055  7F88              sstr.b
  FFF52057  EF61              mov.l   r6, r1
  FFF52059  FB228A0D0000      mov.l   #byte_D8A, r2  ; XREF OUT: 0x00000D8A:byte_D8A
  FFF5205F  6683              mov.l   #8, r3
  FFF52061  7F8F              smovf
  FFF52063  FB1254090000      mov.l   #byte_954, r1  ; XREF OUT: 0x00000954:byte_954
  FFF52069  FB22920D0000      mov.l   #byte_D92, r2  ; XREF OUT: 0x00000D92:byte_D92
  FFF5206F  6683              mov.l   #8, r3
  FFF52071  7F8F              smovf
  FFF52073  FB125C090000      mov.l   #byte_95C, r1  ; XREF OUT: 0x0000095C:byte_95C
  FFF52079  FB229A0D0000      mov.l   #byte_D9A, r2  ; XREF OUT: 0x00000D9A:byte_D9A
  FFF5207F  6683              mov.l   #8, r3
  FFF52081  7F8F              smovf
  FFF52083  FB422BD90000      mov.l   #byte_D92B, r4  ; XREF OUT: 0x0000D92B:byte_D92B
  FFF52089  5842              movu.b  [r4], r2
  FFF5208B  FB52FC080000      mov.l   #byte_8FC, r5  ; XREF OUT: 0x000008FC:byte_8FC
  FFF52091  C75268            mov.b   r2, 68h[r5]
  FFF52094  FB1265090000      mov.l   #byte_965, r1  ; XREF OUT: 0x00000965:byte_965
  FFF5209A  39ABE8            bsr.w   sub_FFF50945  ; XREF OUT: 0xFFF50945:sub_FFF50945
  FFF5209D  FB82700D0000      mov.l   #byte_D70, r8  ; XREF OUT: 0x00000D70:byte_D70
  FFF520A3  EC85              mov.l   [r8], r5
  FFF520A5  FB7275090000      mov.l   #byte_975, r7  ; XREF OUT: 0x00000975:byte_975
  FFF520AB  6105              cmp     #0, r5
  FFF520AD  2111              bne.b   loc_FFF520BE  ; XREF OUT: 0xFFF520BE:loc_FFF520BE
  FFF520AF  717118            add     #18h, r7, r1
  FFF520B2  FB22F6EEF9FF      mov.l   #asc_FFF9EEF6, r2; "   .   .    "  ; XREF OUT: 0xFFF9EEF6:asc_FFF9EEF6
  FFF520B8  66C3              mov.l   #0Ch, r3
  FFF520BA  7F8F              smovf
  FFF520BC  2E21              bra.b   loc_FFF520DD  ; XREF OUT: 0xFFF520DD:loc_FFF520DD
loc_FFF520BE:
  ; XREF IN: 0xFFF520AD(Code_Near_Jump)
  FFF520BE  717618            add     #18h, r7, r6
  FFF520C1  EF61              mov.l   r6, r1
  FFF520C3  66C3              mov.l   #0Ch, r3
  FFF520C5  754220            mov.l   #20h, r2 ; ' '
  FFF520C8  7F88              sstr.b
  FFF520CA  6040              sub     #4, sp
  FFF520CC  6614              mov.l   #1, r4
  FFF520CE  EC82              mov.l   [r8], r2
  FFF520D0  F80401            mov.b   #1, 8+var_8[sp]
  FFF520D3  EF61              mov.l   r6, r1
  FFF520D5  EF43              mov.l   r4, r3
  FFF520D7  050331FD          bsr.a   sub_FFF251DA  ; XREF OUT: 0xFFF251DA:sub_FFF251DA
  FFF520DB  6240              add     #4, sp
loc_FFF520DD:
  ; XREF IN: 0xFFF520BC(Code_Near_Jump)
  FFF520DD  EF71              mov.l   r7, r1
  FFF520DF  66C3              mov.l   #0Ch, r3
  FFF520E1  754220            mov.l   #20h, r2 ; ' '
  FFF520E4  7F88              sstr.b
  FFF520E6  6040              sub     #4, sp
  FFF520E8  ED8201            mov.l   4[r8], r2
  FFF520EB  F80401            mov.b   #1, 8+var_8[sp]
  FFF520EE  EF71              mov.l   r7, r1
  FFF520F0  6614              mov.l   #1, r4
  FFF520F2  6603              mov.l   #0, r3
  FFF520F4  050431FD          bsr.a   sub_FFF251F8  ; XREF OUT: 0xFFF251F8:sub_FFF251F8
  FFF520F8  6240              add     #4, sp
  FFF520FA  FB422CD90000      mov.l   #byte_D92C, r4  ; XREF OUT: 0x0000D92C:byte_D92C
  FFF52100  5845              movu.b  [r4], r5
  FFF52102  3C7804            mov.b   #4, 8[r7]
  FFF52105  6105              cmp     #0, r5
  FFF52107  212F              bne.b   loc_FFF52136  ; XREF OUT: 0xFFF52136:loc_FFF52136
  FFF52109  FB624DC30000      mov.l   #byte_C34D, r6  ; XREF OUT: 0x0000C34D:byte_C34D
  FFF5210F  FB52A5090000      mov.l   #byte_9A5, r5  ; XREF OUT: 0x000009A5:byte_9A5
  FFF52115  5863              movu.b  [r6], r3
  FFF52117  F9542104          mov.b   #4, 21h[r5]
  FFF5211B  FB22A20D0000      mov.l   #byte_DA2, r2  ; XREF OUT: 0x00000DA2:byte_DA2
  FFF52121  715122            add     #22h, r5, r1 ; '"'
  FFF52124  05A1D8FD          bsr.a   sub_FFF2F9C5  ; XREF OUT: 0xFFF2F9C5:sub_FFF2F9C5
  FFF52128  FB22A60D0000      mov.l   #byte_DA6, r2  ; XREF OUT: 0x00000DA6:byte_DA6
  FFF5212E  FB12A5090000      mov.l   #byte_9A5, r1  ; XREF OUT: 0x000009A5:byte_9A5
  FFF52134  2E2C              bra.b   loc_FFF52160  ; XREF OUT: 0xFFF52160:loc_FFF52160
loc_FFF52136:
  ; XREF IN: 0xFFF52107(Code_Near_Jump)
  FFF52136  FB624DC30000      mov.l   #byte_C34D, r6  ; XREF OUT: 0x0000C34D:byte_C34D
  FFF5213C  FB52A5090000      mov.l   #byte_9A5, r5  ; XREF OUT: 0x000009A5:byte_9A5
  FFF52142  5863              movu.b  [r6], r3
  FFF52144  3CD604            mov.b   #4, 16h[r5]
  FFF52147  FB22A20D0000      mov.l   #byte_DA2, r2  ; XREF OUT: 0x00000DA2:byte_DA2
  FFF5214D  715117            add     #17h, r5, r1
  FFF52150  0575D8FD          bsr.a   sub_FFF2F9C5  ; XREF OUT: 0xFFF2F9C5:sub_FFF2F9C5
  FFF52154  FB22A60D0000      mov.l   #byte_DA6, r2  ; XREF OUT: 0x00000DA6:byte_DA6
  FFF5215A  FB12C6090000      mov.l   #byte_9C6, r1  ; XREF OUT: 0x000009C6:byte_9C6
loc_FFF52160:
  ; XREF IN: 0xFFF52134(Code_Near_Jump)
  FFF52160  5863              movu.b  [r6], r3
  FFF52162  FB72D9090000      mov.l   #byte_9D9, r7  ; XREF OUT: 0x000009D9:byte_9D9
  FFF52168  05D4D8FD          bsr.a   sub_FFF2FA3C  ; XREF OUT: 0xFFF2FA3C:sub_FFF2FA3C
  FFF5216C  EF71              mov.l   r7, r1
  FFF5216E  6663              mov.l   #6, r3
  FFF52170  754220            mov.l   #20h, r2 ; ' '
  FFF52173  7F88              sstr.b
  FFF52175  FB42B0360000      mov.l   #byte_36B0, r4  ; XREF OUT: 0x000036B0:byte_36B0
  FFF5217B  DC45              mov.w   [r4], r5
  FFF5217D  7605FF7F          cmp     #7FFFh, r5
  FFF52181  205F              beq.b   loc_FFF521E0  ; XREF OUT: 0xFFF521E0:loc_FFF521E0
  FFF52183  EF54              mov.l   r5, r4
  FFF52185  6105              cmp     #0, r5
  FFF52187  1E                bne.s   loc_FFF5218D  ; XREF OUT: 0xFFF5218D:loc_FFF5218D
  FFF52188  F87412            mov.b   #12h, [r7]
  FFF5218B  2E0F              bra.b   loc_FFF5219A  ; XREF OUT: 0xFFF5219A:loc_FFF5219A
loc_FFF5218D:
  ; XREF IN: 0xFFF52187(Code_Near_Jump)
  FFF5218D  6105              cmp     #0, r5
  FFF5218F  2B06              ble.b   loc_FFF52195  ; XREF OUT: 0xFFF52195:loc_FFF52195
  FFF52191  F8742B            mov.b   #2Bh, [r7] ; '+'
  FFF52194  0E                bra.s   loc_FFF5219A  ; XREF OUT: 0xFFF5219A:loc_FFF5219A
loc_FFF52195:
  ; XREF IN: 0xFFF5218F(Code_Near_Jump)
  FFF52195  F8742D            mov.b   #2Dh, [r7] ; '-'
  FFF52198  7E14              neg     r4
loc_FFF5219A:
  ; XREF IN: 0xFFF5218B(Code_Near_Jump), 0xFFF52194(Code_Near_Jump)
  FFF5219A  EF46              mov.l   r4, r6
  FFF5219C  6356              mul     #5, r6
  FFF5219E  DF66              mov.w   r6, r6
  FFF521A0  EF61              mov.l   r6, r1
  FFF521A2  FD74813C          div     #3Ch, r1 ; '<'
  FFF521A6  5B11              movu.b  r1, r1
  FFF521A8  052188FC          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF521AC  EF65              mov.l   r6, r5
  FFF521AE  FD74853C          div     #3Ch, r5 ; '<'
  FFF521B2  75153C            mul     #3Ch, r5 ; '<'
  FFF521B5  4356              sub     r5, r6
  FFF521B7  C301              mov.b   r1, 4+var_4[sp]
  FFF521B9  5B61              movu.b  r6, r1
  FFF521BB  050E88FC          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF521BF  8009              mov.b   r1, 4+var_3[sp]
  FFF521C1  6040              sub     #4, sp
  FFF521C3  3C0206            mov.b   #6, 8+var_6[sp]
  FFF521C6  F8090102          mov.w   #201h, 8+var_8[sp]
  FFF521CA  717201            add     #1, r7, r2
  FFF521CD  710104            add     #8+var_4, sp, r1
  FFF521D0  6624              mov.l   #2, r4
  FFF521D2  6613              mov.l   #1, r3
  FFF521D4  05702EFD          bsr.a   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF521D8  6240              add     #4, sp
  FFF521DA  3C733A            mov.b   #3Ah, 3[r7] ; ':'
  FFF521DD  3F6804            rtsd    #10h, r6-r8
loc_FFF521E0:
  ; XREF IN: 0xFFF52181(Code_Near_Jump)
  FFF521E0  EF71              mov.l   r7, r1
  FFF521E2  FB2203EFF9FF      mov.l   #asc_FFF9EF03, r2; " --:--"  ; XREF OUT: 0xFFF9EF03:asc_FFF9EF03
  FFF521E8  6663              mov.l   #6, r3
  FFF521EA  7F8F              smovf
  FFF521EC  3F6804            rtsd    #10h, r6-r8
