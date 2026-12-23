; ============================================================================
; Function: sub_FFF77733
; Address:  0xFFF77733 - 0xFFF7788A (size=343 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF741A6 (sub_FFF74196) [Code_Near_Call]
;   <- 0xFFF744AE (sub_FFF7420A) [Code_Near_Call]
;   <- 0xFFF74D78 (sub_FFF74BA4) [Code_Near_Call]
;   <- 0xFFF757E3 (sub_FFF7572D) [Code_Near_Call]
;   <- 0xFFF7743C (sub_FFF7742C) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF76EA5 (sub_FFF76EA5) [Code_Near_Call]
;   -> 0xFFF773E7 (sub_FFF773E7) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
; ============================================================================

sub_FFF77733:
  ; XREF IN: 0xFFF741A6(Code_Near_Call), 0xFFF744AE(Code_Near_Call), 0xFFF74D78(Code_Near_Call), 0xFFF757E3(Code_Near_Call), 0xFFF7743C(Code_Near_Call)
  FFF77733  6E6D              pushm   r6-r13
  FFF77735  6080              sub     #8, sp
  FFF77737  E304              mov.l   r4, 8+var_8[sp]
  FFF77739  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF7773F  FB52F87EF8FF      mov.l   #unk_FFF87EF8, r5  ; XREF OUT: 0xFFF87EF8:unk_FFF87EF8
  FFF77745  EC4C              mov.l   [r4], r12
  FFF77747  A9D4              mov.l   18h[r5], r4
  FFF77749  EDC710            mov.l   40h[r12], r7
  FFF7774C  6014              sub     #1, r4
  FFF7774E  5324              and     r2, r4
  FFF77750  6C24              shll    #2, r4
  FFF77752  4B47              add     r4, r7
  FFF77754  EF38              mov.l   r3, r8
  FFF77756  EF2A              mov.l   r2, r10
  FFF77758  EF19              mov.l   r1, r9
  FFF7775A  EC1D              mov.l   [r1], r13
  FFF7775C  3E0100            mov.l   #0, 8+var_4[sp]
  FFF7775F  711B7C            add     #7Ch, r1, r11 ; '|'
loc_FFF77762:
  ; XREF IN: 0xFFF77796(Code_Near_Jump)
  FFF77762  EC76              mov.l   [r7], r6
  FFF77764  2E36              bra.b   loc_FFF7779A  ; XREF OUT: 0xFFF7779A:loc_FFF7779A
loc_FFF77766:
  ; XREF IN: 0xFFF7779C(Code_Near_Jump)
  FFF77766  06856D03          cmp     0Ch[r6].l, r13
  FFF7776A  212E              bne.b   loc_FFF77798  ; XREF OUT: 0xFFF77798:loc_FFF77798
  FFF7776C  A963              mov.l   10h[r6], r3
  FFF7776E  47A3              cmp     r10, r3
  FFF77770  2128              bne.b   loc_FFF77798  ; XREF OUT: 0xFFF77798:loc_FFF77798
  FFF77772  B86A              movu.w  2[r6], r2
  FFF77774  7C02              btst    #0, r2
  FFF77776  11                beq.s   loc_FFF7777F  ; XREF OUT: 0xFFF7777F:loc_FFF7777F
  FFF77777  78F2              bset    #0Fh, r2
  FFF77779  906A              mov.w   r2, 2[r6]
  FFF7777B  EF61              mov.l   r6, r1
  FFF7777D  2E16              bra.b   loc_FFF77793  ; XREF OUT: 0xFFF77793:loc_FFF77793
loc_FFF7777F:
  ; XREF IN: 0xFFF77776(Code_Near_Jump)
  FFF7777F  5D9402            movu.w  4[r9], r4
  FFF77782  7CB4              btst    #0Bh, r4
  FFF77784  2079              beq.b   loc_FFF777FD  ; XREF OUT: 0xFFF777FD:loc_FFF777FD
  FFF77786  0685931F          cmp     7Ch[r9].l, r3
  FFF7778A  2173              bne.b   loc_FFF777FD  ; XREF OUT: 0xFFF777FD:loc_FFF777FD
  FFF7778C  78F4              bset    #0Fh, r4
  FFF7778E  D79402            mov.w   r4, 4[r9]
  FFF77791  EFB1              mov.l   r11, r1
loc_FFF77793:
  ; XREF IN: 0xFFF7777D(Code_Near_Jump)
  FFF77793  3912F7            bsr.w   sub_FFF76EA5  ; XREF OUT: 0xFFF76EA5:sub_FFF76EA5
  FFF77796  2ECC              bra.b   loc_FFF77762  ; XREF OUT: 0xFFF77762:loc_FFF77762
loc_FFF77798:
  ; XREF IN: 0xFFF7776A(Code_Near_Jump), 0xFFF77770(Code_Near_Jump)
  FFF77798  AC6E              mov.l   44h[r6], r6
loc_FFF7779A:
  ; XREF IN: 0xFFF77764(Code_Near_Jump)
  FFF7779A  6106              cmp     #0, r6
  FFF7779C  21CA              bne.b   loc_FFF77766  ; XREF OUT: 0xFFF77766:loc_FFF77766
  FFF7779E  FB16FF            mov.l   #-1, r1
  FFF777A1  A009              mov.l   r1, 8+var_4[sp]
  FFF777A3  6108              cmp     #0, r8
  FFF777A5  3ADD00            beq.w   loc_FFF77882  ; XREF OUT: 0xFFF77882:loc_FFF77882
  FFF777A8  EDC606            mov.l   18h[r12], r6
  FFF777AB  2E0F              bra.b   loc_FFF777BA  ; XREF OUT: 0xFFF777BA:loc_FFF777BA
loc_FFF777AD:
  ; XREF IN: 0xFFF777BC(Code_Near_Jump)
  FFF777AD  A8E5              mov.l   8[r6], r5
  FFF777AF  6105              cmp     #0, r5
  FFF777B1  2A07              bgt.b   loc_FFF777B8  ; XREF OUT: 0xFFF777B8:loc_FFF777B8
  FFF777B3  B86D              movu.w  2[r6], r5
  FFF777B5  7C05              btst    #0, r5
  FFF777B7  17                beq.s   loc_FFF777BE  ; XREF OUT: 0xFFF777BE:loc_FFF777BE
loc_FFF777B8:
  ; XREF IN: 0xFFF777B1(Code_Near_Jump)
  FFF777B8  AC66              mov.l   40h[r6], r6
loc_FFF777BA:
  ; XREF IN: 0xFFF777AB(Code_Near_Jump)
  FFF777BA  6106              cmp     #0, r6
  FFF777BC  21F1              bne.b   loc_FFF777AD  ; XREF OUT: 0xFFF777AD:loc_FFF777AD
loc_FFF777BE:
  ; XREF IN: 0xFFF777B7(Code_Near_Jump)
  FFF777BE  6106              cmp     #0, r6
  FFF777C0  3AC200            beq.w   loc_FFF77882  ; XREF OUT: 0xFFF77882:loc_FFF77882
  FFF777C3  A8ED              mov.l   0Ch[r6], r5
  FFF777C5  6105              cmp     #0, r5
  FFF777C7  291D              blt.b   loc_FFF777E4  ; XREF OUT: 0xFFF777E4:loc_FFF777E4
  FFF777C9  3E6201            mov.l   #1, 8[r6]
  FFF777CC  EF61              mov.l   r6, r1
  FFF777CE  3919FC            bsr.w   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF777D1  AB6C              mov.l   34h[r6], r4
  FFF777D3  6603              mov.l   #0, r3
  FFF777D5  A945              mov.l   10h[r4], r5
  FFF777D7  EF32              mov.l   r3, r2
  FFF777D9  A954              mov.l   10h[r5], r4
  FFF777DB  EF61              mov.l   r6, r1
  FFF777DD  7F14              jsr     r4
  FFF777DF  EF61              mov.l   r6, r1
  FFF777E1  393AFC            bsr.w   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
loc_FFF777E4:
  ; XREF IN: 0xFFF777C7(Code_Near_Jump)
  FFF777E4  6605              mov.l   #0, r5
  FFF777E6  906D              mov.w   r5, 2[r6]
  FFF777E8  E76D03            mov.l   r13, 0Ch[r6]
  FFF777EB  E76A04            mov.l   r10, 10h[r6]
  FFF777EE  A0E5              mov.l   r5, 8[r6]
  FFF777F0  A2ED              mov.l   r5, 2Ch[r6]
  FFF777F2  A2E5              mov.l   r5, 28h[r6]
  FFF777F4  A3E5              mov.l   r5, 38h[r6]
  FFF777F6  A365              mov.l   r5, 30h[r6]
  FFF777F8  E7690D            mov.l   r9, 34h[r6]
  FFF777FB  B86A              movu.w  2[r6], r2
loc_FFF777FD:
  ; XREF IN: 0xFFF77784(Code_Near_Jump), 0xFFF7778A(Code_Near_Jump)
  FFF777FD  7802              bset    #0, r2
  FFF777FF  906A              mov.w   r2, 2[r6]
  FFF77801  ACED              mov.l   4Ch[r6], r5
  FFF77803  6105              cmp     #0, r5
  FFF77805  201F              beq.b   loc_FFF77824  ; XREF OUT: 0xFFF77824:loc_FFF77824
  FFF77807  AC6C              mov.l   44h[r6], r4
  FFF77809  ACE5              mov.l   48h[r6], r5
  FFF7780B  6104              cmp     #0, r4
  FFF7780D  17                beq.s   loc_FFF77814  ; XREF OUT: 0xFFF77814:loc_FFF77814
  FFF7780E  A4C5              mov.l   r5, 48h[r4]
  FFF77810  AC6C              mov.l   44h[r6], r4
  FFF77812  ACE5              mov.l   48h[r6], r5
loc_FFF77814:
  ; XREF IN: 0xFFF7780D(Code_Near_Jump)
  FFF77814  6105              cmp     #0, r5
  FFF77816  14                beq.s   loc_FFF7781A  ; XREF OUT: 0xFFF7781A:loc_FFF7781A
  FFF77817  A45C              mov.l   r4, 44h[r5]
  FFF77819  0D                bra.s   loc_FFF7781E  ; XREF OUT: 0xFFF7781E:loc_FFF7781E
loc_FFF7781A:
  ; XREF IN: 0xFFF77816(Code_Near_Jump)
  FFF7781A  ACED              mov.l   4Ch[r6], r5
  FFF7781C  E354              mov.l   r4, [r5]
loc_FFF7781E:
  ; XREF IN: 0xFFF77819(Code_Near_Jump)
  FFF7781E  3EE100            mov.l   #0, 44h[r6]
  FFF77821  3EE200            mov.l   #0, 48h[r6]
loc_FFF77824:
  ; XREF IN: 0xFFF77805(Code_Near_Jump)
  FFF77824  A4EF              mov.l   r7, 4Ch[r6]
  FFF77826  3EE200            mov.l   #0, 48h[r6]
  FFF77829  E47611            mov.l   [r7], 44h[r6]
  FFF7782C  E376              mov.l   r6, [r7]
  FFF7782E  AC6D              mov.l   44h[r6], r5
  FFF77830  6105              cmp     #0, r5
  FFF77832  13                beq.s   loc_FFF77835  ; XREF OUT: 0xFFF77835:loc_FFF77835
  FFF77833  A4D6              mov.l   r6, 48h[r5]
loc_FFF77835:
  ; XREF IN: 0xFFF77832(Code_Near_Jump)
  FFF77835  ABED              mov.l   3Ch[r6], r5
  FFF77837  AC64              mov.l   40h[r6], r4
  FFF77839  6105              cmp     #0, r5
  FFF7783B  14                beq.s   loc_FFF7783F  ; XREF OUT: 0xFFF7783F:loc_FFF7783F
  FFF7783C  A454              mov.l   r4, 40h[r5]
  FFF7783E  0C                bra.s   loc_FFF77842  ; XREF OUT: 0xFFF77842:loc_FFF77842
loc_FFF7783F:
  ; XREF IN: 0xFFF7783B(Code_Near_Jump)
  FFF7783F  E7C406            mov.l   r4, 18h[r12]
loc_FFF77842:
  ; XREF IN: 0xFFF7783E(Code_Near_Jump)
  FFF77842  AC65              mov.l   40h[r6], r5
  FFF77844  ABEC              mov.l   3Ch[r6], r4
  FFF77846  6105              cmp     #0, r5
  FFF77848  14                beq.s   loc_FFF7784C  ; XREF OUT: 0xFFF7784C:loc_FFF7784C
  FFF77849  A3DC              mov.l   r4, 3Ch[r5]
  FFF7784B  0C                bra.s   loc_FFF7784F  ; XREF OUT: 0xFFF7784F:loc_FFF7784F
loc_FFF7784C:
  ; XREF IN: 0xFFF77848(Code_Near_Jump)
  FFF7784C  E7C405            mov.l   r4, 14h[r12]
loc_FFF7784F:
  ; XREF IN: 0xFFF7784B(Code_Near_Jump)
  FFF7784F  6605              mov.l   #0, r5
  FFF77851  A3ED              mov.l   r5, 3Ch[r6]
  FFF77853  A465              mov.l   r5, 40h[r6]
  FFF77855  E5C6050F          mov.l   14h[r12], 3Ch[r6]
  FFF77859  E7C605            mov.l   r6, 14h[r12]
  FFF7785C  ABED              mov.l   3Ch[r6], r5
  FFF7785E  6105              cmp     #0, r5
  FFF77860  14                beq.s   loc_FFF77864  ; XREF OUT: 0xFFF77864:loc_FFF77864
  FFF77861  A456              mov.l   r6, 40h[r5]
  FFF77863  0C                bra.s   loc_FFF77867  ; XREF OUT: 0xFFF77867:loc_FFF77867
loc_FFF77864:
  ; XREF IN: 0xFFF77860(Code_Near_Jump)
  FFF77864  E7C606            mov.l   r6, 18h[r12]
loc_FFF77867:
  ; XREF IN: 0xFFF77863(Code_Near_Jump)
  FFF77867  A8E4              mov.l   8[r6], r4
  FFF77869  714501            add     #1, r4, r5
  FFF7786C  A0E5              mov.l   r5, 8[r6]
  FFF7786E  6104              cmp     #0, r4
  FFF77870  19                bne.s   loc_FFF77879  ; XREF OUT: 0xFFF77879:loc_FFF77879
  FFF77871  ED9503            mov.l   0Ch[r9], r5
  FFF77874  6215              add     #1, r5
  FFF77876  E79503            mov.l   r5, 0Ch[r9]
loc_FFF77879:
  ; XREF IN: 0xFFF77870(Code_Near_Jump)
  FFF77879  EC05              mov.l   8+var_8[sp], r5
  FFF7787B  A809              mov.l   8+var_4[sp], r1
  FFF7787D  E356              mov.l   r6, [r5]
  FFF7787F  3F6D0A            rtsd    #28h, r6-r13 ; '('
loc_FFF77882:
  ; XREF IN: 0xFFF777A5(Code_Near_Jump), 0xFFF777C0(Code_Near_Jump)
  FFF77882  EC05              mov.l   8+var_8[sp], r5
  FFF77884  F85600            mov.l   #0, [r5]
  FFF77887  3F6D0A            rtsd    #28h, r6-r13
