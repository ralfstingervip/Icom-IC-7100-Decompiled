; ============================================================================
; Function: sub_FFF08AFC
; Address:  0xFFF08AFC - 0xFFF08BBB (size=191 bytes, chunks=1)
; Callees (7):
;   -> 0xFFF07836 (sub_FFF07836) [Code_Near_Call]
;   -> 0xFFF1AAED (sub_FFF1AAED) [Code_Near_Call]
;   -> 0xFFF1B259 (sub_FFF1B259) [Code_Near_Call]
;   -> 0xFFF17B85 (sub_FFF17B85) [Code_Near_Call]
;   -> 0xFFF17AE8 (sub_FFF17AE8) [Code_Near_Call]
;   -> 0xFFF17D3C (sub_FFF17D3C) [Code_Near_Call]
;   -> 0xFFF3C4ED (sub_FFF3C4ED) [Code_Near_Call]
; ============================================================================

sub_FFF08AFC:
  ; XREF IN: 0xFFF7DB14(Data_Offset)
  FFF08AFC  6E69              pushm   r6-r9
  FFF08AFE  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF08B04  B0CE              movu.b  3[r4], r6
  FFF08B06  EF17              mov.l   r1, r7
  FFF08B08  EF61              mov.l   r6, r1
  FFF08B0A  392CED            bsr.w   sub_FFF07836  ; XREF OUT: 0xFFF07836:sub_FFF07836
  FFF08B0D  6628              mov.l   #2, r8
  FFF08B0F  6101              cmp     #0, r1
  FFF08B11  3BA500            bne.w   loc_FFF08BB6  ; XREF OUT: 0xFFF08BB6:loc_FFF08BB6
  FFF08B14  6017              sub     #1, r7
  FFF08B16  5B77              movu.b  r7, r7
  FFF08B18  FB22C7890000      mov.l   #byte_89C7, r2  ; XREF OUT: 0x000089C7:byte_89C7
  FFF08B1E  FB129180F9FF      mov.l   #unk_FFF98091, r1  ; XREF OUT: 0xFFF98091:unk_FFF98091
  FFF08B24  EF73              mov.l   r7, r3
  FFF08B26  EF29              mov.l   r2, r9
  FFF08B28  05C51F01          bsr.a   sub_FFF1AAED  ; XREF OUT: 0xFFF1AAED:sub_FFF1AAED
  FFF08B2C  6101              cmp     #0, r1
  FFF08B2E  3A8800            beq.w   loc_FFF08BB6  ; XREF OUT: 0xFFF08BB6:loc_FFF08BB6
  FFF08B31  FB5259A80000      mov.l   #byte_A859, r5  ; XREF OUT: 0x0000A859:byte_A859
  FFF08B37  5854              movu.b  [r5], r4
  FFF08B39  6104              cmp     #0, r4
  FFF08B3B  2015              beq.b   loc_FFF08B50  ; XREF OUT: 0xFFF08B50:loc_FFF08B50
  FFF08B3D  4764              cmp     r6, r4
  FFF08B3F  2011              beq.b   loc_FFF08B50  ; XREF OUT: 0xFFF08B50:loc_FFF08B50
  FFF08B41  75432A            mov.l   #2Ah, r3 ; '*'
  FFF08B44  EF72              mov.l   r7, r2
  FFF08B46  EF91              mov.l   r9, r1
  FFF08B48  05112701          bsr.a   sub_FFF1B259  ; XREF OUT: 0xFFF1B259:sub_FFF1B259
  FFF08B4C  6101              cmp     #0, r1
  FFF08B4E  2168              bne.b   loc_FFF08BB6  ; XREF OUT: 0xFFF08BB6:loc_FFF08BB6
loc_FFF08B50:
  ; XREF IN: 0xFFF08B3B(Code_Near_Jump), 0xFFF08B3F(Code_Near_Jump)
  FFF08B50  6603              mov.l   #0, r3
  FFF08B52  EF32              mov.l   r3, r2
  FFF08B54  EF94              mov.l   r9, r4
  FFF08B56  2E13              bra.b   loc_FFF08B69  ; XREF OUT: 0xFFF08B69:loc_FFF08B69
