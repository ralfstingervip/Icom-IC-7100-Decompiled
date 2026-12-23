; ============================================================================
; Function: sub_FFF14968
; Address:  0xFFF14968 - 0xFFF14A1F (size=183 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26928 (sub_FFF268D9) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
; ============================================================================

sub_FFF14968:
  ; XREF IN: 0xFFF26928(Code_Near_Call)
  FFF14968  6E6B              pushm   r6-r11
  FFF1496A  FBB2E8050000      mov.l   #byte_5E8, r11  ; XREF OUT: 0x000005E8:byte_5E8
  FFF14970  59B504            movu.b  4[r11], r5
  FFF14973  59B405            movu.b  5[r11], r4
  FFF14976  6215              add     #1, r5
  FFF14978  FBA23FB40000      mov.l   #byte_B43F, r10  ; XREF OUT: 0x0000B43F:byte_B43F
  FFF1497E  6214              add     #1, r4
  FFF14980  C3A5              mov.b   r5, [r10]
  FFF14982  C7A401            mov.b   r4, 1[r10]
  FFF14985  059C7401          bsr.a   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF14989  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF1498F  6606              mov.l   #0, r6
  FFF14991  754914            mov.l   #14h, r9
  FFF14994  6111              cmp     #1, r1
  FFF14996  FCFE515202        bmne    #7, 252h[r5].b
  FFF1499B  EF6F              mov.l   r6, r15
  FFF1499D  EF98              mov.l   r9, r8
  FFF1499F  EF97              mov.l   r9, r7
  FFF149A1  FB321DA80000      mov.l   #byte_A81D, r3  ; XREF OUT: 0x0000A81D:byte_A81D
  FFF149A7  FB2243B40000      mov.l   #byte_B443, r2  ; XREF OUT: 0x0000B443:byte_B443
loc_FFF149AD:
  ; XREF IN: 0xFFF149EE(Code_Near_Jump)
  FFF149AD  D032              mov.w   [r3], [r2]
  FFF149AF  58B5              movu.b  [r11], r5
  FFF149B1  6135              cmp     #3, r5
  FFF149B3  2131              bne.b   loc_FFF149E4  ; XREF OUT: 0xFFF149E4:loc_FFF149E4
  FFF149B5  59B104            movu.b  4[r11], r1
  FFF149B8  6101              cmp     #0, r1
  FFF149BA  210C              bne.b   loc_FFF149C6  ; XREF OUT: 0xFFF149C6:loc_FFF149C6
  FFF149BC  FB42E8DDF9FF      mov.l   #asc_FFF9DDE8, r4; "\a "  ; XREF OUT: 0xFFF9DDE8:asc_FFF9DDE8
  FFF149C2  6106              cmp     #0, r6
  FFF149C4  201E              beq.b   loc_FFF149E2  ; XREF OUT: 0xFFF149E2:loc_FFF149E2
loc_FFF149C6:
  ; XREF IN: 0xFFF149BA(Code_Near_Jump)
  FFF149C6  59B406            movu.b  6[r11], r4
  FFF149C9  45B405            cmp     5[r11], r4
  FFF149CC  2018              beq.b   loc_FFF149E4  ; XREF OUT: 0xFFF149E4:loc_FFF149E4
  FFF149CE  4741              cmp     r4, r1
  FFF149D0  2114              bne.b   loc_FFF149E4  ; XREF OUT: 0xFFF149E4:loc_FFF149E4
  FFF149D2  6645              mov.l   #4, r5
  FFF149D4  41B507            sub     7[r11], r5
  FFF149D7  6355              mul     #5, r5
  FFF149D9  475F              cmp     r5, r15
  FFF149DB  19                bne.s   loc_FFF149E4  ; XREF OUT: 0xFFF149E4:loc_FFF149E4
  FFF149DC  FB42EBDDF9FF      mov.l   #asc_FFF9DDEB, r4; "\b "  ; XREF OUT: 0xFFF9DDEB:asc_FFF9DDEB
loc_FFF149E2:
  ; XREF IN: 0xFFF149C4(Code_Near_Jump)
  FFF149E2  D042              mov.w   [r4], [r2]
loc_FFF149E4:
  ; XREF IN: 0xFFF149B3(Code_Near_Jump), 0xFFF149CC(Code_Near_Jump), 0xFFF149D0(Code_Near_Jump), 0xFFF149DB(Code_Near_Jump)
  FFF149E4  6216              add     #1, r6
  FFF149E6  6222              add     #2, r2
  FFF149E8  6233              add     #3, r3
  FFF149EA  621F              add     #1, r15
  FFF149EC  6017              sub     #1, r7
  FFF149EE  21BF              bne.b   loc_FFF149AD  ; XREF OUT: 0xFFF149AD:loc_FFF149AD
  FFF149F0  59B404            movu.b  4[r11], r4
  FFF149F3  45B408            cmp     8[r11], r4
  FFF149F6  1C                bne.s   loc_FFF149FA  ; XREF OUT: 0xFFF149FA:loc_FFF149FA
  FFF149F7  5DB801            movu.w  2[r11], r8
loc_FFF149FA:
  ; XREF IN: 0xFFF149F6(Code_Near_Jump)
  FFF149FA  C7A802            mov.b   r8, 2[r10]
  FFF149FD  FB226BB40000      mov.l   #byte_B46B, r2  ; XREF OUT: 0x0000B46B:byte_B46B
  FFF14A03  6621              mov.l   #2, r1
  FFF14A05  051A0601          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF14A09  59A52C            movu.b  2Ch[r10], r5
  FFF14A0C  755565            cmp     #65h, r5 ; 'e'
  FFF14A0F  290D              blt.b   loc_FFF14A1C  ; XREF OUT: 0xFFF14A1C:loc_FFF14A1C
  FFF14A11  755578            cmp     #78h, r5 ; 'x'
  FFF14A14  2A08              bgt.b   loc_FFF14A1C  ; XREF OUT: 0xFFF14A1C:loc_FFF14A1C
  FFF14A16  C7A902            mov.b   r9, 2[r10]
  FFF14A19  3F6B06            rtsd    #18h, r6-r11
loc_FFF14A1C:
  ; XREF IN: 0xFFF14A0F(Code_Near_Jump), 0xFFF14A14(Code_Near_Jump)
  FFF14A1C  3F6B06            rtsd    #18h, r6-r11
