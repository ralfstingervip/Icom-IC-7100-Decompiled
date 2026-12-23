; ============================================================================
; Function: sub_FFF4A6F7
; Address:  0xFFF4A6F7 - 0xFFF4A7D6 (size=223 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF47D5B (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF47DDD (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF48E7F (sub_FFF48E5B) [Code_Near_Call]
;   <- 0xFFF48FA1 (sub_FFF48F53) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF48627 (sub_FFF48627) [Code_Near_Call]
;   -> 0xFFF483D9 (sub_FFF483D9) [Code_Near_Call]
; ============================================================================

sub_FFF4A6F7:
  ; XREF IN: 0xFFF47D5B(Code_Near_Call), 0xFFF47DDD(Code_Near_Call), 0xFFF48E7F(Code_Near_Call), 0xFFF48FA1(Code_Near_Call)
  FFF4A6F7  6E6B              pushm   r6-r11
  FFF4A6F9  6080              sub     #8, sp
  FFF4A6FB  EF29              mov.l   r2, r9
  FFF4A6FD  EF1B              mov.l   r1, r11
  FFF4A6FF  EF36              mov.l   r3, r6
  FFF4A701  EF21              mov.l   r2, r1
  FFF4A703  5B32              movu.b  r3, r2
  FFF4A705  3922DF            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF4A708  6216              add     #1, r6
  FFF4A70A  EF18              mov.l   r1, r8
  FFF4A70C  EF91              mov.l   r9, r1
  FFF4A70E  5B62              movu.b  r6, r2
  FFF4A710  FBAEFFFF00        mov.l   #byte_FFFF, r10  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF4A715  3912DF            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF4A718  7558FF            cmp     #-1, r8
  FFF4A71B  3AAE00            beq.w   loc_FFF4A7C9  ; XREF OUT: 0xFFF4A7C9:loc_FFF4A7C9
  FFF4A71E  7551FF            cmp     #-1, r1
  FFF4A721  3AA800            beq.w   loc_FFF4A7C9  ; XREF OUT: 0xFFF4A7C9:loc_FFF4A7C9
  FFF4A724  6218              add     #1, r8
  FFF4A726  5B87              movu.b  r8, r7
  FFF4A728  4717              cmp     r1, r7
  FFF4A72A  3AA900            beq.w   loc_FFF4A7D3  ; XREF OUT: 0xFFF4A7D3:loc_FFF4A7D3
  FFF4A72D  6011              sub     #1, r1
  FFF4A72F  5B16              movu.b  r1, r6
  FFF4A731  FF0276            sub     r7, r6, r2
  FFF4A734  6212              add     #1, r2
  FFF4A736  FF2197            add     r9, r7, r1
  FFF4A739  6613              mov.l   #1, r3
  FFF4A73B  5B22              movu.b  r2, r2
  FFF4A73D  399CDC            bsr.w   sub_FFF483D9  ; XREF OUT: 0xFFF483D9:sub_FFF483D9
  FFF4A740  6101              cmp     #0, r1
  FFF4A742  3B8700            bne.w   loc_FFF4A7C9  ; XREF OUT: 0xFFF4A7C9:loc_FFF4A7C9
  FFF4A745  EF72              mov.l   r7, r2
  FFF4A747  0A                bra.s   loc_FFF4A751  ; XREF OUT: 0xFFF4A751:loc_FFF4A751
loc_FFF4A748:
  ; XREF IN: 0xFFF4A755(Code_Near_Jump)
  FFF4A748  FEC295            movu.b  [r2, r9], r5
  FFF4A74B  755530            cmp     #30h, r5 ; '0'
  FFF4A74E  19                bne.s   loc_FFF4A757  ; XREF OUT: 0xFFF4A757:loc_FFF4A757
  FFF4A74F  6212              add     #1, r2
loc_FFF4A751:
  ; XREF IN: 0xFFF4A747(Code_Near_Jump)
  FFF4A751  5B22              movu.b  r2, r2
  FFF4A753  4762              cmp     r6, r2
  FFF4A755  29F3              blt.b   loc_FFF4A748  ; XREF OUT: 0xFFF4A748:loc_FFF4A748
loc_FFF4A757:
  ; XREF IN: 0xFFF4A74E(Code_Near_Jump)
  FFF4A757  EF27              mov.l   r2, r7
  FFF4A759  2E0D              bra.b   loc_FFF4A766  ; XREF OUT: 0xFFF4A766:loc_FFF4A766
loc_FFF4A75B:
  ; XREF IN: 0xFFF4A768(Code_Near_Jump)
  FFF4A75B  FEC295            movu.b  [r2, r9], r5
  FFF4A75E  75552E            cmp     #2Eh, r5 ; '.'
  FFF4A761  11                beq.s   loc_FFF4A76A  ; XREF OUT: 0xFFF4A76A:loc_FFF4A76A
  FFF4A762  6212              add     #1, r2
  FFF4A764  5B22              movu.b  r2, r2
loc_FFF4A766:
  ; XREF IN: 0xFFF4A759(Code_Near_Jump)
  FFF4A766  4762              cmp     r6, r2
  FFF4A768  2BF3              ble.b   loc_FFF4A75B  ; XREF OUT: 0xFFF4A75B:loc_FFF4A75B
loc_FFF4A76A:
  ; XREF IN: 0xFFF4A761(Code_Near_Jump)
  FFF4A76A  FF0572            sub     r7, r2, r5
  FFF4A76D  6135              cmp     #3, r5
  FFF4A76F  2A5A              bgt.b   loc_FFF4A7C9  ; XREF OUT: 0xFFF4A7C9:loc_FFF4A7C9
  FFF4A771  4762              cmp     r6, r2
  FFF4A773  2906              blt.b   loc_FFF4A779  ; XREF OUT: 0xFFF4A779:loc_FFF4A779
  FFF4A775  3C0430            mov.b   #30h, 8+var_4[sp] ; '0'
  FFF4A778  09                bra.s   loc_FFF4A781  ; XREF OUT: 0xFFF4A781:loc_FFF4A781
loc_FFF4A779:
  ; XREF IN: 0xFFF4A773(Code_Near_Jump)
  FFF4A779  719501            add     #1, r9, r5
  FFF4A77C  FEC254            movu.b  [r2, r5], r4
  FFF4A77F  8104              mov.b   r4, 8+var_4[sp]
loc_FFF4A781:
  ; XREF IN: 0xFFF4A778(Code_Near_Jump)
  FFF4A781  6012              sub     #1, r2
  FFF4A783  5B22              movu.b  r2, r2
  FFF4A785  6633              mov.l   #3, r3
  FFF4A787  3C032E            mov.b   #2Eh, 8+var_5[sp] ; '.'
loc_FFF4A78A:
  ; XREF IN: 0xFFF4A7A4(Code_Near_Jump)
  FFF4A78A  6013              sub     #1, r3
  FFF4A78C  5B33              movu.b  r3, r3
  FFF4A78E  FF2403            add     sp, r3, r4
  FFF4A791  4772              cmp     r7, r2
  FFF4A793  290C              blt.b   loc_FFF4A79F  ; XREF OUT: 0xFFF4A79F:loc_FFF4A79F
  FFF4A795  FEC295            movu.b  [r2, r9], r5
  FFF4A798  6012              sub     #1, r2
  FFF4A79A  C345              mov.b   r5, [r4]
  FFF4A79C  5B22              movu.b  r2, r2
  FFF4A79E  0C                bra.s   loc_FFF4A7A2  ; XREF OUT: 0xFFF4A7A2:loc_FFF4A7A2
loc_FFF4A79F:
  ; XREF IN: 0xFFF4A793(Code_Near_Jump)
  FFF4A79F  F84430            mov.b   #30h, [r4] ; '0'
loc_FFF4A7A2:
  ; XREF IN: 0xFFF4A79E(Code_Near_Jump)
  FFF4A7A2  6103              cmp     #0, r3
  FFF4A7A4  24E6              bgtu.b  loc_FFF4A78A  ; XREF OUT: 0xFFF4A78A:loc_FFF4A78A
  FFF4A7A6  B084              movu.b  8+var_6[sp], r4
  FFF4A7A8  FB26D0            mov.l   #-30h, r2
  FFF4A7AB  B103              movu.b  8+var_4[sp], r3
  FFF4A7AD  4B24              add     r2, r4
  FFF4A7AF  4B23              add     r2, r3
  FFF4A7B1  63A4              mul     #0Ah, r4
  FFF4A7B3  4B43              add     r4, r3
  FFF4A7B5  B00C              movu.b  8+var_7[sp], r4
  FFF4A7B7  4B24              add     r2, r4
  FFF4A7B9  751464            mul     #64h, r4 ; 'd'
  FFF4A7BC  FF2A34            add     r3, r4, r10
  FFF4A7BF  5804              movu.b  8+var_8[sp], r4
  FFF4A7C1  4B24              add     r2, r4
  FFF4A7C3  7614E803          mul     #3E8h, r4
  FFF4A7C7  4B4A              add     r4, r10
loc_FFF4A7C9:
  ; XREF IN: 0xFFF4A71B(Code_Near_Jump), 0xFFF4A721(Code_Near_Jump), 0xFFF4A742(Code_Near_Jump), 0xFFF4A76F(Code_Near_Jump)
  FFF4A7C9  5FAA              movu.w  r10, r10
  FFF4A7CB  770AFFFF00        cmp     #0FFFFh, r10
  FFF4A7D0  13                beq.s   loc_FFF4A7D3  ; XREF OUT: 0xFFF4A7D3:loc_FFF4A7D3
  FFF4A7D1  D3BA              mov.w   r10, [r11]
loc_FFF4A7D3:
  ; XREF IN: 0xFFF4A72A(Code_Near_Jump), 0xFFF4A7D0(Code_Near_Jump)
  FFF4A7D3  3F6B08            rtsd    #20h, r6-r11
