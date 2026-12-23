; ============================================================================
; Function: sub_FFF4B8C0
; Address:  0xFFF4B8C0 - 0xFFF4B9CE (size=270 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4B9EE (sub_FFF4B9CE) [Code_Near_Call]
;   <- 0xFFF4B9FC (sub_FFF4B9F6) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD45: 'CQCQCQ  '
; ============================================================================

sub_FFF4B8C0:
  ; XREF IN: 0xFFF4B9EE(Code_Near_Call), 0xFFF4B9FC(Code_Near_Jump)
  FFF4B8C0  6E68              pushm   r6-r8
  FFF4B8C2  6040              sub     #4, sp
  FFF4B8C4  FB42A2340000      mov.l   #byte_34A2, r4  ; XREF OUT: 0x000034A2:byte_34A2
  FFF4B8CA  5B22              movu.b  r2, r2
  FFF4B8CC  5B18              movu.b  r1, r8
  FFF4B8CE  6617              mov.l   #1, r7
  FFF4B8D0  C040              mov.b   [r4], 4+var_4[sp]
  FFF4B8D2  6102              cmp     #0, r2
  FFF4B8D4  2013              beq.b   loc_FFF4B8E7  ; XREF OUT: 0xFFF4B8E7:loc_FFF4B8E7
  FFF4B8D6  6112              cmp     #1, r2
  FFF4B8D8  205B              beq.b   loc_FFF4B933  ; XREF OUT: 0xFFF4B933:loc_FFF4B933
  FFF4B8DA  6122              cmp     #2, r2
  FFF4B8DC  3A8F00            beq.w   loc_FFF4B96B  ; XREF OUT: 0xFFF4B96B:loc_FFF4B96B
  FFF4B8DF  6132              cmp     #3, r2
  FFF4B8E1  3AC100            beq.w   loc_FFF4B9A2  ; XREF OUT: 0xFFF4B9A2:loc_FFF4B9A2
  FFF4B8E4  38E500            bra.w   loc_FFF4B9C9  ; XREF OUT: 0xFFF4B9C9:loc_FFF4B9C9
loc_FFF4B8E7:
  ; XREF IN: 0xFFF4B8D4(Code_Near_Jump)
  FFF4B8E7  FB62A6340000      mov.l   #byte_34A6, r6  ; XREF OUT: 0x000034A6:byte_34A6
  FFF4B8ED  FB2245CDF9FF      mov.l   #aCqcqcq_0, r2; "CQCQCQ  "  ; XREF OUT: 0xFFF9CD45:aCqcqcq_0
  FFF4B8F3  EF61              mov.l   r6, r1
  FFF4B8F5  6683              mov.l   #8, r3
  FFF4B8F7  0504FD02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B8FB  6101              cmp     #0, r1
  FFF4B8FD  3ACC00            beq.w   loc_FFF4B9C9  ; XREF OUT: 0xFFF4B9C9:loc_FFF4B9C9
  FFF4B900  FB2203CDF9FF      mov.l   #(aCrc_0+5), r2; "        "  ; XREF OUT: 0xFFF9CD03
  FFF4B906  EF61              mov.l   r6, r1
  FFF4B908  6683              mov.l   #8, r3
  FFF4B90A  05F1FC02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B90E  6101              cmp     #0, r1
  FFF4B910  3AB900            beq.w   loc_FFF4B9C9  ; XREF OUT: 0xFFF4B9C9:loc_FFF4B9C9
  FFF4B913  B1ED              movu.b  7[r6], r5
  FFF4B915  755547            cmp     #47h, r5 ; 'G'
  FFF4B918  3AB100            beq.w   loc_FFF4B9C9  ; XREF OUT: 0xFFF4B9C9:loc_FFF4B9C9
  FFF4B91B  5865              movu.b  [r6], r5
  FFF4B91D  75552F            cmp     #2Fh, r5 ; '/'
  FFF4B920  3AA900            beq.w   loc_FFF4B9C9  ; XREF OUT: 0xFFF4B9C9:loc_FFF4B9C9
  FFF4B923  5805              movu.b  4+var_4[sp], r5
  FFF4B925  6475              and     #7, r5
  FFF4B927  6115              cmp     #1, r5
  FFF4B929  3A9B00            beq.w   loc_FFF4B9C4  ; XREF OUT: 0xFFF4B9C4:loc_FFF4B9C4
  FFF4B92C  6125              cmp     #2, r5
  FFF4B92E  3A9600            beq.w   loc_FFF4B9C4  ; XREF OUT: 0xFFF4B9C4:loc_FFF4B9C4
  FFF4B931  2E34              bra.b   loc_FFF4B965  ; XREF OUT: 0xFFF4B965:loc_FFF4B965
loc_FFF4B933:
  ; XREF IN: 0xFFF4B8D8(Code_Near_Jump)
  FFF4B933  FB62C2340000      mov.l   #byte_34C2, r6  ; XREF OUT: 0x000034C2:byte_34C2
  FFF4B939  FB2245CDF9FF      mov.l   #aCqcqcq_0, r2; "CQCQCQ  "  ; XREF OUT: 0xFFF9CD45:aCqcqcq_0
  FFF4B93F  EF61              mov.l   r6, r1
  FFF4B941  6683              mov.l   #8, r3
  FFF4B943  05B8FC02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B947  6101              cmp     #0, r1
  FFF4B949  3A8000            beq.w   loc_FFF4B9C9  ; XREF OUT: 0xFFF4B9C9:loc_FFF4B9C9
  FFF4B94C  FB2203CDF9FF      mov.l   #(aCrc_0+5), r2; "        "  ; XREF OUT: 0xFFF9CD03
  FFF4B952  EF61              mov.l   r6, r1
  FFF4B954  6683              mov.l   #8, r3
  FFF4B956  05A5FC02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B95A  6101              cmp     #0, r1
  FFF4B95C  206D              beq.b   loc_FFF4B9C9  ; XREF OUT: 0xFFF4B9C9:loc_FFF4B9C9
  FFF4B95E  5865              movu.b  [r6], r5
  FFF4B960  75552F            cmp     #2Fh, r5 ; '/'
  FFF4B963  2061              beq.b   loc_FFF4B9C4  ; XREF OUT: 0xFFF4B9C4:loc_FFF4B9C4
loc_FFF4B965:
  ; XREF IN: 0xFFF4B931(Code_Near_Jump)
  FFF4B965  6108              cmp     #0, r8
  FFF4B967  2160              bne.b   loc_FFF4B9C7  ; XREF OUT: 0xFFF4B9C7:loc_FFF4B9C7
  FFF4B969  2E60              bra.b   loc_FFF4B9C9  ; XREF OUT: 0xFFF4B9C9:loc_FFF4B9C9
loc_FFF4B96B:
  ; XREF IN: 0xFFF4B8DC(Code_Near_Jump)
  FFF4B96B  FB2203CDF9FF      mov.l   #(aCrc_0+5), r2; "        "  ; XREF OUT: 0xFFF9CD03
  FFF4B971  FB12B2340000      mov.l   #byte_34B2, r1  ; XREF OUT: 0x000034B2:byte_34B2
  FFF4B977  6683              mov.l   #8, r3
  FFF4B979  0582FC02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B97D  6101              cmp     #0, r1
  FFF4B97F  204A              beq.b   loc_FFF4B9C9  ; XREF OUT: 0xFFF4B9C9:loc_FFF4B9C9
  FFF4B981  FB42B2340000      mov.l   #byte_34B2, r4  ; XREF OUT: 0x000034B2:byte_34B2
  FFF4B987  B1CD              movu.b  7[r4], r5
  FFF4B989  755547            cmp     #47h, r5 ; 'G'
  FFF4B98C  203D              beq.b   loc_FFF4B9C9  ; XREF OUT: 0xFFF4B9C9:loc_FFF4B9C9
  FFF4B98E  FB22BA340000      mov.l   #byte_34BA, r2  ; XREF OUT: 0x000034BA:byte_34BA
  FFF4B994  EF41              mov.l   r4, r1
  FFF4B996  6683              mov.l   #8, r3
  FFF4B998  0563FC02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B99C  6101              cmp     #0, r1
  FFF4B99E  2126              bne.b   loc_FFF4B9C4  ; XREF OUT: 0xFFF4B9C4:loc_FFF4B9C4
  FFF4B9A0  2E29              bra.b   loc_FFF4B9C9  ; XREF OUT: 0xFFF4B9C9:loc_FFF4B9C9
loc_FFF4B9A2:
  ; XREF IN: 0xFFF4B8E1(Code_Near_Jump)
  FFF4B9A2  FB2203CDF9FF      mov.l   #(aCrc_0+5), r2; "        "  ; XREF OUT: 0xFFF9CD03
  FFF4B9A8  FB12BA340000      mov.l   #byte_34BA, r1  ; XREF OUT: 0x000034BA:byte_34BA
  FFF4B9AE  6683              mov.l   #8, r3
  FFF4B9B0  054BFC02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B9B4  6101              cmp     #0, r1
  FFF4B9B6  2013              beq.b   loc_FFF4B9C9  ; XREF OUT: 0xFFF4B9C9:loc_FFF4B9C9
  FFF4B9B8  FB42BA340000      mov.l   #byte_34BA, r4  ; XREF OUT: 0x000034BA:byte_34BA
  FFF4B9BE  B1CD              movu.b  7[r4], r5
  FFF4B9C0  755547            cmp     #47h, r5 ; 'G'
  FFF4B9C3  16                beq.s   loc_FFF4B9C9  ; XREF OUT: 0xFFF4B9C9:loc_FFF4B9C9
loc_FFF4B9C4:
  ; XREF IN: 0xFFF4B929(Code_Near_Jump), 0xFFF4B92E(Code_Near_Jump), 0xFFF4B963(Code_Near_Jump), 0xFFF4B99E(Code_Near_Jump)
  FFF4B9C4  6108              cmp     #0, r8
  FFF4B9C6  1B                bne.s   loc_FFF4B9C9  ; XREF OUT: 0xFFF4B9C9:loc_FFF4B9C9
loc_FFF4B9C7:
  ; XREF IN: 0xFFF4B967(Code_Near_Jump)
  FFF4B9C7  6607              mov.l   #0, r7
loc_FFF4B9C9:
  ; XREF IN: 0xFFF4B8E4(Code_Near_Jump), 0xFFF4B8FD(Code_Near_Jump), 0xFFF4B910(Code_Near_Jump), 0xFFF4B918(Code_Near_Jump), 0xFFF4B920(Code_Near_Jump), 0xFFF4B949(Code_Near_Jump), 0xFFF4B95C(Code_Near_Jump), 0xFFF4B969(Code_Near_Jump), ... (+6)
  FFF4B9C9  EF71              mov.l   r7, r1
  FFF4B9CB  3F6804            rtsd    #10h, r6-r8
