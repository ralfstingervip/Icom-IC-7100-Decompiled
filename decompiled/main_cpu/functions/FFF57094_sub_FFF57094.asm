; ============================================================================
; Function: sub_FFF57094
; Address:  0xFFF57094 - 0xFFF570FC (size=104 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4D891 (sub_FFF4D838) [Code_Near_Call]
;   <- 0xFFF572F8 (sub_FFF572B9) [Code_Near_Call]
;   <- 0xFFF5731D (sub_FFF572B9) [Code_Near_Call]
;   <- 0xFFF5733C (sub_FFF572B9) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
;   -> 0xFFF58C82 (sub_FFF58C82) [Code_Near_Call]
;   -> 0xFFF58D4D (sub_FFF58D4D) [Code_Near_Call]
;   -> 0xFFF58F53 (sub_FFF58F53) [Code_Near_Call]
;   -> 0xFFF1ADA0 (sub_FFF1ADA0) [Code_Near_Call]
; ============================================================================

sub_FFF57094:
  ; XREF IN: 0xFFF4D891(Code_Near_Call), 0xFFF572F8(Code_Near_Call), 0xFFF5731D(Code_Near_Call), 0xFFF5733C(Code_Near_Call)
  FFF57094  6E6D              pushm   r6-r13
  FFF57096  EF3B              mov.l   r3, r11
  FFF57098  EF2C              mov.l   r2, r12
  FFF5709A  EF19              mov.l   r1, r9
  FFF5709C  EF46              mov.l   r4, r6
  FFF5709E  590724            movu.b  arg_0[sp], r7
  FFF570A1  590D25            movu.b  arg_1[sp], r13
  FFF570A4  05AF1B00          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF570A8  660A              mov.l   #0, r10
  FFF570AA  6101              cmp     #0, r1
  FFF570AC  204B              beq.b   loc_FFF570F7  ; XREF OUT: 0xFFF570F7:loc_FFF570F7
  FFF570AE  7118FF            add     #-1, r1, r8
  FFF570B1  5B66              movu.b  r6, r6
loc_FFF570B3:
  ; XREF IN: 0xFFF570F5(Code_Near_Jump)
  FFF570B3  610D              cmp     #0, r13
  FFF570B5  210C              bne.b   loc_FFF570C1  ; XREF OUT: 0xFFF570C1:loc_FFF570C1
  FFF570B7  5C91              movu.w  [r9], r1
  FFF570B9  05C91B00          bsr.a   sub_FFF58C82  ; XREF OUT: 0xFFF58C82:sub_FFF58C82
  FFF570BD  6101              cmp     #0, r1
  FFF570BF  2025              beq.b   loc_FFF570E4  ; XREF OUT: 0xFFF570E4:loc_FFF570E4
loc_FFF570C1:
  ; XREF IN: 0xFFF570B5(Code_Near_Jump)
  FFF570C1  5C91              movu.w  [r9], r1
  FFF570C3  058A1C00          bsr.a   sub_FFF58D4D  ; XREF OUT: 0xFFF58D4D:sub_FFF58D4D
  FFF570C7  6101              cmp     #0, r1
  FFF570C9  201B              beq.b   loc_FFF570E4  ; XREF OUT: 0xFFF570E4:loc_FFF570E4
  FFF570CB  5C91              movu.w  [r9], r1
  FFF570CD  05861E00          bsr.a   sub_FFF58F53  ; XREF OUT: 0xFFF58F53:sub_FFF58F53
  FFF570D1  6107              cmp     #0, r7
  FFF570D3  15                beq.s   loc_FFF570D8  ; XREF OUT: 0xFFF570D8:loc_FFF570D8
  FFF570D4  44B1              cmp     [r11], r1
  FFF570D6  210E              bne.b   loc_FFF570E4  ; XREF OUT: 0xFFF570E4:loc_FFF570E4
loc_FFF570D8:
  ; XREF IN: 0xFFF570D3(Code_Near_Jump)
  FFF570D8  5C91              movu.w  [r9], r1
  FFF570DA  661A              mov.l   #1, r10
  FFF570DC  05771E00          bsr.a   sub_FFF58F53  ; XREF OUT: 0xFFF58F53:sub_FFF58F53
  FFF570E0  C3B1              mov.b   r1, [r11]
  FFF570E2  2E15              bra.b   loc_FFF570F7  ; XREF OUT: 0xFFF570F7:loc_FFF570F7
loc_FFF570E4:
  ; XREF IN: 0xFFF570BF(Code_Near_Jump), 0xFFF570C9(Code_Near_Jump), 0xFFF570D6(Code_Near_Jump)
  FFF570E4  5C91              movu.w  [r9], r1
  FFF570E6  6602              mov.l   #0, r2
  FFF570E8  5F83              movu.w  r8, r3
  FFF570EA  EF64              mov.l   r6, r4
  FFF570EC  05B43CFC          bsr.a   sub_FFF1ADA0  ; XREF OUT: 0xFFF1ADA0:sub_FFF1ADA0
  FFF570F0  D391              mov.w   r1, [r9]
  FFF570F2  06C4C1            cmp     [r12].uw, r1
  FFF570F5  21BE              bne.b   loc_FFF570B3  ; XREF OUT: 0xFFF570B3:loc_FFF570B3
loc_FFF570F7:
  ; XREF IN: 0xFFF570AC(Code_Near_Jump), 0xFFF570E2(Code_Near_Jump)
  FFF570F7  EFA1              mov.l   r10, r1
  FFF570F9  3F6D08            rtsd    #20h, r6-r13
