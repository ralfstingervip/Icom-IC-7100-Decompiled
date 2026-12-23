; ============================================================================
; Function: sub_FFF2076D
; Address:  0xFFF2076D - 0xFFF208AD (size=320 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF206CC (sub_FFF2066D) [Code_Near_Call]
;   <- 0xFFF2093B (sub_FFF208FF) [Code_Near_Call]
;   <- 0xFFF2096E (sub_FFF20941) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF205B6 (sub_FFF205B6) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF2070A (sub_FFF2070A) [Code_Near_Call]
;   -> 0xFFF20567 (sub_FFF20567) [Code_Near_Call]
;   -> 0xFFF20532 (sub_FFF20532) [Code_Near_Call]
;   -> 0xFFF3EED3 (sub_FFF3EED3) [Code_Near_Call]
;   -> 0xFFF3DA9B (sub_FFF3DA9B) [Code_Near_Call]
;   -> 0xFFF3DBA9 (sub_FFF3DBA9) [Code_Near_Call]
;   -> 0xFFF3D0F0 (sub_FFF3D0F0) [Code_Near_Call]
; ============================================================================

sub_FFF2076D:
  ; XREF IN: 0xFFF206CC(Code_Near_Call), 0xFFF2093B(Code_Near_Call), 0xFFF2096E(Code_Near_Call)
  FFF2076D  6E6D              pushm   r6-r13
  FFF2076F  FB42E7D50000      mov.l   #byte_D5E7, r4  ; XREF OUT: 0x0000D5E7:byte_D5E7
  FFF20775  5843              movu.b  [r4], r3
  FFF20777  FB52D473F8FF      mov.l   #unk_FFF873D4, r5  ; XREF OUT: 0xFFF873D4:unk_FFF873D4
  FFF2077D  6C43              shll    #4, r3
  FFF2077F  5B18              movu.b  r1, r8
  FFF20781  5B2C              movu.b  r2, r12
  FFF20783  FEC357            movu.b  [r3, r5], r7
  FFF20786  05AEE101          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF2078A  0588E201          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF2078E  3928FE            bsr.w   sub_FFF205B6  ; XREF OUT: 0xFFF205B6:sub_FFF205B6
  FFF20791  FB32C1D50000      mov.l   #byte_D5C1, r3  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF20797  B131              movu.b  4[r3], r1
  FFF20799  FBD298B5F9FF      mov.l   #unk_FFF9B598, r13  ; XREF OUT: 0xFFF9B598:unk_FFF9B598
  FFF2079F  64F1              and     #0Fh, r1
  FFF207A1  EF19              mov.l   r1, r9
  FFF207A3  05D6DCFE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF207A7  FF26D8            add     r13, r8, r6
  FFF207AA  EF15              mov.l   r1, r5
  FFF207AC  5861              movu.b  [r6], r1
  FFF207AE  661A              mov.l   #1, r10
  FFF207B0  4715              cmp     r1, r5
  FFF207B2  2130              bne.b   loc_FFF207E2  ; XREF OUT: 0xFFF207E2:loc_FFF207E2
  FFF207B4  610C              cmp     #0, r12
  FFF207B6  16                beq.s   loc_FFF207BC  ; XREF OUT: 0xFFF207BC:loc_FFF207BC
  FFF207B7  3953FF            bsr.w   sub_FFF2070A  ; XREF OUT: 0xFFF2070A:sub_FFF2070A
  FFF207BA  EF1A              mov.l   r1, r10
loc_FFF207BC:
  ; XREF IN: 0xFFF207B6(Code_Near_Jump)
  FFF207BC  6108              cmp     #0, r8
  FFF207BE  11                beq.s   loc_FFF207C7  ; XREF OUT: 0xFFF207C7:loc_FFF207C7
  FFF207BF  6118              cmp     #1, r8
  FFF207C1  16                beq.s   loc_FFF207C7  ; XREF OUT: 0xFFF207C7:loc_FFF207C7
  FFF207C2  6128              cmp     #2, r8
  FFF207C4  3B9200            bne.w   loc_FFF20856  ; XREF OUT: 0xFFF20856:loc_FFF20856
loc_FFF207C7:
  ; XREF IN: 0xFFF207BE(Code_Near_Jump), 0xFFF207C1(Code_Near_Jump)
  FFF207C7  610A              cmp     #0, r10
  FFF207C9  3A8D00            beq.w   loc_FFF20856  ; XREF OUT: 0xFFF20856:loc_FFF20856
  FFF207CC  5864              movu.b  [r6], r4
  FFF207CE  FB22ADB5F9FF      mov.l   #unk_FFF9B5AD, r2  ; XREF OUT: 0xFFF9B5AD:unk_FFF9B5AD
  FFF207D4  FEC425            movu.b  [r4, r2], r5
  FFF207D7  4759              cmp     r5, r9
  FFF207D9  1D                bne.s   loc_FFF207DE  ; XREF OUT: 0xFFF207DE:loc_FFF207DE
  FFF207DA  6219              add     #1, r9
  FFF207DC  2E7A              bra.b   loc_FFF20856  ; XREF OUT: 0xFFF20856:loc_FFF20856
loc_FFF207DE:
  ; XREF IN: 0xFFF207D9(Code_Near_Jump)
  FFF207DE  EF59              mov.l   r5, r9
  FFF207E0  2E76              bra.b   loc_FFF20856  ; XREF OUT: 0xFFF20856:loc_FFF20856
loc_FFF207E2:
  ; XREF IN: 0xFFF207B2(Code_Near_Jump)
  FFF207E2  6616              mov.l   #1, r6
  FFF207E4  610C              cmp     #0, r12
  FFF207E6  13                beq.s   loc_FFF207E9  ; XREF OUT: 0xFFF207E9:loc_FFF207E9
  FFF207E7  6676              mov.l   #7, r6
loc_FFF207E9:
  ; XREF IN: 0xFFF207E6(Code_Near_Jump)
  FFF207E9  FBB22DC10000      mov.l   #byte_C12D, r11  ; XREF OUT: 0x0000C12D:byte_C12D
  FFF207EF  6C17              shll    #1, r7
  FFF207F1  4B7B              add     r7, r11
loc_FFF207F3:
  ; XREF IN: 0xFFF20854(Code_Near_Jump)
  FFF207F3  5B88              movu.b  r8, r8
  FFF207F5  6108              cmp     #0, r8
  FFF207F7  2115              bne.b   loc_FFF2080C  ; XREF OUT: 0xFFF2080C:loc_FFF2080C
  FFF207F9  FB32C1D50000      mov.l   #byte_D5C1, r3  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF207FF  EC35              mov.l   [r3], r5
  FFF20801  740580969800      cmp     #989680h, r5
  FFF20807  FCDB72            scgeu.l r7
  FFF2080A  2E20              bra.b   loc_FFF2082A  ; XREF OUT: 0xFFF2082A:loc_FFF2082A
loc_FFF2080C:
  ; XREF IN: 0xFFF207F7(Code_Near_Jump)
  FFF2080C  FEC8D5            movu.b  [r8, r13], r5
  FFF2080F  FB22ADB5F9FF      mov.l   #unk_FFF9B5AD, r2  ; XREF OUT: 0xFFF9B5AD:unk_FFF9B5AD
  FFF20815  FEC527            movu.b  [r5, r2], r7
  FFF20818  6118              cmp     #1, r8
  FFF2081A  15                beq.s   loc_FFF2081F  ; XREF OUT: 0xFFF2081F:loc_FFF2081F
  FFF2081B  6128              cmp     #2, r8
  FFF2081D  210D              bne.b   loc_FFF2082A  ; XREF OUT: 0xFFF2082A:loc_FFF2082A
loc_FFF2081F:
  ; XREF IN: 0xFFF2081A(Code_Near_Jump)
  FFF2081F  7184FF            add     #-1, r8, r4
  FFF20822  FEC4B5            movu.b  [r4, r11], r5
  FFF20825  6105              cmp     #0, r5
  FFF20827  13                beq.s   loc_FFF2082A  ; XREF OUT: 0xFFF2082A:loc_FFF2082A
  FFF20828  6217              add     #1, r7
loc_FFF2082A:
  ; XREF IN: 0xFFF2080A(Code_Near_Jump), 0xFFF2081D(Code_Near_Jump), 0xFFF20827(Code_Near_Jump)
  FFF2082A  610C              cmp     #0, r12
  FFF2082C  200D              beq.b   loc_FFF20839  ; XREF OUT: 0xFFF20839:loc_FFF20839
  FFF2082E  5B71              movu.b  r7, r1
  FFF20830  0549DCFE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF20834  39D6FE            bsr.w   sub_FFF2070A  ; XREF OUT: 0xFFF2070A:sub_FFF2070A
  FFF20837  EF1A              mov.l   r1, r10
loc_FFF20839:
  ; XREF IN: 0xFFF2082C(Code_Near_Jump)
  FFF20839  610A              cmp     #0, r10
  FFF2083B  15                beq.s   loc_FFF20840  ; XREF OUT: 0xFFF20840:loc_FFF20840
  FFF2083C  EF79              mov.l   r7, r9
  FFF2083E  2E18              bra.b   loc_FFF20856  ; XREF OUT: 0xFFF20856:loc_FFF20856
loc_FFF20840:
  ; XREF IN: 0xFFF2083B(Code_Near_Jump)
  FFF20840  718401            add     #1, r8, r4
  FFF20843  EF45              mov.l   r4, r5
  FFF20845  FD748507          div     #7, r5
  FFF20849  6016              sub     #1, r6
  FFF2084B  6375              mul     #7, r5
  FFF2084D  5B66              movu.b  r6, r6
  FFF2084F  FF0854            sub     r5, r4, r8
  FFF20852  6106              cmp     #0, r6
  FFF20854  219F              bne.b   loc_FFF207F3  ; XREF OUT: 0xFFF207F3:loc_FFF207F3
loc_FFF20856:
  ; XREF IN: 0xFFF207C4(Code_Near_Jump), 0xFFF207C9(Code_Near_Jump), 0xFFF207DC(Code_Near_Jump), 0xFFF207E0(Code_Near_Jump), 0xFFF2083E(Code_Near_Jump)
  FFF20856  5B91              movu.b  r9, r1
  FFF20858  390FFD            bsr.w   sub_FFF20567  ; XREF OUT: 0xFFF20567:sub_FFF20567
  FFF2085B  EF16              mov.l   r1, r6
  FFF2085D  5B91              movu.b  r9, r1
  FFF2085F  EF62              mov.l   r6, r2
  FFF20861  39D1FC            bsr.w   sub_FFF20532  ; XREF OUT: 0xFFF20532:sub_FFF20532
  FFF20864  FB32C1D50000      mov.l   #byte_D5C1, r3  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF2086A  B135              movu.b  4[r3], r5
  FFF2086C  64F9              and     #0Fh, r9
  FFF2086E  7625F000          and     #0F0h, r5
  FFF20872  5795              or      r9, r5
  FFF20874  64F1              and     #0Fh, r1
  FFF20876  64F5              and     #0Fh, r5
  FFF20878  6C41              shll    #4, r1
  FFF2087A  5715              or      r1, r5
  FFF2087C  8135              mov.b   r5, 4[r3]
  FFF2087E  7C06              btst    #0, r6
  FFF20880  FCFD3205          bmgeu   #7, 5[r3].b
  FFF20884  3932FD            bsr.w   sub_FFF205B6  ; XREF OUT: 0xFFF205B6:sub_FFF205B6
  FFF20887  054CE601          bsr.a   sub_FFF3EED3  ; XREF OUT: 0xFFF3EED3:sub_FFF3EED3
  FFF2088B  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF20891  5A453501          movu.b  135h[r4], r5
  FFF20895  6105              cmp     #0, r5
  FFF20897  19                bne.s   loc_FFF208A0  ; XREF OUT: 0xFFF208A0:loc_FFF208A0
  FFF20898  0503D201          bsr.a   sub_FFF3DA9B  ; XREF OUT: 0xFFF3DA9B:sub_FFF3DA9B
  FFF2089C  6101              cmp     #0, r1
  FFF2089E  200C              beq.b   loc_FFF208AA  ; XREF OUT: 0xFFF208AA:loc_FFF208AA
loc_FFF208A0:
  ; XREF IN: 0xFFF20897(Code_Near_Jump)
  FFF208A0  6601              mov.l   #0, r1
  FFF208A2  0507D301          bsr.a   sub_FFF3DBA9  ; XREF OUT: 0xFFF3DBA9:sub_FFF3DBA9
  FFF208A6  054AC801          bsr.a   sub_FFF3D0F0  ; XREF OUT: 0xFFF3D0F0:sub_FFF3D0F0
loc_FFF208AA:
  ; XREF IN: 0xFFF2089E(Code_Near_Jump)
  FFF208AA  3F6D08            rtsd    #20h, r6-r13
