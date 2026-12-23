; ============================================================================
; Function: sub_FFF1D575
; Address:  0xFFF1D575 - 0xFFF1D5ED (size=120 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1B644 (sub_FFF1B612) [Code_Near_Call]
;   <- 0xFFF1B8D9 (sub_FFF1B771) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF1D575:
  ; XREF IN: 0xFFF1B644(Code_Near_Call), 0xFFF1B8D9(Code_Near_Call)
  FFF1D575  6E69              pushm   r6-r9
  FFF1D577  7100D0            add     #-30h, sp, sp
  FFF1D57A  FB224AE3F9FF      mov.l   #unk_FFF9E34A, r2  ; XREF OUT: 0xFFF9E34A:unk_FFF9E34A
  FFF1D580  EF01              mov.l   sp, r1
  FFF1D582  754310            mov.l   #10h, r3
  FFF1D585  FB9298B4F9FF      mov.l   #unk_FFF9B498, r9  ; XREF OUT: 0xFFF9B498:unk_FFF9B498
  FFF1D58B  6608              mov.l   #0, r8
  FFF1D58D  7F8F              smovf
  FFF1D58F  7381F0FB01        add     #1FBF0h, r8, r1
  FFF1D594  710210            add     #30h+var_20, sp, r2
  FFF1D597  4381              sub     r8, r1
  FFF1D599  754310            mov.l   #10h, r3
  FFF1D59C  0512A0FF          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF1D5A0  6627              mov.l   #2, r7
  FFF1D5A2  EF06              mov.l   sp, r6
loc_FFF1D5A4:
  ; XREF IN: 0xFFF1D5CC(Code_Near_Jump)
  FFF1D5A4  710120            add     #30h+var_10, sp, r1
  FFF1D5A7  754310            mov.l   #10h, r3
  FFF1D5AA  EF92              mov.l   r9, r2
  FFF1D5AC  7F8F              smovf
  FFF1D5AE  EC62              mov.l   [r6], r2
  FFF1D5B0  B163              movu.b  4[r6], r3
  FFF1D5B2  710120            add     #30h+var_10, sp, r1
  FFF1D5B5  7F8F              smovf
  FFF1D5B7  754310            mov.l   #10h, r3
  FFF1D5BA  710120            add     #30h+var_10, sp, r1
  FFF1D5BD  710210            add     #30h+var_20, sp, r2
  FFF1D5C0  053BE005          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF1D5C4  6101              cmp     #0, r1
  FFF1D5C6  2022              beq.b   loc_FFF1D5E8  ; XREF OUT: 0xFFF1D5E8:loc_FFF1D5E8
  FFF1D5C8  6286              add     #8, r6
  FFF1D5CA  6017              sub     #1, r7
  FFF1D5CC  21D8              bne.b   loc_FFF1D5A4  ; XREF OUT: 0xFFF1D5A4:loc_FFF1D5A4
  FFF1D5CE  710210            add     #30h+var_20, sp, r2
  FFF1D5D1  EF91              mov.l   r9, r1
  FFF1D5D3  754310            mov.l   #10h, r3
  FFF1D5D6  0525E005          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF1D5DA  6101              cmp     #0, r1
  FFF1D5DC  2806              bge.b   loc_FFF1D5E2  ; XREF OUT: 0xFFF1D5E2:loc_FFF1D5E2
  FFF1D5DE  FB86FF            mov.l   #-1, r8
  FFF1D5E1  0F                bra.s   loc_FFF1D5E8  ; XREF OUT: 0xFFF1D5E8:loc_FFF1D5E8
loc_FFF1D5E2:
  ; XREF IN: 0xFFF1D5DC(Code_Near_Jump)
  FFF1D5E2  6101              cmp     #0, r1
  FFF1D5E4  2B04              ble.b   loc_FFF1D5E8  ; XREF OUT: 0xFFF1D5E8:loc_FFF1D5E8
  FFF1D5E6  6618              mov.l   #1, r8
loc_FFF1D5E8:
  ; XREF IN: 0xFFF1D5C6(Code_Near_Jump), 0xFFF1D5E1(Code_Near_Jump), 0xFFF1D5E4(Code_Near_Jump)
  FFF1D5E8  EF81              mov.l   r8, r1
  FFF1D5EA  3F6910            rtsd    #40h, r6-r9
