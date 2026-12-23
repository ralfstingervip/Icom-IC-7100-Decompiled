; ============================================================================
; Function: sub_FFF1272E
; Address:  0xFFF1272E - 0xFFF127AF (size=129 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF064B0 (sub_FFF0644B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF13837 (sub_FFF13837) [Code_Near_Call]
;   -> 0xFFF024A2 (sub_FFF024A2) [Code_Near_Call]
; ============================================================================

sub_FFF1272E:
  ; XREF IN: 0xFFF064B0(Code_Near_Call)
  FFF1272E  6E6A              pushm   r6-r10
  FFF12730  6040              sub     #4, sp
  FFF12732  591A01            movu.b  1[r1], r10
  FFF12735  EF28              mov.l   r2, r8
  FFF12737  6C8A              shll    #8, r10
  FFF12739  491A02            add     2[r1], r10
  FFF1273C  762AFF07          and     #7FFh, r10
  FFF12740  6619              mov.l   #1, r9
  FFF12742  711604            add     #4, r1, r6
  FFF12745  6607              mov.l   #0, r7
loc_FFF12747:
  ; XREF IN: 0xFFF12776(Code_Near_Jump)
  FFF12747  F80600            mov.l   #0, 4+var_4[sp]
  FFF1274A  5804              movu.b  4+var_4[sp], r4
  FFF1274C  64F4              and     #0Fh, r4
  FFF1274E  7634A000          or      #0A0h, r4
  FFF12752  C304              mov.b   r4, 4+var_4[sp]
  FFF12754  7C08              btst    #0, r8
  FFF12756  FCEC02            bmgeu   #3, [sp].b
  FFF12759  5C05              movu.w  4+var_4[sp], r5
  FFF1275B  772500F800        and     #0F800h, r5
  FFF12760  57A5              or      r10, r5
  FFF12762  D305              mov.w   r5, 4+var_4[sp]
  FFF12764  FD3865            movu.b  [r6+], r5
  FFF12767  8087              mov.b   r7, 4+var_2[sp]
  FFF12769  808D              mov.b   r5, 4+var_1[sp]
  FFF1276B  EC01              mov.l   4+var_4[sp], r1
  FFF1276D  6217              add     #1, r7
  FFF1276F  39C810            bsr.w   sub_FFF13837  ; XREF OUT: 0xFFF13837:sub_FFF13837
  FFF12772  76070001          cmp     #100h, r7
  FFF12776  29D1              blt.b   loc_FFF12747  ; XREF OUT: 0xFFF12747:loc_FFF12747
  FFF12778  FB2208370000      mov.l   #byte_3708, r2  ; XREF OUT: 0x00003708:byte_3708
  FFF1277E  5B88              movu.b  r8, r8
  FFF12780  3D2100            mov.w   #0, 2[r2]
  FFF12783  66A6              mov.l   #0Ah, r6
  FFF12785  6108              cmp     #0, r8
  FFF12787  14                beq.s   loc_FFF1278B  ; XREF OUT: 0xFFF1278B:loc_FFF1278B
  FFF12788  7546C8            mov.l   #-38h, r6
loc_FFF1278B:
  ; XREF IN: 0xFFF12787(Code_Near_Jump)
  FFF1278B  6611              mov.l   #1, r1
  FFF1278D  0515FDFE          bsr.a   sub_FFF024A2  ; XREF OUT: 0xFFF024A2:sub_FFF024A2
  FFF12791  FB4E08C008        mov.l   #byte_8C008, r4  ; XREF OUT: 0x0008C008:byte_8C008
loc_FFF12796:
  ; XREF IN: 0xFFF127A8(Code_Near_Jump)
  FFF12796  F54640            btst    #6, 40h[r4].b
  FFF12799  15                beq.s   loc_FFF1279E  ; XREF OUT: 0xFFF1279E:loc_FFF1279E
  FFF1279A  6609              mov.l   #0, r9
  FFF1279C  2E0E              bra.b   loc_FFF127AA  ; XREF OUT: 0xFFF127AA:loc_FFF127AA
loc_FFF1279E:
  ; XREF IN: 0xFFF12799(Code_Near_Jump)
  FFF1279E  FB2208370000      mov.l   #byte_3708, r2  ; XREF OUT: 0x00003708:byte_3708
  FFF127A4  06C52601          cmp     2[r2].uw, r6
  FFF127A8  2AEE              bgt.b   loc_FFF12796  ; XREF OUT: 0xFFF12796:loc_FFF12796
loc_FFF127AA:
  ; XREF IN: 0xFFF1279C(Code_Near_Jump)
  FFF127AA  EF91              mov.l   r9, r1
  FFF127AC  3F6A06            rtsd    #18h, r6-r10
