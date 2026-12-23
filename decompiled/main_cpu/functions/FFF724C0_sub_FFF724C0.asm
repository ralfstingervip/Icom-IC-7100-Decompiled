; ============================================================================
; Function: sub_FFF724C0
; Address:  0xFFF724C0 - 0xFFF72526 (size=102 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF74475 (sub_FFF7420A) [Code_Near_Call]
;   <- 0xFFF750F7 (sub_FFF74EB4) [Code_Near_Call]
;   <- 0xFFF757B3 (sub_FFF7572D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7248E (sub_FFF7248E) [Code_Near_Call]
; ============================================================================

sub_FFF724C0:
  ; XREF IN: 0xFFF74475(Code_Near_Call), 0xFFF750F7(Code_Near_Call), 0xFFF757B3(Code_Near_Call)
  FFF724C0  6E69              pushm   r6-r9
  FFF724C2  EF46              mov.l   r4, r6
  FFF724C4  FB42D82B0000      mov.l   #byte_2BD8, r4  ; XREF OUT: 0x00002BD8:byte_2BD8
  FFF724CA  EC47              mov.l   [r4], r7
  FFF724CC  EF39              mov.l   r3, r9
  FFF724CE  A8F4              mov.l   8[r7], r4
  FFF724D0  EF28              mov.l   r2, r8
  FFF724D2  2E1D              bra.b   loc_FFF724EF  ; XREF OUT: 0xFFF724EF:loc_FFF724EF
loc_FFF724D4:
  ; XREF IN: 0xFFF724F1(Code_Near_Jump)
  FFF724D4  068441            cmp     [r4].l, r1
  FFF724D7  2116              bne.b   loc_FFF724ED  ; XREF OUT: 0xFFF724ED:loc_FFF724ED
  FFF724D9  06854802          cmp     8[r4].l, r8
  FFF724DD  2110              bne.b   loc_FFF724ED  ; XREF OUT: 0xFFF724ED:loc_FFF724ED
  FFF724DF  06854905          cmp     14h[r4].l, r9
  FFF724E3  1A                bne.s   loc_FFF724ED  ; XREF OUT: 0xFFF724ED:loc_FFF724ED
  FFF724E4  6106              cmp     #0, r6
  FFF724E6  2032              beq.b   loc_FFF72518  ; XREF OUT: 0xFFF72518:loc_FFF72518
  FFF724E8  F86600            mov.l   #0, [r6]
  FFF724EB  2E2D              bra.b   loc_FFF72518  ; XREF OUT: 0xFFF72518:loc_FFF72518
loc_FFF724ED:
  ; XREF IN: 0xFFF724D7(Code_Near_Jump), 0xFFF724DD(Code_Near_Jump), 0xFFF724E3(Code_Near_Jump)
  FFF724ED  AAC4              mov.l   28h[r4], r4
loc_FFF724EF:
  ; XREF IN: 0xFFF724D2(Code_Near_Jump)
  FFF724EF  6104              cmp     #0, r4
  FFF724F1  21E3              bne.b   loc_FFF724D4  ; XREF OUT: 0xFFF724D4:loc_FFF724D4
  FFF724F3  6106              cmp     #0, r6
  FFF724F5  2028              beq.b   loc_FFF7251D  ; XREF OUT: 0xFFF7251D:loc_FFF7251D
  FFF724F7  3997FF            bsr.w   sub_FFF7248E  ; XREF OUT: 0xFFF7248E:sub_FFF7248E
  FFF724FA  EF14              mov.l   r1, r4
  FFF724FC  E361              mov.l   r1, [r6]
  FFF724FE  6101              cmp     #0, r1
  FFF72500  201D              beq.b   loc_FFF7251D  ; XREF OUT: 0xFFF7251D:loc_FFF7251D
  FFF72502  E74802            mov.l   r8, 8[r4]
  FFF72505  E74905            mov.l   r9, 14h[r4]
  FFF72508  3E4B00            mov.l   #0, 2Ch[r4]
  FFF7250B  E574020A          mov.l   8[r7], 28h[r4]
  FFF7250F  A0F4              mov.l   r4, 8[r7]
  FFF72511  AAC5              mov.l   28h[r4], r5
  FFF72513  6105              cmp     #0, r5
  FFF72515  13                beq.s   loc_FFF72518  ; XREF OUT: 0xFFF72518:loc_FFF72518
  FFF72516  A2DC              mov.l   r4, 2Ch[r5]
loc_FFF72518:
  ; XREF IN: 0xFFF724E6(Code_Near_Jump), 0xFFF724EB(Code_Near_Jump), 0xFFF72515(Code_Near_Jump)
  FFF72518  A849              mov.l   4[r4], r1
  FFF7251A  3F6904            rtsd    #10h, r6-r9
loc_FFF7251D:
  ; XREF IN: 0xFFF724F5(Code_Near_Jump), 0xFFF72500(Code_Near_Jump)
  FFF7251D  FB12FFFFFF7F      mov.l   #7FFFFFFFh, r1
  FFF72523  3F6904            rtsd    #10h, r6-r9
