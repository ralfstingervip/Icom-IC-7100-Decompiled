; ============================================================================
; Function: sub_FFF754AE
; Address:  0xFFF754AE - 0xFFF755A8 (size=250 bytes, chunks=1)
; Callees (6):
;   -> 0xFFF773E7 (sub_FFF773E7) [Code_Near_Call]
;   -> 0xFFF7420A (sub_FFF7420A) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
;   -> 0xFFF74EB4 (sub_FFF74EB4) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
;   -> 0xFFF75337 (sub_FFF75337) [Code_Near_Call]
; ============================================================================

sub_FFF754AE:
  ; XREF IN: 0xFFF87DF4(Data_Offset)
  FFF754AE  6E6A              pushm   r6-r10
  FFF754B0  710090            add     #-70h, sp, sp
  FFF754B3  EF1A              mov.l   r1, r10
  FFF754B5  EF21              mov.l   r2, r1
  FFF754B7  EF49              mov.l   r4, r9
  FFF754B9  EF37              mov.l   r3, r7
  FFF754BB  EF28              mov.l   r2, r8
  FFF754BD  052A1F00          bsr.a   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF754C1  ED8502            mov.l   8[r8], r5
  FFF754C4  EF01              mov.l   sp, r1
  FFF754C6  6215              add     #1, r5
  FFF754C8  E78502            mov.l   r5, 8[r8]
  FFF754CB  754338            mov.l   #38h, r3 ; '8'
  FFF754CE  6602              mov.l   #0, r2
  FFF754D0  7F88              sstr.b
  FFF754D2  7EA0              push.l  sp
  FFF754D4  6605              mov.l   #0, r5
  FFF754D6  7EA5              push.l  r5
  FFF754D8  7EA5              push.l  r5
  FFF754DA  710444            add     #7Ch+var_38, sp, r4
  FFF754DD  6613              mov.l   #1, r3
  FFF754DF  EF81              mov.l   r8, r1
  FFF754E1  EF72              mov.l   r7, r2
  FFF754E3  3927ED            bsr.w   sub_FFF7420A  ; XREF OUT: 0xFFF7420A:sub_FFF7420A
  FFF754E6  62C0              add     #0Ch, sp
  FFF754E8  711600            add     #0, r1, r6
  FFF754EB  10                beq.s   loc_FFF754F3  ; XREF OUT: 0xFFF754F3:loc_FFF754F3
  FFF754EC  6622              mov.l   #2, r2
  FFF754EE  EF81              mov.l   r8, r1
  FFF754F0  388500            bra.w   loc_FFF75575  ; XREF OUT: 0xFFF75575:loc_FFF75575
