; ============================================================================
; Function: sub_FFF646A8
; Address:  0xFFF646A8 - 0xFFF64753 (size=171 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43096 (sub_FFF43096) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF0068C (sub_FFF0068C) [Code_Near_Call]
;   -> 0xFFF64753 (sub_FFF64753) [Code_Near_Call]
;   -> 0xFFF64771 (sub_FFF64771) [Code_Near_Call]
;   -> 0xFFF647EA (sub_FFF647EA) [Code_Near_Call]
;   -> 0xFFF64871 (sub_FFF64871) [Code_Near_Call]
;   -> 0xFFF648A2 (sub_FFF648A2) [Code_Near_Call]
;   -> 0xFFF648E4 (sub_FFF648E4) [Code_Near_Call]
;   -> 0xFFF64968 (sub_FFF64968) [Code_Near_Call]
;   -> 0xFFF649B2 (sub_FFF649B2) [Code_Near_Call]
; ============================================================================

sub_FFF646A8:
  ; XREF IN: 0xFFF43096(Code_Near_Call)
  FFF646A8  7100E4            add     #-1Ch, sp, sp
  FFF646AB  6605              mov.l   #0, r5
  FFF646AD  A10D              mov.l   r5, 1Ch+var_8[sp]
  FFF646AF  A185              mov.l   r5, 1Ch+var_4[sp]
  FFF646B1  F806FF            mov.l   #-1, 1Ch+var_1C[sp]
  FFF646B4  EF06              mov.l   sp, r6
loc_FFF646B6:
  ; XREF IN: 0xFFF64750(Code_Near_Jump)
  FFF646B6  66C1              mov.l   #0Ch, r1
  FFF646B8  05D4BFF9          bsr.a   sub_FFF0068C  ; XREF OUT: 0xFFF0068C:sub_FFF0068C
  FFF646BC  6605              mov.l   #0, r5
  FFF646BE  FBE2AA160100      mov.l   #byte_116AA, r14  ; XREF OUT: 0x000116AA:byte_116AA
  FFF646C4  8205              mov.b   r5, 1Ch+var_14[sp]
  FFF646C6  8305              mov.b   r5, 1Ch+var_10[sp]
  FFF646C8  CCE5              mov.b   [r14], r5
  FFF646CA  6195              cmp     #9, r5
  FFF646CC  201C              beq.b   loc_FFF646E8  ; XREF OUT: 0xFFF646E8:loc_FFF646E8
  FFF646CE  6185              cmp     #8, r5
  FFF646D0  2020              beq.b   loc_FFF646F0  ; XREF OUT: 0xFFF646F0:loc_FFF646F0
  FFF646D2  6115              cmp     #1, r5
  FFF646D4  2027              beq.b   loc_FFF646FB  ; XREF OUT: 0xFFF646FB:loc_FFF646FB
  FFF646D6  6145              cmp     #4, r5
  FFF646D8  2033              beq.b   loc_FFF6470B  ; XREF OUT: 0xFFF6470B:loc_FFF6470B
  FFF646DA  6155              cmp     #5, r5
  FFF646DC  203C              beq.b   loc_FFF64718  ; XREF OUT: 0xFFF64718:loc_FFF64718
  FFF646DE  6165              cmp     #6, r5
  FFF646E0  2045              beq.b   loc_FFF64725  ; XREF OUT: 0xFFF64725:loc_FFF64725
  FFF646E2  6175              cmp     #7, r5
  FFF646E4  2057              beq.b   loc_FFF6473B  ; XREF OUT: 0xFFF6473B:loc_FFF6473B
  FFF646E6  2E5D              bra.b   loc_FFF64743  ; XREF OUT: 0xFFF64743:loc_FFF64743
loc_FFF646E8:
  ; XREF IN: 0xFFF646CC(Code_Near_Jump)
  FFF646E8  710118            add     #1Ch+var_4, sp, r1
  FFF646EB  396800            bsr.w   sub_FFF64753  ; XREF OUT: 0xFFF64753:sub_FFF64753
  FFF646EE  2E55              bra.b   loc_FFF64743  ; XREF OUT: 0xFFF64743:loc_FFF64743
loc_FFF646F0:
  ; XREF IN: 0xFFF646D0(Code_Near_Jump)
  FFF646F0  710208            add     #1Ch+var_14, sp, r2
  FFF646F3  710118            add     #1Ch+var_4, sp, r1
  FFF646F6  397B00            bsr.w   sub_FFF64771  ; XREF OUT: 0xFFF64771:sub_FFF64771
  FFF646F9  2E4A              bra.b   loc_FFF64743  ; XREF OUT: 0xFFF64743:loc_FFF64743
loc_FFF646FB:
  ; XREF IN: 0xFFF646D4(Code_Near_Jump)
  FFF646FB  EF61              mov.l   r6, r1
  FFF646FD  710204            add     #1Ch+var_18, sp, r2
  FFF64700  710308            add     #1Ch+var_14, sp, r3
  FFF64703  71040C            add     #1Ch+var_10, sp, r4
  FFF64706  39E400            bsr.w   sub_FFF647EA  ; XREF OUT: 0xFFF647EA:sub_FFF647EA
  FFF64709  2E3A              bra.b   loc_FFF64743  ; XREF OUT: 0xFFF64743:loc_FFF64743
loc_FFF6470B:
  ; XREF IN: 0xFFF646D8(Code_Near_Jump)
  FFF6470B  71030C            add     #1Ch+var_10, sp, r3
  FFF6470E  710208            add     #1Ch+var_14, sp, r2
  FFF64711  EF01              mov.l   sp, r1
  FFF64713  395E01            bsr.w   sub_FFF64871  ; XREF OUT: 0xFFF64871:sub_FFF64871
  FFF64716  2E2D              bra.b   loc_FFF64743  ; XREF OUT: 0xFFF64743:loc_FFF64743
loc_FFF64718:
  ; XREF IN: 0xFFF646DC(Code_Near_Jump)
  FFF64718  EC01              mov.l   1Ch+var_1C[sp], r1
  FFF6471A  71030C            add     #1Ch+var_10, sp, r3
  FFF6471D  710208            add     #1Ch+var_14, sp, r2
  FFF64720  398201            bsr.w   sub_FFF648A2  ; XREF OUT: 0xFFF648A2:sub_FFF648A2
  FFF64723  2E20              bra.b   loc_FFF64743  ; XREF OUT: 0xFFF64743:loc_FFF64743
loc_FFF64725:
  ; XREF IN: 0xFFF646E0(Code_Near_Jump)
  FFF64725  710F14            add     #1Ch+var_8, sp, r15
  FFF64728  7EAF              push.l  r15
  FFF6472A  EF61              mov.l   r6, r1
  FFF6472C  71030C            add     #20h+var_14, sp, r3
  FFF6472F  710410            add     #20h+var_10, sp, r4
  FFF64732  710214            add     #20h+var_C, sp, r2
  FFF64735  39AF01            bsr.w   sub_FFF648E4  ; XREF OUT: 0xFFF648E4:sub_FFF648E4
  FFF64738  6240              add     #4, sp
  FFF6473A  09                bra.s   loc_FFF64743  ; XREF OUT: 0xFFF64743:loc_FFF64743
loc_FFF6473B:
  ; XREF IN: 0xFFF646E4(Code_Near_Jump)
  FFF6473B  710208            add     #1Ch+var_14, sp, r2
  FFF6473E  EF01              mov.l   sp, r1
  FFF64740  392802            bsr.w   sub_FFF64968  ; XREF OUT: 0xFFF64968:sub_FFF64968
loc_FFF64743:
  ; XREF IN: 0xFFF646E6(Code_Near_Jump), 0xFFF646EE(Code_Near_Jump), 0xFFF646F9(Code_Near_Jump), 0xFFF64709(Code_Near_Jump), 0xFFF64716(Code_Near_Jump), 0xFFF64723(Code_Near_Jump), 0xFFF6473A(Code_Near_Jump)
  FFF64743  A982              mov.l   1Ch+var_4[sp], r2
  FFF64745  71040C            add     #1Ch+var_10, sp, r4
  FFF64748  710308            add     #1Ch+var_14, sp, r3
  FFF6474B  EF01              mov.l   sp, r1
  FFF6474D  396502            bsr.w   sub_FFF649B2  ; XREF OUT: 0xFFF649B2:sub_FFF649B2
  FFF64750  3866FF            bra.w   loc_FFF646B6  ; XREF OUT: 0xFFF646B6:loc_FFF646B6
