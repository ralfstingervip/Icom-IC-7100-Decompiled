; ============================================================================
; Function: sub_FFF37B83
; Address:  0xFFF37B83 - 0xFFF37C53 (size=208 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2B0F0 (sub_FFF2B0F0) [Code_Near_Call]
; ============================================================================

sub_FFF37B83:
  ; XREF IN: 0xFFF800E4(Data_Offset), 0xFFF80114(Data_Offset)
  FFF37B83  6E6C              pushm   r6-r12
  FFF37B85  FBC2AC070000      mov.l   #byte_7AC, r12  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37B8B  58C5              movu.b  [r12], r5
  FFF37B8D  FB9204FEF7FF      mov.l   #unk_FFF7FE04, r9  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF37B93  751530            mul     #30h, r5 ; '0'
  FFF37B96  4B59              add     r5, r9
  FFF37B98  59CA02            movu.b  2[r12], r10
  FFF37B9B  6607              mov.l   #0, r7
loc_FFF37B9D:
  ; XREF IN: 0xFFF37BE1(Code_Near_Jump)
  FFF37B9D  6606              mov.l   #0, r6
  FFF37B9F  6608              mov.l   #0, r8
loc_FFF37BA1:
  ; XREF IN: 0xFFF37BDB(Code_Near_Jump)
  FFF37BA1  5B77              movu.b  r7, r7
  FFF37BA3  459701            cmp     1[r9], r7
  FFF37BA6  2B10              ble.b   loc_FFF37BB6  ; XREF OUT: 0xFFF37BB6:loc_FFF37BB6
  FFF37BA8  FB52B0070000      mov.l   #byte_7B0, r5  ; XREF OUT: 0x000007B0:byte_7B0
  FFF37BAE  7544FF            mov.l   #-1, r4
  FFF37BB1  FE0654            mov.b   r4, [r6, r5]
  FFF37BB4  2E1D              bra.b   loc_FFF37BD1  ; XREF OUT: 0xFFF37BD1:loc_FFF37BD1
loc_FFF37BB6:
  ; XREF IN: 0xFFF37BA6(Code_Near_Jump)
  FFF37BB6  ED9505            mov.l   14h[r9], r5
  FFF37BB9  EF71              mov.l   r7, r1
  FFF37BBB  7F15              jsr     r5
  FFF37BBD  6101              cmp     #0, r1
  FFF37BBF  2118              bne.b   loc_FFF37BD7  ; XREF OUT: 0xFFF37BD7:loc_FFF37BD7
  FFF37BC1  ED940B            mov.l   2Ch[r9], r4
  FFF37BC4  4B74              add     r7, r4
  FFF37BC6  5845              movu.b  [r4], r5
  FFF37BC8  FB42B0070000      mov.l   #byte_7B0, r4  ; XREF OUT: 0x000007B0:byte_7B0
  FFF37BCE  FE0645            mov.b   r5, [r6, r4]
loc_FFF37BD1:
  ; XREF IN: 0xFFF37BB4(Code_Near_Jump)
  FFF37BD1  6216              add     #1, r6
  FFF37BD3  5B66              movu.b  r6, r6
  FFF37BD5  EF68              mov.l   r6, r8
loc_FFF37BD7:
  ; XREF IN: 0xFFF37BBF(Code_Near_Jump)
  FFF37BD7  6217              add     #1, r7
  FFF37BD9  6148              cmp     #4, r8
  FFF37BDB  29C6              blt.b   loc_FFF37BA1  ; XREF OUT: 0xFFF37BA1:loc_FFF37BA1
  FFF37BDD  5B77              movu.b  r7, r7
  FFF37BDF  47A7              cmp     r10, r7
  FFF37BE1  2BBC              ble.b   loc_FFF37B9D  ; XREF OUT: 0xFFF37B9D:loc_FFF37B9D
  FFF37BE3  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37BE9  5845              movu.b  [r4], r5
  FFF37BEB  61F5              cmp     #0Fh, r5
  FFF37BED  2163              bne.b   loc_FFF37C50  ; XREF OUT: 0xFFF37C50:loc_FFF37C50
  FFF37BEF  6608              mov.l   #0, r8
  FFF37BF1  EF86              mov.l   r8, r6
  FFF37BF3  EF89              mov.l   r8, r9
  FFF37BF5  EF87              mov.l   r8, r7
  FFF37BF7  666A              mov.l   #6, r10
  FFF37BF9  FBB218080000      mov.l   #byte_818, r11  ; XREF OUT: 0x00000818:byte_818
loc_FFF37BFF:
  ; XREF IN: 0xFFF37C4E(Code_Near_Jump)
  FFF37BFF  719164            add     #64h, r9, r1 ; 'd'
  FFF37C02  5B11              movu.b  r1, r1
  FFF37C04  05EC34FF          bsr.a   sub_FFF2B0F0  ; XREF OUT: 0xFFF2B0F0:sub_FFF2B0F0
  FFF37C08  FBE24ED50000      mov.l   #byte_D54E, r14  ; XREF OUT: 0x0000D54E:byte_D54E
  FFF37C0E  ECE4              mov.l   [r14], r4
  FFF37C10  FF2576            add     r7, r6, r5
  FFF37C13  6216              add     #1, r6
  FFF37C15  FBF214080000      mov.l   #byte_814, r15  ; XREF OUT: 0x00000814:byte_814
  FFF37C1B  5B66              movu.b  r6, r6
  FFF37C1D  FE25F4            mov.l   r4, [r5, r15]
  FFF37C20  6126              cmp     #2, r6
  FFF37C22  2128              bne.b   loc_FFF37C4A  ; XREF OUT: 0xFFF37C4A:loc_FFF37C4A
  FFF37C24  FDC185            shll    #1, r8, r5
  FFF37C27  6C25              shll    #2, r5
  FFF37C29  FF22F5            add     r15, r5, r2
  FFF37C2C  EC24              mov.l   [r2], r4
  FFF37C2E  FF21B5            add     r11, r5, r1
  FFF37C31  6606              mov.l   #0, r6
  FFF37C33  068414            cmp     [r1].l, r4
  FFF37C36  250D              bleu.b  loc_FFF37C43  ; XREF OUT: 0xFFF37C43:loc_FFF37C43
  FFF37C38  FDC383            shll    #3, r8, r3
  FFF37C3B  4BC3              add     r12, r3
  FFF37C3D  AEBB              mov.l   6Ch[r3], r3
  FFF37C3F  E314              mov.l   r4, [r1]
  FFF37C41  E323              mov.l   r3, [r2]
loc_FFF37C43:
  ; XREF IN: 0xFFF37C36(Code_Near_Jump)
  FFF37C43  6218              add     #1, r8
  FFF37C45  5B88              movu.b  r8, r8
  FFF37C47  FDC187            shll    #1, r8, r7
loc_FFF37C4A:
  ; XREF IN: 0xFFF37C22(Code_Near_Jump)
  FFF37C4A  6219              add     #1, r9
  FFF37C4C  601A              sub     #1, r10
  FFF37C4E  21B1              bne.b   loc_FFF37BFF  ; XREF OUT: 0xFFF37BFF:loc_FFF37BFF
loc_FFF37C50:
  ; XREF IN: 0xFFF37BED(Code_Near_Jump)
  FFF37C50  3F6C07            rtsd    #1Ch, r6-r12
