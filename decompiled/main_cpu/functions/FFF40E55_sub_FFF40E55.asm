; ============================================================================
; Function: sub_FFF40E55
; Address:  0xFFF40E55 - 0xFFF40F3A (size=229 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40A98 (sub_FFF40A98) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF40F3A (sub_FFF40F3A) [Code_Near_Call]
;   -> 0xFFF40E3B (sub_FFF40E3B) [Code_Near_Call]
;   -> 0xFFF40D67 (sub_FFF40D67) [Code_Near_Call]
; ============================================================================

sub_FFF40E55:
  ; XREF IN: 0xFFF40A98(Code_Near_Call)
  FFF40E55  7EA6              push.l  r6
  FFF40E57  FB62340A0000      mov.l   #byte_A34, r6  ; XREF OUT: 0x00000A34:byte_A34
  FFF40E5D  596455            movu.b  55h[r6], r4
  FFF40E60  6134              cmp     #3, r4
  FFF40E62  17                beq.s   loc_FFF40E69  ; XREF OUT: 0xFFF40E69:loc_FFF40E69
  FFF40E63  6144              cmp     #4, r4
  FFF40E65  14                beq.s   loc_FFF40E69  ; XREF OUT: 0xFFF40E69:loc_FFF40E69
  FFF40E66  5865              movu.b  [r6], r5
  FFF40E68  09                bra.s   loc_FFF40E71  ; XREF OUT: 0xFFF40E71:loc_FFF40E71
loc_FFF40E69:
  ; XREF IN: 0xFFF40E62(Code_Near_Jump), 0xFFF40E65(Code_Near_Jump)
  FFF40E69  FB322A370000      mov.l   #byte_372A, r3  ; XREF OUT: 0x0000372A:byte_372A
  FFF40E6F  B2BD              movu.b  0Bh[r3], r5
loc_FFF40E71:
  ; XREF IN: 0xFFF40E68(Code_Near_Jump)
  FFF40E71  6105              cmp     #0, r5
  FFF40E73  3AA500            beq.w   loc_FFF40F18  ; XREF OUT: 0xFFF40F18:loc_FFF40F18
  FFF40E76  596550            movu.b  50h[r6], r5
  FFF40E79  FB322A370000      mov.l   #byte_372A, r3  ; XREF OUT: 0x0000372A:byte_372A
  FFF40E7F  6215              add     #1, r5
  FFF40E81  F86400            mov.b   #0, [r6]
  FFF40E84  3C3B00            mov.b   #0, 0Bh[r3]
  FFF40E87  C76550            mov.b   r5, 50h[r6]
  FFF40E8A  6134              cmp     #3, r4
  FFF40E8C  202E              beq.b   loc_FFF40EBA  ; XREF OUT: 0xFFF40EBA:loc_FFF40EBA
  FFF40E8E  6144              cmp     #4, r4
  FFF40E90  202A              beq.b   loc_FFF40EBA  ; XREF OUT: 0xFFF40EBA:loc_FFF40EBA
  FFF40E92  596553            movu.b  53h[r6], r5
  FFF40E95  6601              mov.l   #0, r1
  FFF40E97  EF12              mov.l   r1, r2
  FFF40E99  6125              cmp     #2, r5
  FFF40E9B  1D                bne.s   loc_FFF40EA0  ; XREF OUT: 0xFFF40EA0:loc_FFF40EA0
  FFF40E9C  754511            mov.l   #11h, r5
  FFF40E9F  0B                bra.s   loc_FFF40EA2  ; XREF OUT: 0xFFF40EA2:loc_FFF40EA2
loc_FFF40EA0:
  ; XREF IN: 0xFFF40E9B(Code_Near_Jump)
  FFF40EA0  6685              mov.l   #8, r5
loc_FFF40EA2:
  ; XREF IN: 0xFFF40E9F(Code_Near_Jump)
  FFF40EA2  EF5F              mov.l   r5, r15
  FFF40EA4  71650A            add     #0Ah, r6, r5
  FFF40EA7  6603              mov.l   #0, r3
loc_FFF40EA9:
  ; XREF IN: 0xFFF40EB8(Code_Near_Jump)
  FFF40EA9  47F3              cmp     r15, r3
  FFF40EAB  2813              bge.b   loc_FFF40EBE  ; XREF OUT: 0xFFF40EBE:loc_FFF40EBE
  FFF40EAD  064851            add     [r5].w, r1
  FFF40EB0  06495211          add     22h[r5].w, r2
  FFF40EB4  6225              add     #2, r5
  FFF40EB6  6213              add     #1, r3
  FFF40EB8  2EF1              bra.b   loc_FFF40EA9  ; XREF OUT: 0xFFF40EA9:loc_FFF40EA9
loc_FFF40EBA:
  ; XREF IN: 0xFFF40E8C(Code_Near_Jump), 0xFFF40E90(Code_Near_Jump)
  FFF40EBA  9839              mov.w   2[r3], r1
  FFF40EBC  98B2              mov.w   4[r3], r2
loc_FFF40EBE:
  ; XREF IN: 0xFFF40EAB(Code_Near_Jump)
  FFF40EBE  DF11              mov.w   r1, r1
  FFF40EC0  DF22              mov.w   r2, r2
  FFF40EC2  7E21              abs     r1
  FFF40EC4  7E22              abs     r2
  FFF40EC6  DF11              mov.w   r1, r1
  FFF40EC8  DF22              mov.w   r2, r2
  FFF40ECA  6134              cmp     #3, r4
  FFF40ECC  201F              beq.b   loc_FFF40EEB  ; XREF OUT: 0xFFF40EEB:loc_FFF40EEB
  FFF40ECE  6144              cmp     #4, r4
  FFF40ED0  201B              beq.b   loc_FFF40EEB  ; XREF OUT: 0xFFF40EEB:loc_FFF40EEB
  FFF40ED2  596553            movu.b  53h[r6], r5
  FFF40ED5  6125              cmp     #2, r5
  FFF40ED7  16                beq.s   loc_FFF40EDD  ; XREF OUT: 0xFFF40EDD:loc_FFF40EDD
  FFF40ED8  6115              cmp     #1, r5
  FFF40EDA  10                beq.s   loc_FFF40EE2  ; XREF OUT: 0xFFF40EE2:loc_FFF40EE2
  FFF40EDB  2E0C              bra.b   loc_FFF40EE7  ; XREF OUT: 0xFFF40EE7:loc_FFF40EE7
loc_FFF40EDD:
  ; XREF IN: 0xFFF40ED7(Code_Near_Jump)
  FFF40EDD  6A31              shar    #3, r1
  FFF40EDF  6A32              shar    #3, r2
  FFF40EE1  0A                bra.s   loc_FFF40EEB  ; XREF OUT: 0xFFF40EEB:loc_FFF40EEB
loc_FFF40EE2:
  ; XREF IN: 0xFFF40EDA(Code_Near_Jump)
  FFF40EE2  6A51              shar    #5, r1
  FFF40EE4  6A52              shar    #5, r2
  FFF40EE6  0D                bra.s   loc_FFF40EEB  ; XREF OUT: 0xFFF40EEB:loc_FFF40EEB
loc_FFF40EE7:
  ; XREF IN: 0xFFF40EDB(Code_Near_Jump)
  FFF40EE7  6A41              shar    #4, r1
  FFF40EE9  6A42              shar    #4, r2
loc_FFF40EEB:
  ; XREF IN: 0xFFF40ECC(Code_Near_Jump), 0xFFF40ED0(Code_Near_Jump), 0xFFF40EE1(Code_Near_Jump), 0xFFF40EE6(Code_Near_Jump)
  FFF40EEB  5B22              movu.b  r2, r2
  FFF40EED  5B11              movu.b  r1, r1
  FFF40EEF  394B00            bsr.w   sub_FFF40F3A  ; XREF OUT: 0xFFF40F3A:sub_FFF40F3A
  FFF40EF2  596555            movu.b  55h[r6], r5
  FFF40EF5  6175              cmp     #7, r5
  FFF40EF7  211B              bne.b   loc_FFF40F12  ; XREF OUT: 0xFFF40F12:loc_FFF40F12
  FFF40EF9  596552            movu.b  52h[r6], r5
  FFF40EFC  6105              cmp     #0, r5
  FFF40EFE  2114              bne.b   loc_FFF40F12  ; XREF OUT: 0xFFF40F12:loc_FFF40F12
  FFF40F00  596551            movu.b  51h[r6], r5
  FFF40F03  6215              add     #1, r5
  FFF40F05  C76551            mov.b   r5, 51h[r6]
  FFF40F08  5B55              movu.b  r5, r5
  FFF40F0A  6185              cmp     #8, r5
  FFF40F0C  2906              blt.b   loc_FFF40F12  ; XREF OUT: 0xFFF40F12:loc_FFF40F12
  FFF40F0E  F9645201          mov.b   #1, 52h[r6]
loc_FFF40F12:
  ; XREF IN: 0xFFF40EF7(Code_Near_Jump), 0xFFF40EFE(Code_Near_Jump), 0xFFF40F0C(Code_Near_Jump)
  FFF40F12  3929FF            bsr.w   sub_FFF40E3B  ; XREF OUT: 0xFFF40E3B:sub_FFF40E3B
  FFF40F15  596455            movu.b  55h[r6], r4
loc_FFF40F18:
  ; XREF IN: 0xFFF40E73(Code_Near_Jump)
  FFF40F18  6114              cmp     #1, r4
  FFF40F1A  2017              beq.b   loc_FFF40F31  ; XREF OUT: 0xFFF40F31:loc_FFF40F31
  FFF40F1C  6174              cmp     #7, r4
  FFF40F1E  2013              beq.b   loc_FFF40F31  ; XREF OUT: 0xFFF40F31:loc_FFF40F31
  FFF40F20  6124              cmp     #2, r4
  FFF40F22  2015              beq.b   loc_FFF40F37  ; XREF OUT: 0xFFF40F37:loc_FFF40F37
  FFF40F24  6184              cmp     #8, r4
  FFF40F26  2011              beq.b   loc_FFF40F37  ; XREF OUT: 0xFFF40F37:loc_FFF40F37
  FFF40F28  6144              cmp     #4, r4
  FFF40F2A  200D              beq.b   loc_FFF40F37  ; XREF OUT: 0xFFF40F37:loc_FFF40F37
  FFF40F2C  C56601C8          mov.b   1[r6], 0C8h[r6]
  FFF40F30  0F                bra.s   loc_FFF40F37  ; XREF OUT: 0xFFF40F37:loc_FFF40F37
loc_FFF40F31:
  ; XREF IN: 0xFFF40F1A(Code_Near_Jump), 0xFFF40F1E(Code_Near_Jump)
  FFF40F31  3936FE            bsr.w   sub_FFF40D67  ; XREF OUT: 0xFFF40D67:sub_FFF40D67
  FFF40F34  3F6601            rtsd    #4, r6-r6
loc_FFF40F37:
  ; XREF IN: 0xFFF40F22(Code_Near_Jump), 0xFFF40F26(Code_Near_Jump), 0xFFF40F2A(Code_Near_Jump), 0xFFF40F30(Code_Near_Jump)
  FFF40F37  3F6601            rtsd    #4, r6-r6
