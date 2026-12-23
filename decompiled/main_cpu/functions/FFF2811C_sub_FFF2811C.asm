; ============================================================================
; Function: sub_FFF2811C
; Address:  0xFFF2811C - 0xFFF28126 (size=206 bytes, chunks=2)
; Strings referenced (1):
;   0xFFF9CAF5: ' 10k 50k100k500k--- '
; ============================================================================

; --- Chunk 0xFFF2811C..0xFFF28126 ---
sub_FFF2811C:
  ; XREF IN: 0xFFF849C8(Data_Offset)
  FFF2811C  FB12F9B10000      mov.l   #byte_B1F9, r1  ; XREF OUT: 0x0000B1F9:byte_B1F9
  FFF28122  046B6601          bra.a   loc_FFF3E78D  ; XREF OUT: 0xFFF3E78D:loc_FFF3E78D
; --- Chunk 0xFFF3E78D..0xFFF3E851 ---
loc_FFF3E78D:
  ; XREF IN: 0xFFF28122(Code_Near_Jump)
  FFF3E78D  6E68              pushm   r6-r8
  FFF3E78F  FB521C0A0000      mov.l   #byte_A1C, r5  ; XREF OUT: 0x00000A1C:byte_A1C
  FFF3E795  F55712            btst    #7, 12h[r5].b
  FFF3E798  FCD112A9          scgeu.b 0A9h[r1]
  FFF3E79C  F914AC00          mov.b   #0, 0ACh[r1]
  FFF3E7A0  F914AB00          mov.b   #0, 0ABh[r1]
  FFF3E7A4  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3E7AA  EF16              mov.l   r1, r6
  FFF3E7AC  F447              btst    #7, [r4].b
  FFF3E7AE  214C              bne.b   loc_FFF3E7FA  ; XREF OUT: 0xFFF3E7FA:loc_FFF3E7FA
  FFF3E7B0  F55712            btst    #7, 12h[r5].b
  FFF3E7B3  15                beq.s   loc_FFF3E7B8  ; XREF OUT: 0xFFF3E7B8:loc_FFF3E7B8
  FFF3E7B4  B45B              movu.b  11h[r5], r3
  FFF3E7B6  2E3E              bra.b   loc_FFF3E7F4  ; XREF OUT: 0xFFF3E7F4:loc_FFF3E7F4
loc_FFF3E7B8:
  ; XREF IN: 0xFFF3E7B3(Code_Near_Jump)
  FFF3E7B8  FB72F8090000      mov.l   #byte_9F8, r7  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E7BE  AA73              mov.l   20h[r7], r3
  FFF3E7C0  EC35              mov.l   [r3], r5
  FFF3E7C2  6105              cmp     #0, r5
  FFF3E7C4  2036              beq.b   loc_FFF3E7FA  ; XREF OUT: 0xFFF3E7FA:loc_FFF3E7FA
  FFF3E7C6  B5F5              movu.b  16h[r7], r5
  FFF3E7C8  6105              cmp     #0, r5
  FFF3E7CA  2012              beq.b   loc_FFF3E7DC  ; XREF OUT: 0xFFF3E7DC:loc_FFF3E7DC
  FFF3E7CC  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF3E7D2  F457              btst    #7, [r5].b
  FFF3E7D4  202A              beq.b   loc_FFF3E7FE  ; XREF OUT: 0xFFF3E7FE:loc_FFF3E7FE
  FFF3E7D6  F964AB01          mov.b   #1, 0ABh[r6]
  FFF3E7DA  2E24              bra.b   loc_FFF3E7FE  ; XREF OUT: 0xFFF3E7FE:loc_FFF3E7FE
loc_FFF3E7DC:
  ; XREF IN: 0xFFF3E7CA(Code_Near_Jump)
  FFF3E7DC  B5FD              movu.b  17h[r7], r5
  FFF3E7DE  6105              cmp     #0, r5
  FFF3E7E0  2012              beq.b   loc_FFF3E7F2  ; XREF OUT: 0xFFF3E7F2:loc_FFF3E7F2
  FFF3E7E2  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF3E7E8  F457              btst    #7, [r5].b
  FFF3E7EA  2014              beq.b   loc_FFF3E7FE  ; XREF OUT: 0xFFF3E7FE:loc_FFF3E7FE
  FFF3E7EC  F964AC01          mov.b   #1, 0ACh[r6]
  FFF3E7F0  2E0E              bra.b   loc_FFF3E7FE  ; XREF OUT: 0xFFF3E7FE:loc_FFF3E7FE
