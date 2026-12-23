; ============================================================================
; Function: sub_FFF3C6FB
; Address:  0xFFF3C6FB - 0xFFF3C762 (size=103 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF4FA11 (sub_FFF4FA11) [Code_Near_Call]
;   -> 0xFFF4FA47 (sub_FFF4FA47) [Code_Near_Call]
; ============================================================================

sub_FFF3C6FB:
  ; XREF IN: 0xFFF86B54(Data_Offset)
  FFF3C6FB  6E67              pushm   r6-r7
  FFF3C6FD  6080              sub     #8, sp
  FFF3C6FF  EF17              mov.l   r1, r7
  FFF3C701  05332200          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF3C705  050D2300          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF3C709  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF3C70F  5A45B105          movu.b  5B1h[r4], r5
  FFF3C713  6606              mov.l   #0, r6
  FFF3C715  6105              cmp     #0, r5
  FFF3C717  2141              bne.b   loc_FFF3C758  ; XREF OUT: 0xFFF3C758:loc_FFF3C758
  FFF3C719  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF3C71F  B14D              movu.b  5[r4], r5
  FFF3C721  FD74C506          tst     #6, r5
  FFF3C725  2033              beq.b   loc_FFF3C758  ; XREF OUT: 0xFFF3C758:loc_FFF3C758
  FFF3C727  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3C72D  F456              btst    #6, [r5].b
  FFF3C72F  2129              bne.b   loc_FFF3C758  ; XREF OUT: 0xFFF3C758:loc_FFF3C758
  FFF3C731  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3C737  F457              btst    #7, [r5].b
  FFF3C739  211F              bne.b   loc_FFF3C758  ; XREF OUT: 0xFFF3C758:loc_FFF3C758
  FFF3C73B  05D63201          bsr.a   sub_FFF4FA11  ; XREF OUT: 0xFFF4FA11:sub_FFF4FA11
  FFF3C73F  E301              mov.l   r1, 8+var_8[sp]
  FFF3C741  05063301          bsr.a   sub_FFF4FA47  ; XREF OUT: 0xFFF4FA47:sub_FFF4FA47
  FFF3C745  5805              movu.b  8+var_8[sp], r5
  FFF3C747  A009              mov.l   r1, 8+var_4[sp]
  FFF3C749  6105              cmp     #0, r5
  FFF3C74B  17                beq.s   loc_FFF3C752  ; XREF OUT: 0xFFF3C752:loc_FFF3C752
  FFF3C74C  B105              movu.b  8+var_4[sp], r5
  FFF3C74E  6105              cmp     #0, r5
  FFF3C750  210D              bne.b   loc_FFF3C75D  ; XREF OUT: 0xFFF3C75D:loc_FFF3C75D
loc_FFF3C752:
  ; XREF IN: 0xFFF3C74B(Code_Near_Jump)
  FFF3C752  F87400            mov.b   #0, [r7]
  FFF3C755  6616              mov.l   #1, r6
  FFF3C757  0E                bra.s   loc_FFF3C75D  ; XREF OUT: 0xFFF3C75D:loc_FFF3C75D
loc_FFF3C758:
  ; XREF IN: 0xFFF3C717(Code_Near_Jump), 0xFFF3C725(Code_Near_Jump), 0xFFF3C72F(Code_Near_Jump), 0xFFF3C739(Code_Near_Jump)
  FFF3C758  6616              mov.l   #1, r6
  FFF3C75A  F87402            mov.b   #2, [r7]
loc_FFF3C75D:
  ; XREF IN: 0xFFF3C750(Code_Near_Jump), 0xFFF3C757(Code_Near_Jump)
  FFF3C75D  EF61              mov.l   r6, r1
  FFF3C75F  3F6704            rtsd    #10h, r6-r7
