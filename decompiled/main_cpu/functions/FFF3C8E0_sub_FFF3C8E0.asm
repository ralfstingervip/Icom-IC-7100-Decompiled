; ============================================================================
; Function: sub_FFF3C8E0
; Address:  0xFFF3C8E0 - 0xFFF3C939 (size=89 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF57C7C (sub_FFF57C7C) [Code_Near_Call]
;   -> 0xFFF4D474 (sub_FFF4D474) [Code_Near_Call]
;   -> 0xFFF4D4AC (sub_FFF4D4AC) [Code_Near_Call]
;   -> 0xFFF4D48E (sub_FFF4D48E) [Code_Near_Call]
;   -> 0xFFF53046 (sub_FFF53046) [Code_Near_Call]
; ============================================================================

sub_FFF3C8E0:
  ; XREF IN: 0xFFF86D64(Data_Offset)
  FFF3C8E0  6E6A              pushm   r6-r10
  FFF3C8E2  EF17              mov.l   r1, r7
  FFF3C8E4  6621              mov.l   #2, r1
  FFF3C8E6  0596B301          bsr.a   sub_FFF57C7C  ; XREF OUT: 0xFFF57C7C:sub_FFF57C7C
  FFF3C8EA  6619              mov.l   #1, r9
  FFF3C8EC  6101              cmp     #0, r1
  FFF3C8EE  2143              bne.b   loc_FFF3C931  ; XREF OUT: 0xFFF3C931:loc_FFF3C931
  FFF3C8F0  05840B01          bsr.a   sub_FFF4D474  ; XREF OUT: 0xFFF4D474:sub_FFF4D474
  FFF3C8F4  6101              cmp     #0, r1
  FFF3C8F6  213B              bne.b   loc_FFF3C931  ; XREF OUT: 0xFFF3C931:loc_FFF3C931
  FFF3C8F8  05B40B01          bsr.a   sub_FFF4D4AC  ; XREF OUT: 0xFFF4D4AC:sub_FFF4D4AC
  FFF3C8FC  EF1A              mov.l   r1, r10
  FFF3C8FE  EF18              mov.l   r1, r8
  FFF3C900  6101              cmp     #0, r1
  FFF3C902  202B              beq.b   loc_FFF3C92D  ; XREF OUT: 0xFFF3C92D:loc_FFF3C92D
  FFF3C904  6606              mov.l   #0, r6
  FFF3C906  2E0D              bra.b   loc_FFF3C913  ; XREF OUT: 0xFFF3C913:loc_FFF3C913
loc_FFF3C908:
  ; XREF IN: 0xFFF3C917(Code_Near_Jump)
  FFF3C908  EF61              mov.l   r6, r1
  FFF3C90A  05840B01          bsr.a   sub_FFF4D48E  ; XREF OUT: 0xFFF4D48E:sub_FFF4D48E
  FFF3C90E  6101              cmp     #0, r1
  FFF3C910  19                bne.s   loc_FFF3C919  ; XREF OUT: 0xFFF3C919:loc_FFF3C919
  FFF3C911  6216              add     #1, r6
loc_FFF3C913:
  ; XREF IN: 0xFFF3C906(Code_Near_Jump)
  FFF3C913  5B66              movu.b  r6, r6
  FFF3C915  4786              cmp     r8, r6
  FFF3C917  29F1              blt.b   loc_FFF3C908  ; XREF OUT: 0xFFF3C908:loc_FFF3C908
loc_FFF3C919:
  ; XREF IN: 0xFFF3C910(Code_Near_Jump)
  FFF3C919  4786              cmp     r8, r6
  FFF3C91B  2812              bge.b   loc_FFF3C92D  ; XREF OUT: 0xFFF3C92D:loc_FFF3C92D
  FFF3C91D  6613              mov.l   #1, r3
  FFF3C91F  EFA2              mov.l   r10, r2
  FFF3C921  EF61              mov.l   r6, r1
  FFF3C923  05236701          bsr.a   sub_FFF53046  ; XREF OUT: 0xFFF53046:sub_FFF53046
  FFF3C927  F87401            mov.b   #1, [r7]
  FFF3C92A  6609              mov.l   #0, r9
  FFF3C92C  08                bra.s   loc_FFF3C934  ; XREF OUT: 0xFFF3C934:loc_FFF3C934
loc_FFF3C92D:
  ; XREF IN: 0xFFF3C902(Code_Near_Jump), 0xFFF3C91B(Code_Near_Jump)
  FFF3C92D  F87402            mov.b   #2, [r7]
  FFF3C930  0C                bra.s   loc_FFF3C934  ; XREF OUT: 0xFFF3C934:loc_FFF3C934
loc_FFF3C931:
  ; XREF IN: 0xFFF3C8EE(Code_Near_Jump), 0xFFF3C8F6(Code_Near_Jump)
  FFF3C931  F87400            mov.b   #0, [r7]
loc_FFF3C934:
  ; XREF IN: 0xFFF3C92C(Code_Near_Jump), 0xFFF3C930(Code_Near_Jump)
  FFF3C934  EF91              mov.l   r9, r1
  FFF3C936  3F6A05            rtsd    #14h, r6-r10
