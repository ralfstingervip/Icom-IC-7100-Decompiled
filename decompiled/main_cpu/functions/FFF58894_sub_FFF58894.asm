; ============================================================================
; Function: sub_FFF58894
; Address:  0xFFF58894 - 0xFFF58904 (size=112 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5861B (sub_FFF58610) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5AE91 (sub_FFF5AE91) [Code_Near_Call]
;   -> 0xFFF5AE35 (sub_FFF5AE35) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF58894:
  ; XREF IN: 0xFFF5861B(Code_Near_Call)
  FFF58894  6E6C              pushm   r6-r12
  FFF58896  6080              sub     #8, sp
  FFF58898  EF1B              mov.l   r1, r11
  FFF5889A  B11E              movu.b  5[r1], r6
  FFF5889C  6601              mov.l   #0, r1
  FFF5889E  EF28              mov.l   r2, r8
  FFF588A0  754AFF            mov.l   #-1, r10
  FFF588A3  05EE2500          bsr.a   sub_FFF5AE91  ; XREF OUT: 0xFFF5AE91:sub_FFF5AE91
  FFF588A7  EFA9              mov.l   r10, r9
  FFF588A9  711C00            add     #0, r1, r12
  FFF588AC  2053              beq.b   loc_FFF588FF  ; XREF OUT: 0xFFF588FF:loc_FFF588FF
  FFF588AE  6607              mov.l   #0, r7
  FFF588B0  5B88              movu.b  r8, r8
  FFF588B2  2E39              bra.b   loc_FFF588EB  ; XREF OUT: 0xFFF588EB:loc_FFF588EB
loc_FFF588B4:
  ; XREF IN: 0xFFF588EF(Code_Near_Jump)
  FFF588B4  EF72              mov.l   r7, r2
  FFF588B6  EF01              mov.l   sp, r1
  FFF588B8  057D2500          bsr.a   sub_FFF5AE35  ; XREF OUT: 0xFFF5AE35:sub_FFF5AE35
  FFF588BC  450605            cmp     8+var_3[sp], r6
  FFF588BF  212A              bne.b   loc_FFF588E9  ; XREF OUT: 0xFFF588E9:loc_FFF588E9
  FFF588C1  6673              mov.l   #7, r3
  FFF588C3  EFB1              mov.l   r11, r1
  FFF588C5  EF02              mov.l   sp, r2
  FFF588C7  05342D02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF588CB  6101              cmp     #0, r1
  FFF588CD  211C              bne.b   loc_FFF588E9  ; XREF OUT: 0xFFF588E9:loc_FFF588E9
  FFF588CF  59B507            movu.b  7[r11], r5
  FFF588D2  B18C              movu.b  8+var_1[sp], r4
  FFF588D4  4745              cmp     r4, r5
  FFF588D6  1D                bne.s   loc_FFF588DB  ; XREF OUT: 0xFFF588DB:loc_FFF588DB
  FFF588D7  EF79              mov.l   r7, r9
  FFF588D9  2E18              bra.b   loc_FFF588F1  ; XREF OUT: 0xFFF588F1:loc_FFF588F1
loc_FFF588DB:
  ; XREF IN: 0xFFF588D6(Code_Near_Jump)
  FFF588DB  6108              cmp     #0, r8
  FFF588DD  210C              bne.b   loc_FFF588E9  ; XREF OUT: 0xFFF588E9:loc_FFF588E9
  FFF588DF  755520            cmp     #20h, r5 ; ' '
  FFF588E2  17                beq.s   loc_FFF588E9  ; XREF OUT: 0xFFF588E9:loc_FFF588E9
  FFF588E3  755420            cmp     #20h, r4 ; ' '
  FFF588E6  1B                bne.s   loc_FFF588E9  ; XREF OUT: 0xFFF588E9:loc_FFF588E9
  FFF588E7  EF7A              mov.l   r7, r10
loc_FFF588E9:
  ; XREF IN: 0xFFF588BF(Code_Near_Jump), 0xFFF588CD(Code_Near_Jump), 0xFFF588DD(Code_Near_Jump), 0xFFF588E2(Code_Near_Jump), 0xFFF588E6(Code_Near_Jump)
  FFF588E9  6217              add     #1, r7
loc_FFF588EB:
  ; XREF IN: 0xFFF588B2(Code_Near_Jump)
  FFF588EB  5B77              movu.b  r7, r7
  FFF588ED  47C7              cmp     r12, r7
  FFF588EF  29C5              blt.b   loc_FFF588B4  ; XREF OUT: 0xFFF588B4:loc_FFF588B4
loc_FFF588F1:
  ; XREF IN: 0xFFF588D9(Code_Near_Jump)
  FFF588F1  5B99              movu.b  r9, r9
  FFF588F3  7559FF            cmp     #-1, r9
  FFF588F6  19                bne.s   loc_FFF588FF  ; XREF OUT: 0xFFF588FF:loc_FFF588FF
  FFF588F7  5BAA              movu.b  r10, r10
  FFF588F9  755AFF            cmp     #-1, r10
  FFF588FC  13                beq.s   loc_FFF588FF  ; XREF OUT: 0xFFF588FF:loc_FFF588FF
  FFF588FD  EFA9              mov.l   r10, r9
loc_FFF588FF:
  ; XREF IN: 0xFFF588AC(Code_Near_Jump), 0xFFF588F6(Code_Near_Jump), 0xFFF588FC(Code_Near_Jump)
  FFF588FF  5B91              movu.b  r9, r1
  FFF58901  3F6C09            rtsd    #24h, r6-r12
