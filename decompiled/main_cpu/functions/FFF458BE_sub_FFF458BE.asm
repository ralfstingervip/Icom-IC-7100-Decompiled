; ============================================================================
; Function: sub_FFF458BE
; Address:  0xFFF458BE - 0xFFF459AB (size=237 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF1B832 (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF1B86A (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF28DB1 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F2E (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF29093 (sub_FFF28FBC) [Code_Near_Call]
; Callees (17):
;   -> 0xFFF459AB (sub_FFF459AB) [Code_Near_Call]
;   -> 0xFFF459DE (sub_FFF459DE) [Code_Near_Call]
;   -> 0xFFF45A15 (sub_FFF45A15) [Code_Near_Call]
;   -> 0xFFF45A55 (sub_FFF45A55) [Code_Near_Call]
;   -> 0xFFF45A88 (sub_FFF45A88) [Code_Near_Call]
;   -> 0xFFF45AC5 (sub_FFF45AC5) [Code_Near_Call]
;   -> 0xFFF45AFE (sub_FFF45AFE) [Code_Near_Call]
;   -> 0xFFF45B33 (sub_FFF45B33) [Code_Near_Call]
;   -> 0xFFF45B68 (sub_FFF45B68) [Code_Near_Call]
;   -> 0xFFF45B9D (sub_FFF45B9D) [Code_Near_Call]
;   -> 0xFFF45BD2 (sub_FFF45BD2) [Code_Near_Call]
;   -> 0xFFF45C11 (sub_FFF45C11) [Code_Near_Call]
;   -> 0xFFF45C50 (sub_FFF45C50) [Code_Near_Call]
;   -> 0xFFF45C91 (sub_FFF45C91) [Code_Near_Call]
;   -> 0xFFF45CD0 (sub_FFF45CD0) [Code_Near_Call]
;   -> 0xFFF45D05 (sub_FFF45D05) [Code_Near_Call]
;   -> 0xFFF45D3A (sub_FFF45D3A) [Code_Near_Call]
; ============================================================================

sub_FFF458BE:
  ; XREF IN: 0xFFF1B832(Code_Near_Call), 0xFFF1B86A(Code_Near_Call), 0xFFF28DB1(Code_Near_Call), 0xFFF28F2E(Code_Near_Call), 0xFFF29093(Code_Near_Call)
  FFF458BE  6E68              pushm   r6-r8
  FFF458C0  FB2272370000      mov.l   #byte_3772, r2  ; XREF OUT: 0x00003772:byte_3772
  FFF458C6  592564            movu.b  64h[r2], r5
  FFF458C9  6606              mov.l   #0, r6
  FFF458CB  6105              cmp     #0, r5
  FFF458CD  3BDB00            bne.w   loc_FFF459A8  ; XREF OUT: 0xFFF459A8:loc_FFF459A8
  FFF458D0  FB7260DC0000      mov.l   #byte_DC60, r7  ; XREF OUT: 0x0000DC60:byte_DC60
  FFF458D6  F476              btst    #6, [r7].b
  FFF458D8  3BBD00            bne.w   loc_FFF45995  ; XREF OUT: 0xFFF45995:loc_FFF45995
  FFF458DB  592566            movu.b  66h[r2], r5
  FFF458DE  6105              cmp     #0, r5
  FFF458E0  3BB500            bne.w   loc_FFF45995  ; XREF OUT: 0xFFF45995:loc_FFF45995
  FFF458E3  39C800            bsr.w   sub_FFF459AB  ; XREF OUT: 0xFFF459AB:sub_FFF459AB
  FFF458E6  6101              cmp     #0, r1
  FFF458E8  3BBD00            bne.w   loc_FFF459A5  ; XREF OUT: 0xFFF459A5:loc_FFF459A5
  FFF458EB  FB42CFDB0000      mov.l   #byte_DBCF, r4  ; XREF OUT: 0x0000DBCF:byte_DBCF
  FFF458F1  5845              movu.b  [r4], r5
  FFF458F3  6105              cmp     #0, r5
  FFF458F5  3AA000            beq.w   loc_FFF45995  ; XREF OUT: 0xFFF45995:loc_FFF45995
  FFF458F8  FB4261DC0000      mov.l   #byte_DC61, r4  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF458FE  5845              movu.b  [r4], r5
  FFF45900  6105              cmp     #0, r5
  FFF45902  18                bne.s   loc_FFF4590A  ; XREF OUT: 0xFFF4590A:loc_FFF4590A
  FFF45903  B04D              movu.b  1[r4], r5
  FFF45905  6105              cmp     #0, r5
  FFF45907  3A8C00            beq.w   loc_FFF45993  ; XREF OUT: 0xFFF45993:loc_FFF45993
loc_FFF4590A:
  ; XREF IN: 0xFFF45902(Code_Near_Jump)
  FFF4590A  FB325FDC0000      mov.l   #byte_DC5F, r3  ; XREF OUT: 0x0000DC5F:byte_DC5F
  FFF45910  5834              movu.b  [r3], r4
  FFF45912  EF48              mov.l   r4, r8
loc_FFF45914:
  ; XREF IN: 0xFFF4598E(Code_Near_Jump)
  FFF45914  7145FF            add     #-1, r4, r5; switch 15 cases
  FFF45917  61E5              cmp     #0Eh, r5
  FFF45919  2457              bgtu.b  def_FFF45924; jumptable FFF45924 default case  ; XREF OUT: 0xFFF45970:def_FFF45924
  FFF4591B  FBE258FCF9FF      mov.l   #jpt_FFF45924, r14  ; XREF OUT: 0xFFF9FC58:jpt_FFF45924
  FFF45921  FE45EE            mov.b   [r5, r14], r14
  FFF45924  7F4E              bra.l   r14; switch jump  ; XREF OUT: 0xFFF45926:loc_FFF45926, 0xFFF4592B:loc_FFF4592B, 0xFFF45930:loc_FFF45930, 0xFFF45935:loc_FFF45935
loc_FFF45926:
  ; XREF IN: 0xFFF45924(Code_Near_Jump), 0xFFF9FC58(Data_Offset)
  FFF45926  39B800            bsr.w   sub_FFF459DE; jumptable FFF45924 case 1  ; XREF OUT: 0xFFF459DE:sub_FFF459DE
  FFF45929  2E44              bra.b   loc_FFF4596D  ; XREF OUT: 0xFFF4596D:loc_FFF4596D
loc_FFF4592B:
  ; XREF IN: 0xFFF45924(Code_Near_Jump), 0xFFF9FC58(Data_Offset)
  FFF4592B  39EA00            bsr.w   sub_FFF45A15; jumptable FFF45924 case 2  ; XREF OUT: 0xFFF45A15:sub_FFF45A15
  FFF4592E  2E3F              bra.b   loc_FFF4596D  ; XREF OUT: 0xFFF4596D:loc_FFF4596D
loc_FFF45930:
  ; XREF IN: 0xFFF45924(Code_Near_Jump), 0xFFF9FC58(Data_Offset)
  FFF45930  392501            bsr.w   sub_FFF45A55; jumptable FFF45924 case 3  ; XREF OUT: 0xFFF45A55:sub_FFF45A55
  FFF45933  2E3A              bra.b   loc_FFF4596D  ; XREF OUT: 0xFFF4596D:loc_FFF4596D
loc_FFF45935:
  ; XREF IN: 0xFFF45924(Code_Near_Jump), 0xFFF9FC58(Data_Offset)
  FFF45935  395301            bsr.w   sub_FFF45A88; jumptable FFF45924 case 4  ; XREF OUT: 0xFFF45A88:sub_FFF45A88
  FFF45938  2E35              bra.b   loc_FFF4596D  ; XREF OUT: 0xFFF4596D:loc_FFF4596D
loc_FFF4593A:
  ; XREF IN: 0xFFF45924(Code_Near_Jump), 0xFFF9FC58(Data_Offset)
  FFF4593A  398B01            bsr.w   sub_FFF45AC5; jumptable FFF45924 case 5  ; XREF OUT: 0xFFF45AC5:sub_FFF45AC5
  FFF4593D  2E30              bra.b   loc_FFF4596D  ; XREF OUT: 0xFFF4596D:loc_FFF4596D
loc_FFF4593F:
  ; XREF IN: 0xFFF45924(Code_Near_Jump), 0xFFF9FC58(Data_Offset)
  FFF4593F  39BF01            bsr.w   sub_FFF45AFE; jumptable FFF45924 case 6  ; XREF OUT: 0xFFF45AFE:sub_FFF45AFE
  FFF45942  2E2B              bra.b   loc_FFF4596D  ; XREF OUT: 0xFFF4596D:loc_FFF4596D
loc_FFF45944:
  ; XREF IN: 0xFFF45924(Code_Near_Jump), 0xFFF9FC58(Data_Offset)
  FFF45944  39EF01            bsr.w   sub_FFF45B33; jumptable FFF45924 case 7  ; XREF OUT: 0xFFF45B33:sub_FFF45B33
  FFF45947  2E26              bra.b   loc_FFF4596D  ; XREF OUT: 0xFFF4596D:loc_FFF4596D
loc_FFF45949:
  ; XREF IN: 0xFFF45924(Code_Near_Jump), 0xFFF9FC58(Data_Offset)
  FFF45949  391F02            bsr.w   sub_FFF45B68; jumptable FFF45924 case 8  ; XREF OUT: 0xFFF45B68:sub_FFF45B68
  FFF4594C  2E21              bra.b   loc_FFF4596D  ; XREF OUT: 0xFFF4596D:loc_FFF4596D
loc_FFF4594E:
  ; XREF IN: 0xFFF45924(Code_Near_Jump), 0xFFF9FC58(Data_Offset)
  FFF4594E  394F02            bsr.w   sub_FFF45B9D; jumptable FFF45924 case 9  ; XREF OUT: 0xFFF45B9D:sub_FFF45B9D
  FFF45951  2E1C              bra.b   loc_FFF4596D  ; XREF OUT: 0xFFF4596D:loc_FFF4596D
loc_FFF45953:
  ; XREF IN: 0xFFF45924(Code_Near_Jump), 0xFFF9FC58(Data_Offset)
  FFF45953  397F02            bsr.w   sub_FFF45BD2; jumptable FFF45924 case 10  ; XREF OUT: 0xFFF45BD2:sub_FFF45BD2
  FFF45956  2E17              bra.b   loc_FFF4596D  ; XREF OUT: 0xFFF4596D:loc_FFF4596D
loc_FFF45958:
  ; XREF IN: 0xFFF45924(Code_Near_Jump), 0xFFF9FC58(Data_Offset)
  FFF45958  39B902            bsr.w   sub_FFF45C11; jumptable FFF45924 case 11  ; XREF OUT: 0xFFF45C11:sub_FFF45C11
  FFF4595B  2E12              bra.b   loc_FFF4596D  ; XREF OUT: 0xFFF4596D:loc_FFF4596D
loc_FFF4595D:
  ; XREF IN: 0xFFF45924(Code_Near_Jump), 0xFFF9FC58(Data_Offset)
  FFF4595D  39F302            bsr.w   sub_FFF45C50; jumptable FFF45924 case 12  ; XREF OUT: 0xFFF45C50:sub_FFF45C50
  FFF45960  2E0D              bra.b   loc_FFF4596D  ; XREF OUT: 0xFFF4596D:loc_FFF4596D
loc_FFF45962:
  ; XREF IN: 0xFFF45924(Code_Near_Jump), 0xFFF9FC58(Data_Offset)
  FFF45962  392F03            bsr.w   sub_FFF45C91; jumptable FFF45924 case 13  ; XREF OUT: 0xFFF45C91:sub_FFF45C91
  FFF45965  08                bra.s   loc_FFF4596D  ; XREF OUT: 0xFFF4596D:loc_FFF4596D
loc_FFF45966:
  ; XREF IN: 0xFFF45924(Code_Near_Jump), 0xFFF9FC58(Data_Offset)
  FFF45966  396A03            bsr.w   sub_FFF45CD0; jumptable FFF45924 case 14  ; XREF OUT: 0xFFF45CD0:sub_FFF45CD0
  FFF45969  0C                bra.s   loc_FFF4596D  ; XREF OUT: 0xFFF4596D:loc_FFF4596D
loc_FFF4596A:
  ; XREF IN: 0xFFF45924(Code_Near_Jump), 0xFFF9FC58(Data_Offset)
  FFF4596A  399B03            bsr.w   sub_FFF45D05; jumptable FFF45924 case 15  ; XREF OUT: 0xFFF45D05:sub_FFF45D05
loc_FFF4596D:
  ; XREF IN: 0xFFF45929(Code_Near_Jump), 0xFFF4592E(Code_Near_Jump), 0xFFF45933(Code_Near_Jump), 0xFFF45938(Code_Near_Jump), 0xFFF4593D(Code_Near_Jump), 0xFFF45942(Code_Near_Jump), 0xFFF45947(Code_Near_Jump), 0xFFF4594C(Code_Near_Jump), ... (+6)
  FFF4596D  EF16              mov.l   r1, r6
  FFF4596F  0C                bra.s   loc_FFF45973  ; XREF OUT: 0xFFF45973:loc_FFF45973
def_FFF45924:
  ; XREF IN: 0xFFF45919(Code_Near_Jump)
  FFF45970  F83400            mov.b   #0, [r3]; jumptable FFF45924 default case
loc_FFF45973:
  ; XREF IN: 0xFFF4596F(Code_Near_Jump)
  FFF45973  FB325FDC0000      mov.l   #byte_DC5F, r3  ; XREF OUT: 0x0000DC5F:byte_DC5F
  FFF45979  5834              movu.b  [r3], r4
  FFF4597B  6214              add     #1, r4
  FFF4597D  C334              mov.b   r4, [r3]
  FFF4597F  5B44              movu.b  r4, r4
  FFF45981  61F4              cmp     #0Fh, r4
  FFF45983  2506              bleu.b  loc_FFF45989  ; XREF OUT: 0xFFF45989:loc_FFF45989
  FFF45985  6604              mov.l   #0, r4
  FFF45987  C334              mov.b   r4, [r3]
loc_FFF45989:
  ; XREF IN: 0xFFF45983(Code_Near_Jump)
  FFF45989  4748              cmp     r4, r8
  FFF4598B  10                beq.s   loc_FFF45993  ; XREF OUT: 0xFFF45993:loc_FFF45993
  FFF4598C  6106              cmp     #0, r6
  FFF4598E  2086              beq.b   loc_FFF45914  ; XREF OUT: 0xFFF45914:loc_FFF45914
  FFF45990  F07D              bclr    #5, [r7].b
  FFF45992  0B                bra.s   loc_FFF45995  ; XREF OUT: 0xFFF45995:loc_FFF45995
loc_FFF45993:
  ; XREF IN: 0xFFF45907(Code_Near_Jump), 0xFFF4598B(Code_Near_Jump)
  FFF45993  F075              bset    #5, [r7].b
loc_FFF45995:
  ; XREF IN: 0xFFF458D8(Code_Near_Jump), 0xFFF458E0(Code_Near_Jump), 0xFFF458F5(Code_Near_Jump), 0xFFF45992(Code_Near_Jump)
  FFF45995  6106              cmp     #0, r6
  FFF45997  210E              bne.b   loc_FFF459A5  ; XREF OUT: 0xFFF459A5:loc_FFF459A5
  FFF45999  FB2272370000      mov.l   #byte_3772, r2  ; XREF OUT: 0x00003772:byte_3772
  FFF4599F  592563            movu.b  63h[r2], r5
  FFF459A2  6105              cmp     #0, r5
  FFF459A4  14                beq.s   loc_FFF459A8  ; XREF OUT: 0xFFF459A8:loc_FFF459A8
loc_FFF459A5:
  ; XREF IN: 0xFFF458E8(Code_Near_Jump), 0xFFF45997(Code_Near_Jump)
  FFF459A5  399503            bsr.w   sub_FFF45D3A  ; XREF OUT: 0xFFF45D3A:sub_FFF45D3A
loc_FFF459A8:
  ; XREF IN: 0xFFF458CD(Code_Near_Jump), 0xFFF459A4(Code_Near_Jump)
  FFF459A8  3F6803            rtsd    #0Ch, r6-r8
