; ============================================================================
; Function: sub_FFF72370
; Address:  0xFFF72370 - 0xFFF723E2 (size=114 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF72480 (sub_FFF723E2) [Code_Near_Call]
;   <- 0xFFF72C6C (sub_FFF72BE0) [Code_Near_Call]
;   <- 0xFFF72C95 (sub_FFF72BE0) [Code_Near_Call]
;   <- 0xFFF72EB6 (sub_FFF72E94) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF7220D (sub_FFF7220D) [Code_Near_Call]
;   -> 0xFFF72066 (sub_FFF72066) [Code_Near_Call]
; ============================================================================

sub_FFF72370:
  ; XREF IN: 0xFFF72480(Code_Near_Call), 0xFFF72C6C(Code_Near_Call), 0xFFF72C95(Code_Near_Call), 0xFFF72EB6(Code_Near_Call)
  FFF72370  6E6D              pushm   r6-r13
  FFF72372  7100F0            add     #-10h, sp, sp
  FFF72375  EF4B              mov.l   r4, r11
  FFF72377  EF38              mov.l   r3, r8
  FFF72379  EF2D              mov.l   r2, r13
  FFF7237B  EF1A              mov.l   r1, r10
  FFF7237D  6607              mov.l   #0, r7
  FFF7237F  ED191E            mov.l   78h[r1], r9
  FFF72382  6103              cmp     #0, r3
  FFF72384  1E                bne.s   loc_FFF7238A  ; XREF OUT: 0xFFF7238A:loc_FFF7238A
  FFF72385  EF08              mov.l   sp, r8
  FFF72387  F80600            mov.l   #0, 10h+var_10[sp]
loc_FFF7238A:
  ; XREF IN: 0xFFF72384(Code_Near_Jump)
  FFF7238A  ED951C            mov.l   70h[r9], r5
  FFF7238D  6135              cmp     #3, r5
  FFF7238F  211E              bne.b   loc_FFF723AD  ; XREF OUT: 0xFFF723AD:loc_FFF723AD
  FFF72391  5D950D            movu.w  1Ah[r9], r5
  FFF72394  7C75              btst    #7, r5
  FFF72396  2017              beq.b   loc_FFF723AD  ; XREF OUT: 0xFFF723AD:loc_FFF723AD
  FFF72398  64F5              and     #0Fh, r5
  FFF7239A  7EA5              push.l  r5
  FFF7239C  EFA1              mov.l   r10, r1
  FFF7239E  EFD2              mov.l   r13, r2
  FFF723A0  EF83              mov.l   r8, r3
  FFF723A2  EFB4              mov.l   r11, r4
  FFF723A4  3969FE            bsr.w   sub_FFF7220D  ; XREF OUT: 0xFFF7220D:sub_FFF7220D
  FFF723A7  6240              add     #4, sp
  FFF723A9  EF17              mov.l   r1, r7
  FFF723AB  2E24              bra.b   loc_FFF723CF  ; XREF OUT: 0xFFF723CF:loc_FFF723CF
loc_FFF723AD:
  ; XREF IN: 0xFFF7238F(Code_Near_Jump), 0xFFF72396(Code_Near_Jump)
  FFF723AD  ECBC              mov.l   [r11], r12
  FFF723AF  6606              mov.l   #0, r6
  FFF723B1  2E19              bra.b   loc_FFF723CA  ; XREF OUT: 0xFFF723CA:loc_FFF723CA
loc_FFF723B3:
  ; XREF IN: 0xFFF723CD(Code_Near_Jump)
  FFF723B3  E3BC              mov.l   r12, [r11]
  FFF723B5  7EA6              push.l  r6
  FFF723B7  EFA1              mov.l   r10, r1
  FFF723B9  EFD2              mov.l   r13, r2
  FFF723BB  EF83              mov.l   r8, r3
  FFF723BD  EFB4              mov.l   r11, r4
  FFF723BF  394EFE            bsr.w   sub_FFF7220D  ; XREF OUT: 0xFFF7220D:sub_FFF7220D
  FFF723C2  6240              add     #4, sp
  FFF723C4  711700            add     #0, r1, r7
  FFF723C7  18                bne.s   loc_FFF723CF  ; XREF OUT: 0xFFF723CF:loc_FFF723CF
  FFF723C8  6216              add     #1, r6
loc_FFF723CA:
  ; XREF IN: 0xFFF723B1(Code_Near_Jump)
  FFF723CA  45960B            cmp     0Bh[r9], r6
  FFF723CD  29E6              blt.b   loc_FFF723B3  ; XREF OUT: 0xFFF723B3:loc_FFF723B3
loc_FFF723CF:
  ; XREF IN: 0xFFF723AB(Code_Near_Jump), 0xFFF723C7(Code_Near_Jump)
  FFF723CF  4708              cmp     sp, r8
  FFF723D1  210C              bne.b   loc_FFF723DD  ; XREF OUT: 0xFFF723DD:loc_FFF723DD
  FFF723D3  EF81              mov.l   r8, r1
  FFF723D5  3991FC            bsr.w   sub_FFF72066  ; XREF OUT: 0xFFF72066:sub_FFF72066
  FFF723D8  6107              cmp     #0, r7
  FFF723DA  1B                bne.s   loc_FFF723DD  ; XREF OUT: 0xFFF723DD:loc_FFF723DD
  FFF723DB  EF17              mov.l   r1, r7
loc_FFF723DD:
  ; XREF IN: 0xFFF723D1(Code_Near_Jump), 0xFFF723DA(Code_Near_Jump)
  FFF723DD  EF71              mov.l   r7, r1
  FFF723DF  3F6D0C            rtsd    #30h, r6-r13
