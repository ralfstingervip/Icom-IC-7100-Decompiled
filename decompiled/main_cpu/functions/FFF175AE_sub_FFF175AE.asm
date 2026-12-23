; ============================================================================
; Function: sub_FFF175AE
; Address:  0xFFF175AE - 0xFFF1760E (size=96 bytes, chunks=1)
; Callers (67):
;   <- 0xFFF04A3F (sub_FFF04A25) [Code_Near_Call]
;   <- 0xFFF04ABB (sub_FFF04A69) [Code_Near_Call]
;   <- 0xFFF0547F (sub_FFF0546D) [Code_Near_Jump]
;   <- 0xFFF06B20 (sub_FFF06AB2) [Code_Near_Call]
;   <- 0xFFF06B7E (sub_FFF06B54) [Code_Near_Call]
;   <- 0xFFF06E6C (sub_FFF06E59) [Code_Near_Call]
;   <- 0xFFF06E7F (sub_FFF06E59) [Code_Near_Call]
;   <- 0xFFF06E92 (sub_FFF06E59) [Code_Near_Call]
;   <- 0xFFF06EA5 (sub_FFF06E59) [Code_Near_Call]
;   <- 0xFFF06EBA (sub_FFF06E59) [Code_Near_Jump]
;   <- 0xFFF0B206 (sub_FFF0B1DC) [Code_Near_Call]
;   <- 0xFFF0C56A (sub_FFF0C488) [Code_Near_Call]
;   <- 0xFFF0D171 (sub_FFF0D0C7) [Code_Near_Call]
;   <- 0xFFF0D258 (sub_FFF0D1AF) [Code_Near_Call]
;   <- 0xFFF0D400 (sub_FFF0D3E6) [Code_Near_Call]
;   <- 0xFFF0D434 (sub_FFF0D3E6) [Code_Near_Call]
;   <- 0xFFF0D453 (sub_FFF0D444) [Code_Near_Call]
;   <- 0xFFF0D46B (sub_FFF0D444) [Code_Near_Call]
;   <- 0xFFF0D490 (sub_FFF0D47F) [Code_Near_Call]
;   <- 0xFFF0D5AD (sub_FFF0D598) [Code_Near_Call]
;   <- 0xFFF0D6F8 (sub_FFF0D6E7) [Code_Near_Call]
;   <- 0xFFF0D75B (sub_FFF0D746) [Code_Near_Call]
;   <- 0xFFF143D6 (sub_FFF143A6) [Code_Near_Call]
;   <- 0xFFF180B5 (sub_FFF180A2) [Code_Near_Call]
;   <- 0xFFF180E9 (sub_FFF180A2) [Code_Near_Call]
;   <- 0xFFF1D468 (sub_FFF1D455) [Code_Near_Call]
;   <- 0xFFF1D552 (sub_FFF1D541) [Code_Near_Call]
;   <- 0xFFF1D59C (sub_FFF1D575) [Code_Near_Call]
;   <- 0xFFF1D5FE (sub_FFF1D5ED) [Code_Near_Call]
;   <- 0xFFF1D633 (sub_FFF1D620) [Code_Near_Call]
;   <- 0xFFF1D66D (sub_FFF1D658) [Code_Near_Call]
;   <- 0xFFF1D6A0 (sub_FFF1D658) [Code_Near_Call]
;   <- 0xFFF29302 (sub_FFF292F5) [Code_Near_Jump]
;   <- 0xFFF29315 (sub_FFF29306) [Code_Near_Call]
;   <- 0xFFF2B0E9 (sub_FFF2B094) [Code_Near_Call]
;   <- 0xFFF2B11D (sub_FFF2B0FD) [Code_Near_Call]
;   <- 0xFFF2B133 (sub_FFF2B0FD) [Code_Near_Call]
;   <- 0xFFF2B156 (sub_FFF2B0FD) [Code_Near_Call]
;   <- 0xFFF2B17F (sub_FFF2B0FD) [Code_Near_Call]
;   <- 0xFFF2B1EC (sub_FFF2B1CD) [Code_Near_Call]
;   <- 0xFFF3E876 (sub_FFF3E851) [Code_Near_Jump]
;   <- 0xFFF3F8F2 (sub_FFF0D498) [Code_Near_Call]
;   <- 0xFFF3F911 (sub_FFF0D498) [Code_Near_Call]
;   <- 0xFFF3F93D (sub_FFF0D498) [Code_Near_Call]
;   <- 0xFFF3F96C (sub_FFF0D498) [Code_Near_Call]
;   <- 0xFFF3F998 (sub_FFF0D498) [Code_Near_Call]
;   <- 0xFFF3F9C4 (sub_FFF0D498) [Code_Near_Call]
;   <- 0xFFF3FA17 (sub_FFF3F9EA) [Code_Near_Call]
;   <- 0xFFF3FB3C (sub_FFF0D49E) [Code_Near_Call]
;   <- 0xFFF3FB4B (sub_FFF0D49E) [Code_Near_Call]
;   ... (17 more callers)
; Callees (7):
;   -> 0xFFF020A0 (sub_FFF020A0) [Code_Near_Call]
;   -> 0xFFF022D5 (sub_FFF022D5) [Code_Near_Call]
;   -> 0xFFF1760E (sub_FFF1760E) [Code_Near_Call]
;   -> 0xFFF02407 (sub_FFF02407) [Code_Near_Call]
;   -> 0xFFF0224B (sub_FFF0224B) [Code_Near_Call]
;   -> 0xFFF021B9 (sub_FFF021B9) [Code_Near_Call]
;   -> 0xFFF0213E (sub_FFF0213E) [Code_Near_Call]
; ============================================================================

