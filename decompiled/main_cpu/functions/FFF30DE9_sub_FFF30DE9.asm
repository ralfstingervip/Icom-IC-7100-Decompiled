; ============================================================================
; Function: sub_FFF30DE9
; Address:  0xFFF30DE9 - 0xFFF30F0D (size=292 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2CE4A (sub_FFF2CE24) [Code_Near_Call]
;   <- 0xFFF3B9FA (sub_FFF3B9FA) [Code_Near_Jump]
; Callees (12):
;   -> 0xFFF5BBC8 (sub_FFF5BBC8) [Code_Near_Call]
;   -> 0xFFF56576 (sub_FFF56576) [Code_Near_Call]
;   -> 0xFFF5BB70 (sub_FFF5BB70) [Code_Near_Call]
;   -> 0xFFF5BB46 (sub_FFF5BB46) [Code_Near_Call]
;   -> 0xFFF56582 (sub_FFF56582) [Code_Near_Call]
;   -> 0xFFF5BBD1 (sub_FFF5BBD1) [Code_Near_Call]
;   -> 0xFFF548F6 (sub_FFF548F6) [Code_Near_Call]
;   -> 0xFFF54CBF (sub_FFF54CBF) [Code_Near_Call]
;   -> 0xFFF54920 (sub_FFF54920) [Code_Near_Call]
;   -> 0xFFF5498B (sub_FFF5498B) [Code_Near_Call]
;   -> 0xFFF5BBBF (sub_FFF5BBBF) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
; ============================================================================

sub_FFF30DE9:
  ; XREF IN: 0xFFF2CE4A(Code_Near_Call), 0xFFF3B9FA(Code_Near_Jump)
  FFF30DE9  6E69              pushm   r6-r9
  FFF30DEB  7100D8            add     #-28h, sp, sp
  FFF30DEE  FB7267B10000      mov.l   #byte_B167, r7  ; XREF OUT: 0x0000B167:byte_B167
  FFF30DF4  EF71              mov.l   r7, r1
  FFF30DF6  754310            mov.l   #10h, r3
  FFF30DF9  754220            mov.l   #20h, r2 ; ' '
  FFF30DFC  7F88              sstr.b
  FFF30DFE  FB8277B10000      mov.l   #byte_B177, r8  ; XREF OUT: 0x0000B177:byte_B177
  FFF30E04  EF81              mov.l   r8, r1
  FFF30E06  FB226BC9F9FF      mov.l   #unk_FFF9C96B, r2  ; XREF OUT: 0xFFF9C96B:unk_FFF9C96B
  FFF30E0C  6633              mov.l   #3, r3
  FFF30E0E  7F8F              smovf
  FFF30E10  FB927AB10000      mov.l   #byte_B17A, r9  ; XREF OUT: 0x0000B17A:byte_B17A
  FFF30E16  EF91              mov.l   r9, r1
  FFF30E18  FB226BC9F9FF      mov.l   #unk_FFF9C96B, r2  ; XREF OUT: 0xFFF9C96B:unk_FFF9C96B
  FFF30E1E  6633              mov.l   #3, r3
  FFF30E20  7F8F              smovf
  FFF30E22  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF30E28  59452E            movu.b  2Eh[r4], r5
  FFF30E2B  6125              cmp     #2, r5
  FFF30E2D  11                beq.s   loc_FFF30E36  ; XREF OUT: 0xFFF30E36:loc_FFF30E36
  FFF30E2E  6135              cmp     #3, r5
  FFF30E30  3A8200            beq.w   loc_FFF30EB2  ; XREF OUT: 0xFFF30EB2:loc_FFF30EB2
  FFF30E33  38CB00            bra.w   loc_FFF30EFE  ; XREF OUT: 0xFFF30EFE:loc_FFF30EFE
loc_FFF30E36:
  ; XREF IN: 0xFFF30E2D(Code_Near_Jump)
  FFF30E36  0592AD02          bsr.a   sub_FFF5BBC8  ; XREF OUT: 0xFFF5BBC8:sub_FFF5BBC8
  FFF30E3A  EF16              mov.l   r1, r6
  FFF30E3C  EF02              mov.l   sp, r2
  FFF30E3E  710104            add     #28h+var_24, sp, r1
  FFF30E41  05355702          bsr.a   sub_FFF56576  ; XREF OUT: 0xFFF56576:sub_FFF56576
  FFF30E45  6106              cmp     #0, r6
  FFF30E47  201F              beq.b   loc_FFF30E66  ; XREF OUT: 0xFFF30E66:loc_FFF30E66
  FFF30E49  B101              movu.b  28h+var_24[sp], r1
  FFF30E4B  0525AD02          bsr.a   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF30E4F  4401              cmp     28h+var_28[sp], r1
  FFF30E51  2A15              bgt.b   loc_FFF30E66  ; XREF OUT: 0xFFF30E66:loc_FFF30E66
  FFF30E53  6101              cmp     #0, r1
  FFF30E55  1F                bne.s   loc_FFF30E5C  ; XREF OUT: 0xFFF30E5C:loc_FFF30E5C
  FFF30E56  05F0AC02          bsr.a   sub_FFF5BB46  ; XREF OUT: 0xFFF5BB46:sub_FFF5BB46
  FFF30E5A  8101              mov.b   r1, 28h+var_24[sp]
loc_FFF30E5C:
  ; XREF IN: 0xFFF30E55(Code_Near_Jump)
  FFF30E5C  6602              mov.l   #0, r2
  FFF30E5E  B101              movu.b  28h+var_24[sp], r1
  FFF30E60  C302              mov.b   r2, 28h+var_28[sp]
  FFF30E62  05205702          bsr.a   sub_FFF56582  ; XREF OUT: 0xFFF56582:sub_FFF56582
loc_FFF30E66:
  ; XREF IN: 0xFFF30E47(Code_Near_Jump), 0xFFF30E51(Code_Near_Jump)
  FFF30E66  B102              movu.b  28h+var_24[sp], r2
  FFF30E68  7552FF            cmp     #-1, r2
  FFF30E6B  203D              beq.b   loc_FFF30EA8  ; XREF OUT: 0xFFF30EA8:loc_FFF30EA8
  FFF30E6D  5803              movu.b  28h+var_28[sp], r3
  FFF30E6F  7553FF            cmp     #-1, r3
  FFF30E72  2036              beq.b   loc_FFF30EA8  ; XREF OUT: 0xFFF30EA8:loc_FFF30EA8
  FFF30E74  710108            add     #28h+var_20, sp, r1
  FFF30E77  055AAD02          bsr.a   sub_FFF5BBD1  ; XREF OUT: 0xFFF5BBD1:sub_FFF5BBD1
  FFF30E7B  EF71              mov.l   r7, r1
  FFF30E7D  710216            add     #28h+var_12, sp, r2
  FFF30E80  754310            mov.l   #10h, r3
  FFF30E83  7F8F              smovf
  FFF30E85  EF81              mov.l   r8, r1
  FFF30E87  710210            add     #28h+var_18, sp, r2
  FFF30E8A  6633              mov.l   #3, r3
  FFF30E8C  7F8F              smovf
  FFF30E8E  EF91              mov.l   r9, r1
  FFF30E90  710213            add     #28h+var_15, sp, r2
  FFF30E93  6633              mov.l   #3, r3
  FFF30E95  7F8F              smovf
  FFF30E97  71020C            add     #28h+var_1C, sp, r2
  FFF30E9A  710108            add     #28h+var_20, sp, r1
  FFF30E9D  05593A02          bsr.a   sub_FFF548F6  ; XREF OUT: 0xFFF548F6:sub_FFF548F6
  FFF30EA1  6611              mov.l   #1, r1
  FFF30EA3  051C3E02          bsr.a   sub_FFF54CBF  ; XREF OUT: 0xFFF54CBF:sub_FFF54CBF
  FFF30EA7  0D                bra.s   loc_FFF30EAC  ; XREF OUT: 0xFFF30EAC:loc_FFF30EAC
loc_FFF30EA8:
  ; XREF IN: 0xFFF30E6B(Code_Near_Jump), 0xFFF30E72(Code_Near_Jump)
  FFF30EA8  05783A02          bsr.a   sub_FFF54920  ; XREF OUT: 0xFFF54920:sub_FFF54920
loc_FFF30EAC:
  ; XREF IN: 0xFFF30EA7(Code_Near_Jump)
  FFF30EAC  05DF3A02          bsr.a   sub_FFF5498B  ; XREF OUT: 0xFFF5498B:sub_FFF5498B
  FFF30EB0  2E54              bra.b   loc_FFF30F04  ; XREF OUT: 0xFFF30F04:loc_FFF30F04
loc_FFF30EB2:
  ; XREF IN: 0xFFF30E30(Code_Near_Jump)
  FFF30EB2  FBF289D10000      mov.l   #byte_D189, r15  ; XREF OUT: 0x0000D189:byte_D189
  FFF30EB8  58F5              movu.b  [r15], r5
  FFF30EBA  6125              cmp     #2, r5
  FFF30EBC  2115              bne.b   loc_FFF30ED1  ; XREF OUT: 0xFFF30ED1:loc_FFF30ED1
  FFF30EBE  59F401            movu.b  1[r15], r4
  FFF30EC1  6114              cmp     #1, r4
  FFF30EC3  2B3B              ble.b   loc_FFF30EFE  ; XREF OUT: 0xFFF30EFE:loc_FFF30EFE
  FFF30EC5  6014              sub     #1, r4
  FFF30EC7  EF71              mov.l   r7, r1
  FFF30EC9  5B42              movu.b  r4, r2
  FFF30ECB  05F4AC02          bsr.a   sub_FFF5BBBF  ; XREF OUT: 0xFFF5BBBF:sub_FFF5BBBF
  FFF30ECF  2E2F              bra.b   loc_FFF30EFE  ; XREF OUT: 0xFFF30EFE:loc_FFF30EFE
loc_FFF30ED1:
  ; XREF IN: 0xFFF30EBC(Code_Near_Jump)
  FFF30ED1  6135              cmp     #3, r5
  FFF30ED3  212B              bne.b   loc_FFF30EFE  ; XREF OUT: 0xFFF30EFE:loc_FFF30EFE
  FFF30ED5  59F302            movu.b  2[r15], r3
  FFF30ED8  59F201            movu.b  1[r15], r2
  FFF30EDB  710108            add     #28h+var_20, sp, r1
  FFF30EDE  05F3AC02          bsr.a   sub_FFF5BBD1  ; XREF OUT: 0xFFF5BBD1:sub_FFF5BBD1
  FFF30EE2  EF71              mov.l   r7, r1
  FFF30EE4  710216            add     #28h+var_12, sp, r2
  FFF30EE7  754310            mov.l   #10h, r3
  FFF30EEA  7F8F              smovf
  FFF30EEC  EF81              mov.l   r8, r1
  FFF30EEE  710210            add     #28h+var_18, sp, r2
  FFF30EF1  6633              mov.l   #3, r3
  FFF30EF3  7F8F              smovf
  FFF30EF5  EF91              mov.l   r9, r1
  FFF30EF7  710213            add     #28h+var_15, sp, r2
  FFF30EFA  6633              mov.l   #3, r3
  FFF30EFC  7F8F              smovf
loc_FFF30EFE:
  ; XREF IN: 0xFFF30E33(Code_Near_Jump), 0xFFF30EC3(Code_Near_Jump), 0xFFF30ECF(Code_Near_Jump), 0xFFF30ED3(Code_Near_Jump)
  FFF30EFE  6601              mov.l   #0, r1
  FFF30F00  05BF3D02          bsr.a   sub_FFF54CBF  ; XREF OUT: 0xFFF54CBF:sub_FFF54CBF
loc_FFF30F04:
  ; XREF IN: 0xFFF30EB0(Code_Near_Jump)
  FFF30F04  6601              mov.l   #0, r1
  FFF30F06  055378FF          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF30F0A  3F690E            rtsd    #38h, r6-r9
