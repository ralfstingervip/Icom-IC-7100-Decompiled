; ============================================================================
; Function: sub_FFF7A680
; Address:  0xFFF7A680 - 0xFFF7A6E3 (size=99 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6101A (sub_FFF60E76) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF77E01 (sub_FFF77E01) [Code_Near_Call]
;   -> 0xFFF79684 (sub_FFF79684) [Code_Near_Call]
;   -> 0xFFF7A5F7 (sub_FFF7A5F7) [Code_Near_Call]
;   -> 0xFFF7A655 (sub_FFF7A655) [Code_Near_Call]
;   -> 0xFFF7A65F (sub_FFF7A65F) [Code_Near_Call]
;   -> 0xFFF7A668 (sub_FFF7A668) [Code_Near_Call]
; ============================================================================

sub_FFF7A680:
  ; XREF IN: 0xFFF6101A(Code_Near_Call)
  FFF7A680  6E67              pushm   r6-r7
  FFF7A682  710080            add     #-80h, sp, sp
  FFF7A685  EF26              mov.l   r2, r6
  FFF7A687  EF17              mov.l   r1, r7
  FFF7A689  0578D7FF          bsr.a   sub_FFF77E01  ; XREF OUT: 0xFFF77E01:sub_FFF77E01
  FFF7A68D  6101              cmp     #0, r1
  FFF7A68F  2951              blt.b   loc_FFF7A6E0  ; XREF OUT: 0xFFF7A6E0:loc_FFF7A6E0
  FFF7A691  EF02              mov.l   sp, r2
  FFF7A693  05F1EFFF          bsr.a   sub_FFF79684  ; XREF OUT: 0xFFF79684:sub_FFF79684
  FFF7A697  6106              cmp     #0, r6
  FFF7A699  200C              beq.b   loc_FFF7A6A5  ; XREF OUT: 0xFFF7A6A5:loc_FFF7A6A5
  FFF7A69B  6116              cmp     #1, r6
  FFF7A69D  2021              beq.b   loc_FFF7A6BE  ; XREF OUT: 0xFFF7A6BE:loc_FFF7A6BE
  FFF7A69F  6126              cmp     #2, r6
  FFF7A6A1  2033              beq.b   loc_FFF7A6D4  ; XREF OUT: 0xFFF7A6D4:loc_FFF7A6D4
  FFF7A6A3  2E39              bra.b   loc_FFF7A6DC  ; XREF OUT: 0xFFF7A6DC:loc_FFF7A6DC
loc_FFF7A6A5:
  ; XREF IN: 0xFFF7A699(Code_Near_Jump)
  FFF7A6A5  7601FAB9          cmp     #-4606h, r1
  FFF7A6A9  19                bne.s   loc_FFF7A6B2  ; XREF OUT: 0xFFF7A6B2:loc_FFF7A6B2
  FFF7A6AA  EF71              mov.l   r7, r1
  FFF7A6AC  394BFF            bsr.w   sub_FFF7A5F7  ; XREF OUT: 0xFFF7A5F7:sub_FFF7A5F7
  FFF7A6AF  3F6722            rtsd    #88h, r6-r7
loc_FFF7A6B2:
  ; XREF IN: 0xFFF7A6A9(Code_Near_Jump)
  FFF7A6B2  6101              cmp     #0, r1
  FFF7A6B4  212C              bne.b   loc_FFF7A6E0  ; XREF OUT: 0xFFF7A6E0:loc_FFF7A6E0
  FFF7A6B6  EF01              mov.l   sp, r1
  FFF7A6B8  399DFF            bsr.w   sub_FFF7A655  ; XREF OUT: 0xFFF7A655:sub_FFF7A655
  FFF7A6BB  3F6722            rtsd    #88h, r6-r7
loc_FFF7A6BE:
  ; XREF IN: 0xFFF7A69D(Code_Near_Jump)
  FFF7A6BE  6101              cmp     #0, r1
  FFF7A6C0  210F              bne.b   loc_FFF7A6CF  ; XREF OUT: 0xFFF7A6CF:loc_FFF7A6CF
  FFF7A6C2  A885              mov.l   80h+var_78[sp], r5
  FFF7A6C4  7C25              btst    #2, r5
  FFF7A6C6  19                bne.s   loc_FFF7A6CF  ; XREF OUT: 0xFFF7A6CF:loc_FFF7A6CF
  FFF7A6C7  EF01              mov.l   sp, r1
  FFF7A6C9  3996FF            bsr.w   sub_FFF7A65F  ; XREF OUT: 0xFFF7A65F:sub_FFF7A65F
  FFF7A6CC  3F6722            rtsd    #88h, r6-r7
loc_FFF7A6CF:
  ; XREF IN: 0xFFF7A6C0(Code_Near_Jump), 0xFFF7A6C6(Code_Near_Jump)
  FFF7A6CF  6601              mov.l   #0, r1
  FFF7A6D1  3F6722            rtsd    #88h, r6-r7
loc_FFF7A6D4:
  ; XREF IN: 0xFFF7A6A1(Code_Near_Jump)
  FFF7A6D4  EF71              mov.l   r7, r1
  FFF7A6D6  3992FF            bsr.w   sub_FFF7A668  ; XREF OUT: 0xFFF7A668:sub_FFF7A668
  FFF7A6D9  3F6722            rtsd    #88h, r6-r7
loc_FFF7A6DC:
  ; XREF IN: 0xFFF7A6A3(Code_Near_Jump)
  FFF7A6DC  FB1AEAB9          mov.l   #-4616h, r1
loc_FFF7A6E0:
  ; XREF IN: 0xFFF7A68F(Code_Near_Jump), 0xFFF7A6B4(Code_Near_Jump)
  FFF7A6E0  3F6722            rtsd    #88h, r6-r7
