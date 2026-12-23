; ============================================================================
; Function: sub_FFF22762
; Address:  0xFFF22762 - 0xFFF22835 (size=211 bytes, chunks=1)
; Callees (16):
;   -> 0xFFF22AB1 (sub_FFF22AB1) [Code_Near_Call]
;   -> 0xFFF22ACD (sub_FFF22ACD) [Code_Near_Call]
;   -> 0xFFF22B0B (sub_FFF22B0B) [Code_Near_Call]
;   -> 0xFFF22B57 (sub_FFF22B57) [Code_Near_Call]
;   -> 0xFFF1AA5B (sub_FFF1AA5B) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF1A9AD (sub_FFF1A9AD) [Code_Near_Call]
;   -> 0xFFF0E540 (sub_FFF0E540) [Code_Near_Call]
;   -> 0xFFF3F446 (sub_FFF3F446) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3EEC4 (sub_FFF3EEC4) [Code_Near_Call]
;   -> 0xFFF22661 (sub_FFF22661) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF22835 (sub_FFF22835) [Code_Near_Call]
;   -> 0xFFF229E6 (sub_FFF229E6) [Code_Near_Call]
; ============================================================================

sub_FFF22762:
  ; XREF IN: 0xFFF7F8E4(Data_Offset)
  FFF22762  7EA6              push.l  r6
  FFF22764  6080              sub     #8, sp
  FFF22766  394B03            bsr.w   sub_FFF22AB1  ; XREF OUT: 0xFFF22AB1:sub_FFF22AB1
  FFF22769  6101              cmp     #0, r1
  FFF2276B  1C                bne.s   loc_FFF2276F  ; XREF OUT: 0xFFF2276F:loc_FFF2276F
  FFF2276C  396103            bsr.w   sub_FFF22ACD  ; XREF OUT: 0xFFF22ACD:sub_FFF22ACD
loc_FFF2276F:
  ; XREF IN: 0xFFF2276B(Code_Near_Jump)
  FFF2276F  FB5203D60000      mov.l   #byte_D603, r5  ; XREF OUT: 0x0000D603:byte_D603
  FFF22775  F5550B            btst    #5, 0Bh[r5].b
  FFF22778  2014              beq.b   loc_FFF2278C  ; XREF OUT: 0xFFF2278C:loc_FFF2278C
  FFF2277A  FB6207D60000      mov.l   #byte_D607, r6  ; XREF OUT: 0x0000D607:byte_D607
  FFF22780  0E                bra.s   loc_FFF22786  ; XREF OUT: 0xFFF22786:loc_FFF22786
loc_FFF22781:
  ; XREF IN: 0xFFF2278A(Code_Near_Jump)
  FFF22781  6601              mov.l   #0, r1
  FFF22783  398803            bsr.w   sub_FFF22B0B  ; XREF OUT: 0xFFF22B0B:sub_FFF22B0B
loc_FFF22786:
  ; XREF IN: 0xFFF22780(Code_Near_Jump)
  FFF22786  5865              movu.b  [r6], r5
  FFF22788  61F5              cmp     #0Fh, r5
  FFF2278A  20F7              beq.b   loc_FFF22781  ; XREF OUT: 0xFFF22781:loc_FFF22781
