; ============================================================================
; Function: sub_FFF565B0
; Address:  0xFFF565B0 - 0xFFF5665B (size=171 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1F48F (sub_FFF1F479) [Code_Near_Call]
;   <- 0xFFF3C7E4 (sub_FFF3C7D0) [Code_Near_Call]
;   <- 0xFFF3C8CB (sub_FFF3C8B7) [Code_Near_Call]
;   <- 0xFFF56761 (sub_FFF56755) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF4D373 (sub_FFF4D373) [Code_Near_Call]
;   -> 0xFFF56E9A (sub_FFF56E9A) [Code_Near_Call]
;   -> 0xFFF56AAE (sub_FFF56AAE) [Code_Near_Call]
;   -> 0xFFF56E5D (sub_FFF56E5D) [Code_Near_Call]
;   -> 0xFFF56F36 (sub_FFF56F36) [Code_Near_Call]
;   -> 0xFFF4F71E (sub_FFF4F71E) [Code_Near_Call]
;   -> 0xFFF4F7D5 (sub_FFF4F7D5) [Code_Near_Call]
;   -> 0xFFF56DD3 (sub_FFF56DD3) [Code_Near_Call]
;   -> 0xFFF5683D (sub_FFF5683D) [Code_Near_Call]
; ============================================================================

sub_FFF565B0:
  ; XREF IN: 0xFFF1F48F(Code_Near_Call), 0xFFF3C7E4(Code_Near_Call), 0xFFF3C8CB(Code_Near_Call), 0xFFF56761(Code_Near_Call)
  FFF565B0  6E67              pushm   r6-r7
  FFF565B2  6080              sub     #8, sp
  FFF565B4  FB72C4420000      mov.l   #byte_42C4, r7  ; XREF OUT: 0x000042C4:byte_42C4
  FFF565BA  C371              mov.b   r1, [r7]
  FFF565BC  05B76DFF          bsr.a   sub_FFF4D373  ; XREF OUT: 0xFFF4D373:sub_FFF4D373
  FFF565C0  C7716E            mov.b   r1, 6Eh[r7]
  FFF565C3  39D708            bsr.w   sub_FFF56E9A  ; XREF OUT: 0xFFF56E9A:sub_FFF56E9A
  FFF565C6  59746E            movu.b  6Eh[r7], r4
  FFF565C9  6606              mov.l   #0, r6
  FFF565CB  6124              cmp     #2, r4
  FFF565CD  2307              bltu.b  loc_FFF565D4  ; XREF OUT: 0xFFF565D4:loc_FFF565D4
  FFF565CF  6214              add     #1, r4
  FFF565D1  C7746E            mov.b   r4, 6Eh[r7]
loc_FFF565D4:
  ; XREF IN: 0xFFF565CD(Code_Near_Jump)
  FFF565D4  6601              mov.l   #0, r1
  FFF565D6  2E12              bra.b   loc_FFF565E8  ; XREF OUT: 0xFFF565E8:loc_FFF565E8
loc_FFF565D8:
  ; XREF IN: 0xFFF565F2(Code_Near_Jump)
  FFF565D8  39D604            bsr.w   sub_FFF56AAE  ; XREF OUT: 0xFFF56AAE:sub_FFF56AAE
  FFF565DB  6101              cmp     #0, r1
  FFF565DD  1E                bne.s   loc_FFF565E3  ; XREF OUT: 0xFFF565E3:loc_FFF565E3
  FFF565DE  59726E            movu.b  6Eh[r7], r2
  FFF565E1  2E13              bra.b   loc_FFF565F4  ; XREF OUT: 0xFFF565F4:loc_FFF565F4
loc_FFF565E3:
  ; XREF IN: 0xFFF565DD(Code_Near_Jump)
  FFF565E3  59716D            movu.b  6Dh[r7], r1
  FFF565E6  6211              add     #1, r1
loc_FFF565E8:
  ; XREF IN: 0xFFF565D6(Code_Near_Jump)
  FFF565E8  59726E            movu.b  6Eh[r7], r2
  FFF565EB  C7716D            mov.b   r1, 6Dh[r7]
  FFF565EE  5B11              movu.b  r1, r1
  FFF565F0  4721              cmp     r2, r1
  FFF565F2  2BE6              ble.b   loc_FFF565D8  ; XREF OUT: 0xFFF565D8:loc_FFF565D8
loc_FFF565F4:
  ; XREF IN: 0xFFF565E1(Code_Near_Jump)
  FFF565F4  6102              cmp     #0, r2
  FFF565F6  205E              beq.b   loc_FFF56654  ; XREF OUT: 0xFFF56654:loc_FFF56654
  FFF565F8  59716D            movu.b  6Dh[r7], r1
  FFF565FB  4721              cmp     r2, r1
  FFF565FD  2A57              bgt.b   loc_FFF56654  ; XREF OUT: 0xFFF56654:loc_FFF56654
  FFF565FF  395E08            bsr.w   sub_FFF56E5D  ; XREF OUT: 0xFFF56E5D:sub_FFF56E5D
  FFF56602  6611              mov.l   #1, r1
  FFF56604  39AA04            bsr.w   sub_FFF56AAE  ; XREF OUT: 0xFFF56AAE:sub_FFF56AAE
  FFF56607  6101              cmp     #0, r1
  FFF56609  210C              bne.b   loc_FFF56615  ; XREF OUT: 0xFFF56615:loc_FFF56615
  FFF5660B  F9747101          mov.b   #1, 71h[r7]
  FFF5660F  EF01              mov.l   sp, r1
  FFF56611  6602              mov.l   #0, r2
  FFF56613  2E12              bra.b   loc_FFF56625  ; XREF OUT: 0xFFF56625:loc_FFF56625
loc_FFF56615:
  ; XREF IN: 0xFFF56609(Code_Near_Jump)
  FFF56615  6631              mov.l   #3, r1
  FFF56617  399704            bsr.w   sub_FFF56AAE  ; XREF OUT: 0xFFF56AAE:sub_FFF56AAE
  FFF5661A  6101              cmp     #0, r1
  FFF5661C  2113              bne.b   loc_FFF5662F  ; XREF OUT: 0xFFF5662F:loc_FFF5662F
  FFF5661E  6612              mov.l   #1, r2
  FFF56620  C77271            mov.b   r2, 71h[r7]
  FFF56623  EF01              mov.l   sp, r1
loc_FFF56625:
  ; XREF IN: 0xFFF56613(Code_Near_Jump)
  FFF56625  391109            bsr.w   sub_FFF56F36  ; XREF OUT: 0xFFF56F36:sub_FFF56F36
  FFF56628  EF01              mov.l   sp, r1
  FFF5662A  05F490FF          bsr.a   sub_FFF4F71E  ; XREF OUT: 0xFFF4F71E:sub_FFF4F71E
  FFF5662E  0D                bra.s   loc_FFF56633  ; XREF OUT: 0xFFF56633:loc_FFF56633
loc_FFF5662F:
  ; XREF IN: 0xFFF5661C(Code_Near_Jump)
  FFF5662F  F9747100          mov.b   #0, 71h[r7]
loc_FFF56633:
  ; XREF IN: 0xFFF5662E(Code_Near_Jump)
  FFF56633  F97939FFFF        mov.w   #-1, 72h[r7]
  FFF56638  059D91FF          bsr.a   sub_FFF4F7D5  ; XREF OUT: 0xFFF4F7D5:sub_FFF4F7D5
  FFF5663C  59726D            movu.b  6Dh[r7], r2
  FFF5663F  FB12C5420000      mov.l   #byte_42C5, r1  ; XREF OUT: 0x000042C5:byte_42C5
  FFF56645  398E07            bsr.w   sub_FFF56DD3  ; XREF OUT: 0xFFF56DD3:sub_FFF56DD3
  FFF56648  39F501            bsr.w   sub_FFF5683D  ; XREF OUT: 0xFFF5683D:sub_FFF5683D
  FFF5664B  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF56651  F054              bset    #4, [r5].b
  FFF56653  0B                bra.s   loc_FFF56656  ; XREF OUT: 0xFFF56656:loc_FFF56656
loc_FFF56654:
  ; XREF IN: 0xFFF565F6(Code_Near_Jump), 0xFFF565FD(Code_Near_Jump)
  FFF56654  6616              mov.l   #1, r6
loc_FFF56656:
  ; XREF IN: 0xFFF56653(Code_Near_Jump)
  FFF56656  EF61              mov.l   r6, r1
  FFF56658  3F6704            rtsd    #10h, r6-r7
