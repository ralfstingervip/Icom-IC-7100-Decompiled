; ============================================================================
; Function: sub_FFF7271A
; Address:  0xFFF7271A - 0xFFF72771 (size=87 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF7279D (sub_FFF72771) [Code_Near_Call]
;   <- 0xFFF727FE (sub_FFF727D7) [Code_Near_Call]
;   <- 0xFFF72CE3 (sub_FFF72CBC) [Code_Near_Call]
;   <- 0xFFF7304C (sub_FFF7302B) [Code_Near_Call]
;   <- 0xFFF756C1 (sub_FFF7563D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF72615 (sub_FFF72615) [Code_Near_Call]
; ============================================================================

sub_FFF7271A:
  ; XREF IN: 0xFFF7279D(Code_Near_Call), 0xFFF727FE(Code_Near_Call), 0xFFF72CE3(Code_Near_Call), 0xFFF7304C(Code_Near_Call), 0xFFF756C1(Code_Near_Call)
  FFF7271A  6E68              pushm   r6-r8
  FFF7271C  A915              mov.l   10h[r1], r5
  FFF7271E  EF38              mov.l   r3, r8
  FFF72720  EF26              mov.l   r2, r6
  FFF72722  EF17              mov.l   r1, r7
  FFF72724  7DF5              btst    #1Fh, r5
  FFF72726  213D              bne.b   loc_FFF72763  ; XREF OUT: 0xFFF72763:loc_FFF72763
  FFF72728  6106              cmp     #0, r6
  FFF7272A  2036              beq.b   loc_FFF72760  ; XREF OUT: 0xFFF72760:loc_FFF72760
  FFF7272C  F882FFFFFF7F      mov.l   #7FFFFFFFh, [r8]
  FFF72732  AAF4              mov.l   28h[r7], r4
  FFF72734  4764              cmp     r6, r4
  FFF72736  240A              bgtu.b  loc_FFF72740  ; XREF OUT: 0xFFF72740:loc_FFF72740
  FFF72738  AAFD              mov.l   2Ch[r7], r5
  FFF7273A  4B45              add     r4, r5
  FFF7273C  4756              cmp     r5, r6
  FFF7273E  2317              bltu.b  loc_FFF72755  ; XREF OUT: 0xFFF72755:loc_FFF72755
loc_FFF72740:
  ; XREF IN: 0xFFF72736(Code_Near_Jump)
  FFF72740  EF71              mov.l   r7, r1
  FFF72742  EF62              mov.l   r6, r2
  FFF72744  39D1FE            bsr.w   sub_FFF72615  ; XREF OUT: 0xFFF72615:sub_FFF72615
  FFF72747  6101              cmp     #0, r1
  FFF72749  2125              bne.b   loc_FFF7276E  ; XREF OUT: 0xFFF7276E:loc_FFF7276E
  FFF7274B  AAF4              mov.l   28h[r7], r4
  FFF7274D  AAFD              mov.l   2Ch[r7], r5
  FFF7274F  4B45              add     r4, r5
  FFF72751  4756              cmp     r5, r6
  FFF72753  2210              bgeu.b  loc_FFF72763  ; XREF OUT: 0xFFF72763:loc_FFF72763
loc_FFF72755:
  ; XREF IN: 0xFFF7273E(Code_Near_Jump)
  FFF72755  AB75              mov.l   30h[r7], r5
  FFF72757  4346              sub     r4, r6
  FFF72759  6C26              shll    #2, r6
  FFF7275B  4B65              add     r6, r5
  FFF7275D  E058              mov.l   [r5], [r8]
  FFF7275F  0A                bra.s   loc_FFF72769  ; XREF OUT: 0xFFF72769:loc_FFF72769
loc_FFF72760:
  ; XREF IN: 0xFFF7272A(Code_Near_Jump)
  FFF72760  E385              mov.l   r5, [r8]
  FFF72762  0F                bra.s   loc_FFF72769  ; XREF OUT: 0xFFF72769:loc_FFF72769
loc_FFF72763:
  ; XREF IN: 0xFFF72726(Code_Near_Jump), 0xFFF72753(Code_Near_Jump)
  FFF72763  F882FFFFFF7F      mov.l   #7FFFFFFFh, [r8]
loc_FFF72769:
  ; XREF IN: 0xFFF7275F(Code_Near_Jump), 0xFFF72762(Code_Near_Jump)
  FFF72769  6601              mov.l   #0, r1
  FFF7276B  3F6803            rtsd    #0Ch, r6-r8
loc_FFF7276E:
  ; XREF IN: 0xFFF72749(Code_Near_Jump)
  FFF7276E  3F6803            rtsd    #0Ch, r6-r8
