; ============================================================================
; Function: sub_FFF29417
; Address:  0xFFF29417 - 0xFFF29487 (size=112 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF292C4 (sub_FFF2927C) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF2935B (sub_FFF2935B) [Code_Near_Call]
;   -> 0xFFF29624 (sub_FFF29624) [Code_Near_Call]
;   -> 0xFFF29644 (sub_FFF29644) [Code_Near_Call]
;   -> 0xFFF0E540 (sub_FFF0E540) [Code_Near_Call]
; ============================================================================

sub_FFF29417:
  ; XREF IN: 0xFFF292C4(Code_Near_Call)
  FFF29417  6E68              pushm   r6-r8
  FFF29419  720078FF          add     #-88h, sp, sp
  FFF2941D  E301              mov.l   r1, 88h+var_88[sp]
  FFF2941F  393CFF            bsr.w   sub_FFF2935B  ; XREF OUT: 0xFFF2935B:sub_FFF2935B
  FFF29422  EF16              mov.l   r1, r6
  FFF29424  EC01              mov.l   88h+var_88[sp], r1
  FFF29426  710704            add     #88h+var_84, sp, r7
  FFF29429  39FB01            bsr.w   sub_FFF29624  ; XREF OUT: 0xFFF29624:sub_FFF29624
  FFF2942C  F50501            btst    #5, 88h+var_87[sp].b
  FFF2942F  FCDB52            scgeu.l r5
  FFF29432  6040              sub     #4, sp
  FFF29434  8085              mov.b   r5, 8Ch+var_8A[sp]
  FFF29436  FB52E450F8FF      mov.l   #byte_FFF850E4, r5; BE32 data -> 0xFFF84B1C  ; XREF OUT: 0xFFF850E4:byte_FFF850E4
  FFF2943C  FE6151            mov.l   [r1, r5], r1
  FFF2943F  F50104            btst    #1, 8Ch+var_88[sp].b
  FFF29442  FCD10201          scgeu.b 8Ch+var_8B[sp]
  FFF29446  C306              mov.b   r6, 8Ch+var_8C[sp]
  FFF29448  F50105            btst    #1, 8Ch+var_87[sp].b
  FFF2944B  FCDB40            sceq.l  r4
  FFF2944E  F50704            btst    #7, 8Ch+var_88[sp].b
  FFF29451  FCDB32            scgeu.l r3
  FFF29454  EF72              mov.l   r7, r2
  FFF29456  39EE01            bsr.w   sub_FFF29644  ; XREF OUT: 0xFFF29644:sub_FFF29644
  FFF29459  6240              add     #4, sp
  FFF2945B  EF18              mov.l   r1, r8
loc_FFF2945D:
  ; XREF IN: 0xFFF2947D(Code_Near_Jump)
  FFF2945D  EC71              mov.l   [r7], r1
  FFF2945F  05E150FE          bsr.a   sub_FFF0E540  ; XREF OUT: 0xFFF0E540:sub_FFF0E540
  FFF29463  EF16              mov.l   r1, r6
  FFF29465  7C71              btst    #7, r1
  FFF29467  2118              bne.b   loc_FFF2947F  ; XREF OUT: 0xFFF2947F:loc_FFF2947F
  FFF29469  6247              add     #4, r7
  FFF2946B  EC71              mov.l   [r7], r1
  FFF2946D  05D350FE          bsr.a   sub_FFF0E540  ; XREF OUT: 0xFFF0E540:sub_FFF0E540
  FFF29471  4761              cmp     r6, r1
  FFF29473  210C              bne.b   loc_FFF2947F  ; XREF OUT: 0xFFF2947F:loc_FFF2947F
  FFF29475  6018              sub     #1, r8
  FFF29477  5B88              movu.b  r8, r8
  FFF29479  6247              add     #4, r7
  FFF2947B  6108              cmp     #0, r8
  FFF2947D  21E0              bne.b   loc_FFF2945D  ; XREF OUT: 0xFFF2945D:loc_FFF2945D
loc_FFF2947F:
  ; XREF IN: 0xFFF29467(Code_Near_Jump), 0xFFF29473(Code_Near_Jump)
  FFF2947F  6108              cmp     #0, r8
  FFF29481  FCDB11            scne.l  r1
  FFF29484  3F6825            rtsd    #94h, r6-r8
