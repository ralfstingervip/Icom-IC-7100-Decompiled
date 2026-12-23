; ============================================================================
; Function: sub_FFF21865
; Address:  0xFFF21865 - 0xFFF2193A (size=213 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3EC46 (sub_FFF3EC46) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF05B29 (sub_FFF05B29) [Code_Near_Call]
; ============================================================================

sub_FFF21865:
  ; XREF IN: 0xFFF7F2E4(Data_Offset)
  FFF21865  05CFD001          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF21869  05A9D101          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF2186D  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF21873  B145              movu.b  4[r4], r5
  FFF21875  64F5              and     #0Fh, r5
  FFF21877  6185              cmp     #8, r5
  FFF21879  210C              bne.b   loc_FFF21885  ; XREF OUT: 0xFFF21885:loc_FFF21885
  FFF2187B  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF21881  F457              btst    #7, [r5].b
  FFF21883  212A              bne.b   loc_FFF218AD  ; XREF OUT: 0xFFF218AD:loc_FFF218AD
loc_FFF21885:
  ; XREF IN: 0xFFF21879(Code_Near_Jump)
  FFF21885  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF2188B  5A45B105          movu.b  5B1h[r4], r5
  FFF2188F  6105              cmp     #0, r5
  FFF21891  211C              bne.b   loc_FFF218AD  ; XREF OUT: 0xFFF218AD:loc_FFF218AD
  FFF21893  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF21899  F446              btst    #6, [r4].b
  FFF2189B  2177              bne.b   loc_FFF21912  ; XREF OUT: 0xFFF21912:loc_FFF21912
  FFF2189D  6611              mov.l   #1, r1
  FFF2189F  05A7D301          bsr.a   sub_FFF3EC46  ; XREF OUT: 0xFFF3EC46:sub_FFF3EC46
  FFF218A3  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF218A9  F456              btst    #6, [r5].b
  FFF218AB  2120              bne.b   loc_FFF218CB  ; XREF OUT: 0xFFF218CB:loc_FFF218CB
loc_FFF218AD:
  ; XREF IN: 0xFFF21883(Code_Near_Jump), 0xFFF21891(Code_Near_Jump)
  FFF218AD  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF218B3  5845              movu.b  [r4], r5
  FFF218B5  755530            cmp     #30h, r5 ; '0'
  FFF218B8  217F              bne.b   loc_FFF21937  ; XREF OUT: 0xFFF21937:loc_FFF21937
  FFF218BA  6602              mov.l   #0, r2
  FFF218BC  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF218C2  6614              mov.l   #1, r4
  FFF218C4  EF23              mov.l   r2, r3
  FFF218C6  398AD3            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF218C9  2E6E              bra.b   loc_FFF21937  ; XREF OUT: 0xFFF21937:loc_FFF21937
loc_FFF218CB:
  ; XREF IN: 0xFFF218AB(Code_Near_Jump)
  FFF218CB  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF218D1  B3B4              movu.b  0Eh[r3], r4
  FFF218D3  6104              cmp     #0, r4
  FFF218D5  2043              beq.b   loc_FFF21918  ; XREF OUT: 0xFFF21918:loc_FFF21918
  FFF218D7  F5574A            btst    #7, 4Ah[r5].b
  FFF218DA  213E              bne.b   loc_FFF21918  ; XREF OUT: 0xFFF21918:loc_FFF21918
  FFF218DC  054D42FE          bsr.a   sub_FFF05B29  ; XREF OUT: 0xFFF05B29:sub_FFF05B29
  FFF218E0  6101              cmp     #0, r1
  FFF218E2  2136              bne.b   loc_FFF21918  ; XREF OUT: 0xFFF21918:loc_FFF21918
  FFF218E4  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF218EA  F55732            btst    #7, 32h[r5].b
  FFF218ED  212B              bne.b   loc_FFF21918  ; XREF OUT: 0xFFF21918:loc_FFF21918
  FFF218EF  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF218F5  5845              movu.b  [r4], r5
  FFF218F7  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF218FD  FB223A19F2FF      mov.l   #sub_FFF2193A, r2  ; XREF OUT: 0xFFF2193A:sub_FFF2193A
  FFF21903  6604              mov.l   #0, r4
  FFF21905  7543C8            mov.l   #-38h, r3
  FFF21908  755530            cmp     #30h, r5 ; '0'
  FFF2190B  2026              beq.b   loc_FFF21931  ; XREF OUT: 0xFFF21931:loc_FFF21931
  FFF2190D  75437D            mov.l   #7Dh, r3 ; '}'
  FFF21910  2E21              bra.b   loc_FFF21931  ; XREF OUT: 0xFFF21931:loc_FFF21931
loc_FFF21912:
  ; XREF IN: 0xFFF2189B(Code_Near_Jump)
  FFF21912  6601              mov.l   #0, r1
  FFF21914  0532D301          bsr.a   sub_FFF3EC46  ; XREF OUT: 0xFFF3EC46:sub_FFF3EC46
loc_FFF21918:
  ; XREF IN: 0xFFF218D5(Code_Near_Jump), 0xFFF218DA(Code_Near_Jump), 0xFFF218E2(Code_Near_Jump), 0xFFF218ED(Code_Near_Jump)
  FFF21918  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF2191E  5845              movu.b  [r4], r5
  FFF21920  755530            cmp     #30h, r5 ; '0'
  FFF21923  2111              bne.b   loc_FFF21934  ; XREF OUT: 0xFFF21934:loc_FFF21934
  FFF21925  6602              mov.l   #0, r2
  FFF21927  EF23              mov.l   r2, r3
  FFF21929  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF2192F  6614              mov.l   #1, r4
loc_FFF21931:
  ; XREF IN: 0xFFF2190B(Code_Near_Jump), 0xFFF21910(Code_Near_Jump)
  FFF21931  391FD3            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF21934:
  ; XREF IN: 0xFFF21923(Code_Near_Jump)
  FFF21934  6611              mov.l   #1, r1
  FFF21936  02                rts
loc_FFF21937:
  ; XREF IN: 0xFFF218B8(Code_Near_Jump), 0xFFF218C9(Code_Near_Jump)
  FFF21937  6621              mov.l   #2, r1
  FFF21939  02                rts
