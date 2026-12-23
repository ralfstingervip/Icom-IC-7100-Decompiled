; ============================================================================
; Function: sub_FFF78782
; Address:  0xFFF78782 - 0xFFF78801 (size=127 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF789ED (sub_FFF789CE) [Code_Near_Call]
;   <- 0xFFF78B23 (sub_FFF78A9E) [Code_Near_Call]
;   <- 0xFFF78D9F (sub_FFF60D5A) [Code_Near_Call]
;   <- 0xFFF78E8E (sub_FFF78E48) [Code_Near_Call]
;   <- 0xFFF78F88 (sub_FFF5FEE6) [Code_Near_Call]
;   <- 0xFFF78FEA (sub_FFF5FEE6) [Code_Near_Call]
;   <- 0xFFF790E7 (sub_FFF790A0) [Code_Near_Call]
;   <- 0xFFF791E3 (sub_FFF79182) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF76D76 (sub_FFF76D76) [Code_Near_Call]
;   -> 0xFFF77FD0 (sub_FFF77FD0) [Code_Near_Call]
; ============================================================================

sub_FFF78782:
  ; XREF IN: 0xFFF789ED(Code_Near_Call), 0xFFF78B23(Code_Near_Call), 0xFFF78D9F(Code_Near_Call), 0xFFF78E8E(Code_Near_Call), 0xFFF78F88(Code_Near_Call), 0xFFF78FEA(Code_Near_Call), 0xFFF790E7(Code_Near_Call), 0xFFF791E3(Code_Near_Call)
  FFF78782  6E6B              pushm   r6-r11
  FFF78784  ED0F07            mov.l   arg_0[sp], r15
  FFF78787  FB52EC2B0000      mov.l   #byte_2BEC, r5  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF7878D  EC59              mov.l   [r5], r9
  FFF7878F  F84600            mov.l   #0, [r4]
  FFF78792  F8F600            mov.l   #0, [r15]
  FFF78795  EC15              mov.l   [r1], r5
  FFF78797  EF4A              mov.l   r4, r10
  FFF78799  EF38              mov.l   r3, r8
  FFF7879B  EF2B              mov.l   r2, r11
  FFF7879D  EF17              mov.l   r1, r7
  FFF7879F  6606              mov.l   #0, r6
  FFF787A1  6105              cmp     #0, r5
  FFF787A3  18                bne.s   loc_FFF787AB  ; XREF OUT: 0xFFF787AB:loc_FFF787AB
  FFF787A4  FB1AEAB9          mov.l   #-4616h, r1
  FFF787A8  3F6B06            rtsd    #18h, r6-r11
loc_FFF787AB:
  ; XREF IN: 0xFFF787A3(Code_Near_Jump)
  FFF787AB  EC85              mov.l   [r8], r5
  FFF787AD  6105              cmp     #0, r5
  FFF787AF  1A                bne.s   loc_FFF787B9  ; XREF OUT: 0xFFF787B9:loc_FFF787B9
  FFF787B0  EF81              mov.l   r8, r1
  FFF787B2  39C4E5            bsr.w   sub_FFF76D76  ; XREF OUT: 0xFFF76D76:sub_FFF76D76
  FFF787B5  6101              cmp     #0, r1
  FFF787B7  2147              bne.b   loc_FFF787FE  ; XREF OUT: 0xFFF787FE:loc_FFF787FE
loc_FFF787B9:
  ; XREF IN: 0xFFF787AF(Code_Near_Jump)
  FFF787B9  ED9103            mov.l   0Ch[r9], r1
  FFF787BC  6603              mov.l   #0, r3
  FFF787BE  EF72              mov.l   r7, r2
  FFF787C0  3910F8            bsr.w   sub_FFF77FD0  ; XREF OUT: 0xFFF77FD0:sub_FFF77FD0
  FFF787C3  711400            add     #0, r1, r4
  FFF787C6  2123              bne.b   loc_FFF787E9  ; XREF OUT: 0xFFF787E9:loc_FFF787E9
  FFF787C8  EC85              mov.l   [r8], r5
  FFF787CA  A956              mov.l   10h[r5], r6
  FFF787CC  7506FF            cmp     #-1, r6
  FFF787CF  2013              beq.b   loc_FFF787E2  ; XREF OUT: 0xFFF787E2:loc_FFF787E2
  FFF787D1  6106              cmp     #0, r6
  FFF787D3  210C              bne.b   loc_FFF787DF  ; XREF OUT: 0xFFF787DF:loc_FFF787DF
  FFF787D5  ED9404            mov.l   10h[r9], r4
  FFF787D8  6104              cmp     #0, r4
  FFF787DA  10                beq.s   loc_FFF787E2  ; XREF OUT: 0xFFF787E2:loc_FFF787E2
  FFF787DB  6606              mov.l   #0, r6
  FFF787DD  2E0C              bra.b   loc_FFF787E9  ; XREF OUT: 0xFFF787E9:loc_FFF787E9
loc_FFF787DF:
  ; XREF IN: 0xFFF787D3(Code_Near_Jump)
  FFF787DF  AB6C              mov.l   34h[r6], r4
  FFF787E1  08                bra.s   loc_FFF787E9  ; XREF OUT: 0xFFF787E9:loc_FFF787E9
loc_FFF787E2:
  ; XREF IN: 0xFFF787CF(Code_Near_Jump), 0xFFF787DA(Code_Near_Jump)
  FFF787E2  FB1AF3B9          mov.l   #-460Dh, r1
  FFF787E6  3F6B06            rtsd    #18h, r6-r11
loc_FFF787E9:
  ; XREF IN: 0xFFF787C6(Code_Near_Jump), 0xFFF787DD(Code_Near_Jump), 0xFFF787E1(Code_Near_Jump)
  FFF787E9  B8C5              movu.w  4[r4], r5
  FFF787EB  7C05              btst    #0, r5
  FFF787ED  10                beq.s   loc_FFF787F5  ; XREF OUT: 0xFFF787F5:loc_FFF787F5
  FFF787EE  FB1AF9B9          mov.l   #-4607h, r1
  FFF787F2  7C1B              btst    #1, r11
  FFF787F4  1A                bne.s   loc_FFF787FE  ; XREF OUT: 0xFFF787FE:loc_FFF787FE
loc_FFF787F5:
  ; XREF IN: 0xFFF787ED(Code_Near_Jump)
  FFF787F5  ED0F07            mov.l   arg_0[sp], r15
  FFF787F8  E3A4              mov.l   r4, [r10]
  FFF787FA  E3F6              mov.l   r6, [r15]
  FFF787FC  6601              mov.l   #0, r1
loc_FFF787FE:
  ; XREF IN: 0xFFF787B7(Code_Near_Jump), 0xFFF787F4(Code_Near_Jump)
  FFF787FE  3F6B06            rtsd    #18h, r6-r11
