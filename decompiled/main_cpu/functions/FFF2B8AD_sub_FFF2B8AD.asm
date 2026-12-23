; ============================================================================
; Function: sub_FFF2B8AD
; Address:  0xFFF2B8AD - 0xFFF2BC7E (size=977 bytes, chunks=1)
; Callers (45):
;   <- 0xFFF09572 (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF095CF (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0BD02 (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF103B0 (sub_FFF10333) [Code_Near_Call]
;   <- 0xFFF2BED3 (sub_FFF2BEC1) [Code_Near_Jump]
;   <- 0xFFF2C6EA (sub_FFF2C6CC) [Code_Near_Call]
;   <- 0xFFF2CDE9 (sub_FFF2ACDD) [Code_Near_Call]
;   <- 0xFFF2E63E (sub_FFF38DB3) [Code_Near_Call]
;   <- 0xFFF3B0D9 (sub_FFF3B0D7) [Code_Near_Call]
;   <- 0xFFF3B15C (sub_FFF3B12E) [Code_Near_Call]
;   <- 0xFFF3B19F (sub_FFF3B164) [Code_Near_Call]
;   <- 0xFFF3B244 (sub_FFF3B1FD) [Code_Near_Call]
;   <- 0xFFF3B25D (sub_FFF3B24C) [Code_Near_Call]
;   <- 0xFFF3B276 (sub_FFF3B265) [Code_Near_Call]
;   <- 0xFFF3B2C2 (sub_FFF3B27E) [Code_Near_Call]
;   <- 0xFFF3B31B (sub_FFF3B2CC) [Code_Near_Call]
;   <- 0xFFF3B33D (sub_FFF3B325) [Code_Near_Call]
;   <- 0xFFF3B37B (sub_FFF3B345) [Code_Near_Call]
;   <- 0xFFF3B406 (sub_FFF3B3EA) [Code_Near_Call]
;   <- 0xFFF3B495 (sub_FFF3B40E) [Code_Near_Call]
;   <- 0xFFF3B4E3 (sub_FFF3B4A0) [Code_Near_Call]
;   <- 0xFFF3B525 (sub_FFF3B4ED) [Code_Near_Call]
;   <- 0xFFF3B55E (sub_FFF3B52D) [Code_Near_Call]
;   <- 0xFFF3B5D2 (sub_FFF3B566) [Code_Near_Call]
;   <- 0xFFF3B5FC (sub_FFF3B5DE) [Code_Near_Call]
;   <- 0xFFF3B624 (sub_FFF3B604) [Code_Near_Call]
;   <- 0xFFF3B6A2 (sub_FFF3B68B) [Code_Near_Jump]
;   <- 0xFFF3B6F2 (sub_FFF3B6A6) [Code_Near_Call]
;   <- 0xFFF3B714 (sub_FFF3B6FA) [Code_Near_Call]
;   <- 0xFFF3B752 (sub_FFF3B71C) [Code_Near_Call]
;   <- 0xFFF3B7A5 (sub_FFF3B75A) [Code_Near_Call]
;   <- 0xFFF3B7C9 (sub_FFF3B7AF) [Code_Near_Call]
;   <- 0xFFF3B807 (sub_FFF3B7D1) [Code_Near_Call]
;   <- 0xFFF3B867 (sub_FFF3B80F) [Code_Near_Call]
;   <- 0xFFF3B891 (sub_FFF3B86F) [Code_Near_Call]
;   <- 0xFFF3B8BB (sub_FFF3B899) [Code_Near_Call]
;   <- 0xFFF3B8F4 (sub_FFF3B8C3) [Code_Near_Call]
;   <- 0xFFF3B935 (sub_FFF3B8FC) [Code_Near_Call]
;   <- 0xFFF3BA47 (sub_FFF3BA13) [Code_Near_Call]
;   <- 0xFFF3BAC1 (sub_FFF3BAA5) [Code_Near_Jump]
;   <- 0xFFF3BB12 (sub_FFF3BAE0) [Code_Near_Jump]
;   <- 0xFFF3BC17 (sub_FFF3BBE4) [Code_Near_Call]
;   <- 0xFFF3BC54 (sub_FFF3BC1F) [Code_Near_Call]
;   <- 0xFFF3BCC0 (sub_FFF3BC8B) [Code_Near_Call]
;   <- 0xFFF3BD0E (sub_FFF3BCC8) [Code_Near_Call]
; Callees (26):
;   -> 0xFFF6B46F (sub_FFF6B46F) [Code_Near_Call]
;   -> 0xFFF6B617 (sub_FFF6B617) [Code_Near_Call]
;   -> 0xFFF4C767 (sub_FFF4C767) [Code_Near_Call]
;   -> 0xFFF5149F (sub_FFF5149F) [Code_Near_Call]
;   -> 0xFFF53EC5 (sub_FFF53EC5) [Code_Near_Call]
;   -> 0xFFF4C5D2 (sub_FFF4C5D2) [Code_Near_Call]
;   -> 0xFFF559A0 (sub_FFF559A0) [Code_Near_Call]
;   -> 0xFFF2B535 (sub_FFF2B535) [Code_Near_Call]
;   -> 0xFFF3BE25 (sub_FFF3BE25) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
;   -> 0xFFF2C54B (sub_FFF2C54B) [Code_Near_Call]
;   -> 0xFFF6B4D7 (sub_FFF6B4D7) [Code_Near_Call]
;   -> 0xFFF6B68D (sub_FFF6B68D) [Code_Near_Call]
;   -> 0xFFF6B6E0 (sub_FFF6B6E0) [Code_Near_Call]
;   -> 0xFFF509AB (sub_FFF509AB) [Code_Near_Call]
;   -> 0xFFF509CB (sub_FFF509CB) [Code_Near_Call]
;   -> 0xFFF4C65B (sub_FFF4C65B) [Code_Near_Call]
;   -> 0xFFF5361D (sub_FFF5361D) [Code_Near_Call]
;   -> 0xFFF5665B (sub_FFF5665B) [Code_Near_Call]
;   -> 0xFFF53078 (sub_FFF53078) [Code_Near_Call]
;   -> 0xFFF4BD36 (sub_FFF4BD36) [Code_Near_Call]
;   -> 0xFFF4BD5A (sub_FFF4BD5A) [Code_Near_Call]
;   -> 0xFFF4E02F (sub_FFF4E02F) [Code_Near_Call]
;   -> 0xFFF5509B (sub_FFF5509B) [Code_Near_Call]
;   -> 0xFFF550AD (sub_FFF550AD) [Code_Near_Call]
; ============================================================================

sub_FFF2B8AD:
  ; XREF IN: 0xFFF09572(Code_Near_Call), 0xFFF095CF(Code_Near_Call), 0xFFF0BD02(Code_Near_Call), 0xFFF103B0(Code_Near_Call), 0xFFF2BED3(Code_Near_Jump), 0xFFF2C6EA(Code_Near_Call), 0xFFF2CDE9(Code_Near_Call), 0xFFF2E63E(Code_Near_Call), ... (+37)
  FFF2B8AD  6E6D              pushm   r6-r13
  FFF2B8AF  5B1B              movu.b  r1, r11
  FFF2B8B1  610B              cmp     #0, r11
  FFF2B8B3  3AF100            beq.w   loc_FFF2B9A4  ; XREF OUT: 0xFFF2B9A4:loc_FFF2B9A4
  FFF2B8B6  755BFF            cmp     #-1, r11
  FFF2B8B9  201E              beq.b   loc_FFF2B8D7  ; XREF OUT: 0xFFF2B8D7:loc_FFF2B8D7
  FFF2B8BB  FB4228340000      mov.l   #byte_3428, r4  ; XREF OUT: 0x00003428:byte_3428
  FFF2B8C1  5C45              movu.w  [r4], r5
  FFF2B8C3  FB9220340000      mov.l   #byte_3420, r9  ; XREF OUT: 0x00003420:byte_3420
  FFF2B8C9  D395              mov.w   r5, [r9]
  FFF2B8CB  6A25              shar    #2, r5
  FFF2B8CD  6C25              shll    #2, r5
  FFF2B8CF  FBD222340000      mov.l   #byte_3422, r13  ; XREF OUT: 0x00003422:byte_3422
  FFF2B8D5  D3D5              mov.w   r5, [r13]
loc_FFF2B8D7:
  ; XREF IN: 0xFFF2B8B9(Code_Near_Jump)
  FFF2B8D7  FB622A340000      mov.l   #byte_342A, r6  ; XREF OUT: 0x0000342A:byte_342A
  FFF2B8DD  FBD222340000      mov.l   #byte_3422, r13  ; XREF OUT: 0x00003422:byte_3422
  FFF2B8E3  5C63              movu.w  [r6], r3
  FFF2B8E5  5CD4              movu.w  [r13], r4
  FFF2B8E7  FB72A8360000      mov.l   #byte_36A8, r7  ; XREF OUT: 0x000036A8:byte_36A8
  FFF2B8ED  4343              sub     r4, r3
  FFF2B8EF  6213              add     #1, r3
  FFF2B8F1  B17D              movu.b  5[r7], r5
  FFF2B8F3  5F36              movu.w  r3, r6
  FFF2B8F5  FD745604          min     #4, r6
  FFF2B8F9  755543            cmp     #43h, r5 ; 'C'
  FFF2B8FC  210E              bne.b   loc_FFF2B90A  ; XREF OUT: 0xFFF2B90A:loc_FFF2B90A
  FFF2B8FE  0571FB03          bsr.a   sub_FFF6B46F  ; XREF OUT: 0xFFF6B46F:sub_FFF6B46F
  FFF2B902  6101              cmp     #0, r1
  FFF2B904  3B9C00            bne.w   loc_FFF2B9A0  ; XREF OUT: 0xFFF2B9A0:loc_FFF2B9A0
  FFF2B907  38D300            bra.w   loc_FFF2B9DA  ; XREF OUT: 0xFFF2B9DA:loc_FFF2B9DA
loc_FFF2B90A:
  ; XREF IN: 0xFFF2B8FC(Code_Near_Jump)
  FFF2B90A  755544            cmp     #44h, r5 ; 'D'
  FFF2B90D  200C              beq.b   loc_FFF2B919  ; XREF OUT: 0xFFF2B919:loc_FFF2B919
  FFF2B90F  75553F            cmp     #3Fh, r5 ; '?'
  FFF2B912  2078              beq.b   loc_FFF2B98A  ; XREF OUT: 0xFFF2B98A:loc_FFF2B98A
  FFF2B914  755540            cmp     #40h, r5 ; '@'
  FFF2B917  210E              bne.b   loc_FFF2B925  ; XREF OUT: 0xFFF2B925:loc_FFF2B925
loc_FFF2B919:
  ; XREF IN: 0xFFF2B90D(Code_Near_Jump)
  FFF2B919  05FEFC03          bsr.a   sub_FFF6B617  ; XREF OUT: 0xFFF6B617:sub_FFF6B617
  FFF2B91D  6101              cmp     #0, r1
  FFF2B91F  3B8100            bne.w   loc_FFF2B9A0  ; XREF OUT: 0xFFF2B9A0:loc_FFF2B9A0
  FFF2B922  38B800            bra.w   loc_FFF2B9DA  ; XREF OUT: 0xFFF2B9DA:loc_FFF2B9DA
loc_FFF2B925:
  ; XREF IN: 0xFFF2B917(Code_Near_Jump)
  FFF2B925  755552            cmp     #52h, r5 ; 'R'
  FFF2B928  210D              bne.b   loc_FFF2B935  ; XREF OUT: 0xFFF2B935:loc_FFF2B935
  FFF2B92A  053D0E02          bsr.a   sub_FFF4C767  ; XREF OUT: 0xFFF4C767:sub_FFF4C767
  FFF2B92E  6101              cmp     #0, r1
  FFF2B930  2170              bne.b   loc_FFF2B9A0  ; XREF OUT: 0xFFF2B9A0:loc_FFF2B9A0
  FFF2B932  38A800            bra.w   loc_FFF2B9DA  ; XREF OUT: 0xFFF2B9DA:loc_FFF2B9DA
loc_FFF2B935:
  ; XREF IN: 0xFFF2B928(Code_Near_Jump)
  FFF2B935  75554F            cmp     #4Fh, r5 ; 'O'
  FFF2B938  210D              bne.b   loc_FFF2B945  ; XREF OUT: 0xFFF2B945:loc_FFF2B945
  FFF2B93A  05655B02          bsr.a   sub_FFF5149F  ; XREF OUT: 0xFFF5149F:sub_FFF5149F
  FFF2B93E  6101              cmp     #0, r1
  FFF2B940  2160              bne.b   loc_FFF2B9A0  ; XREF OUT: 0xFFF2B9A0:loc_FFF2B9A0
  FFF2B942  389800            bra.w   loc_FFF2B9DA  ; XREF OUT: 0xFFF2B9DA:loc_FFF2B9DA
loc_FFF2B945:
  ; XREF IN: 0xFFF2B938(Code_Near_Jump)
  FFF2B945  75554B            cmp     #4Bh, r5 ; 'K'
  FFF2B948  210D              bne.b   loc_FFF2B955  ; XREF OUT: 0xFFF2B955:loc_FFF2B955
  FFF2B94A  057B8502          bsr.a   sub_FFF53EC5  ; XREF OUT: 0xFFF53EC5:sub_FFF53EC5
  FFF2B94E  6101              cmp     #0, r1
  FFF2B950  2150              bne.b   loc_FFF2B9A0  ; XREF OUT: 0xFFF2B9A0:loc_FFF2B9A0
  FFF2B952  388800            bra.w   loc_FFF2B9DA  ; XREF OUT: 0xFFF2B9DA:loc_FFF2B9DA
loc_FFF2B955:
  ; XREF IN: 0xFFF2B948(Code_Near_Jump)
  FFF2B955  755548            cmp     #48h, r5 ; 'H'
  FFF2B958  211C              bne.b   loc_FFF2B974  ; XREF OUT: 0xFFF2B974:loc_FFF2B974
  FFF2B95A  6104              cmp     #0, r4
  FFF2B95C  2138              bne.b   loc_FFF2B994  ; XREF OUT: 0xFFF2B994:loc_FFF2B994
  FFF2B95E  05740C02          bsr.a   sub_FFF4C5D2  ; XREF OUT: 0xFFF4C5D2:sub_FFF4C5D2
  FFF2B962  6101              cmp     #0, r1
  FFF2B964  2176              bne.b   loc_FFF2B9DA  ; XREF OUT: 0xFFF2B9DA:loc_FFF2B9DA
  FFF2B966  FBE22A340000      mov.l   #byte_342A, r14  ; XREF OUT: 0x0000342A:byte_342A
  FFF2B96C  5CE5              movu.w  [r14], r5
  FFF2B96E  6115              cmp     #1, r5
  FFF2B970  2A30              bgt.b   loc_FFF2B9A0  ; XREF OUT: 0xFFF2B9A0:loc_FFF2B9A0
  FFF2B972  2E68              bra.b   loc_FFF2B9DA  ; XREF OUT: 0xFFF2B9DA:loc_FFF2B9DA
loc_FFF2B974:
  ; XREF IN: 0xFFF2B958(Code_Near_Jump)
  FFF2B974  755554            cmp     #54h, r5 ; 'T'
  FFF2B977  2013              beq.b   loc_FFF2B98A  ; XREF OUT: 0xFFF2B98A:loc_FFF2B98A
  FFF2B979  75555E            cmp     #5Eh, r5 ; '^'
  FFF2B97C  200E              beq.b   loc_FFF2B98A  ; XREF OUT: 0xFFF2B98A:loc_FFF2B98A
  FFF2B97E  75555F            cmp     #5Fh, r5 ; '_'
  FFF2B981  200F              beq.b   loc_FFF2B990  ; XREF OUT: 0xFFF2B990:loc_FFF2B990
  FFF2B983  755560            cmp     #60h, r5 ; '`'
  FFF2B986  2012              beq.b   loc_FFF2B998  ; XREF OUT: 0xFFF2B998:loc_FFF2B998
  FFF2B988  2E52              bra.b   loc_FFF2B9DA  ; XREF OUT: 0xFFF2B9DA:loc_FFF2B9DA
loc_FFF2B98A:
  ; XREF IN: 0xFFF2B912(Code_Near_Jump), 0xFFF2B977(Code_Near_Jump), 0xFFF2B97C(Code_Near_Jump)
  FFF2B98A  6104              cmp     #0, r4
  FFF2B98C  2114              bne.b   loc_FFF2B9A0  ; XREF OUT: 0xFFF2B9A0:loc_FFF2B9A0
  FFF2B98E  2E4C              bra.b   loc_FFF2B9DA  ; XREF OUT: 0xFFF2B9DA:loc_FFF2B9DA
loc_FFF2B990:
  ; XREF IN: 0xFFF2B981(Code_Near_Jump)
  FFF2B990  6104              cmp     #0, r4
  FFF2B992  2048              beq.b   loc_FFF2B9DA  ; XREF OUT: 0xFFF2B9DA:loc_FFF2B9DA
loc_FFF2B994:
  ; XREF IN: 0xFFF2B95C(Code_Near_Jump)
  FFF2B994  6226              add     #2, r6
  FFF2B996  2E44              bra.b   loc_FFF2B9DA  ; XREF OUT: 0xFFF2B9DA:loc_FFF2B9DA
loc_FFF2B998:
  ; XREF IN: 0xFFF2B986(Code_Near_Jump)
  FFF2B998  0508A002          bsr.a   sub_FFF559A0  ; XREF OUT: 0xFFF559A0:sub_FFF559A0
  FFF2B99C  6101              cmp     #0, r1
  FFF2B99E  203C              beq.b   loc_FFF2B9DA  ; XREF OUT: 0xFFF2B9DA:loc_FFF2B9DA
loc_FFF2B9A0:
  ; XREF IN: 0xFFF2B904(Code_Near_Jump), 0xFFF2B91F(Code_Near_Jump), 0xFFF2B930(Code_Near_Jump), 0xFFF2B940(Code_Near_Jump), 0xFFF2B950(Code_Near_Jump), 0xFFF2B970(Code_Near_Jump), 0xFFF2B98C(Code_Near_Jump)
  FFF2B9A0  6216              add     #1, r6
  FFF2B9A2  2E38              bra.b   loc_FFF2B9DA  ; XREF OUT: 0xFFF2B9DA:loc_FFF2B9DA
loc_FFF2B9A4:
  ; XREF IN: 0xFFF2B8B3(Code_Near_Jump)
  FFF2B9A4  FB62A8360000      mov.l   #byte_36A8, r6  ; XREF OUT: 0x000036A8:byte_36A8
  FFF2B9AA  B16A              movu.b  5[r6], r2
  FFF2B9AC  FB52B8C40000      mov.l   #byte_C4B8, r5  ; XREF OUT: 0x0000C4B8:byte_C4B8
  FFF2B9B2  FDC224            shll    #2, r2, r4
  FFF2B9B5  4B45              add     r4, r5
  FFF2B9B7  5C54              movu.w  [r5], r4
  FFF2B9B9  EF25              mov.l   r2, r5
  FFF2B9BB  FB9220340000      mov.l   #byte_3420, r9  ; XREF OUT: 0x00003420:byte_3420
  FFF2B9C1  FB32F455F8FF      mov.l   #unk_FFF855F4, r3  ; XREF OUT: 0xFFF855F4:unk_FFF855F4
  FFF2B9C7  63C5              mul     #0Ch, r5
  FFF2B9C9  D394              mov.w   r4, [r9]
  FFF2B9CB  6A24              shar    #2, r4
  FFF2B9CD  FEC536            movu.b  [r5, r3], r6
  FFF2B9D0  6C24              shll    #2, r4
  FFF2B9D2  FBD222340000      mov.l   #byte_3422, r13  ; XREF OUT: 0x00003422:byte_3422
  FFF2B9D8  D3D4              mov.w   r4, [r13]
loc_FFF2B9DA:
  ; XREF IN: 0xFFF2B907(Code_Near_Jump), 0xFFF2B922(Code_Near_Jump), 0xFFF2B932(Code_Near_Jump), 0xFFF2B942(Code_Near_Jump), 0xFFF2B952(Code_Near_Jump), 0xFFF2B964(Code_Near_Jump), 0xFFF2B972(Code_Near_Jump), 0xFFF2B988(Code_Near_Jump), ... (+5)
  FFF2B9DA  FBC28AAF0000      mov.l   #byte_AF8A, r12  ; XREF OUT: 0x0000AF8A:byte_AF8A
  FFF2B9E0  EFC5              mov.l   r12, r5
  FFF2B9E2  754498            mov.l   #-68h, r4
loc_FFF2B9E5:
  ; XREF IN: 0xFFF2B9EC(Code_Near_Jump)
  FFF2B9E5  F85400            mov.b   #0, [r5]
  FFF2B9E8  6235              add     #3, r5
  FFF2B9EA  6014              sub     #1, r4
  FFF2B9EC  21F9              bne.b   loc_FFF2B9E5  ; XREF OUT: 0xFFF2B9E5:loc_FFF2B9E5
  FFF2B9EE  6607              mov.l   #0, r7
  FFF2B9F0  EF78              mov.l   r7, r8
  FFF2B9F2  5F6A              movu.w  r6, r10
  FFF2B9F4  EF79              mov.l   r7, r9
  FFF2B9F6  FB62F855F8FF      mov.l   #byte_FFF855F8, r6; BE32 data -> 0xFFF9C2B2  ; XREF OUT: 0xFFF855F8:byte_FFF855F8
  FFF2B9FC  388100            bra.w   loc_FFF2BA7D  ; XREF OUT: 0xFFF2BA7D:loc_FFF2BA7D
loc_FFF2B9FF:
  ; XREF IN: 0xFFF2BA81(Code_Near_Jump)
  FFF2B9FF  EF81              mov.l   r8, r1
  FFF2BA01  3934FB            bsr.w   sub_FFF2B535  ; XREF OUT: 0xFFF2B535:sub_FFF2B535
  FFF2BA04  6101              cmp     #0, r1
  FFF2BA06  2173              bne.b   loc_FFF2BA79  ; XREF OUT: 0xFFF2BA79:loc_FFF2BA79
  FFF2BA08  5B77              movu.b  r7, r7
  FFF2BA0A  EF75              mov.l   r7, r5
  FFF2BA0C  6335              mul     #3, r5
  FFF2BA0E  FF2FC5            add     r12, r5, r15
  FFF2BA11  FB52A8360000      mov.l   #byte_36A8, r5  ; XREF OUT: 0x000036A8:byte_36A8
  FFF2BA17  B15D              movu.b  5[r5], r5
  FFF2BA19  FBE2CFC00000      mov.l   #byte_C0CF, r14  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2BA1F  5DE205            movu.w  0Ah[r14], r2
  FFF2BA22  63C5              mul     #0Ch, r5
  FFF2BA24  4B65              add     r6, r5
  FFF2BA26  EC53              mov.l   [r5], r3
  FFF2BA28  7552A3            cmp     #-5Dh, r2
  FFF2BA2B  2111              bne.b   loc_FFF2BA3C  ; XREF OUT: 0xFFF2BA3C:loc_FFF2BA3C
  FFF2BA2D  5CD4              movu.w  [r13], r4
  FFF2BA2F  FBE22A340000      mov.l   #byte_342A, r14  ; XREF OUT: 0x0000342A:byte_342A
  FFF2BA35  4B74              add     r7, r4
  FFF2BA37  06C4E4            cmp     [r14].uw, r4
  FFF2BA3A  202A              beq.b   loc_FFF2BA64  ; XREF OUT: 0xFFF2BA64:loc_FFF2BA64
loc_FFF2BA3C:
  ; XREF IN: 0xFFF2BA2B(Code_Near_Jump)
  FFF2BA3C  7552A4            cmp     #-5Ch, r2
  FFF2BA3F  2111              bne.b   loc_FFF2BA50  ; XREF OUT: 0xFFF2BA50:loc_FFF2BA50
  FFF2BA41  5CD5              movu.w  [r13], r5
  FFF2BA43  FBE22A340000      mov.l   #byte_342A, r14  ; XREF OUT: 0x0000342A:byte_342A
  FFF2BA49  4B75              add     r7, r5
  FFF2BA4B  06C4E5            cmp     [r14].uw, r5
  FFF2BA4E  2016              beq.b   loc_FFF2BA64  ; XREF OUT: 0xFFF2BA64:loc_FFF2BA64
loc_FFF2BA50:
  ; XREF IN: 0xFFF2BA3F(Code_Near_Jump)
  FFF2BA50  75527E            cmp     #7Eh, r2 ; '~'
  FFF2BA53  211B              bne.b   loc_FFF2BA6E  ; XREF OUT: 0xFFF2BA6E:loc_FFF2BA6E
  FFF2BA55  5CD5              movu.w  [r13], r5
  FFF2BA57  FBE22A340000      mov.l   #byte_342A, r14  ; XREF OUT: 0x0000342A:byte_342A
  FFF2BA5D  4B75              add     r7, r5
  FFF2BA5F  06C4E5            cmp     [r14].uw, r5
  FFF2BA62  210C              bne.b   loc_FFF2BA6E  ; XREF OUT: 0xFFF2BA6E:loc_FFF2BA6E
loc_FFF2BA64:
  ; XREF IN: 0xFFF2BA3A(Code_Near_Jump), 0xFFF2BA4E(Code_Near_Jump)
  FFF2BA64  71320C            add     #0Ch, r3, r2
  FFF2BA67  EFF1              mov.l   r15, r1
  FFF2BA69  6633              mov.l   #3, r3
  FFF2BA6B  7F8F              smovf
  FFF2BA6D  0A                bra.s   loc_FFF2BA77  ; XREF OUT: 0xFFF2BA77:loc_FFF2BA77
loc_FFF2BA6E:
  ; XREF IN: 0xFFF2BA53(Code_Near_Jump), 0xFFF2BA62(Code_Near_Jump)
  FFF2BA6E  FF2239            add     r3, r9, r2
  FFF2BA71  EFF1              mov.l   r15, r1
  FFF2BA73  6633              mov.l   #3, r3
  FFF2BA75  7F8F              smovf
loc_FFF2BA77:
  ; XREF IN: 0xFFF2BA6D(Code_Near_Jump)
  FFF2BA77  6217              add     #1, r7
loc_FFF2BA79:
  ; XREF IN: 0xFFF2BA06(Code_Near_Jump)
  FFF2BA79  6218              add     #1, r8
  FFF2BA7B  6239              add     #3, r9
loc_FFF2BA7D:
  ; XREF IN: 0xFFF2B9FC(Code_Near_Jump)
  FFF2BA7D  47A8              cmp     r10, r8
  FFF2BA7F  2805              bge.b   loc_FFF2BA84  ; XREF OUT: 0xFFF2BA84:loc_FFF2BA84
  FFF2BA81  387EFF            bra.w   loc_FFF2B9FF  ; XREF OUT: 0xFFF2B9FF:loc_FFF2B9FF
loc_FFF2BA84:
  ; XREF IN: 0xFFF2BA7F(Code_Near_Jump)
  FFF2BA84  610B              cmp     #0, r11
  FFF2BA86  201C              beq.b   loc_FFF2BAA2  ; XREF OUT: 0xFFF2BAA2:loc_FFF2BAA2
  FFF2BA88  FBE22A340000      mov.l   #byte_342A, r14  ; XREF OUT: 0x0000342A:byte_342A
  FFF2BA8E  FBF224340000      mov.l   #byte_3424, r15  ; XREF OUT: 0x00003424:byte_3424
  FFF2BA94  FBA226340000      mov.l   #byte_3426, r10  ; XREF OUT: 0x00003426:byte_3426
  FFF2BA9A  D0EF              mov.w   [r14], [r15]
  FFF2BA9C  F8A504            mov.w   #4, [r10]
  FFF2BA9F  389300            bra.w   loc_FFF2BB32  ; XREF OUT: 0xFFF2BB32:loc_FFF2BB32
loc_FFF2BAA2:
  ; XREF IN: 0xFFF2BA86(Code_Near_Jump)
  FFF2BAA2  6017              sub     #1, r7
  FFF2BAA4  5B75              movu.b  r7, r5
  FFF2BAA6  FBF224340000      mov.l   #byte_3424, r15  ; XREF OUT: 0x00003424:byte_3424
  FFF2BAAC  FBE2CFC00000      mov.l   #byte_C0CF, r14  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2BAB2  D3F5              mov.w   r5, [r15]
  FFF2BAB4  6215              add     #1, r5
  FFF2BAB6  FBA226340000      mov.l   #byte_3426, r10  ; XREF OUT: 0x00003426:byte_3426
  FFF2BABC  5DE105            movu.w  0Ah[r14], r1
  FFF2BABF  D3A5              mov.w   r5, [r10]
  FFF2BAC1  05640301          bsr.a   sub_FFF3BE25  ; XREF OUT: 0xFFF3BE25:sub_FFF3BE25
  FFF2BAC5  6111              cmp     #1, r1
  FFF2BAC7  216B              bne.b   loc_FFF2BB32  ; XREF OUT: 0xFFF2BB32:loc_FFF2BB32
  FFF2BAC9  FB52A8360000      mov.l   #byte_36A8, r5  ; XREF OUT: 0x000036A8:byte_36A8
  FFF2BACF  B15D              movu.b  5[r5], r5
  FFF2BAD1  FB825CC60000      mov.l   #byte_C65C, r8  ; XREF OUT: 0x0000C65C:byte_C65C
  FFF2BAD7  6335              mul     #3, r5
  FFF2BAD9  FF2285            add     r8, r5, r2
  FFF2BADC  5825              movu.b  [r2], r5
  FFF2BADE  6105              cmp     #0, r5
  FFF2BAE0  2052              beq.b   loc_FFF2BB32  ; XREF OUT: 0xFFF2BB32:loc_FFF2BB32
  FFF2BAE2  FB9220340000      mov.l   #byte_3420, r9  ; XREF OUT: 0x00003420:byte_3420
  FFF2BAE8  5C95              movu.w  [r9], r5
  FFF2BAEA  6633              mov.l   #3, r3
  FFF2BAEC  6335              mul     #3, r5
  FFF2BAEE  FF21C5            add     r12, r5, r1
  FFF2BAF1  050AFB04          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2BAF5  6101              cmp     #0, r1
  FFF2BAF7  203B              beq.b   loc_FFF2BB32  ; XREF OUT: 0xFFF2BB32:loc_FFF2BB32
  FFF2BAF9  6607              mov.l   #0, r7
loc_FFF2BAFB:
  ; XREF IN: 0xFFF2BB22(Code_Near_Jump)
  FFF2BAFB  5CA5              movu.w  [r10], r5
  FFF2BAFD  5F77              movu.w  r7, r7
  FFF2BAFF  4757              cmp     r5, r7
  FFF2BB01  2825              bge.b   loc_FFF2BB26  ; XREF OUT: 0xFFF2BB26:loc_FFF2BB26
  FFF2BB03  FB52A8360000      mov.l   #byte_36A8, r5  ; XREF OUT: 0x000036A8:byte_36A8
  FFF2BB09  B15D              movu.b  5[r5], r5
  FFF2BB0B  6633              mov.l   #3, r3
  FFF2BB0D  6335              mul     #3, r5
  FFF2BB0F  FF2285            add     r8, r5, r2
  FFF2BB12  EF75              mov.l   r7, r5
  FFF2BB14  6335              mul     #3, r5
  FFF2BB16  FF21C5            add     r12, r5, r1
  FFF2BB19  05E2FA04          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2BB1D  6101              cmp     #0, r1
  FFF2BB1F  15                beq.s   loc_FFF2BB24  ; XREF OUT: 0xFFF2BB24:loc_FFF2BB24
  FFF2BB20  6217              add     #1, r7
  FFF2BB22  2ED9              bra.b   loc_FFF2BAFB  ; XREF OUT: 0xFFF2BAFB:loc_FFF2BAFB
loc_FFF2BB24:
  ; XREF IN: 0xFFF2BB1F(Code_Near_Jump)
  FFF2BB24  5CA5              movu.w  [r10], r5
loc_FFF2BB26:
  ; XREF IN: 0xFFF2BB01(Code_Near_Jump)
  FFF2BB26  4757              cmp     r5, r7
  FFF2BB28  280A              bge.b   loc_FFF2BB32  ; XREF OUT: 0xFFF2BB32:loc_FFF2BB32
  FFF2BB2A  D397              mov.w   r7, [r9]
  FFF2BB2C  6A27              shar    #2, r7
  FFF2BB2E  6C27              shll    #2, r7
  FFF2BB30  D3D7              mov.w   r7, [r13]
loc_FFF2BB32:
  ; XREF IN: 0xFFF2BA9F(Code_Near_Jump), 0xFFF2BAC7(Code_Near_Jump), 0xFFF2BAE0(Code_Near_Jump), 0xFFF2BAF7(Code_Near_Jump), 0xFFF2BB28(Code_Near_Jump)
  FFF2BB32  FB9220340000      mov.l   #byte_3420, r9  ; XREF OUT: 0x00003420:byte_3420
  FFF2BB38  FBF224340000      mov.l   #byte_3424, r15  ; XREF OUT: 0x00003424:byte_3424
  FFF2BB3E  5C95              movu.w  [r9], r5
  FFF2BB40  5CF4              movu.w  [r15], r4
  FFF2BB42  FC1745            min     r4, r5
  FFF2BB45  D395              mov.w   r5, [r9]
  FFF2BB47  06C4D4            cmp     [r13].uw, r4
  FFF2BB4A  2808              bge.b   loc_FFF2BB52  ; XREF OUT: 0xFFF2BB52:loc_FFF2BB52
  FFF2BB4C  6A24              shar    #2, r4
  FFF2BB4E  6C24              shll    #2, r4
  FFF2BB50  D3D4              mov.w   r4, [r13]
loc_FFF2BB52:
  ; XREF IN: 0xFFF2BB4A(Code_Near_Jump)
  FFF2BB52  6601              mov.l   #0, r1
  FFF2BB54  0505CCFF          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF2BB58  FBE2CFC00000      mov.l   #byte_C0CF, r14  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2BB5E  5DE505            movu.w  0Ah[r14], r5
  FFF2BB61  75556C            cmp     #6Ch, r5 ; 'l'
  FFF2BB64  210C              bne.b   loc_FFF2BB70  ; XREF OUT: 0xFFF2BB70:loc_FFF2BB70
  FFF2BB66  5CD5              movu.w  [r13], r5
  FFF2BB68  5B51              movu.b  r5, r1
  FFF2BB6A  39E109            bsr.w   sub_FFF2C54B  ; XREF OUT: 0xFFF2C54B:sub_FFF2C54B
  FFF2BB6D  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF2BB70:
  ; XREF IN: 0xFFF2BB64(Code_Near_Jump)
  FFF2BB70  755534            cmp     #34h, r5 ; '4'
  FFF2BB73  210D              bne.b   loc_FFF2BB80  ; XREF OUT: 0xFFF2BB80:loc_FFF2BB80
  FFF2BB75  5C91              movu.w  [r9], r1
  FFF2BB77  5CD2              movu.w  [r13], r2
  FFF2BB79  055EF903          bsr.a   sub_FFF6B4D7  ; XREF OUT: 0xFFF6B4D7:sub_FFF6B4D7
  FFF2BB7D  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF2BB80:
  ; XREF IN: 0xFFF2BB73(Code_Near_Jump)
  FFF2BB80  755535            cmp     #35h, r5 ; '5'
  FFF2BB83  210D              bne.b   loc_FFF2BB90  ; XREF OUT: 0xFFF2BB90:loc_FFF2BB90
  FFF2BB85  5C91              movu.w  [r9], r1
  FFF2BB87  5CD2              movu.w  [r13], r2
  FFF2BB89  0504FB03          bsr.a   sub_FFF6B68D  ; XREF OUT: 0xFFF6B68D:sub_FFF6B68D
  FFF2BB8D  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF2BB90:
  ; XREF IN: 0xFFF2BB83(Code_Near_Jump)
  FFF2BB90  755572            cmp     #72h, r5 ; 'r'
  FFF2BB93  16                beq.s   loc_FFF2BB99  ; XREF OUT: 0xFFF2BB99:loc_FFF2BB99
  FFF2BB94  755573            cmp     #73h, r5 ; 's'
  FFF2BB97  210D              bne.b   loc_FFF2BBA4  ; XREF OUT: 0xFFF2BBA4:loc_FFF2BBA4
loc_FFF2BB99:
  ; XREF IN: 0xFFF2BB93(Code_Near_Jump)
  FFF2BB99  5C91              movu.w  [r9], r1
  FFF2BB9B  5CD2              movu.w  [r13], r2
  FFF2BB9D  0543FB03          bsr.a   sub_FFF6B6E0  ; XREF OUT: 0xFFF6B6E0:sub_FFF6B6E0
  FFF2BBA1  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF2BBA4:
  ; XREF IN: 0xFFF2BB97(Code_Near_Jump)
  FFF2BBA4  755587            cmp     #-79h, r5
  FFF2BBA7  200E              beq.b   loc_FFF2BBB5  ; XREF OUT: 0xFFF2BBB5:loc_FFF2BBB5
  FFF2BBA9  755598            cmp     #-68h, r5
  FFF2BBAC  11                beq.s   loc_FFF2BBB5  ; XREF OUT: 0xFFF2BBB5:loc_FFF2BBB5
  FFF2BBAD  75559D            cmp     #-63h, r5
  FFF2BBB0  15                beq.s   loc_FFF2BBB5  ; XREF OUT: 0xFFF2BBB5:loc_FFF2BBB5
  FFF2BBB1  7555A6            cmp     #-5Ah, r5
  FFF2BBB4  1A                bne.s   loc_FFF2BBBE  ; XREF OUT: 0xFFF2BBBE:loc_FFF2BBBE
loc_FFF2BBB5:
  ; XREF IN: 0xFFF2BBA7(Code_Near_Jump), 0xFFF2BBAC(Code_Near_Jump), 0xFFF2BBB0(Code_Near_Jump)
  FFF2BBB5  5CD1              movu.w  [r13], r1
  FFF2BBB7  05F44D02          bsr.a   sub_FFF509AB  ; XREF OUT: 0xFFF509AB:sub_FFF509AB
  FFF2BBBB  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF2BBBE:
  ; XREF IN: 0xFFF2BBB4(Code_Near_Jump)
  FFF2BBBE  75558E            cmp     #-72h, r5
  FFF2BBC1  15                beq.s   loc_FFF2BBC6  ; XREF OUT: 0xFFF2BBC6:loc_FFF2BBC6
  FFF2BBC2  7555A4            cmp     #-5Ch, r5
  FFF2BBC5  1A                bne.s   loc_FFF2BBCF  ; XREF OUT: 0xFFF2BBCF:loc_FFF2BBCF
loc_FFF2BBC6:
  ; XREF IN: 0xFFF2BBC1(Code_Near_Jump)
  FFF2BBC6  5CD1              movu.w  [r13], r1
  FFF2BBC8  05034E02          bsr.a   sub_FFF509CB  ; XREF OUT: 0xFFF509CB:sub_FFF509CB
  FFF2BBCC  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF2BBCF:
  ; XREF IN: 0xFFF2BBC5(Code_Near_Jump)
  FFF2BBCF  75559E            cmp     #-62h, r5
  FFF2BBD2  1A                bne.s   loc_FFF2BBDC  ; XREF OUT: 0xFFF2BBDC:loc_FFF2BBDC
  FFF2BBD3  5CD1              movu.w  [r13], r1
  FFF2BBD5  05860A02          bsr.a   sub_FFF4C65B  ; XREF OUT: 0xFFF4C65B:sub_FFF4C65B
  FFF2BBD9  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF2BBDC:
  ; XREF IN: 0xFFF2BBD2(Code_Near_Jump)
  FFF2BBDC  755588            cmp     #-78h, r5
  FFF2BBDF  200E              beq.b   loc_FFF2BBED  ; XREF OUT: 0xFFF2BBED:loc_FFF2BBED
  FFF2BBE1  755599            cmp     #-67h, r5
  FFF2BBE4  11                beq.s   loc_FFF2BBED  ; XREF OUT: 0xFFF2BBED:loc_FFF2BBED
  FFF2BBE5  7555A7            cmp     #-59h, r5
  FFF2BBE8  15                beq.s   loc_FFF2BBED  ; XREF OUT: 0xFFF2BBED:loc_FFF2BBED
  FFF2BBE9  7555A3            cmp     #-5Dh, r5
  FFF2BBEC  1A                bne.s   loc_FFF2BBF6  ; XREF OUT: 0xFFF2BBF6:loc_FFF2BBF6
loc_FFF2BBED:
  ; XREF IN: 0xFFF2BBDF(Code_Near_Jump), 0xFFF2BBE4(Code_Near_Jump), 0xFFF2BBE8(Code_Near_Jump)
  FFF2BBED  5CD1              movu.w  [r13], r1
  FFF2BBEF  052E7A02          bsr.a   sub_FFF5361D  ; XREF OUT: 0xFFF5361D:sub_FFF5361D
  FFF2BBF3  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF2BBF6:
  ; XREF IN: 0xFFF2BBEC(Code_Near_Jump)
  FFF2BBF6  755589            cmp     #-77h, r5
  FFF2BBF9  11                beq.s   loc_FFF2BC02  ; XREF OUT: 0xFFF2BC02:loc_FFF2BC02
  FFF2BBFA  75559A            cmp     #-66h, r5
  FFF2BBFD  15                beq.s   loc_FFF2BC02  ; XREF OUT: 0xFFF2BC02:loc_FFF2BC02
  FFF2BBFE  75558D            cmp     #-73h, r5
  FFF2BC01  1A                bne.s   loc_FFF2BC0B  ; XREF OUT: 0xFFF2BC0B:loc_FFF2BC0B
loc_FFF2BC02:
  ; XREF IN: 0xFFF2BBF9(Code_Near_Jump), 0xFFF2BBFD(Code_Near_Jump)
  FFF2BC02  5CD1              movu.w  [r13], r1
  FFF2BC04  0557AA02          bsr.a   sub_FFF5665B  ; XREF OUT: 0xFFF5665B:sub_FFF5665B
  FFF2BC08  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF2BC0B:
  ; XREF IN: 0xFFF2BC01(Code_Near_Jump)
  FFF2BC0B  75558A            cmp     #-76h, r5
  FFF2BC0E  11                beq.s   loc_FFF2BC17  ; XREF OUT: 0xFFF2BC17:loc_FFF2BC17
  FFF2BC0F  75559B            cmp     #-65h, r5
  FFF2BC12  15                beq.s   loc_FFF2BC17  ; XREF OUT: 0xFFF2BC17:loc_FFF2BC17
  FFF2BC13  75559F            cmp     #-61h, r5
  FFF2BC16  1A                bne.s   loc_FFF2BC20  ; XREF OUT: 0xFFF2BC20:loc_FFF2BC20
loc_FFF2BC17:
  ; XREF IN: 0xFFF2BC0E(Code_Near_Jump), 0xFFF2BC12(Code_Near_Jump)
  FFF2BC17  5CD1              movu.w  [r13], r1
  FFF2BC19  055F7402          bsr.a   sub_FFF53078  ; XREF OUT: 0xFFF53078:sub_FFF53078
  FFF2BC1D  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF2BC20:
  ; XREF IN: 0xFFF2BC16(Code_Near_Jump)
  FFF2BC20  755585            cmp     #-7Bh, r5
  FFF2BC23  1A                bne.s   loc_FFF2BC2D  ; XREF OUT: 0xFFF2BC2D:loc_FFF2BC2D
  FFF2BC24  5CD1              movu.w  [r13], r1
  FFF2BC26  05100102          bsr.a   sub_FFF4BD36  ; XREF OUT: 0xFFF4BD36:sub_FFF4BD36
  FFF2BC2A  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF2BC2D:
  ; XREF IN: 0xFFF2BC23(Code_Near_Jump)
  FFF2BC2D  755586            cmp     #-7Ah, r5
  FFF2BC30  15                beq.s   loc_FFF2BC35  ; XREF OUT: 0xFFF2BC35:loc_FFF2BC35
  FFF2BC31  7555A1            cmp     #-5Fh, r5
  FFF2BC34  1A                bne.s   loc_FFF2BC3E  ; XREF OUT: 0xFFF2BC3E:loc_FFF2BC3E
loc_FFF2BC35:
  ; XREF IN: 0xFFF2BC30(Code_Near_Jump)
  FFF2BC35  5CD1              movu.w  [r13], r1
  FFF2BC37  05230102          bsr.a   sub_FFF4BD5A  ; XREF OUT: 0xFFF4BD5A:sub_FFF4BD5A
  FFF2BC3B  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF2BC3E:
  ; XREF IN: 0xFFF2BC34(Code_Near_Jump)
  FFF2BC3E  7555A2            cmp     #-5Eh, r5
  FFF2BC41  1A                bne.s   loc_FFF2BC4B  ; XREF OUT: 0xFFF2BC4B:loc_FFF2BC4B
  FFF2BC42  5CD1              movu.w  [r13], r1
  FFF2BC44  05EB2302          bsr.a   sub_FFF4E02F  ; XREF OUT: 0xFFF4E02F:sub_FFF4E02F
  FFF2BC48  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF2BC4B:
  ; XREF IN: 0xFFF2BC41(Code_Near_Jump)
  FFF2BC4B  75557A            cmp     #7Ah, r5 ; 'z'
  FFF2BC4E  2013              beq.b   loc_FFF2BC61  ; XREF OUT: 0xFFF2BC61:loc_FFF2BC61
  FFF2BC50  75557F            cmp     #7Fh, r5
  FFF2BC53  200E              beq.b   loc_FFF2BC61  ; XREF OUT: 0xFFF2BC61:loc_FFF2BC61
  FFF2BC55  755580            cmp     #-80h, r5
  FFF2BC58  11                beq.s   loc_FFF2BC61  ; XREF OUT: 0xFFF2BC61:loc_FFF2BC61
  FFF2BC59  755581            cmp     #-7Fh, r5
  FFF2BC5C  15                beq.s   loc_FFF2BC61  ; XREF OUT: 0xFFF2BC61:loc_FFF2BC61
  FFF2BC5D  755582            cmp     #-7Eh, r5
  FFF2BC60  1A                bne.s   loc_FFF2BC6A  ; XREF OUT: 0xFFF2BC6A:loc_FFF2BC6A
loc_FFF2BC61:
  ; XREF IN: 0xFFF2BC4E(Code_Near_Jump), 0xFFF2BC53(Code_Near_Jump), 0xFFF2BC58(Code_Near_Jump), 0xFFF2BC5C(Code_Near_Jump)
  FFF2BC61  5CD1              movu.w  [r13], r1
  FFF2BC63  05389402          bsr.a   sub_FFF5509B  ; XREF OUT: 0xFFF5509B:sub_FFF5509B
  FFF2BC67  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF2BC6A:
  ; XREF IN: 0xFFF2BC60(Code_Near_Jump)
  FFF2BC6A  75557B            cmp     #7Bh, r5 ; '{'
  FFF2BC6D  15                beq.s   loc_FFF2BC72  ; XREF OUT: 0xFFF2BC72:loc_FFF2BC72
  FFF2BC6E  75557E            cmp     #7Eh, r5 ; '~'
  FFF2BC71  1A                bne.s   loc_FFF2BC7B  ; XREF OUT: 0xFFF2BC7B:loc_FFF2BC7B
loc_FFF2BC72:
  ; XREF IN: 0xFFF2BC6D(Code_Near_Jump)
  FFF2BC72  5CD1              movu.w  [r13], r1
  FFF2BC74  05399402          bsr.a   sub_FFF550AD  ; XREF OUT: 0xFFF550AD:sub_FFF550AD
  FFF2BC78  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF2BC7B:
  ; XREF IN: 0xFFF2BC71(Code_Near_Jump)
  FFF2BC7B  3F6D08            rtsd    #20h, r6-r13
