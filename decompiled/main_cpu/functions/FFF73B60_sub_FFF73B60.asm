; ============================================================================
; Function: sub_FFF73B60
; Address:  0xFFF73B60 - 0xFFF73C46 (size=230 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF74233 (sub_FFF7420A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF73AF6 (sub_FFF73AF6) [Code_Near_Call]
;   -> 0xFFF7A5BE (sub_FFF7A5BE) [Code_Near_Call]
; ============================================================================

sub_FFF73B60:
  ; XREF IN: 0xFFF74233(Code_Near_Call)
  FFF73B60  6E6A              pushm   r6-r10
  FFF73B62  6040              sub     #4, sp
  FFF73B64  F80600            mov.l   #0, 4+var_4[sp]
  FFF73B67  5814              movu.b  [r1], r4
  FFF73B69  EF28              mov.l   r2, r8
  FFF73B6B  EF16              mov.l   r1, r6
  FFF73B6D  EF2A              mov.l   r2, r10
  FFF73B6F  75542E            cmp     #2Eh, r4 ; '.'
  FFF73B72  2128              bne.b   loc_FFF73B9A  ; XREF OUT: 0xFFF73B9A:loc_FFF73B9A
  FFF73B74  B06D              movu.b  1[r6], r5
  FFF73B76  6105              cmp     #0, r5
  FFF73B78  200F              beq.b   loc_FFF73B87  ; XREF OUT: 0xFFF73B87:loc_FFF73B87
  FFF73B7A  75552E            cmp     #2Eh, r5 ; '.'
  FFF73B7D  3BB900            bne.w   loc_FFF73C36  ; XREF OUT: 0xFFF73C36:loc_FFF73C36
  FFF73B80  B0E5              movu.b  2[r6], r5
  FFF73B82  6105              cmp     #0, r5
  FFF73B84  3BB200            bne.w   loc_FFF73C36  ; XREF OUT: 0xFFF73C36:loc_FFF73C36
loc_FFF73B87:
  ; XREF IN: 0xFFF73B78(Code_Near_Jump)
  FFF73B87  75442E            mov.l   #2Eh, r4 ; '.'
  FFF73B8A  FD2084            mov.b   r4, [r8+]
  FFF73B8D  B06D              movu.b  1[r6], r5
  FFF73B8F  6105              cmp     #0, r5
  FFF73B91  3AAD00            beq.w   loc_FFF73C3E  ; XREF OUT: 0xFFF73C3E:loc_FFF73C3E
  FFF73B94  FD2084            mov.b   r4, [r8+]
  FFF73B97  38A700            bra.w   loc_FFF73C3E  ; XREF OUT: 0xFFF73C3E:loc_FFF73C3E
loc_FFF73B9A:
  ; XREF IN: 0xFFF73B72(Code_Near_Jump)
  FFF73B9A  718708            add     #8, r8, r7
  FFF73B9D  2E22              bra.b   loc_FFF73BBF  ; XREF OUT: 0xFFF73BBF:loc_FFF73BBF
loc_FFF73B9F:
  ; XREF IN: 0xFFF73BC1(Code_Near_Jump)
  FFF73B9F  75542E            cmp     #2Eh, r4 ; '.'
  FFF73BA2  2021              beq.b   loc_FFF73BC3  ; XREF OUT: 0xFFF73BC3:loc_FFF73BC3
  FFF73BA4  4778              cmp     r7, r8
  FFF73BA6  221D              bgeu.b  loc_FFF73BC3  ; XREF OUT: 0xFFF73BC3:loc_FFF73BC3
  FFF73BA8  755420            cmp     #20h, r4 ; ' '
  FFF73BAB  3A8B00            beq.w   loc_FFF73C36  ; XREF OUT: 0xFFF73C36:loc_FFF73C36
  FFF73BAE  EF61              mov.l   r6, r1
  FFF73BB0  EF82              mov.l   r8, r2
  FFF73BB2  EF73              mov.l   r7, r3
  FFF73BB4  EF04              mov.l   sp, r4
  FFF73BB6  3940FF            bsr.w   sub_FFF73AF6  ; XREF OUT: 0xFFF73AF6:sub_FFF73AF6
  FFF73BB9  4B16              add     r1, r6
  FFF73BBB  5864              movu.b  [r6], r4
  FFF73BBD  4B18              add     r1, r8
loc_FFF73BBF:
  ; XREF IN: 0xFFF73B9D(Code_Near_Jump)
  FFF73BBF  6104              cmp     #0, r4
  FFF73BC1  21DE              bne.b   loc_FFF73B9F  ; XREF OUT: 0xFFF73B9F:loc_FFF73B9F
loc_FFF73BC3:
  ; XREF IN: 0xFFF73BA2(Code_Near_Jump), 0xFFF73BA6(Code_Near_Jump)
  FFF73BC3  EC05              mov.l   4+var_4[sp], r5
  FFF73BC5  7C15              btst    #1, r5
  FFF73BC7  216F              bne.b   loc_FFF73C36  ; XREF OUT: 0xFFF73C36:loc_FFF73C36
  FFF73BC9  75542E            cmp     #2Eh, r4 ; '.'
  FFF73BCC  15                beq.s   loc_FFF73BD1  ; XREF OUT: 0xFFF73BD1:loc_FFF73BD1
  FFF73BCD  6104              cmp     #0, r4
  FFF73BCF  2167              bne.b   loc_FFF73C36  ; XREF OUT: 0xFFF73C36:loc_FFF73C36
loc_FFF73BD1:
  ; XREF IN: 0xFFF73BCC(Code_Near_Jump)
  FFF73BD1  EF69              mov.l   r6, r9
  FFF73BD3  EF67              mov.l   r6, r7
  FFF73BD5  2E15              bra.b   loc_FFF73BEA  ; XREF OUT: 0xFFF73BEA:loc_FFF73BEA
loc_FFF73BD7:
  ; XREF IN: 0xFFF73BEC(Code_Near_Jump)
  FFF73BD7  75542E            cmp     #2Eh, r4 ; '.'
  FFF73BDA  1E                bne.s   loc_FFF73BE0  ; XREF OUT: 0xFFF73BE0:loc_FFF73BE0
  FFF73BDB  EF67              mov.l   r6, r7
  FFF73BDD  6216              add     #1, r6
  FFF73BDF  09                bra.s   loc_FFF73BE8  ; XREF OUT: 0xFFF73BE8:loc_FFF73BE8
loc_FFF73BE0:
  ; XREF IN: 0xFFF73BDA(Code_Near_Jump)
  FFF73BE0  EF61              mov.l   r6, r1
  FFF73BE2  05DC6900          bsr.a   sub_FFF7A5BE  ; XREF OUT: 0xFFF7A5BE:sub_FFF7A5BE
  FFF73BE6  4B16              add     r1, r6
loc_FFF73BE8:
  ; XREF IN: 0xFFF73BDF(Code_Near_Jump)
  FFF73BE8  5864              movu.b  [r6], r4
loc_FFF73BEA:
  ; XREF IN: 0xFFF73BD5(Code_Near_Jump)
  FFF73BEA  6104              cmp     #0, r4
  FFF73BEC  21EB              bne.b   loc_FFF73BD7  ; XREF OUT: 0xFFF73BD7:loc_FFF73BD7
  FFF73BEE  4797              cmp     r9, r7
  FFF73BF0  2146              bne.b   loc_FFF73C36  ; XREF OUT: 0xFFF73C36:loc_FFF73C36
  FFF73BF2  5875              movu.b  [r7], r5
  FFF73BF4  75552E            cmp     #2Eh, r5 ; '.'
  FFF73BF7  212E              bne.b   loc_FFF73C25  ; XREF OUT: 0xFFF73C25:loc_FFF73C25
  FFF73BF9  75442E            mov.l   #2Eh, r4 ; '.'
  FFF73BFC  FD2084            mov.b   r4, [r8+]
  FFF73BFF  718903            add     #3, r8, r9
  FFF73C02  717601            add     #1, r7, r6
  FFF73C05  2E1A              bra.b   loc_FFF73C1F  ; XREF OUT: 0xFFF73C1F:loc_FFF73C1F
loc_FFF73C07:
  ; XREF IN: 0xFFF73C23(Code_Near_Jump)
  FFF73C07  4798              cmp     r9, r8
  FFF73C09  221C              bgeu.b  loc_FFF73C25  ; XREF OUT: 0xFFF73C25:loc_FFF73C25
  FFF73C0B  755420            cmp     #20h, r4 ; ' '
  FFF73C0E  2028              beq.b   loc_FFF73C36  ; XREF OUT: 0xFFF73C36:loc_FFF73C36
  FFF73C10  EF61              mov.l   r6, r1
  FFF73C12  EF82              mov.l   r8, r2
  FFF73C14  EF04              mov.l   sp, r4
  FFF73C16  EF93              mov.l   r9, r3
  FFF73C18  39DEFE            bsr.w   sub_FFF73AF6  ; XREF OUT: 0xFFF73AF6:sub_FFF73AF6
  FFF73C1B  4B16              add     r1, r6
  FFF73C1D  4B18              add     r1, r8
loc_FFF73C1F:
  ; XREF IN: 0xFFF73C05(Code_Near_Jump)
  FFF73C1F  5864              movu.b  [r6], r4
  FFF73C21  6104              cmp     #0, r4
  FFF73C23  21E4              bne.b   loc_FFF73C07  ; XREF OUT: 0xFFF73C07:loc_FFF73C07
loc_FFF73C25:
  ; XREF IN: 0xFFF73BF7(Code_Near_Jump), 0xFFF73C09(Code_Near_Jump)
  FFF73C25  EC05              mov.l   4+var_4[sp], r5
  FFF73C27  7C15              btst    #1, r5
  FFF73C29  210D              bne.b   loc_FFF73C36  ; XREF OUT: 0xFFF73C36:loc_FFF73C36
  FFF73C2B  6104              cmp     #0, r4
  FFF73C2D  19                bne.s   loc_FFF73C36  ; XREF OUT: 0xFFF73C36:loc_FFF73C36
  FFF73C2E  F88400            mov.b   #0, [r8]
  FFF73C31  EC01              mov.l   4+var_4[sp], r1
  FFF73C33  3F6A06            rtsd    #18h, r6-r10
loc_FFF73C36:
  ; XREF IN: 0xFFF73B7D(Code_Near_Jump), 0xFFF73B84(Code_Near_Jump), 0xFFF73BAB(Code_Near_Jump), 0xFFF73BC7(Code_Near_Jump), 0xFFF73BCF(Code_Near_Jump), 0xFFF73BF0(Code_Near_Jump), 0xFFF73C0E(Code_Near_Jump), 0xFFF73C29(Code_Near_Jump), ... (+1)
  FFF73C36  F8A400            mov.b   #0, [r10]
  FFF73C39  6621              mov.l   #2, r1
  FFF73C3B  3F6A06            rtsd    #18h, r6-r10
loc_FFF73C3E:
  ; XREF IN: 0xFFF73B91(Code_Near_Jump), 0xFFF73B97(Code_Near_Jump)
  FFF73C3E  F88400            mov.b   #0, [r8]
  FFF73C41  6601              mov.l   #0, r1
  FFF73C43  3F6A06            rtsd    #18h, r6-r10
