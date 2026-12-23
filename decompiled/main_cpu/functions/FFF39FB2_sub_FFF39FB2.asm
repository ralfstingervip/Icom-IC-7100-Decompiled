; ============================================================================
; Function: sub_FFF39FB2
; Address:  0xFFF39FB2 - 0xFFF3A0B5 (size=259 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0813E (sub_FFF080D7) [Code_Near_Call]
;   <- 0xFFF39E4A (sub_FFF39E46) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF3A10F (sub_FFF3A10F) [Code_Near_Call]
;   -> 0xFFF3A11E (sub_FFF3A11E) [Code_Near_Call]
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF3C45E (sub_FFF3C45E) [Code_Near_Call]
;   -> 0xFFF3A888 (sub_FFF3A888) [Code_Near_Call]
;   -> 0xFFF3A52A (sub_FFF3A52A) [Code_Near_Call]
; ============================================================================

sub_FFF39FB2:
  ; XREF IN: 0xFFF0813E(Code_Near_Call), 0xFFF39E4A(Code_Near_Call)
  FFF39FB2  6E6A              pushm   r6-r10
  FFF39FB4  FB72CFC00000      mov.l   #byte_C0CF, r7  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39FBA  5B18              movu.b  r1, r8
  FFF39FBC  EF2A              mov.l   r2, r10
  FFF39FBE  6603              mov.l   #0, r3
  FFF39FC0  F57732            btst    #7, 32h[r7].b
  FFF39FC3  2010              beq.b   loc_FFF39FD3  ; XREF OUT: 0xFFF39FD3:loc_FFF39FD3
  FFF39FC5  597432            movu.b  32h[r7], r4
  FFF39FC8  6D94              shll    #19h, r4
  FFF39FCA  69C4              shlr    #1Ch, r4
  FFF39FCC  5B44              movu.b  r4, r4
  FFF39FCE  4784              cmp     r8, r4
  FFF39FD0  1B                bne.s   loc_FFF39FD3  ; XREF OUT: 0xFFF39FD3:loc_FFF39FD3
  FFF39FD1  6613              mov.l   #1, r3
loc_FFF39FD3:
  ; XREF IN: 0xFFF39FC3(Code_Near_Jump), 0xFFF39FD0(Code_Near_Jump)
  FFF39FD3  6103              cmp     #0, r3
  FFF39FD5  3BDD00            bne.w   loc_FFF3A0B2  ; XREF OUT: 0xFFF3A0B2:loc_FFF3A0B2
  FFF39FD8  EF89              mov.l   r8, r9
  FFF39FDA  6439              and     #3, r9
  FFF39FDC  6129              cmp     #2, r9
  FFF39FDE  19                bne.s   loc_FFF39FE7  ; XREF OUT: 0xFFF39FE7:loc_FFF39FE7
  FFF39FDF  FB4204C10000      mov.l   #byte_C104, r4  ; XREF OUT: 0x0000C104:byte_C104
  FFF39FE5  C348              mov.b   r8, [r4]
loc_FFF39FE7:
  ; XREF IN: 0xFFF39FDE(Code_Near_Jump)
  FFF39FE7  597532            movu.b  32h[r7], r5
  FFF39FEA  6D95              shll    #19h, r5
  FFF39FEC  69C5              shlr    #1Ch, r5
  FFF39FEE  5B54              movu.b  r5, r4
  FFF39FF0  6134              cmp     #3, r4
  FFF39FF2  15                beq.s   loc_FFF39FF7  ; XREF OUT: 0xFFF39FF7:loc_FFF39FF7
  FFF39FF3  F17431            bset    #4, 31h[r7].b
  FFF39FF6  0A                bra.s   loc_FFF3A000  ; XREF OUT: 0xFFF3A000:loc_FFF3A000
loc_FFF39FF7:
  ; XREF IN: 0xFFF39FF2(Code_Near_Jump)
  FFF39FF7  FB4204C10000      mov.l   #byte_C104, r4  ; XREF OUT: 0x0000C104:byte_C104
  FFF39FFD  3C4201            mov.b   #1, 2[r4]
loc_FFF3A000:
  ; XREF IN: 0xFFF39FF6(Code_Near_Jump)
  FFF3A000  05E553FD          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
  FFF3A004  6606              mov.l   #0, r6
  FFF3A006  F57732            btst    #7, 32h[r7].b
  FFF3A009  2015              beq.b   loc_FFF3A01E  ; XREF OUT: 0xFFF3A01E:loc_FFF3A01E
  FFF3A00B  597432            movu.b  32h[r7], r4
  FFF3A00E  FDD945            shll    #19h, r4, r5
  FFF3A011  69C5              shlr    #1Ch, r5
  FFF3A013  FC3785            xor     r8, r5
  FFF3A016  6435              and     #3, r5
  FFF3A018  1B                bne.s   loc_FFF3A01B  ; XREF OUT: 0xFFF3A01B:loc_FFF3A01B
  FFF3A019  6616              mov.l   #1, r6
loc_FFF3A01B:
  ; XREF IN: 0xFFF3A018(Code_Near_Jump)
  FFF3A01B  397001            bsr.w   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
loc_FFF3A01E:
  ; XREF IN: 0xFFF3A009(Code_Near_Jump)
  FFF3A01E  597432            movu.b  32h[r7], r4
  FFF3A021  64F8              and     #0Fh, r8
  FFF3A023  76248700          and     #87h, r4
  FFF3A027  6C38              shll    #3, r8
  FFF3A029  5784              or      r8, r4
  FFF3A02B  C77432            mov.b   r4, 32h[r7]
  FFF3A02E  6604              mov.l   #0, r4
  FFF3A030  6119              cmp     #1, r9
  FFF3A032  200C              beq.b   loc_FFF3A03E  ; XREF OUT: 0xFFF3A03E:loc_FFF3A03E
  FFF3A034  6109              cmp     #0, r9
  FFF3A036  2018              beq.b   loc_FFF3A04E  ; XREF OUT: 0xFFF3A04E:loc_FFF3A04E
  FFF3A038  6129              cmp     #2, r9
  FFF3A03A  2025              beq.b   loc_FFF3A05F  ; XREF OUT: 0xFFF3A05F:loc_FFF3A05F
  FFF3A03C  2E2D              bra.b   loc_FFF3A069  ; XREF OUT: 0xFFF3A069:loc_FFF3A069
loc_FFF3A03E:
  ; XREF IN: 0xFFF3A032(Code_Near_Jump)
  FFF3A03E  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3A044  F5564A            btst    #6, 4Ah[r5].b
  FFF3A047  2124              bne.b   loc_FFF3A06B  ; XREF OUT: 0xFFF3A06B:loc_FFF3A06B
  FFF3A049  39C600            bsr.w   sub_FFF3A10F  ; XREF OUT: 0xFFF3A10F:sub_FFF3A10F
  FFF3A04C  2E1D              bra.b   loc_FFF3A069  ; XREF OUT: 0xFFF3A069:loc_FFF3A069
loc_FFF3A04E:
  ; XREF IN: 0xFFF3A036(Code_Near_Jump)
  FFF3A04E  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3A054  F457              btst    #7, [r5].b
  FFF3A056  2115              bne.b   loc_FFF3A06B  ; XREF OUT: 0xFFF3A06B:loc_FFF3A06B
  FFF3A058  EF61              mov.l   r6, r1
  FFF3A05A  39C400            bsr.w   sub_FFF3A11E  ; XREF OUT: 0xFFF3A11E:sub_FFF3A11E
  FFF3A05D  2E0C              bra.b   loc_FFF3A069  ; XREF OUT: 0xFFF3A069:loc_FFF3A069
loc_FFF3A05F:
  ; XREF IN: 0xFFF3A03A(Code_Near_Jump)
  FFF3A05F  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3A065  F5564A            btst    #6, 4Ah[r5].b
  FFF3A068  13                beq.s   loc_FFF3A06B  ; XREF OUT: 0xFFF3A06B:loc_FFF3A06B
loc_FFF3A069:
  ; XREF IN: 0xFFF3A03C(Code_Near_Jump), 0xFFF3A04C(Code_Near_Jump), 0xFFF3A05D(Code_Near_Jump)
  FFF3A069  6614              mov.l   #1, r4
loc_FFF3A06B:
  ; XREF IN: 0xFFF3A047(Code_Near_Jump), 0xFFF3A056(Code_Near_Jump), 0xFFF3A068(Code_Near_Jump)
  FFF3A06B  6104              cmp     #0, r4
  FFF3A06D  2045              beq.b   loc_FFF3A0B2  ; XREF OUT: 0xFFF3A0B2:loc_FFF3A0B2
  FFF3A06F  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3A075  6616              mov.l   #1, r6
  FFF3A077  F457              btst    #7, [r5].b
  FFF3A079  211E              bne.b   loc_FFF3A097  ; XREF OUT: 0xFFF3A097:loc_FFF3A097
  FFF3A07B  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF3A081  F457              btst    #7, [r5].b
  FFF3A083  2114              bne.b   loc_FFF3A097  ; XREF OUT: 0xFFF3A097:loc_FFF3A097
  FFF3A085  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF3A08B  F457              btst    #7, [r5].b
  FFF3A08D  1A                bne.s   loc_FFF3A097  ; XREF OUT: 0xFFF3A097:loc_FFF3A097
  FFF3A08E  05374400          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF3A092  6101              cmp     #0, r1
  FFF3A094  1B                bne.s   loc_FFF3A097  ; XREF OUT: 0xFFF3A097:loc_FFF3A097
  FFF3A095  6606              mov.l   #0, r6
loc_FFF3A097:
  ; XREF IN: 0xFFF3A079(Code_Near_Jump), 0xFFF3A083(Code_Near_Jump), 0xFFF3A08D(Code_Near_Jump), 0xFFF3A094(Code_Near_Jump)
  FFF3A097  6106              cmp     #0, r6
  FFF3A099  2119              bne.b   loc_FFF3A0B2  ; XREF OUT: 0xFFF3A0B2:loc_FFF3A0B2
  FFF3A09B  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3A0A1  F5574A            btst    #7, 4Ah[r5].b
  FFF3A0A4  210E              bne.b   loc_FFF3A0B2  ; XREF OUT: 0xFFF3A0B2:loc_FFF3A0B2
  FFF3A0A6  5BA1              movu.b  r10, r1
  FFF3A0A8  05B62300          bsr.a   sub_FFF3C45E  ; XREF OUT: 0xFFF3C45E:sub_FFF3C45E
  FFF3A0AC  39DC07            bsr.w   sub_FFF3A888  ; XREF OUT: 0xFFF3A888:sub_FFF3A888
  FFF3A0AF  397B04            bsr.w   sub_FFF3A52A  ; XREF OUT: 0xFFF3A52A:sub_FFF3A52A
loc_FFF3A0B2:
  ; XREF IN: 0xFFF39FD5(Code_Near_Jump), 0xFFF3A06D(Code_Near_Jump), 0xFFF3A099(Code_Near_Jump), 0xFFF3A0A4(Code_Near_Jump)
  FFF3A0B2  3F6A05            rtsd    #14h, r6-r10
