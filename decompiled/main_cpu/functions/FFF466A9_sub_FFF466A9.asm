; ============================================================================
; Function: sub_FFF466A9
; Address:  0xFFF466A9 - 0xFFF468B8 (size=527 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4612B (sub_FFF46128) [Code_Near_Jump]
;   <- 0xFFF4EE6E (sub_FFF4EE0F) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF46BE0 (sub_FFF46BE0) [Code_Near_Call]
;   -> 0xFFF4A252 (sub_FFF4A252) [Code_Near_Call]
;   -> 0xFFF46148 (sub_FFF46148) [Code_Near_Jump]
; Strings referenced (2):
;   0xFFF9CCD7: 'GLL,GGA,RMC,GSA,VTG,ZDA,GSV,          '
;   0xFFF8763C: '_____________________________000000'
; ============================================================================

sub_FFF466A9:
  ; XREF IN: 0xFFF4612B(Code_Near_Jump), 0xFFF4EE6E(Code_Near_Call)
  FFF466A9  7100F0            add     #-10h, sp, sp
  FFF466AC  6605              mov.l   #0, r5
  FFF466AE  FB42D2380000      mov.l   #byte_38D2, r4  ; XREF OUT: 0x000038D2:byte_38D2
  FFF466B4  D345              mov.w   r5, [r4]
  FFF466B6  FB42A3E10000      mov.l   #byte_E1A3, r4  ; XREF OUT: 0x0000E1A3:byte_E1A3
  FFF466BC  C345              mov.b   r5, [r4]
  FFF466BE  FB42A2E10000      mov.l   #byte_E1A2, r4  ; XREF OUT: 0x0000E1A2:byte_E1A2
  FFF466C4  C345              mov.b   r5, [r4]
  FFF466C6  FB422CDD0000      mov.l   #byte_DD2C, r4  ; XREF OUT: 0x0000DD2C:byte_DD2C
  FFF466CC  C345              mov.b   r5, [r4]
  FFF466CE  FB422EDD0000      mov.l   #byte_DD2E, r4  ; XREF OUT: 0x0000DD2E:byte_DD2E
  FFF466D4  F84401            mov.b   #1, [r4]
  FFF466D7  FB422FDD0000      mov.l   #byte_DD2F, r4  ; XREF OUT: 0x0000DD2F:byte_DD2F
  FFF466DD  C345              mov.b   r5, [r4]
  FFF466DF  FB42CE3F0000      mov.l   #byte_3FCE, r4  ; XREF OUT: 0x00003FCE:byte_3FCE
  FFF466E5  D345              mov.w   r5, [r4]
  FFF466E7  FB42CDE90000      mov.l   #byte_E9CD, r4  ; XREF OUT: 0x0000E9CD:byte_E9CD
  FFF466ED  C345              mov.b   r5, [r4]
  FFF466EF  FB42CEE90000      mov.l   #byte_E9CE, r4  ; XREF OUT: 0x0000E9CE:byte_E9CE
  FFF466F5  C345              mov.b   r5, [r4]
  FFF466F7  FB42CFE90000      mov.l   #byte_E9CF, r4  ; XREF OUT: 0x0000E9CF:byte_E9CF
  FFF466FD  C345              mov.b   r5, [r4]
  FFF466FF  FB42D0E90000      mov.l   #byte_E9D0, r4  ; XREF OUT: 0x0000E9D0:byte_E9D0
  FFF46705  C345              mov.b   r5, [r4]
  FFF46707  FB42D1E90000      mov.l   #byte_E9D1, r4  ; XREF OUT: 0x0000E9D1:byte_E9D1
  FFF4670D  C345              mov.b   r5, [r4]
  FFF4670F  FB4230DD0000      mov.l   #byte_DD30, r4  ; XREF OUT: 0x0000DD30:byte_DD30
  FFF46715  C345              mov.b   r5, [r4]
  FFF46717  FB4231DD0000      mov.l   #byte_DD31, r4  ; XREF OUT: 0x0000DD31:byte_DD31
  FFF4671D  C345              mov.b   r5, [r4]
  FFF4671F  FB4232DD0000      mov.l   #byte_DD32, r4  ; XREF OUT: 0x0000DD32:byte_DD32
  FFF46725  C345              mov.b   r5, [r4]
  FFF46727  FB4233DD0000      mov.l   #byte_DD33, r4  ; XREF OUT: 0x0000DD33:byte_DD33
  FFF4672D  C345              mov.b   r5, [r4]
  FFF4672F  FB4234DD0000      mov.l   #byte_DD34, r4  ; XREF OUT: 0x0000DD34:byte_DD34
  FFF46735  C345              mov.b   r5, [r4]
  FFF46737  FB4235DD0000      mov.l   #byte_DD35, r4  ; XREF OUT: 0x0000DD35:byte_DD35
  FFF4673D  C345              mov.b   r5, [r4]
  FFF4673F  FB4237DD0000      mov.l   #byte_DD37, r4  ; XREF OUT: 0x0000DD37:byte_DD37
  FFF46745  C345              mov.b   r5, [r4]
  FFF46747  FB4238DD0000      mov.l   #byte_DD38, r4  ; XREF OUT: 0x0000DD38:byte_DD38
  FFF4674D  C345              mov.b   r5, [r4]
  FFF4674F  FB4239DD0000      mov.l   #byte_DD39, r4  ; XREF OUT: 0x0000DD39:byte_DD39
  FFF46755  C345              mov.b   r5, [r4]
  FFF46757  FB423ADD0000      mov.l   #byte_DD3A, r4  ; XREF OUT: 0x0000DD3A:byte_DD3A
  FFF4675D  C345              mov.b   r5, [r4]
  FFF4675F  FB423BDD0000      mov.l   #byte_DD3B, r4  ; XREF OUT: 0x0000DD3B:byte_DD3B
  FFF46765  C345              mov.b   r5, [r4]
  FFF46767  FB423CDD0000      mov.l   #byte_DD3C, r4  ; XREF OUT: 0x0000DD3C:byte_DD3C
  FFF4676D  C345              mov.b   r5, [r4]
  FFF4676F  FB423EDD0000      mov.l   #byte_DD3E, r4  ; XREF OUT: 0x0000DD3E:byte_DD3E
  FFF46775  C345              mov.b   r5, [r4]
  FFF46777  FB423FDD0000      mov.l   #byte_DD3F, r4  ; XREF OUT: 0x0000DD3F:byte_DD3F
  FFF4677D  C345              mov.b   r5, [r4]
  FFF4677F  FB4240DD0000      mov.l   #byte_DD40, r4  ; XREF OUT: 0x0000DD40:byte_DD40
  FFF46785  C345              mov.b   r5, [r4]
  FFF46787  FB4241DD0000      mov.l   #byte_DD41, r4  ; XREF OUT: 0x0000DD41:byte_DD41
  FFF4678D  C345              mov.b   r5, [r4]
  FFF4678F  FB4242DD0000      mov.l   #byte_DD42, r4  ; XREF OUT: 0x0000DD42:byte_DD42
  FFF46795  C345              mov.b   r5, [r4]
  FFF46797  FB4243DD0000      mov.l   #byte_DD43, r4  ; XREF OUT: 0x0000DD43:byte_DD43
  FFF4679D  C345              mov.b   r5, [r4]
  FFF4679F  FB420CE20000      mov.l   #byte_E20C, r4  ; XREF OUT: 0x0000E20C:byte_E20C
  FFF467A5  FB220BE20000      mov.l   #byte_E20B, r2  ; XREF OUT: 0x0000E20B:byte_E20B
  FFF467AB  C345              mov.b   r5, [r4]
  FFF467AD  FB420DE20000      mov.l   #byte_E20D, r4  ; XREF OUT: 0x0000E20D:byte_E20D
  FFF467B3  C325              mov.b   r5, [r2]
  FFF467B5  C345              mov.b   r5, [r4]
  FFF467B7  EF54              mov.l   r5, r4
  FFF467B9  FB5291CCF9FF      mov.l   #unk_FFF9CC91, r5  ; XREF OUT: 0xFFF9CC91:unk_FFF9CC91
  FFF467BF  E305              mov.l   r5, 10h+var_10[sp]
  FFF467C1  A00D              mov.l   r5, 10h+var_C[sp]
  FFF467C3  A085              mov.l   r5, 10h+var_8[sp]
  FFF467C5  A08D              mov.l   r5, 10h+var_4[sp]
  FFF467C7  FB5200DD0000      mov.l   #byte_DD00, r5  ; XREF OUT: 0x0000DD00:byte_DD00
  FFF467CD  5853              movu.b  [r5], r3
  FFF467CF  7C23              btst    #2, r3
  FFF467D1  11                beq.s   loc_FFF467DA  ; XREF OUT: 0xFFF467DA:loc_FFF467DA
  FFF467D2  F802D7CCF9FF      mov.l   #aGllGgaRmcGsaVt, 10h+var_10[sp]; "GLL,GGA,RMC,GSA,VTG,ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCD7:aGllGgaRmcGsaVt
  FFF467D8  6614              mov.l   #1, r4
loc_FFF467DA:
  ; XREF IN: 0xFFF467D1(Code_Near_Jump)
  FFF467DA  7C33              btst    #3, r3
  FFF467DC  200D              beq.b   loc_FFF467E9  ; XREF OUT: 0xFFF467E9:loc_FFF467E9
  FFF467DE  FB52DBCCF9FF      mov.l   #(aGllGgaRmcGsaVt+4), r5; "GGA,RMC,GSA,VTG,ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCDB
  FFF467E4  FE2405            mov.l   r5, [r4, sp]
  FFF467E7  6214              add     #1, r4
loc_FFF467E9:
  ; XREF IN: 0xFFF467DC(Code_Near_Jump)
  FFF467E9  7C43              btst    #4, r3
  FFF467EB  200F              beq.b   loc_FFF467FA  ; XREF OUT: 0xFFF467FA:loc_FFF467FA
  FFF467ED  5B44              movu.b  r4, r4
  FFF467EF  FB52DFCCF9FF      mov.l   #(aGllGgaRmcGsaVt+8), r5; "RMC,GSA,VTG,ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCDF
  FFF467F5  FE2405            mov.l   r5, [r4, sp]
  FFF467F8  6214              add     #1, r4
loc_FFF467FA:
  ; XREF IN: 0xFFF467EB(Code_Near_Jump)
  FFF467FA  7C13              btst    #1, r3
  FFF467FC  200F              beq.b   loc_FFF4680B  ; XREF OUT: 0xFFF4680B:loc_FFF4680B
  FFF467FE  5B44              movu.b  r4, r4
  FFF46800  FB52E3CCF9FF      mov.l   #(aGllGgaRmcGsaVt+0Ch), r5; "GSA,VTG,ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCE3
  FFF46806  FE2405            mov.l   r5, [r4, sp]
  FFF46809  6214              add     #1, r4
loc_FFF4680B:
  ; XREF IN: 0xFFF467FC(Code_Near_Jump)
  FFF4680B  5B44              movu.b  r4, r4
  FFF4680D  EF45              mov.l   r4, r5
  FFF4680F  6144              cmp     #4, r4
  FFF46811  2813              bge.b   loc_FFF46824  ; XREF OUT: 0xFFF46824:loc_FFF46824
  FFF46813  7C03              btst    #0, r3
  FFF46815  200F              beq.b   loc_FFF46824  ; XREF OUT: 0xFFF46824:loc_FFF46824
  FFF46817  FB52E7CCF9FF      mov.l   #(aGllGgaRmcGsaVt+10h), r5; "VTG,ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCE7
  FFF4681D  FE2405            mov.l   r5, [r4, sp]
  FFF46820  6214              add     #1, r4
  FFF46822  5B45              movu.b  r4, r5
loc_FFF46824:
  ; XREF IN: 0xFFF46811(Code_Near_Jump), 0xFFF46815(Code_Near_Jump)
  FFF46824  6145              cmp     #4, r5
  FFF46826  2808              bge.b   loc_FFF4682E  ; XREF OUT: 0xFFF4682E:loc_FFF4682E
  FFF46828  7C53              btst    #5, r3
  FFF4682A  14                beq.s   loc_FFF4682E  ; XREF OUT: 0xFFF4682E:loc_FFF4682E
  FFF4682B  F82401            mov.b   #1, [r2]
loc_FFF4682E:
  ; XREF IN: 0xFFF46826(Code_Near_Jump), 0xFFF4682A(Code_Near_Jump)
  FFF4682E  FB42780C0000      mov.l   #byte_C78, r4  ; XREF OUT: 0x00000C78:byte_C78
  FFF46834  E004              mov.l   10h+var_10[sp], [r4]
  FFF46836  FB427C0C0000      mov.l   #byte_C7C, r4  ; XREF OUT: 0x00000C7C:byte_C7C
  FFF4683C  E10401            mov.l   10h+var_C[sp], [r4]
  FFF4683F  FB42800C0000      mov.l   #byte_C80, r4  ; XREF OUT: 0x00000C80:byte_C80
  FFF46845  E10402            mov.l   10h+var_8[sp], [r4]
  FFF46848  FB42840C0000      mov.l   #byte_C84, r4  ; XREF OUT: 0x00000C84:byte_C84
  FFF4684E  E10403            mov.l   10h+var_4[sp], [r4]
  FFF46851  FB121BE20000      mov.l   #byte_E21B, r1  ; XREF OUT: 0x0000E21B:byte_E21B
  FFF46857  398903            bsr.w   sub_FFF46BE0  ; XREF OUT: 0xFFF46BE0:sub_FFF46BE0
  FFF4685A  6605              mov.l   #0, r5
  FFF4685C  FB4238E40000      mov.l   #byte_E438, r4  ; XREF OUT: 0x0000E438:byte_E438
  FFF46862  C345              mov.b   r5, [r4]
  FFF46864  FB4239E40000      mov.l   #byte_E439, r4  ; XREF OUT: 0x0000E439:byte_E439
  FFF4686A  C345              mov.b   r5, [r4]
  FFF4686C  FB42C2390000      mov.l   #byte_39C2, r4  ; XREF OUT: 0x000039C2:byte_39C2
  FFF46872  D345              mov.w   r5, [r4]
  FFF46874  FB42C4390000      mov.l   #byte_39C4, r4  ; XREF OUT: 0x000039C4:byte_39C4
  FFF4687A  D345              mov.w   r5, [r4]
  FFF4687C  FB42C6390000      mov.l   #byte_39C6, r4  ; XREF OUT: 0x000039C6:byte_39C6
  FFF46882  D345              mov.w   r5, [r4]
  FFF46884  FB223C76F8FF      mov.l   #a000000_0, r2; "_____________________________000000"  ; XREF OUT: 0xFFF8763C:a000000_0
  FFF4688A  FB12FC0B0000      mov.l   #byte_BFC, r1  ; XREF OUT: 0x00000BFC:byte_BFC
  FFF46890  75432C            mov.l   #2Ch, r3 ; ','
  FFF46893  7F8F              smovf
  FFF46895  FB42A4E10000      mov.l   #byte_E1A4, r4  ; XREF OUT: 0x0000E1A4:byte_E1A4
  FFF4689B  F84400            mov.b   #0, [r4]
  FFF4689E  39B439            bsr.w   sub_FFF4A252  ; XREF OUT: 0xFFF4A252:sub_FFF4A252
  FFF468A1  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF468A7  594595            movu.b  95h[r4], r5
  FFF468AA  6105              cmp     #0, r5
  FFF468AC  10                beq.s   loc_FFF468B4  ; XREF OUT: 0xFFF468B4:loc_FFF468B4
  FFF468AD  710010            add     #10h, sp, sp
  FFF468B0  0498F8FF          bra.a   sub_FFF46148  ; XREF OUT: 0xFFF46148:sub_FFF46148
loc_FFF468B4:
  ; XREF IN: 0xFFF468AC(Code_Near_Jump)
  FFF468B4  710010            add     #10h, sp, sp
  FFF468B7  02                rts