loc_FFF754F3:
  ; XREF IN: 0xFFF754EB(Code_Near_Jump)
  FFF754F3  FB22DBF7F9FF      mov.l   #asc_FFF9F7DB, r2; "."  ; XREF OUT: 0xFFF9F7DB:asc_FFF9F7DB
  FFF754F9  FB36FF            mov.l   #-1, r3
  FFF754FC  EF71              mov.l   r7, r1
  FFF754FE  7F83              scmpu
  FFF75500  3A9900            beq.w   loc_FFF75599  ; XREF OUT: 0xFFF75599:loc_FFF75599
  FFF75503  FB22D8F7F9FF      mov.l   #asc_FFF9F7D8, r2; ".."  ; XREF OUT: 0xFFF9F7D8:asc_FFF9F7D8
  FFF75509  FB36FF            mov.l   #-1, r3
  FFF7550C  EF71              mov.l   r7, r1
  FFF7550E  7F83              scmpu
  FFF75510  3A8900            beq.w   loc_FFF75599  ; XREF OUT: 0xFFF75599:loc_FFF75599
  FFF75513  AB81              mov.l   70h+var_38[sp], r1
  FFF75515  A914              mov.l   10h[r1], r4
  FFF75517  06858404          cmp     10h[r8].l, r4
  FFF7551B  207E              beq.b   loc_FFF75599  ; XREF OUT: 0xFFF75599:loc_FFF75599
  FFF7551D  A895              mov.l   8[r1], r5
  FFF7551F  6115              cmp     #1, r5
  FFF75521  2178              bne.b   loc_FFF75599  ; XREF OUT: 0xFFF75599:loc_FFF75599
  FFF75523  05F81E00          bsr.a   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF75527  AB85              mov.l   70h+var_38[sp], r5
  FFF75529  71013C            add     #70h+var_34, sp, r1
  FFF7552C  ABD2              mov.l   38h[r5], r2
  FFF7552E  754330            mov.l   #30h, r3 ; '0'
  FFF75531  7F8F              smovf
  FFF75533  EF91              mov.l   r9, r1
  FFF75535  05B21E00          bsr.a   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF75539  ED9502            mov.l   8[r9], r5
  FFF7553C  EF01              mov.l   sp, r1
  FFF7553E  6215              add     #1, r5
  FFF75540  E79502            mov.l   r5, 8[r9]
  FFF75543  754338            mov.l   #38h, r3 ; '8'
  FFF75546  6602              mov.l   #0, r2
  FFF75548  7F88              sstr.b
  FFF7554A  7EA0              push.l  sp
  FFF7554C  710570            add     #74h+var_4, sp, r5
  FFF7554F  7EA5              push.l  r5
  FFF75551  7EA8              push.l  r8
  FFF75553  AC0B              mov.l   7Ch+var_38[sp], r3
  FFF75555  7EA3              push.l  r3
  FFF75557  F53A09            push.l  24h[r3]
  FFF7555A  F53A01            push.l  4[r3]
  FFF7555D  5834              movu.b  [r3], r4
  FFF7555F  ED0328            mov.l   88h+arg_0[sp], r3
  FFF75562  EFA1              mov.l   r10, r1
  FFF75564  EF92              mov.l   r9, r2
  FFF75566  394EF9            bsr.w   sub_FFF74EB4  ; XREF OUT: 0xFFF74EB4:sub_FFF74EB4
  FFF75569  710018            add     #18h, sp, sp
  FFF7556C  711600            add     #0, r1, r6
  FFF7556F  200F              beq.b   loc_FFF7557E  ; XREF OUT: 0xFFF7557E:loc_FFF7557E
  FFF75571  6602              mov.l   #0, r2
  FFF75573  AB81              mov.l   70h+var_38[sp], r1
loc_FFF75575:
  ; XREF IN: 0xFFF754F0(Code_Near_Jump)
  FFF75575  05B32000          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF75579  EF61              mov.l   r6, r1
  FFF7557B  3F6A21            rtsd    #84h, r6-r10
loc_FFF7557E:
  ; XREF IN: 0xFFF7556F(Code_Near_Jump)
  FFF7557E  AE89              mov.l   70h+var_4[sp], r1
  FFF75580  6622              mov.l   #2, r2
  FFF75582  05A62000          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF75586  71023C            add     #70h+var_34, sp, r2
  FFF75589  EF81              mov.l   r8, r1
  FFF7558B  39ACFD            bsr.w   sub_FFF75337  ; XREF OUT: 0xFFF75337:sub_FFF75337
  FFF7558E  EF81              mov.l   r8, r1
  FFF75590  058B1E00          bsr.a   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF75594  6601              mov.l   #0, r1
  FFF75596  3F6A21            rtsd    #84h, r6-r10
loc_FFF75599:
  ; XREF IN: 0xFFF75500(Code_Near_Jump), 0xFFF75510(Code_Near_Jump), 0xFFF7551B(Code_Near_Jump), 0xFFF75521(Code_Near_Jump)
  FFF75599  AB81              mov.l   70h+var_38[sp], r1
  FFF7559B  6622              mov.l   #2, r2
  FFF7559D  058B2000          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF755A1  FB1AF5B9          mov.l   #-460Bh, r1
  FFF755A5  3F6A21            rtsd    #84h, r6-r10
