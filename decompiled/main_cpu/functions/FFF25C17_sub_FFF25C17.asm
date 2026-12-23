; ============================================================================
; Function: sub_FFF25C17
; Address:  0xFFF25C17 - 0xFFF25D0C (size=245 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2666A (sub_FFF2652E) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF1F33F (sub_FFF1F33F) [Code_Near_Call]
;   -> 0xFFF1F38B (sub_FFF1F38B) [Code_Near_Call]
;   -> 0xFFF4DE1B (sub_FFF4DE1B) [Code_Near_Call]
;   -> 0xFFF4DCA1 (sub_FFF4DCA1) [Code_Near_Call]
;   -> 0xFFF4DE11 (sub_FFF4DE11) [Code_Near_Call]
; ============================================================================

sub_FFF25C17:
  ; XREF IN: 0xFFF2666A(Code_Near_Call)
  FFF25C17  6E69              pushm   r6-r9
  FFF25C19  EF19              mov.l   r1, r9
  FFF25C1B  6608              mov.l   #0, r8
  FFF25C1D  052297FF          bsr.a   sub_FFF1F33F  ; XREF OUT: 0xFFF1F33F:sub_FFF1F33F
  FFF25C21  EF86              mov.l   r8, r6
  FFF25C23  EF87              mov.l   r8, r7
  FFF25C25  6101              cmp     #0, r1
  FFF25C27  12                beq.s   loc_FFF25C31  ; XREF OUT: 0xFFF25C31:loc_FFF25C31
  FFF25C28  056397FF          bsr.a   sub_FFF1F38B  ; XREF OUT: 0xFFF1F38B:sub_FFF1F38B
  FFF25C2C  6101              cmp     #0, r1
  FFF25C2E  13                beq.s   loc_FFF25C31  ; XREF OUT: 0xFFF25C31:loc_FFF25C31
  FFF25C2F  6618              mov.l   #1, r8
loc_FFF25C31:
  ; XREF IN: 0xFFF25C27(Code_Near_Jump), 0xFFF25C2E(Code_Near_Jump)
  FFF25C31  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF25C37  F455              btst    #5, [r5].b
  FFF25C39  200E              beq.b   loc_FFF25C47  ; XREF OUT: 0xFFF25C47:loc_FFF25C47
  FFF25C3B  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF25C41  F457              btst    #7, [r5].b
  FFF25C43  2123              bne.b   loc_FFF25C66  ; XREF OUT: 0xFFF25C66:loc_FFF25C66
  FFF25C45  2E35              bra.b   loc_FFF25C7A  ; XREF OUT: 0xFFF25C7A:loc_FFF25C7A
loc_FFF25C47:
  ; XREF IN: 0xFFF25C39(Code_Near_Jump)
  FFF25C47  F454              btst    #4, [r5].b
  FFF25C49  200E              beq.b   loc_FFF25C57  ; XREF OUT: 0xFFF25C57:loc_FFF25C57
  FFF25C4B  FB52F9AE0000      mov.l   #byte_AEF9, r5  ; XREF OUT: 0x0000AEF9:byte_AEF9
  FFF25C51  F457              btst    #7, [r5].b
  FFF25C53  2125              bne.b   loc_FFF25C78  ; XREF OUT: 0xFFF25C78:loc_FFF25C78
  FFF25C55  2E25              bra.b   loc_FFF25C7A  ; XREF OUT: 0xFFF25C7A:loc_FFF25C7A
loc_FFF25C57:
  ; XREF IN: 0xFFF25C49(Code_Near_Jump)
  FFF25C57  05C48102          bsr.a   sub_FFF4DE1B  ; XREF OUT: 0xFFF4DE1B:sub_FFF4DE1B
  FFF25C5B  6101              cmp     #0, r1
  FFF25C5D  200D              beq.b   loc_FFF25C6A  ; XREF OUT: 0xFFF25C6A:loc_FFF25C6A
  FFF25C5F  05428002          bsr.a   sub_FFF4DCA1  ; XREF OUT: 0xFFF4DCA1:sub_FFF4DCA1
  FFF25C63  6181              cmp     #8, r1
  FFF25C65  1D                bne.s   loc_FFF25C6A  ; XREF OUT: 0xFFF25C6A:loc_FFF25C6A
loc_FFF25C66:
  ; XREF IN: 0xFFF25C43(Code_Near_Jump)
  FFF25C66  6617              mov.l   #1, r7
  FFF25C68  2E12              bra.b   loc_FFF25C7A  ; XREF OUT: 0xFFF25C7A:loc_FFF25C7A
loc_FFF25C6A:
  ; XREF IN: 0xFFF25C5D(Code_Near_Jump), 0xFFF25C65(Code_Near_Jump)
  FFF25C6A  05A78102          bsr.a   sub_FFF4DE11  ; XREF OUT: 0xFFF4DE11:sub_FFF4DE11
  FFF25C6E  6101              cmp     #0, r1
  FFF25C70  12                beq.s   loc_FFF25C7A  ; XREF OUT: 0xFFF25C7A:loc_FFF25C7A
  FFF25C71  05308002          bsr.a   sub_FFF4DCA1  ; XREF OUT: 0xFFF4DCA1:sub_FFF4DCA1
  FFF25C75  6181              cmp     #8, r1
  FFF25C77  1B                bne.s   loc_FFF25C7A  ; XREF OUT: 0xFFF25C7A:loc_FFF25C7A
loc_FFF25C78:
  ; XREF IN: 0xFFF25C53(Code_Near_Jump)
  FFF25C78  6616              mov.l   #1, r6
loc_FFF25C7A:
  ; XREF IN: 0xFFF25C45(Code_Near_Jump), 0xFFF25C55(Code_Near_Jump), 0xFFF25C68(Code_Near_Jump), 0xFFF25C70(Code_Near_Jump), 0xFFF25C77(Code_Near_Jump)
  FFF25C7A  5B99              movu.b  r9, r9
  FFF25C7C  6109              cmp     #0, r9
  FFF25C7E  202E              beq.b   loc_FFF25CAC  ; XREF OUT: 0xFFF25CAC:loc_FFF25CAC
  FFF25C80  6106              cmp     #0, r6
  FFF25C82  2012              beq.b   loc_FFF25C94  ; XREF OUT: 0xFFF25C94:loc_FFF25C94
  FFF25C84  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25C8A  593429            movu.b  29h[r3], r4
  FFF25C8D  75243F            and     #3Fh, r4 ; '?'
  FFF25C90  7864              bset    #6, r4
  FFF25C92  2E14              bra.b   loc_FFF25CA6  ; XREF OUT: 0xFFF25CA6:loc_FFF25CA6
loc_FFF25C94:
  ; XREF IN: 0xFFF25C82(Code_Near_Jump)
  FFF25C94  6107              cmp     #0, r7
  FFF25C96  2064              beq.b   loc_FFF25CFA  ; XREF OUT: 0xFFF25CFA:loc_FFF25CFA
  FFF25C98  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25C9E  593429            movu.b  29h[r3], r4
  FFF25CA1  75243F            and     #3Fh, r4 ; '?'
  FFF25CA4  7874              bset    #7, r4
loc_FFF25CA6:
  ; XREF IN: 0xFFF25C92(Code_Near_Jump)
  FFF25CA6  C73429            mov.b   r4, 29h[r3]
  FFF25CA9  3F6904            rtsd    #10h, r6-r9
loc_FFF25CAC:
  ; XREF IN: 0xFFF25C7E(Code_Near_Jump)
  FFF25CAC  6108              cmp     #0, r8
  FFF25CAE  2017              beq.b   loc_FFF25CC5  ; XREF OUT: 0xFFF25CC5:loc_FFF25CC5
  FFF25CB0  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25CB6  59352A            movu.b  2Ah[r3], r5
  FFF25CB9  7625F900          and     #0F9h, r5
  FFF25CBD  7815              bset    #1, r5
  FFF25CBF  C7352A            mov.b   r5, 2Ah[r3]
  FFF25CC2  3F6904            rtsd    #10h, r6-r9
loc_FFF25CC5:
  ; XREF IN: 0xFFF25CAE(Code_Near_Jump)
  FFF25CC5  6106              cmp     #0, r6
  FFF25CC7  2017              beq.b   loc_FFF25CDE  ; XREF OUT: 0xFFF25CDE:loc_FFF25CDE
  FFF25CC9  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25CCF  59342A            movu.b  2Ah[r3], r4
  FFF25CD2  7624F900          and     #0F9h, r4
  FFF25CD6  7824              bset    #2, r4
  FFF25CD8  C7342A            mov.b   r4, 2Ah[r3]
  FFF25CDB  3F6904            rtsd    #10h, r6-r9
loc_FFF25CDE:
  ; XREF IN: 0xFFF25CC7(Code_Near_Jump)
  FFF25CDE  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25CE4  6107              cmp     #0, r7
  FFF25CE6  17                beq.s   loc_FFF25CED  ; XREF OUT: 0xFFF25CED:loc_FFF25CED
  FFF25CE7  59452A            movu.b  2Ah[r4], r5
  FFF25CEA  6565              or      #6, r5
  FFF25CEC  08                bra.s   loc_FFF25CF4  ; XREF OUT: 0xFFF25CF4:loc_FFF25CF4
loc_FFF25CED:
  ; XREF IN: 0xFFF25CE6(Code_Near_Jump)
  FFF25CED  59452A            movu.b  2Ah[r4], r5
  FFF25CF0  7625F900          and     #0F9h, r5
loc_FFF25CF4:
  ; XREF IN: 0xFFF25CEC(Code_Near_Jump)
  FFF25CF4  C7452A            mov.b   r5, 2Ah[r4]
  FFF25CF7  3F6904            rtsd    #10h, r6-r9
loc_FFF25CFA:
  ; XREF IN: 0xFFF25C96(Code_Near_Jump)
  FFF25CFA  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25D00  594529            movu.b  29h[r4], r5
  FFF25D03  75253F            and     #3Fh, r5 ; '?'
  FFF25D06  C74529            mov.b   r5, 29h[r4]
  FFF25D09  3F6904            rtsd    #10h, r6-r9
