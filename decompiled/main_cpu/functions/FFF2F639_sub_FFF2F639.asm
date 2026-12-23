; ============================================================================
; Function: sub_FFF2F639
; Address:  0xFFF2F639 - 0xFFF2F770 (size=311 bytes, chunks=1)
; Callees (8):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF4F9E4 (sub_FFF4F9E4) [Code_Near_Call]
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
;   -> 0xFFF4FA1A (sub_FFF4FA1A) [Code_Near_Call]
;   -> 0xFFF4FA50 (sub_FFF4FA50) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Call]
; Strings referenced (5):
;   0xFFF9ECCB: '                  '
;   0xFFF9ECDE: 'NOT USED*'
;   0xFFF9ECE8: '         '
;   0xFFF9EA14: '         '
;   0xFFF9EA1E: '-------- '
; ============================================================================

sub_FFF2F639:
  ; XREF IN: 0xFFF81AA4(Data_Offset)
  FFF2F639  6E69              pushm   r6-r9
  FFF2F63B  7100D4            add     #-2Ch, sp, sp
  FFF2F63E  FB22CBECF9FF      mov.l   #asc_FFF9ECCB, r2; "                  "  ; XREF OUT: 0xFFF9ECCB:asc_FFF9ECCB
  FFF2F644  EF01              mov.l   sp, r1
  FFF2F646  754313            mov.l   #13h, r3
  FFF2F649  7F8F              smovf
  FFF2F64B  FB22DEECF9FF      mov.l   #aNotUsed, r2; "NOT USED*"  ; XREF OUT: 0xFFF9ECDE:aNotUsed
  FFF2F651  710114            add     #2Ch+var_18, sp, r1
  FFF2F654  66A3              mov.l   #0Ah, r3
  FFF2F656  7F8F              smovf
  FFF2F658  754920            mov.l   #20h, r9 ; ' '
  FFF2F65B  FB22E8ECF9FF      mov.l   #unk_FFF9ECE8, r2  ; XREF OUT: 0xFFF9ECE8:unk_FFF9ECE8
  FFF2F661  FF2109            add     sp, r9, r1
  FFF2F664  6693              mov.l   #9, r3
  FFF2F666  7F8F              smovf
  FFF2F668  FB7270090000      mov.l   #byte_970, r7  ; XREF OUT: 0x00000970:byte_970
  FFF2F66E  05C6F200          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF2F672  05A0F300          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF2F676  EF71              mov.l   r7, r1
  FFF2F678  FB2208EAF9FF      mov.l   #aUr_0, r2; "UR:"  ; XREF OUT: 0xFFF9EA08:aUr_0
  FFF2F67E  6633              mov.l   #3, r3
  FFF2F680  7F8F              smovf
  FFF2F682  FB6204090000      mov.l   #byte_904, r6  ; XREF OUT: 0x00000904:byte_904
  FFF2F688  EF61              mov.l   r6, r1
  FFF2F68A  055A0302          bsr.a   sub_FFF4F9E4  ; XREF OUT: 0xFFF4F9E4:sub_FFF4F9E4
  FFF2F68E  F969082020        mov.w   #2020h, 10h[r6]
  FFF2F693  FB22D0D50000      mov.l   #byte_D5D0, r2  ; XREF OUT: 0x0000D5D0:byte_D5D0
  FFF2F699  FF2109            add     sp, r9, r1
  FFF2F69C  FB824C090000      mov.l   #byte_94C, r8  ; XREF OUT: 0x0000094C:byte_94C
  FFF2F6A2  05CB8402          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF2F6A6  EF81              mov.l   r8, r1
  FFF2F6A8  FF2209            add     sp, r9, r2
  FFF2F6AB  6693              mov.l   #9, r3
  FFF2F6AD  7F8F              smovf
  FFF2F6AF  717103            add     #3, r7, r1
  FFF2F6B2  FB220CEAF9FF      mov.l   #aR1, r2; "R1:"  ; XREF OUT: 0xFFF9EA0C:aR1
  FFF2F6B8  6633              mov.l   #3, r3
  FFF2F6BA  7F8F              smovf
  FFF2F6BC  717106            add     #6, r7, r1
  FFF2F6BF  FB2210EAF9FF      mov.l   #aR2, r2; "R2:"  ; XREF OUT: 0xFFF9EA10:aR2
  FFF2F6C5  6633              mov.l   #3, r3
  FFF2F6C7  7F8F              smovf
  FFF2F6C9  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2F6CF  F456              btst    #6, [r5].b
  FFF2F6D1  216B              bne.b   loc_FFF2F73C  ; XREF OUT: 0xFFF2F73C:loc_FFF2F73C
  FFF2F6D3  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF2F6D9  B14D              movu.b  5[r4], r5
  FFF2F6DB  FD74C506          tst     #6, r5
  FFF2F6DF  205D              beq.b   loc_FFF2F73C  ; XREF OUT: 0xFFF2F73C:loc_FFF2F73C
  FFF2F6E1  716112            add     #12h, r6, r1
  FFF2F6E4  05360302          bsr.a   sub_FFF4FA1A  ; XREF OUT: 0xFFF4FA1A:sub_FFF4FA1A
  FFF2F6E8  716124            add     #24h, r6, r1 ; '$'
  FFF2F6EB  05650302          bsr.a   sub_FFF4FA50  ; XREF OUT: 0xFFF4FA50:sub_FFF4FA50
  FFF2F6EF  FB22D7D50000      mov.l   #byte_D5D7, r2  ; XREF OUT: 0x0000D5D7:byte_D5D7
  FFF2F6F5  FF2109            add     sp, r9, r1
  FFF2F6F8  05758402          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF2F6FC  718109            add     #9, r8, r1
  FFF2F6FF  FF2209            add     sp, r9, r2
  FFF2F702  6693              mov.l   #9, r3
  FFF2F704  7F8F              smovf
  FFF2F706  FB22DED50000      mov.l   #byte_D5DE, r2  ; XREF OUT: 0x0000D5DE:byte_D5DE
  FFF2F70C  FF2109            add     sp, r9, r1
  FFF2F70F  718612            add     #12h, r8, r6
  FFF2F712  055B8402          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF2F716  EF61              mov.l   r6, r1
  FFF2F718  FF2209            add     sp, r9, r2
  FFF2F71B  6693              mov.l   #9, r3
  FFF2F71D  7F8F              smovf
  FFF2F71F  FB2214EAF9FF      mov.l   #asc_FFF9EA14, r2; "         "  ; XREF OUT: 0xFFF9EA14:asc_FFF9EA14
  FFF2F725  EF61              mov.l   r6, r1
  FFF2F727  6693              mov.l   #9, r3
  FFF2F729  05D2BE04          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2F72D  6101              cmp     #0, r1
  FFF2F72F  213B              bne.b   loc_FFF2F76A  ; XREF OUT: 0xFFF2F76A:loc_FFF2F76A
  FFF2F731  EF61              mov.l   r6, r1
  FFF2F733  710214            add     #2Ch+var_18, sp, r2
  FFF2F736  6693              mov.l   #9, r3
  FFF2F738  7F8F              smovf
  FFF2F73A  2E30              bra.b   loc_FFF2F76A  ; XREF OUT: 0xFFF2F76A:loc_FFF2F76A