loc_FFF3E7F2:
  ; XREF IN: 0xFFF3E7E0(Code_Near_Jump)
  FFF3E7F2  B57B              movu.b  15h[r7], r3
loc_FFF3E7F4:
  ; XREF IN: 0xFFF3E7B6(Code_Near_Jump)
  FFF3E7F4  6213              add     #1, r3
  FFF3E7F6  C763AA            mov.b   r3, 0AAh[r6]
  FFF3E7F9  0D                bra.s   loc_FFF3E7FE  ; XREF OUT: 0xFFF3E7FE:loc_FFF3E7FE
loc_FFF3E7FA:
  ; XREF IN: 0xFFF3E7AE(Code_Near_Jump), 0xFFF3E7C4(Code_Near_Jump)
  FFF3E7FA  F964AA00          mov.b   #0, 0AAh[r6]
loc_FFF3E7FE:
  ; XREF IN: 0xFFF3E7D4(Code_Near_Jump), 0xFFF3E7DA(Code_Near_Jump), 0xFFF3E7EA(Code_Near_Jump), 0xFFF3E7F0(Code_Near_Jump), 0xFFF3E7F9(Code_Near_Jump)
  FFF3E7FE  FB72F8090000      mov.l   #byte_9F8, r7  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E804  C476AD            mov.b   [r7], 0ADh[r6]
  FFF3E807  6601              mov.l   #0, r1
  FFF3E809  726FB200          add     #0B2h, r6, r15
  FFF3E80D  2E1E              bra.b   loc_FFF3E82B  ; XREF OUT: 0xFFF3E82B:loc_FFF3E82B
loc_FFF3E80F:
  ; XREF IN: 0xFFF3E82D(Code_Near_Jump)
  FFF3E80F  66D8              mov.l   #0Dh, r8
  FFF3E811  4078              sub     [r7], r8
  FFF3E813  AA72              mov.l   20h[r7], r2
  FFF3E815  6A18              shar    #1, r8
  FFF3E817  4B18              add     r1, r8
  FFF3E819  6242              add     #4, r2
  FFF3E81B  FEC823            movu.b  [r8, r2], r3
  FFF3E81E  6103              cmp     #0, r3
  FFF3E820  14                beq.s   loc_FFF3E824  ; XREF OUT: 0xFFF3E824:loc_FFF3E824
  FFF3E821  F447              btst    #7, [r4].b
  FFF3E823  13                beq.s   loc_FFF3E826  ; XREF OUT: 0xFFF3E826:loc_FFF3E826
loc_FFF3E824:
  ; XREF IN: 0xFFF3E820(Code_Near_Jump)
  FFF3E824  6613              mov.l   #1, r3
loc_FFF3E826:
  ; XREF IN: 0xFFF3E823(Code_Near_Jump)
  FFF3E826  FD20F3            mov.b   r3, [r15+]
  FFF3E829  6211              add     #1, r1
loc_FFF3E82B:
  ; XREF IN: 0xFFF3E80D(Code_Near_Jump)
  FFF3E82B  4471              cmp     [r7], r1
  FFF3E82D  29E2              blt.b   loc_FFF3E80F  ; XREF OUT: 0xFFF3E80F:loc_FFF3E80F
  FFF3E82F  F447              btst    #7, [r4].b
  FFF3E831  11                beq.s   loc_FFF3E83A  ; XREF OUT: 0xFFF3E83A:loc_FFF3E83A
  FFF3E832  FB4205CBF9FF      mov.l   #(a10k50k100k500k+10h), r4; "--- "  ; XREF OUT: 0xFFF9CB05
  FFF3E838  2E10              bra.b   loc_FFF3E848  ; XREF OUT: 0xFFF3E848:loc_FFF3E848
loc_FFF3E83A:
  ; XREF IN: 0xFFF3E831(Code_Near_Jump)
  FFF3E83A  A9FB              mov.l   1Ch[r7], r3
  FFF3E83C  FB42F5CAF9FF      mov.l   #a10k50k100k500k, r4; " 10k 50k100k500k--- "  ; XREF OUT: 0xFFF9CAF5:a10k50k100k500k
  FFF3E842  5835              movu.b  [r3], r5
  FFF3E844  6C25              shll    #2, r5
  FFF3E846  4B54              add     r5, r4
loc_FFF3E848:
  ; XREF IN: 0xFFF3E838(Code_Near_Jump)
  FFF3E848  7263AE00          add     #0AEh, r6, r3
  FFF3E84C  E043              mov.l   [r4], [r3]
  FFF3E84E  3F6803            rtsd    #0Ch, r6-r8
