; ============================================================================
; Function: sub_FFF4B068
; Address:  0xFFF4B068 - 0xFFF4B1E9 (size=385 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF47081 (sub_FFF47001) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (7):
;   0xFFF9EE55: '$GPZDA'
;   0xFFF9EE5C: '$GPGGA'
;   0xFFF9EE63: '$GPGLL'
;   0xFFF9EE6A: '$GPGSA'
;   0xFFF9EE71: '$GPGSV'
;   0xFFF9EE78: '$GPRMC'
;   0xFFF9EE7F: '$GPVTG'
; ============================================================================

sub_FFF4B068:
  ; XREF IN: 0xFFF47081(Code_Near_Call)
  FFF4B068  6E6A              pushm   r6-r10
  FFF4B06A  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF4B070  594598            movu.b  98h[r4], r5
  FFF4B073  EF17              mov.l   r1, r7
  FFF4B075  6105              cmp     #0, r5
  FFF4B077  3A6B01            beq.w   loc_FFF4B1E2  ; XREF OUT: 0xFFF4B1E2:loc_FFF4B1E2
  FFF4B07A  FBA2BE420000      mov.l   #byte_42BE, r10  ; XREF OUT: 0x000042BE:byte_42BE
  FFF4B080  59A503            movu.b  3[r10], r5
  FFF4B083  6115              cmp     #1, r5
  FFF4B085  3A5D01            beq.w   loc_FFF4B1E2  ; XREF OUT: 0xFFF4B1E2:loc_FFF4B1E2
  FFF4B088  FB86FF            mov.l   #-1, r8
  FFF4B08B  FB1255EEF9FF      mov.l   #aGpzda, r1; "$GPZDA"  ; XREF OUT: 0xFFF9EE55:aGpzda
  FFF4B091  6602              mov.l   #0, r2
  FFF4B093  EF83              mov.l   r8, r3
  FFF4B095  7F80              suntil.b
  FFF4B097  FB96FE            mov.l   #-2, r9
  FFF4B09A  FF0339            sub     r3, r9, r3
  FFF4B09D  FB2255EEF9FF      mov.l   #aGpzda, r2; "$GPZDA"  ; XREF OUT: 0xFFF9EE55:aGpzda
  FFF4B0A3  EF71              mov.l   r7, r1
  FFF4B0A5  05560503          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B0A9  6101              cmp     #0, r1
  FFF4B0AB  210F              bne.b   loc_FFF4B0BA  ; XREF OUT: 0xFFF4B0BA:loc_FFF4B0BA
  FFF4B0AD  59A101            movu.b  1[r10], r1
  FFF4B0B0  FD74D101          xor     #1, r1
  FFF4B0B4  C7A101            mov.b   r1, 1[r10]
  FFF4B0B7  382D01            bra.w   loc_FFF4B1E4  ; XREF OUT: 0xFFF4B1E4:loc_FFF4B1E4
loc_FFF4B0BA:
  ; XREF IN: 0xFFF4B0AB(Code_Near_Jump)
  FFF4B0BA  FBF2D7E90000      mov.l   #byte_E9D7, r15  ; XREF OUT: 0x0000E9D7:byte_E9D7
  FFF4B0C0  58F5              movu.b  [r15], r5
  FFF4B0C2  6606              mov.l   #0, r6
  FFF4B0C4  6105              cmp     #0, r5
  FFF4B0C6  3AE900            beq.w   loc_FFF4B1AF  ; XREF OUT: 0xFFF4B1AF:loc_FFF4B1AF
  FFF4B0C9  FB125CEEF9FF      mov.l   #aGpgga_0, r1; "$GPGGA"  ; XREF OUT: 0xFFF9EE5C:aGpgga_0
  FFF4B0CF  6602              mov.l   #0, r2
  FFF4B0D1  EF83              mov.l   r8, r3
  FFF4B0D3  7F80              suntil.b
  FFF4B0D5  FB225CEEF9FF      mov.l   #aGpgga_0, r2; "$GPGGA"  ; XREF OUT: 0xFFF9EE5C:aGpgga_0
  FFF4B0DB  FF0339            sub     r3, r9, r3
  FFF4B0DE  EF71              mov.l   r7, r1
  FFF4B0E0  051B0503          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B0E4  6101              cmp     #0, r1
  FFF4B0E6  1F                bne.s   loc_FFF4B0ED  ; XREF OUT: 0xFFF4B0ED:loc_FFF4B0ED
  FFF4B0E7  754680            mov.l   #-80h, r6
  FFF4B0EA  38BF00            bra.w   loc_FFF4B1A9  ; XREF OUT: 0xFFF4B1A9:loc_FFF4B1A9
loc_FFF4B0ED:
  ; XREF IN: 0xFFF4B0E6(Code_Near_Jump)
  FFF4B0ED  FB1263EEF9FF      mov.l   #aGpgll_0, r1; "$GPGLL"  ; XREF OUT: 0xFFF9EE63:aGpgll_0
  FFF4B0F3  6602              mov.l   #0, r2
  FFF4B0F5  EF83              mov.l   r8, r3
  FFF4B0F7  7F80              suntil.b
  FFF4B0F9  FB2263EEF9FF      mov.l   #aGpgll_0, r2; "$GPGLL"  ; XREF OUT: 0xFFF9EE63:aGpgll_0
  FFF4B0FF  FF0339            sub     r3, r9, r3
  FFF4B102  EF71              mov.l   r7, r1
  FFF4B104  05F70403          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B108  6101              cmp     #0, r1
  FFF4B10A  1F                bne.s   loc_FFF4B111  ; XREF OUT: 0xFFF4B111:loc_FFF4B111
  FFF4B10B  754640            mov.l   #40h, r6 ; '@'
  FFF4B10E  389B00            bra.w   loc_FFF4B1A9  ; XREF OUT: 0xFFF4B1A9:loc_FFF4B1A9
loc_FFF4B111:
  ; XREF IN: 0xFFF4B10A(Code_Near_Jump)
  FFF4B111  FB126AEEF9FF      mov.l   #aGpgsa, r1; "$GPGSA"  ; XREF OUT: 0xFFF9EE6A:aGpgsa
  FFF4B117  6602              mov.l   #0, r2
  FFF4B119  EF83              mov.l   r8, r3
  FFF4B11B  7F80              suntil.b
  FFF4B11D  FB226AEEF9FF      mov.l   #aGpgsa, r2; "$GPGSA"  ; XREF OUT: 0xFFF9EE6A:aGpgsa
  FFF4B123  FF0339            sub     r3, r9, r3
  FFF4B126  EF71              mov.l   r7, r1
  FFF4B128  05D30403          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B12C  6101              cmp     #0, r1
  FFF4B12E  1E                bne.s   loc_FFF4B134  ; XREF OUT: 0xFFF4B134:loc_FFF4B134
  FFF4B12F  754620            mov.l   #20h, r6 ; ' '
  FFF4B132  2E77              bra.b   loc_FFF4B1A9  ; XREF OUT: 0xFFF4B1A9:loc_FFF4B1A9
loc_FFF4B134:
  ; XREF IN: 0xFFF4B12E(Code_Near_Jump)
  FFF4B134  FB1271EEF9FF      mov.l   #aGpgsv, r1; "$GPGSV"  ; XREF OUT: 0xFFF9EE71:aGpgsv
  FFF4B13A  6602              mov.l   #0, r2
  FFF4B13C  EF83              mov.l   r8, r3
  FFF4B13E  7F80              suntil.b
  FFF4B140  FB2271EEF9FF      mov.l   #aGpgsv, r2; "$GPGSV"  ; XREF OUT: 0xFFF9EE71:aGpgsv
  FFF4B146  FF0339            sub     r3, r9, r3
  FFF4B149  EF71              mov.l   r7, r1
  FFF4B14B  05B00403          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B14F  6101              cmp     #0, r1
  FFF4B151  2116              bne.b   loc_FFF4B167  ; XREF OUT: 0xFFF4B167:loc_FFF4B167
  FFF4B153  FB52D83F0000      mov.l   #byte_3FD8, r5  ; XREF OUT: 0x00003FD8:byte_3FD8
  FFF4B159  F651E802          btst    #1, 2E8h[r5].b
  FFF4B15D  1C                bne.s   loc_FFF4B161  ; XREF OUT: 0xFFF4B161:loc_FFF4B161
  FFF4B15E  754610            mov.l   #10h, r6
loc_FFF4B161:
  ; XREF IN: 0xFFF4B15D(Code_Near_Jump)
  FFF4B161  F251E802          bset    #1, 2E8h[r5].b
  FFF4B165  2E44              bra.b   loc_FFF4B1A9  ; XREF OUT: 0xFFF4B1A9:loc_FFF4B1A9
loc_FFF4B167:
  ; XREF IN: 0xFFF4B151(Code_Near_Jump)
  FFF4B167  FB1278EEF9FF      mov.l   #aGprmc_0, r1; "$GPRMC"  ; XREF OUT: 0xFFF9EE78:aGprmc_0
  FFF4B16D  6602              mov.l   #0, r2
  FFF4B16F  EF83              mov.l   r8, r3
  FFF4B171  7F80              suntil.b
  FFF4B173  FB2278EEF9FF      mov.l   #aGprmc_0, r2; "$GPRMC"  ; XREF OUT: 0xFFF9EE78:aGprmc_0
  FFF4B179  FF0339            sub     r3, r9, r3
  FFF4B17C  EF71              mov.l   r7, r1
  FFF4B17E  057D0403          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B182  6101              cmp     #0, r1
  FFF4B184  1D                bne.s   loc_FFF4B189  ; XREF OUT: 0xFFF4B189:loc_FFF4B189
  FFF4B185  6686              mov.l   #8, r6
  FFF4B187  2E22              bra.b   loc_FFF4B1A9  ; XREF OUT: 0xFFF4B1A9:loc_FFF4B1A9
loc_FFF4B189:
  ; XREF IN: 0xFFF4B184(Code_Near_Jump)
  FFF4B189  FB127FEEF9FF      mov.l   #aGpvtg, r1; "$GPVTG"  ; XREF OUT: 0xFFF9EE7F:aGpvtg
  FFF4B18F  6602              mov.l   #0, r2
  FFF4B191  EF83              mov.l   r8, r3
  FFF4B193  7F80              suntil.b
  FFF4B195  FB227FEEF9FF      mov.l   #aGpvtg, r2; "$GPVTG"  ; XREF OUT: 0xFFF9EE7F:aGpvtg
  FFF4B19B  FF0339            sub     r3, r9, r3
  FFF4B19E  EF71              mov.l   r7, r1
  FFF4B1A0  055B0403          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B1A4  6101              cmp     #0, r1
  FFF4B1A6  1B                bne.s   loc_FFF4B1A9  ; XREF OUT: 0xFFF4B1A9:loc_FFF4B1A9
  FFF4B1A7  6646              mov.l   #4, r6
loc_FFF4B1A9:
  ; XREF IN: 0xFFF4B0EA(Code_Near_Jump), 0xFFF4B10E(Code_Near_Jump), 0xFFF4B132(Code_Near_Jump), 0xFFF4B165(Code_Near_Jump), 0xFFF4B187(Code_Near_Jump), 0xFFF4B1A6(Code_Near_Jump)
  FFF4B1A9  FC31A602          tst     2[r10], r6
  FFF4B1AD  200E              beq.b   loc_FFF4B1BB  ; XREF OUT: 0xFFF4B1BB:loc_FFF4B1BB
loc_FFF4B1AF:
  ; XREF IN: 0xFFF4B0C6(Code_Near_Jump)
  FFF4B1AF  58A5              movu.b  [r10], r5
  FFF4B1B1  F9A40200          mov.b   #0, 2[r10]
  FFF4B1B5  FD74D501          xor     #1, r5
  FFF4B1B9  C3A5              mov.b   r5, [r10]
loc_FFF4B1BB:
  ; XREF IN: 0xFFF4B1AD(Code_Near_Jump)
  FFF4B1BB  6106              cmp     #0, r6
  FFF4B1BD  2011              beq.b   loc_FFF4B1CE  ; XREF OUT: 0xFFF4B1CE:loc_FFF4B1CE
  FFF4B1BF  755610            cmp     #10h, r6
  FFF4B1C2  200C              beq.b   loc_FFF4B1CE  ; XREF OUT: 0xFFF4B1CE:loc_FFF4B1CE
  FFF4B1C4  FB52D83F0000      mov.l   #byte_3FD8, r5  ; XREF OUT: 0x00003FD8:byte_3FD8
  FFF4B1CA  F259E802          bclr    #1, 2E8h[r5].b
loc_FFF4B1CE:
  ; XREF IN: 0xFFF4B1BD(Code_Near_Jump), 0xFFF4B1C2(Code_Near_Jump)
  FFF4B1CE  59A502            movu.b  2[r10], r5
  FFF4B1D1  FBF2D7E90000      mov.l   #byte_E9D7, r15  ; XREF OUT: 0x0000E9D7:byte_E9D7
  FFF4B1D7  5765              or      r6, r5
  FFF4B1D9  C7A502            mov.b   r5, 2[r10]
  FFF4B1DC  F8F44B            mov.b   #4Bh, [r15] ; 'K'
  FFF4B1DF  58A1              movu.b  [r10], r1
  FFF4B1E1  0B                bra.s   loc_FFF4B1E4  ; XREF OUT: 0xFFF4B1E4:loc_FFF4B1E4
loc_FFF4B1E2:
  ; XREF IN: 0xFFF4B077(Code_Near_Jump), 0xFFF4B085(Code_Near_Jump)
  FFF4B1E2  6611              mov.l   #1, r1
loc_FFF4B1E4:
  ; XREF IN: 0xFFF4B0B7(Code_Near_Jump), 0xFFF4B1E1(Code_Near_Jump)
  FFF4B1E4  5B11              movu.b  r1, r1
  FFF4B1E6  3F6A05            rtsd    #14h, r6-r10