loc_FFF2278C:
  ; XREF IN: 0xFFF22778(Code_Near_Jump)
  FFF2278C  FB1203D60000      mov.l   #byte_D603, r1  ; XREF OUT: 0x0000D603:byte_D603
  FFF22792  39C503            bsr.w   sub_FFF22B57  ; XREF OUT: 0xFFF22B57:sub_FFF22B57
  FFF22795  FB2203D60000      mov.l   #byte_D603, r2  ; XREF OUT: 0x0000D603:byte_D603
  FFF2279B  F82400            mov.b   #0, [r2]
  FFF2279E  EF01              mov.l   sp, r1
  FFF227A0  6653              mov.l   #5, r3
  FFF227A2  05B982FF          bsr.a   sub_FFF1AA5B  ; XREF OUT: 0xFFF1AA5B:sub_FFF1AA5B
  FFF227A6  FB220DB6F9FF      mov.l   #unk_FFF9B60D, r2  ; XREF OUT: 0xFFF9B60D:unk_FFF9B60D
  FFF227AC  EF01              mov.l   sp, r1
  FFF227AE  6653              mov.l   #5, r3
  FFF227B0  054B8E05          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF227B4  6101              cmp     #0, r1
  FFF227B6  2A59              bgt.b   loc_FFF2280F  ; XREF OUT: 0xFFF2280F:loc_FFF2280F
  FFF227B8  EF01              mov.l   sp, r1
  FFF227BA  05F381FF          bsr.a   sub_FFF1A9AD  ; XREF OUT: 0xFFF1A9AD:sub_FFF1A9AD
  FFF227BE  EF16              mov.l   r1, r6
  FFF227C0  0580BDFE          bsr.a   sub_FFF0E540  ; XREF OUT: 0xFFF0E540:sub_FFF0E540
  FFF227C4  7C71              btst    #7, r1
  FFF227C6  2149              bne.b   loc_FFF2280F  ; XREF OUT: 0xFFF2280F:loc_FFF2280F
  FFF227C8  EF61              mov.l   r6, r1
  FFF227CA  057CCC01          bsr.a   sub_FFF3F446  ; XREF OUT: 0xFFF3F446:sub_FFF3F446
  FFF227CE  711600            add     #0, r1, r6
  FFF227D1  203E              beq.b   loc_FFF2280F  ; XREF OUT: 0xFFF2280F:loc_FFF2280F
  FFF227D3  0561C101          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF227D7  053BC201          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF227DB  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF227E1  E346              mov.l   r6, [r4]
  FFF227E3  05E1C601          bsr.a   sub_FFF3EEC4  ; XREF OUT: 0xFFF3EEC4:sub_FFF3EEC4
  FFF227E7  397AFE            bsr.w   sub_FFF22661  ; XREF OUT: 0xFFF22661:sub_FFF22661
  FFF227EA  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF227F0  5845              movu.b  [r4], r5
  FFF227F2  755530            cmp     #30h, r5 ; '0'
  FFF227F5  2113              bne.b   loc_FFF22808  ; XREF OUT: 0xFFF22808:loc_FFF22808
  FFF227F7  FB223528F2FF      mov.l   #sub_FFF22835, r2  ; XREF OUT: 0xFFF22835:sub_FFF22835
  FFF227FD  6624              mov.l   #2, r4
  FFF227FF  754325            mov.l   #25h, r3 ; '%'
  FFF22802  EF21              mov.l   r2, r1
  FFF22804  394CC4            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22807  0C                bra.s   loc_FFF2280B  ; XREF OUT: 0xFFF2280B:loc_FFF2280B
loc_FFF22808:
  ; XREF IN: 0xFFF227F5(Code_Near_Jump)
  FFF22808  392D00            bsr.w   sub_FFF22835  ; XREF OUT: 0xFFF22835:sub_FFF22835
loc_FFF2280B:
  ; XREF IN: 0xFFF22807(Code_Near_Jump)
  FFF2280B  6646              mov.l   #4, r6
  FFF2280D  2E23              bra.b   loc_FFF22830  ; XREF OUT: 0xFFF22830:loc_FFF22830
loc_FFF2280F:
  ; XREF IN: 0xFFF227B6(Code_Near_Jump), 0xFFF227C6(Code_Near_Jump), 0xFFF227D1(Code_Near_Jump)
  FFF2280F  39D701            bsr.w   sub_FFF229E6  ; XREF OUT: 0xFFF229E6:sub_FFF229E6
  FFF22812  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF22818  5845              movu.b  [r4], r5
  FFF2281A  EF16              mov.l   r1, r6
  FFF2281C  755530            cmp     #30h, r5 ; '0'
  FFF2281F  2111              bne.b   loc_FFF22830  ; XREF OUT: 0xFFF22830:loc_FFF22830
  FFF22821  6602              mov.l   #0, r2
  FFF22823  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF22829  6614              mov.l   #1, r4
  FFF2282B  EF23              mov.l   r2, r3
  FFF2282D  3923C4            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF22830:
  ; XREF IN: 0xFFF2280D(Code_Near_Jump), 0xFFF2281F(Code_Near_Jump)
  FFF22830  EF61              mov.l   r6, r1
  FFF22832  3F6603            rtsd    #0Ch, r6-r6