loc_FFF2F73C:
  ; XREF IN: 0xFFF2F6D1(Code_Near_Jump), 0xFFF2F6DF(Code_Near_Jump)
  FFF2F73C  716112            add     #12h, r6, r1
  FFF2F73F  EF02              mov.l   sp, r2
  FFF2F741  754312            mov.l   #12h, r3
  FFF2F744  7F8F              smovf
  FFF2F746  716124            add     #24h, r6, r1 ; '$'
  FFF2F749  EF02              mov.l   sp, r2
  FFF2F74B  754312            mov.l   #12h, r3
  FFF2F74E  7F8F              smovf
  FFF2F750  718109            add     #9, r8, r1
  FFF2F753  FB221EEAF9FF      mov.l   #asc_FFF9EA1E, r2; "-------- "  ; XREF OUT: 0xFFF9EA1E:asc_FFF9EA1E
  FFF2F759  6693              mov.l   #9, r3
  FFF2F75B  7F8F              smovf
  FFF2F75D  718112            add     #12h, r8, r1
  FFF2F760  FB221EEAF9FF      mov.l   #asc_FFF9EA1E, r2; "-------- "  ; XREF OUT: 0xFFF9EA1E:asc_FFF9EA1E
  FFF2F766  6693              mov.l   #9, r3
  FFF2F768  7F8F              smovf
loc_FFF2F76A:
  ; XREF IN: 0xFFF2F72F(Code_Near_Jump), 0xFFF2F73A(Code_Near_Jump)
  FFF2F76A  3959EF            bsr.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
  FFF2F76D  3F690F            rtsd    #3Ch, r6-r9
