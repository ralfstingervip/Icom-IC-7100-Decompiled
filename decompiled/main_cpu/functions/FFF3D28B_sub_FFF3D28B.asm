; ============================================================================
; Function: sub_FFF3D28B
; Address:  0xFFF3D28B - 0xFFF3D39D (size=274 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3D22D (sub_FFF3D1FB) [Code_Near_Jump]
;   <- 0xFFF3DB03 (sub_FFF3DAA5) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF3D233 (sub_FFF3D233) [Code_Near_Call]
;   -> 0xFFF3F77E (sub_FFF3F77E) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1AA71 (sub_FFF1AA71) [Code_Near_Call]
; ============================================================================

sub_FFF3D28B:
  ; XREF IN: 0xFFF3D22D(Code_Near_Jump), 0xFFF3DB03(Code_Near_Call)
  FFF3D28B  7EA6              push.l  r6
  FFF3D28D  7100E8            add     #-18h, sp, sp
  FFF3D290  EF16              mov.l   r1, r6
  FFF3D292  F802BE360000      mov.l   #byte_36BE, 18h+var_18[sp]  ; XREF OUT: 0x000036BE:byte_36BE
  FFF3D298  EF01              mov.l   sp, r1
  FFF3D29A  3999FF            bsr.w   sub_FFF3D233  ; XREF OUT: 0xFFF3D233:sub_FFF3D233
  FFF3D29D  05E12400          bsr.a   sub_FFF3F77E  ; XREF OUT: 0xFFF3F77E:sub_FFF3F77E
  FFF3D2A1  EF12              mov.l   r1, r2
  FFF3D2A3  710104            add     #18h+var_14, sp, r1
  FFF3D2A6  6653              mov.l   #5, r3
  FFF3D2A8  0562D7FD          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF3D2AC  710204            add     #18h+var_14, sp, r2
  FFF3D2AF  71010C            add     #18h+var_C, sp, r1
  FFF3D2B2  6653              mov.l   #5, r3
  FFF3D2B4  05BDD7FD          bsr.a   sub_FFF1AA71  ; XREF OUT: 0xFFF1AA71:sub_FFF1AA71
  FFF3D2B8  EC0F              mov.l   18h+var_18[sp], r15
  FFF3D2BA  5B66              movu.b  r6, r6
  FFF3D2BC  6604              mov.l   #0, r4
  FFF3D2BE  B30A              movu.b  18h+var_B[sp], r2
  FFF3D2C0  71F101            add     #1, r15, r1
  FFF3D2C3  6106              cmp     #0, r6
  FFF3D2C5  2040              beq.b   loc_FFF3D305  ; XREF OUT: 0xFFF3D305:loc_FFF3D305
  FFF3D2C7  6102              cmp     #0, r2
  FFF3D2C9  2B16              ble.b   loc_FFF3D2DF  ; XREF OUT: 0xFFF3D2DF:loc_FFF3D2DF
  FFF3D2CB  FB5286CAF9FF      mov.l   #unk_FFF9CA86, r5  ; XREF OUT: 0xFFF9CA86:unk_FFF9CA86
  FFF3D2D1  FEC254            movu.b  [r2, r5], r4
  FFF3D2D4  E301              mov.l   r1, 18h+var_18[sp]
  FFF3D2D6  C3F4              mov.b   r4, [r15]
  FFF3D2D8  EC0F              mov.l   18h+var_18[sp], r15
  FFF3D2DA  6614              mov.l   #1, r4
  FFF3D2DC  71F101            add     #1, r15, r1
loc_FFF3D2DF:
  ; XREF IN: 0xFFF3D2C9(Code_Near_Jump)
  FFF3D2DF  B385              movu.b  18h+var_A[sp], r5
  FFF3D2E1  6105              cmp     #0, r5
  FFF3D2E3  2B16              ble.b   loc_FFF3D2F9  ; XREF OUT: 0xFFF3D2F9:loc_FFF3D2F9
  FFF3D2E5  FB327DCAF9FF      mov.l   #unk_FFF9CA7D, r3  ; XREF OUT: 0xFFF9CA7D:unk_FFF9CA7D
  FFF3D2EB  FEC534            movu.b  [r5, r3], r4
  FFF3D2EE  E301              mov.l   r1, 18h+var_18[sp]
  FFF3D2F0  C3F4              mov.b   r4, [r15]
  FFF3D2F2  EC0F              mov.l   18h+var_18[sp], r15
  FFF3D2F4  6614              mov.l   #1, r4
  FFF3D2F6  71F101            add     #1, r15, r1
loc_FFF3D2F9:
  ; XREF IN: 0xFFF3D2E3(Code_Near_Jump)
  FFF3D2F9  B38D              movu.b  18h+var_9[sp], r5
  FFF3D2FB  6105              cmp     #0, r5
  FFF3D2FD  2A3C              bgt.b   loc_FFF3D339  ; XREF OUT: 0xFFF3D339:loc_FFF3D339
  FFF3D2FF  6104              cmp     #0, r4
  FFF3D301  2038              beq.b   loc_FFF3D339  ; XREF OUT: 0xFFF3D339:loc_FFF3D339
  FFF3D303  2E4A              bra.b   loc_FFF3D34D  ; XREF OUT: 0xFFF3D34D:loc_FFF3D34D
loc_FFF3D305:
  ; XREF IN: 0xFFF3D2C5(Code_Near_Jump)
  FFF3D305  6102              cmp     #0, r2
  FFF3D307  2B16              ble.b   loc_FFF3D31D  ; XREF OUT: 0xFFF3D31D:loc_FFF3D31D
  FFF3D309  FB3274CAF9FF      mov.l   #unk_FFF9CA74, r3  ; XREF OUT: 0xFFF9CA74:unk_FFF9CA74
  FFF3D30F  FEC235            movu.b  [r2, r3], r5
  FFF3D312  E301              mov.l   r1, 18h+var_18[sp]
  FFF3D314  C3F5              mov.b   r5, [r15]
  FFF3D316  EC0F              mov.l   18h+var_18[sp], r15
  FFF3D318  6614              mov.l   #1, r4
  FFF3D31A  71F101            add     #1, r15, r1
loc_FFF3D31D:
  ; XREF IN: 0xFFF3D307(Code_Near_Jump)
  FFF3D31D  B382              movu.b  18h+var_A[sp], r2
  FFF3D31F  6102              cmp     #0, r2
  FFF3D321  2A06              bgt.b   loc_FFF3D327  ; XREF OUT: 0xFFF3D327:loc_FFF3D327
  FFF3D323  6114              cmp     #1, r4
  FFF3D325  2114              bne.b   loc_FFF3D339  ; XREF OUT: 0xFFF3D339:loc_FFF3D339
loc_FFF3D327:
  ; XREF IN: 0xFFF3D321(Code_Near_Jump)
  FFF3D327  FB3274CAF9FF      mov.l   #unk_FFF9CA74, r3  ; XREF OUT: 0xFFF9CA74:unk_FFF9CA74
  FFF3D32D  FEC235            movu.b  [r2, r3], r5
  FFF3D330  E301              mov.l   r1, 18h+var_18[sp]
  FFF3D332  C3F5              mov.b   r5, [r15]
  FFF3D334  EC0F              mov.l   18h+var_18[sp], r15
  FFF3D336  71F101            add     #1, r15, r1
loc_FFF3D339:
  ; XREF IN: 0xFFF3D2FD(Code_Near_Jump), 0xFFF3D301(Code_Near_Jump), 0xFFF3D325(Code_Near_Jump)
  FFF3D339  B38D              movu.b  18h+var_9[sp], r5
  FFF3D33B  FB2274CAF9FF      mov.l   #unk_FFF9CA74, r2  ; XREF OUT: 0xFFF9CA74:unk_FFF9CA74
  FFF3D341  FEC524            movu.b  [r5, r2], r4
  FFF3D344  E301              mov.l   r1, 18h+var_18[sp]
  FFF3D346  C3F4              mov.b   r4, [r15]
  FFF3D348  EC0F              mov.l   18h+var_18[sp], r15
  FFF3D34A  71F101            add     #1, r15, r1
loc_FFF3D34D:
  ; XREF IN: 0xFFF3D303(Code_Near_Jump)
  FFF3D34D  E301              mov.l   r1, 18h+var_18[sp]
  FFF3D34F  F8F439            mov.b   #39h, [r15] ; '9'
  FFF3D352  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3D358  6642              mov.l   #4, r2
  FFF3D35A  F456              btst    #6, [r5].b
  FFF3D35C  13                beq.s   loc_FFF3D35F  ; XREF OUT: 0xFFF3D35F:loc_FFF3D35F
  FFF3D35D  6652              mov.l   #5, r2
loc_FFF3D35F:
  ; XREF IN: 0xFFF3D35C(Code_Near_Jump)
  FFF3D35F  710310            add     #18h+var_8, sp, r3
  FFF3D362  4B23              add     r2, r3
loc_FFF3D364:
  ; XREF IN: 0xFFF3D371(Code_Near_Jump)
  FFF3D364  5835              movu.b  [r3], r5
  FFF3D366  6013              sub     #1, r3
  FFF3D368  6105              cmp     #0, r5
  FFF3D36A  19                bne.s   loc_FFF3D373  ; XREF OUT: 0xFFF3D373:loc_FFF3D373
  FFF3D36B  6012              sub     #1, r2
  FFF3D36D  5B22              movu.b  r2, r2
  FFF3D36F  6102              cmp     #0, r2
  FFF3D371  21F3              bne.b   loc_FFF3D364  ; XREF OUT: 0xFFF3D364:loc_FFF3D364
loc_FFF3D373:
  ; XREF IN: 0xFFF3D36A(Code_Near_Jump)
  FFF3D373  710310            add     #18h+var_8, sp, r3
  FFF3D376  6212              add     #1, r2
  FFF3D378  FBF274CAF9FF      mov.l   #unk_FFF9CA74, r15  ; XREF OUT: 0xFFF9CA74:unk_FFF9CA74
loc_FFF3D37E:
  ; XREF IN: 0xFFF3D393(Code_Near_Jump)
  FFF3D37E  FD3835            movu.b  [r3+], r5
  FFF3D381  6012              sub     #1, r2
  FFF3D383  FEC5F4            movu.b  [r5, r15], r4
  FFF3D386  EC05              mov.l   18h+var_18[sp], r5
  FFF3D388  5B22              movu.b  r2, r2
  FFF3D38A  715101            add     #1, r5, r1
  FFF3D38D  E301              mov.l   r1, 18h+var_18[sp]
  FFF3D38F  C354              mov.b   r4, [r5]
  FFF3D391  6102              cmp     #0, r2
  FFF3D393  21EB              bne.b   loc_FFF3D37E  ; XREF OUT: 0xFFF3D37E:loc_FFF3D37E
  FFF3D395  EC05              mov.l   18h+var_18[sp], r5
  FFF3D397  F8543A            mov.b   #3Ah, [r5] ; ':'
  FFF3D39A  3F6607            rtsd    #1Ch, r6-r6
