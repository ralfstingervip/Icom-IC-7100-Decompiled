; ============================================================================
; Function: sub_FFF1892A
; Address:  0xFFF1892A - 0xFFF189E9 (size=191 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF18343 (sub_FFF1832D) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF04A13 (sub_FFF04A13) [Code_Near_Call]
;   -> 0xFFF038F8 (sub_FFF038F8) [Code_Near_Call]
;   -> 0xFFF365A3 (sub_FFF365A3) [Code_Near_Call]
; ============================================================================

sub_FFF1892A:
  ; XREF IN: 0xFFF18343(Code_Near_Call)
  FFF1892A  6E6A              pushm   r6-r10
  FFF1892C  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF18932  F454              btst    #4, [r5].b
  FFF18934  2075              beq.b   loc_FFF189A9  ; XREF OUT: 0xFFF189A9:loc_FFF189A9
  FFF18936  FB425CD40000      mov.l   #byte_D45C, r4  ; XREF OUT: 0x0000D45C:byte_D45C
  FFF1893C  5846              movu.b  [r4], r6
  FFF1893E  FB5255D40000      mov.l   #byte_D455, r5  ; XREF OUT: 0x0000D455:byte_D455
  FFF18944  594801            movu.b  1[r4], r8
  FFF18947  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1894D  B25F              movu.b  9[r5], r7
  FFF1894F  59590A            movu.b  0Ah[r5], r9
  FFF18952  5845              movu.b  [r4], r5
  FFF18954  6115              cmp     #1, r5
  FFF18956  213D              bne.b   loc_FFF18993  ; XREF OUT: 0xFFF18993:loc_FFF18993
  FFF18958  05BBC0FE          bsr.a   sub_FFF04A13  ; XREF OUT: 0xFFF04A13:sub_FFF04A13
  FFF1895C  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF18962  5845              movu.b  [r4], r5
  FFF18964  EF19              mov.l   r1, r9
  FFF18966  6115              cmp     #1, r5
  FFF18968  212B              bne.b   loc_FFF18993  ; XREF OUT: 0xFFF18993:loc_FFF18993
  FFF1896A  FB52102C0000      mov.l   #byte_2C10, r5  ; XREF OUT: 0x00002C10:byte_2C10
  FFF18970  B8D1              movu.w  4[r5], r1
  FFF18972  0586AFFE          bsr.a   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF18976  FB425CD40000      mov.l   #byte_D45C, r4  ; XREF OUT: 0x0000D45C:byte_D45C
  FFF1897C  4741              cmp     r4, r1
  FFF1897E  13                beq.s   loc_FFF18981  ; XREF OUT: 0xFFF18981:loc_FFF18981
  FFF1897F  6606              mov.l   #0, r6
loc_FFF18981:
  ; XREF IN: 0xFFF1897E(Code_Near_Jump)
  FFF18981  FB525ED40000      mov.l   #byte_D45E, r5  ; XREF OUT: 0x0000D45E:byte_D45E
  FFF18987  4751              cmp     r5, r1
  FFF18989  13                beq.s   loc_FFF1898C  ; XREF OUT: 0xFFF1898C:loc_FFF1898C
  FFF1898A  6607              mov.l   #0, r7
loc_FFF1898C:
  ; XREF IN: 0xFFF18989(Code_Near_Jump)
  FFF1898C  6214              add     #1, r4
  FFF1898E  4741              cmp     r4, r1
  FFF18990  13                beq.s   loc_FFF18993  ; XREF OUT: 0xFFF18993:loc_FFF18993
  FFF18991  6608              mov.l   #0, r8
loc_FFF18993:
  ; XREF IN: 0xFFF18956(Code_Near_Jump), 0xFFF18968(Code_Near_Jump), 0xFFF18990(Code_Near_Jump)
  FFF18993  FB42E8D50000      mov.l   #byte_D5E8, r4  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF18999  5845              movu.b  [r4], r5
  FFF1899B  755516            cmp     #16h, r5
  FFF1899E  2A06              bgt.b   loc_FFF189A4  ; XREF OUT: 0xFFF189A4:loc_FFF189A4
  FFF189A0  6608              mov.l   #0, r8
  FFF189A2  2E0F              bra.b   loc_FFF189B1  ; XREF OUT: 0xFFF189B1:loc_FFF189B1
loc_FFF189A4:
  ; XREF IN: 0xFFF1899E(Code_Near_Jump)
  FFF189A4  6606              mov.l   #0, r6
  FFF189A6  EF67              mov.l   r6, r7
  FFF189A8  09                bra.s   loc_FFF189B1  ; XREF OUT: 0xFFF189B1:loc_FFF189B1
loc_FFF189A9:
  ; XREF IN: 0xFFF18934(Code_Near_Jump)
  FFF189A9  6606              mov.l   #0, r6
  FFF189AB  EF67              mov.l   r6, r7
  FFF189AD  EF68              mov.l   r6, r8
  FFF189AF  EF69              mov.l   r6, r9
loc_FFF189B1:
  ; XREF IN: 0xFFF189A2(Code_Near_Jump), 0xFFF189A8(Code_Near_Jump)
  FFF189B1  FBA250340000      mov.l   #byte_3450, r10  ; XREF OUT: 0x00003450:byte_3450
  FFF189B7  44A6              cmp     [r10], r6
  FFF189B9  11                beq.s   loc_FFF189C2  ; XREF OUT: 0xFFF189C2:loc_FFF189C2
  FFF189BA  6601              mov.l   #0, r1
  FFF189BC  EF62              mov.l   r6, r2
  FFF189BE  05E5DB01          bsr.a   sub_FFF365A3  ; XREF OUT: 0xFFF365A3:sub_FFF365A3
loc_FFF189C2:
  ; XREF IN: 0xFFF189B9(Code_Near_Jump)
  FFF189C2  45A701            cmp     1[r10], r7
  FFF189C5  11                beq.s   loc_FFF189CE  ; XREF OUT: 0xFFF189CE:loc_FFF189CE
  FFF189C6  6611              mov.l   #1, r1
  FFF189C8  EF72              mov.l   r7, r2
  FFF189CA  05D9DB01          bsr.a   sub_FFF365A3  ; XREF OUT: 0xFFF365A3:sub_FFF365A3
loc_FFF189CE:
  ; XREF IN: 0xFFF189C5(Code_Near_Jump)
  FFF189CE  45A903            cmp     3[r10], r9
  FFF189D1  11                beq.s   loc_FFF189DA  ; XREF OUT: 0xFFF189DA:loc_FFF189DA
  FFF189D2  6631              mov.l   #3, r1
  FFF189D4  EF92              mov.l   r9, r2
  FFF189D6  05CDDB01          bsr.a   sub_FFF365A3  ; XREF OUT: 0xFFF365A3:sub_FFF365A3
loc_FFF189DA:
  ; XREF IN: 0xFFF189D1(Code_Near_Jump)
  FFF189DA  45A802            cmp     2[r10], r8
  FFF189DD  11                beq.s   loc_FFF189E6  ; XREF OUT: 0xFFF189E6:loc_FFF189E6
  FFF189DE  6621              mov.l   #2, r1
  FFF189E0  EF82              mov.l   r8, r2
  FFF189E2  05C1DB01          bsr.a   sub_FFF365A3  ; XREF OUT: 0xFFF365A3:sub_FFF365A3
loc_FFF189E6:
  ; XREF IN: 0xFFF189DD(Code_Near_Jump)
  FFF189E6  3F6A05            rtsd    #14h, r6-r10