loc_FFF08B58:
  ; XREF IN: 0xFFF08B6B(Code_Near_Jump)
  FFF08B58  FD3845            movu.b  [r4+], r5
  FFF08B5B  75552A            cmp     #2Ah, r5 ; '*'
  FFF08B5E  19                bne.s   loc_FFF08B67  ; XREF OUT: 0xFFF08B67:loc_FFF08B67
  FFF08B5F  6213              add     #1, r3
  FFF08B61  5B33              movu.b  r3, r3
  FFF08B63  6123              cmp     #2, r3
  FFF08B65  2808              bge.b   loc_FFF08B6D  ; XREF OUT: 0xFFF08B6D:loc_FFF08B6D
loc_FFF08B67:
  ; XREF IN: 0xFFF08B5E(Code_Near_Jump)
  FFF08B67  6212              add     #1, r2
loc_FFF08B69:
  ; XREF IN: 0xFFF08B56(Code_Near_Jump)
  FFF08B69  4772              cmp     r7, r2
  FFF08B6B  29ED              blt.b   loc_FFF08B58  ; XREF OUT: 0xFFF08B58:loc_FFF08B58
loc_FFF08B6D:
  ; XREF IN: 0xFFF08B65(Code_Near_Jump)
  FFF08B6D  6113              cmp     #1, r3
  FFF08B6F  2A47              bgt.b   loc_FFF08BB6  ; XREF OUT: 0xFFF08BB6:loc_FFF08BB6
  FFF08B71  EF61              mov.l   r6, r1
  FFF08B73  0512F000          bsr.a   sub_FFF17B85  ; XREF OUT: 0xFFF17B85:sub_FFF17B85
  FFF08B77  754346            mov.l   #46h, r3 ; 'F'
  FFF08B7A  754220            mov.l   #20h, r2 ; ' '
  FFF08B7D  7F88              sstr.b
  FFF08B7F  EF61              mov.l   r6, r1
  FFF08B81  0504F000          bsr.a   sub_FFF17B85  ; XREF OUT: 0xFFF17B85:sub_FFF17B85
  FFF08B85  EF73              mov.l   r7, r3
  FFF08B87  EF92              mov.l   r9, r2
  FFF08B89  7F8F              smovf
  FFF08B8B  EF61              mov.l   r6, r1
  FFF08B8D  055BEF00          bsr.a   sub_FFF17AE8  ; XREF OUT: 0xFFF17AE8:sub_FFF17AE8
  FFF08B91  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF08B97  FB425BA80000      mov.l   #byte_A85B, r4  ; XREF OUT: 0x0000A85B:byte_A85B
  FFF08B9D  F054              bset    #4, [r5].b
  FFF08B9F  4446              cmp     [r4], r6
  FFF08BA1  1D                bne.s   loc_FFF08BA6  ; XREF OUT: 0xFFF08BA6:loc_FFF08BA6
  FFF08BA2  059AF100          bsr.a   sub_FFF17D3C  ; XREF OUT: 0xFFF17D3C:sub_FFF17D3C
loc_FFF08BA6:
  ; XREF IN: 0xFFF08BA1(Code_Near_Jump)
  FFF08BA6  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF08BAC  45463C            cmp     3Ch[r4], r6
  FFF08BAF  1D                bne.s   loc_FFF08BB4  ; XREF OUT: 0xFFF08BB4:loc_FFF08BB4
  FFF08BB0  053D3903          bsr.a   sub_FFF3C4ED  ; XREF OUT: 0xFFF3C4ED:sub_FFF3C4ED
loc_FFF08BB4:
  ; XREF IN: 0xFFF08BAF(Code_Near_Jump)
  FFF08BB4  6608              mov.l   #0, r8
loc_FFF08BB6:
  ; XREF IN: 0xFFF08B11(Code_Near_Jump), 0xFFF08B2E(Code_Near_Jump), 0xFFF08B4E(Code_Near_Jump), 0xFFF08B6F(Code_Near_Jump)
  FFF08BB6  EF81              mov.l   r8, r1
  FFF08BB8  3F6904            rtsd    #10h, r6-r9
