; ============================================================================
; Function: sub_FFF29487
; Address:  0xFFF29487 - 0xFFF29517 (size=144 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF292BA (sub_FFF2927C) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF2935B (sub_FFF2935B) [Code_Near_Call]
;   -> 0xFFF2975F (sub_FFF2975F) [Code_Near_Call]
;   -> 0xFFF29901 (sub_FFF29901) [Code_Near_Call]
;   -> 0xFFF0E548 (sub_FFF0E548) [Code_Near_Call]
;   -> 0xFFF29536 (sub_FFF29536) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9C0E8: '\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t'
; ============================================================================

sub_FFF29487:
  ; XREF IN: 0xFFF292BA(Code_Near_Call)
  FFF29487  6E67              pushm   r6-r7
  FFF29489  720078FF          add     #-88h, sp, sp
  FFF2948D  E301              mov.l   r1, 88h+var_88[sp]
  FFF2948F  39CCFE            bsr.w   sub_FFF2935B  ; XREF OUT: 0xFFF2935B:sub_FFF2935B
  FFF29492  F406              btst    #6, [sp].b
  FFF29494  FCDB52            scgeu.l r5
  FFF29497  715400            add     #0, r5, r4
  FFF2949A  1C                bne.s   loc_FFF2949E  ; XREF OUT: 0xFFF2949E:loc_FFF2949E
  FFF2949B  6635              mov.l   #3, r5
  FFF2949D  0D                bra.s   loc_FFF294A2  ; XREF OUT: 0xFFF294A2:loc_FFF294A2
loc_FFF2949E:
  ; XREF IN: 0xFFF2949A(Code_Near_Jump)
  FFF2949E  B00D              movu.b  88h+var_87[sp], r5
  FFF294A0  6865              shlr    #6, r5
loc_FFF294A2:
  ; XREF IN: 0xFFF2949D(Code_Near_Jump)
  FFF294A2  710704            add     #88h+var_84, sp, r7
  FFF294A5  6040              sub     #4, sp
  FFF294A7  B102              movu.b  8Ch+var_88[sp], r2
  FFF294A9  6C44              shll    #4, r4
  FFF294AB  6DA2              shll    #1Ah, r2
  FFF294AD  69C2              shlr    #1Ch, r2
  FFF294AF  4B24              add     r2, r4
  FFF294B1  800D              mov.b   r5, 8Ch+var_8B[sp]
  FFF294B3  C301              mov.b   r1, 8Ch+var_8C[sp]
  FFF294B5  FB12E8C0F9FF      mov.l   #asc_FFF9C0E8, r1; "\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t\t"  ; XREF OUT: 0xFFF9C0E8:asc_FFF9C0E8
  FFF294BB  5B44              movu.b  r4, r4
  FFF294BD  FEC415            movu.b  [r4, r1], r5
  FFF294C0  FBE21051F8FF      mov.l   #byte_FFF85110, r14; BE32 data -> 0xFFF84B64  ; XREF OUT: 0xFFF85110:byte_FFF85110
  FFF294C6  F50105            btst    #1, 8Ch+var_87[sp].b
  FFF294C9  FCDBF0            sceq.l  r15
  FFF294CC  FE65E1            mov.l   [r5, r14], r1
  FFF294CF  F50704            btst    #7, 8Ch+var_88[sp].b
  FFF294D2  FCDB32            scgeu.l r3
  FFF294D5  EF72              mov.l   r7, r2
  FFF294D7  EFF4              mov.l   r15, r4
  FFF294D9  398602            bsr.w   sub_FFF2975F  ; XREF OUT: 0xFFF2975F:sub_FFF2975F
  FFF294DC  6240              add     #4, sp
  FFF294DE  EF71              mov.l   r7, r1
  FFF294E0  392104            bsr.w   sub_FFF29901  ; XREF OUT: 0xFFF29901:sub_FFF29901
  FFF294E3  EC71              mov.l   [r7], r1
loc_FFF294E5:
  ; XREF IN: 0xFFF29506(Code_Near_Jump)
  FFF294E5  6602              mov.l   #0, r2
  FFF294E7  056150FE          bsr.a   sub_FFF0E548  ; XREF OUT: 0xFFF0E548:sub_FFF0E548
  FFF294EB  EF16              mov.l   r1, r6
  FFF294ED  7C71              btst    #7, r1
  FFF294EF  211A              bne.b   loc_FFF29509  ; XREF OUT: 0xFFF29509:loc_FFF29509
  FFF294F1  6247              add     #4, r7
  FFF294F3  EC71              mov.l   [r7], r1
  FFF294F5  6602              mov.l   #0, r2
  FFF294F7  055150FE          bsr.a   sub_FFF0E548  ; XREF OUT: 0xFFF0E548:sub_FFF0E548
  FFF294FB  4761              cmp     r6, r1
  FFF294FD  210C              bne.b   loc_FFF29509  ; XREF OUT: 0xFFF29509:loc_FFF29509
  FFF294FF  6247              add     #4, r7
  FFF29501  EC71              mov.l   [r7], r1
  FFF29503  7501FF            cmp     #-1, r1
  FFF29506  21DF              bne.b   loc_FFF294E5  ; XREF OUT: 0xFFF294E5:loc_FFF294E5
  FFF29508  0B                bra.s   loc_FFF2950B  ; XREF OUT: 0xFFF2950B:loc_FFF2950B
loc_FFF29509:
  ; XREF IN: 0xFFF294EF(Code_Near_Jump), 0xFFF294FD(Code_Near_Jump)
  FFF29509  EC71              mov.l   [r7], r1
loc_FFF2950B:
  ; XREF IN: 0xFFF29508(Code_Near_Jump)
  FFF2950B  7501FF            cmp     #-1, r1
  FFF2950E  16                beq.s   loc_FFF29514  ; XREF OUT: 0xFFF29514:loc_FFF29514
  FFF2950F  6601              mov.l   #0, r1
  FFF29511  392500            bsr.w   sub_FFF29536  ; XREF OUT: 0xFFF29536:sub_FFF29536
loc_FFF29514:
  ; XREF IN: 0xFFF2950E(Code_Near_Jump)
  FFF29514  3F6724            rtsd    #90h, r6-r7
