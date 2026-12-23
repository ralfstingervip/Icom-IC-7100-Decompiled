; ============================================================================
; Function: sub_FFF27798
; Address:  0xFFF27798 - 0xFFF27863 (size=203 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF25502 (sub_FFF25502) [Code_Near_Call]
; ============================================================================

sub_FFF27798:
  ; XREF IN: 0xFFF847EC(Data_Offset)
  FFF27798  6E67              pushm   r6-r7
  FFF2779A  6040              sub     #4, sp
  FFF2779C  FB4203D60000      mov.l   #byte_D603, r4  ; XREF OUT: 0x0000D603:byte_D603
  FFF277A2  F5460B            btst    #6, 0Bh[r4].b
  FFF277A5  2065              beq.b   loc_FFF2780A  ; XREF OUT: 0xFFF2780A:loc_FFF2780A
  FFF277A7  FB7218B20000      mov.l   #byte_B218, r7  ; XREF OUT: 0x0000B218:byte_B218
  FFF277AD  EF71              mov.l   r7, r1
  FFF277AF  6693              mov.l   #9, r3
  FFF277B1  754220            mov.l   #20h, r2 ; ' '
  FFF277B4  6606              mov.l   #0, r6
  FFF277B6  7F88              sstr.b
  FFF277B8  FB2203D60000      mov.l   #byte_D603, r2  ; XREF OUT: 0x0000D603:byte_D603
  FFF277BE  B02B              movu.b  1[r2], r3
  FFF277C0  61A3              cmp     #0Ah, r3
  FFF277C2  2810              bge.b   loc_FFF277D2  ; XREF OUT: 0xFFF277D2:loc_FFF277D2
  FFF277C4  713430            add     #30h, r3, r4 ; '0'
  FFF277C7  6103              cmp     #0, r3
  FFF277C9  1E                bne.s   loc_FFF277CF  ; XREF OUT: 0xFFF277CF:loc_FFF277CF
  FFF277CA  6616              mov.l   #1, r6
  FFF277CC  754420            mov.l   #20h, r4 ; ' '
loc_FFF277CF:
  ; XREF IN: 0xFFF277C9(Code_Near_Jump)
  FFF277CF  C374              mov.b   r4, [r7]
  FFF277D1  0B                bra.s   loc_FFF277D4  ; XREF OUT: 0xFFF277D4:loc_FFF277D4
loc_FFF277D2:
  ; XREF IN: 0xFFF277C2(Code_Near_Jump)
  FFF277D2  6616              mov.l   #1, r6
loc_FFF277D4:
  ; XREF IN: 0xFFF277D1(Code_Near_Jump)
  FFF277D4  B0A3              movu.b  2[r2], r3
  FFF277D6  61A3              cmp     #0Ah, r3
  FFF277D8  2815              bge.b   loc_FFF277ED  ; XREF OUT: 0xFFF277ED:loc_FFF277ED
  FFF277DA  6106              cmp     #0, r6
  FFF277DC  15                beq.s   loc_FFF277E1  ; XREF OUT: 0xFFF277E1:loc_FFF277E1
  FFF277DD  6103              cmp     #0, r3
  FFF277DF  2A09              bgt.b   loc_FFF277E8  ; XREF OUT: 0xFFF277E8:loc_FFF277E8
loc_FFF277E1:
  ; XREF IN: 0xFFF277DC(Code_Near_Jump)
  FFF277E1  6106              cmp     #0, r6
  FFF277E3  15                beq.s   loc_FFF277E8  ; XREF OUT: 0xFFF277E8:loc_FFF277E8
  FFF277E4  754420            mov.l   #20h, r4 ; ' '
  FFF277E7  0C                bra.s   loc_FFF277EB  ; XREF OUT: 0xFFF277EB:loc_FFF277EB
loc_FFF277E8:
  ; XREF IN: 0xFFF277DF(Code_Near_Jump), 0xFFF277E3(Code_Near_Jump)
  FFF277E8  713430            add     #30h, r3, r4 ; '0'
loc_FFF277EB:
  ; XREF IN: 0xFFF277E7(Code_Near_Jump)
  FFF277EB  807C              mov.b   r4, 1[r7]
loc_FFF277ED:
  ; XREF IN: 0xFFF277D8(Code_Near_Jump)
  FFF277ED  712103            add     #3, r2, r1
  FFF277F0  717202            add     #2, r7, r2
  FFF277F3  666F              mov.l   #6, r15
loc_FFF277F5:
  ; XREF IN: 0xFFF27806(Code_Near_Jump)
  FFF277F5  5814              movu.b  [r1], r4
  FFF277F7  61A4              cmp     #0Ah, r4
  FFF277F9  2807              bge.b   loc_FFF27800  ; XREF OUT: 0xFFF27800:loc_FFF27800
  FFF277FB  714330            add     #30h, r4, r3 ; '0'
  FFF277FE  C323              mov.b   r3, [r2]
loc_FFF27800:
  ; XREF IN: 0xFFF277F9(Code_Near_Jump)
  FFF27800  6212              add     #1, r2
  FFF27802  6211              add     #1, r1
  FFF27804  601F              sub     #1, r15
  FFF27806  21EF              bne.b   loc_FFF277F5  ; XREF OUT: 0xFFF277F5:loc_FFF277F5
  FFF27808  2E12              bra.b   loc_FFF2781A  ; XREF OUT: 0xFFF2781A:loc_FFF2781A
loc_FFF2780A:
  ; XREF IN: 0xFFF277A5(Code_Near_Jump)
  FFF2780A  FB1218B20000      mov.l   #byte_B218, r1  ; XREF OUT: 0x0000B218:byte_B218
  FFF27810  FB2247B20000      mov.l   #byte_B247, r2  ; XREF OUT: 0x0000B247:byte_B247
  FFF27816  6693              mov.l   #9, r3
  FFF27818  7F8F              smovf
loc_FFF2781A:
  ; XREF IN: 0xFFF27808(Code_Near_Jump)
  FFF2781A  FB5203D60000      mov.l   #byte_D603, r5  ; XREF OUT: 0x0000D603:byte_D603
  FFF27820  F5550B            btst    #5, 0Bh[r5].b
  FFF27823  2011              beq.b   loc_FFF27834  ; XREF OUT: 0xFFF27834:loc_FFF27834
  FFF27825  F5560B            btst    #6, 0Bh[r5].b
  FFF27828  200C              beq.b   loc_FFF27834  ; XREF OUT: 0xFFF27834:loc_FFF27834
  FFF2782A  FB4221B20000      mov.l   #byte_B221, r4  ; XREF OUT: 0x0000B221:byte_B221
  FFF27830  F84401            mov.b   #1, [r4]
  FFF27833  0A                bra.s   loc_FFF2783D  ; XREF OUT: 0xFFF2783D:loc_FFF2783D
loc_FFF27834:
  ; XREF IN: 0xFFF27823(Code_Near_Jump), 0xFFF27828(Code_Near_Jump)
  FFF27834  FB4221B20000      mov.l   #byte_B221, r4  ; XREF OUT: 0x0000B221:byte_B221
  FFF2783A  F84400            mov.b   #0, [r4]
loc_FFF2783D:
  ; XREF IN: 0xFFF27833(Code_Near_Jump)
  FFF2783D  EF0F              mov.l   sp, r15
  FFF2783F  39C3DC            bsr.w   sub_FFF25502  ; XREF OUT: 0xFFF25502:sub_FFF25502
  FFF27842  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF27848  F400              btst    #0, [sp].b
  FFF2784A  FCF15227          bmgeu   #4, 27h[r5].b
  FFF2784E  F401              btst    #1, [sp].b
  FFF27850  FCF55227          bmgeu   #5, 27h[r5].b
  FFF27854  F402              btst    #2, [sp].b
  FFF27856  FCF95227          bmgeu   #6, 27h[r5].b
  FFF2785A  F403              btst    #3, [sp].b
  FFF2785C  FCFD5227          bmgeu   #7, 27h[r5].b
  FFF27860  3F6703            rtsd    #0Ch, r6-r7
