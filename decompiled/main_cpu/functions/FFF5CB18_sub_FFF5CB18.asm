; ============================================================================
; Function: sub_FFF5CB18
; Address:  0xFFF5CB18 - 0xFFF5CBFC (size=228 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1183E (sub_FFF1178D) [Code_Near_Call]
;   <- 0xFFF668C7 (sub_FFF667B6) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5CD2A (sub_FFF5CD2A) [Code_Near_Call]
;   -> 0xFFF5CD8B (sub_FFF5CD8B) [Code_Near_Call]
; ============================================================================

sub_FFF5CB18:
  ; XREF IN: 0xFFF1183E(Code_Near_Call), 0xFFF668C7(Code_Near_Call)
  FFF5CB18  6E6C              pushm   r6-r12
  FFF5CB1A  9C05              mov.w   arg_0[sp], r5
  FFF5CB1C  EF4A              mov.l   r4, r10
  FFF5CB1E  EF3F              mov.l   r3, r15
  FFF5CB20  EF2C              mov.l   r2, r12
  FFF5CB22  EF1B              mov.l   r1, r11
  FFF5CB24  6105              cmp     #0, r5
  FFF5CB26  3AC300            beq.w   loc_FFF5CBE9  ; XREF OUT: 0xFFF5CBE9:loc_FFF5CBE9
  FFF5CB29  58F3              movu.b  [r15], r3
  FFF5CB2B  7553FF            cmp     #-1, r3
  FFF5CB2E  3ABB00            beq.w   loc_FFF5CBE9  ; XREF OUT: 0xFFF5CBE9:loc_FFF5CBE9
  FFF5CB31  58A4              movu.b  [r10], r4
  FFF5CB33  7554FF            cmp     #-1, r4
  FFF5CB36  3AB300            beq.w   loc_FFF5CBE9  ; XREF OUT: 0xFFF5CBE9:loc_FFF5CBE9
  FFF5CB39  49A501            add     1[r10], r5
  FFF5CB3C  7259A005          add     #5A0h, r5, r9
  FFF5CB40  5F99              movu.w  r9, r9
  FFF5CB42  EF95              mov.l   r9, r5
  FFF5CB44  FD74853C          div     #3Ch, r5 ; '<'
  FFF5CB48  4B45              add     r4, r5
  FFF5CB4A  5F58              movu.w  r5, r8
  FFF5CB4C  59F702            movu.b  2[r15], r7
  FFF5CB4F  59F201            movu.b  1[r15], r2
  FFF5CB52  755818            cmp     #18h, r8
  FFF5CB55  2807              bge.b   loc_FFF5CB5C  ; XREF OUT: 0xFFF5CB5C:loc_FFF5CB5C
  FFF5CB57  FB66FF            mov.l   #-1, r6
  FFF5CB5A  2E12              bra.b   loc_FFF5CB6C  ; XREF OUT: 0xFFF5CB6C:loc_FFF5CB6C
loc_FFF5CB5C:
  ; XREF IN: 0xFFF5CB55(Code_Near_Jump)
  FFF5CB5C  755830            cmp     #30h, r8 ; '0'
  FFF5CB5F  2808              bge.b   loc_FFF5CB67  ; XREF OUT: 0xFFF5CB67:loc_FFF5CB67
  FFF5CB61  6606              mov.l   #0, r6
  FFF5CB63  7188E8            add     #-18h, r8, r8
  FFF5CB66  0E                bra.s   loc_FFF5CB6C  ; XREF OUT: 0xFFF5CB6C:loc_FFF5CB6C
loc_FFF5CB67:
  ; XREF IN: 0xFFF5CB5F(Code_Near_Jump)
  FFF5CB67  6616              mov.l   #1, r6
  FFF5CB69  7188D0            add     #-30h, r8, r8
loc_FFF5CB6C:
  ; XREF IN: 0xFFF5CB5A(Code_Near_Jump), 0xFFF5CB66(Code_Near_Jump)
  FFF5CB6C  EF95              mov.l   r9, r5
  FFF5CB6E  FD74853C          div     #3Ch, r5 ; '<'
  FFF5CB72  75153C            mul     #3Ch, r5 ; '<'
  FFF5CB75  EF71              mov.l   r7, r1
  FFF5CB77  4359              sub     r5, r9
  FFF5CB79  39B101            bsr.w   sub_FFF5CD2A  ; XREF OUT: 0xFFF5CD2A:sub_FFF5CD2A
  FFF5CB7C  4B61              add     r6, r1
  FFF5CB7E  5F16              movu.w  r1, r6
  FFF5CB80  6116              cmp     #1, r6
  FFF5CB82  2818              bge.b   loc_FFF5CB9A  ; XREF OUT: 0xFFF5CB9A:loc_FFF5CB9A
  FFF5CB84  717463            add     #63h, r7, r4 ; 'c'
  FFF5CB87  EF45              mov.l   r4, r5
  FFF5CB89  FD748564          div     #64h, r5 ; 'd'
  FFF5CB8D  751564            mul     #64h, r5 ; 'd'
  FFF5CB90  FF0754            sub     r5, r4, r7
  FFF5CB93  66C4              mov.l   #0Ch, r4
  FFF5CB95  75411F            mov.l   #1Fh, r1
  FFF5CB98  2E3D              bra.b   loc_FFF5CBD5  ; XREF OUT: 0xFFF5CBD5:loc_FFF5CBD5
loc_FFF5CB9A:
  ; XREF IN: 0xFFF5CB82(Code_Near_Jump)
  FFF5CB9A  75431F            mov.l   #1Fh, r3
  FFF5CB9D  66C2              mov.l   #0Ch, r2
  FFF5CB9F  EF71              mov.l   r7, r1
  FFF5CBA1  398901            bsr.w   sub_FFF5CD2A  ; XREF OUT: 0xFFF5CD2A:sub_FFF5CD2A
  FFF5CBA4  4761              cmp     r6, r1
  FFF5CBA6  2217              bgeu.b  loc_FFF5CBBD  ; XREF OUT: 0xFFF5CBBD:loc_FFF5CBBD
  FFF5CBA8  717401            add     #1, r7, r4
  FFF5CBAB  EF45              mov.l   r4, r5
  FFF5CBAD  FD748564          div     #64h, r5 ; 'd'
  FFF5CBB1  751564            mul     #64h, r5 ; 'd'
  FFF5CBB4  FF0754            sub     r5, r4, r7
  FFF5CBB7  6614              mov.l   #1, r4
  FFF5CBB9  EF41              mov.l   r4, r1
  FFF5CBBB  2E1A              bra.b   loc_FFF5CBD5  ; XREF OUT: 0xFFF5CBD5:loc_FFF5CBD5
loc_FFF5CBBD:
  ; XREF IN: 0xFFF5CBA6(Code_Near_Jump)
  FFF5CBBD  EF71              mov.l   r7, r1
  FFF5CBBF  EF62              mov.l   r6, r2
  FFF5CBC1  39CA01            bsr.w   sub_FFF5CD8B  ; XREF OUT: 0xFFF5CD8B:sub_FFF5CD8B
  FFF5CBC4  EF15              mov.l   r1, r5
  FFF5CBC6  FD748564          div     #64h, r5 ; 'd'
  FFF5CBCA  751564            mul     #64h, r5 ; 'd'
  FFF5CBCD  EF14              mov.l   r1, r4
  FFF5CBCF  4351              sub     r5, r1
  FFF5CBD1  FD748464          div     #64h, r4 ; 'd'
loc_FFF5CBD5:
  ; XREF IN: 0xFFF5CB98(Code_Near_Jump), 0xFFF5CBBB(Code_Near_Jump)
  FFF5CBD5  C5AC0202          mov.b   2[r10], 2[r12]
  FFF5CBD9  C7C901            mov.b   r9, 1[r12]
  FFF5CBDC  C3C8              mov.b   r8, [r12]
  FFF5CBDE  C3B1              mov.b   r1, [r11]
  FFF5CBE0  C7B401            mov.b   r4, 1[r11]
  FFF5CBE3  C7B702            mov.b   r7, 2[r11]
  FFF5CBE6  3F6C07            rtsd    #1Ch, r6-r12
loc_FFF5CBE9:
  ; XREF IN: 0xFFF5CB26(Code_Near_Jump), 0xFFF5CB2E(Code_Near_Jump), 0xFFF5CB36(Code_Near_Jump)
  FFF5CBE9  6633              mov.l   #3, r3
  FFF5CBEB  EFB1              mov.l   r11, r1
  FFF5CBED  EFF2              mov.l   r15, r2
  FFF5CBEF  7F8F              smovf
  FFF5CBF1  6633              mov.l   #3, r3
  FFF5CBF3  EFC1              mov.l   r12, r1
  FFF5CBF5  EFA2              mov.l   r10, r2
  FFF5CBF7  7F8F              smovf
  FFF5CBF9  3F6C07            rtsd    #1Ch, r6-r12