sub_FFF175AE:
  ; XREF IN: 0xFFF04A3F(Code_Near_Call), 0xFFF04ABB(Code_Near_Call), 0xFFF0547F(Code_Near_Jump), 0xFFF06B20(Code_Near_Call), 0xFFF06B7E(Code_Near_Call), 0xFFF06E6C(Code_Near_Call), 0xFFF06E7F(Code_Near_Call), 0xFFF06E92(Code_Near_Call), ... (+60)
  FFF175AE  6E69              pushm   r6-r9
  FFF175B0  FD9016            shlr    #10h, r1, r6
  FFF175B3  5F66              movu.w  r6, r6
  FFF175B5  EF39              mov.l   r3, r9
  FFF175B7  EF28              mov.l   r2, r8
  FFF175B9  EF17              mov.l   r1, r7
loc_FFF175BB:
  ; XREF IN: 0xFFF175CE(Code_Near_Jump)
  FFF175BB  05E5AAFE          bsr.a   sub_FFF020A0  ; XREF OUT: 0xFFF020A0:sub_FFF020A0
  FFF175BF  7541A0            mov.l   #-60h, r1
  FFF175C2  6106              cmp     #0, r6
  FFF175C4  14                beq.s   loc_FFF175C8  ; XREF OUT: 0xFFF175C8:loc_FFF175C8
  FFF175C5  7541A2            mov.l   #-5Eh, r1
loc_FFF175C8:
  ; XREF IN: 0xFFF175C4(Code_Near_Jump)
  FFF175C8  050DADFE          bsr.a   sub_FFF022D5  ; XREF OUT: 0xFFF022D5:sub_FFF022D5
  FFF175CC  6101              cmp     #0, r1
  FFF175CE  21ED              bne.b   loc_FFF175BB  ; XREF OUT: 0xFFF175BB:loc_FFF175BB
  FFF175D0  5F71              movu.w  r7, r1
  FFF175D2  393C00            bsr.w   sub_FFF1760E  ; XREF OUT: 0xFFF1760E:sub_FFF1760E
  FFF175D5  711700            add     #0, r1, r7
  FFF175D8  212D              bne.b   loc_FFF17605  ; XREF OUT: 0xFFF17605:loc_FFF17605
  FFF175DA  05C6AAFE          bsr.a   sub_FFF020A0  ; XREF OUT: 0xFFF020A0:sub_FFF020A0
  FFF175DE  7541A1            mov.l   #-5Fh, r1
  FFF175E1  6106              cmp     #0, r6
  FFF175E3  14                beq.s   loc_FFF175E7  ; XREF OUT: 0xFFF175E7:loc_FFF175E7
  FFF175E4  7541A3            mov.l   #-5Dh, r1
loc_FFF175E7:
  ; XREF IN: 0xFFF175E3(Code_Near_Jump)
  FFF175E7  05EEACFE          bsr.a   sub_FFF022D5  ; XREF OUT: 0xFFF022D5:sub_FFF022D5
  FFF175EB  711700            add     #0, r1, r7
  FFF175EE  2117              bne.b   loc_FFF17605  ; XREF OUT: 0xFFF17605:loc_FFF17605
loc_FFF175F0:
  ; XREF IN: 0xFFF17603(Code_Near_Jump)
  FFF175F0  0517AEFE          bsr.a   sub_FFF02407  ; XREF OUT: 0xFFF02407:sub_FFF02407
  FFF175F4  FD2081            mov.b   r1, [r8+]
  FFF175F7  6019              sub     #1, r9
  FFF175F9  1E                bne.s   loc_FFF175FF  ; XREF OUT: 0xFFF175FF:loc_FFF175FF
  FFF175FA  0551ACFE          bsr.a   sub_FFF0224B  ; XREF OUT: 0xFFF0224B:sub_FFF0224B
  FFF175FE  0F                bra.s   loc_FFF17605  ; XREF OUT: 0xFFF17605:loc_FFF17605
loc_FFF175FF:
  ; XREF IN: 0xFFF175F9(Code_Near_Jump)
  FFF175FF  05BAABFE          bsr.a   sub_FFF021B9  ; XREF OUT: 0xFFF021B9:sub_FFF021B9
  FFF17603  2EED              bra.b   loc_FFF175F0  ; XREF OUT: 0xFFF175F0:loc_FFF175F0
loc_FFF17605:
  ; XREF IN: 0xFFF175D8(Code_Near_Jump), 0xFFF175EE(Code_Near_Jump), 0xFFF175FE(Code_Near_Jump)
  FFF17605  0539ABFE          bsr.a   sub_FFF0213E  ; XREF OUT: 0xFFF0213E:sub_FFF0213E
  FFF17609  EF71              mov.l   r7, r1
  FFF1760B  3F6904            rtsd    #10h, r6-r9
