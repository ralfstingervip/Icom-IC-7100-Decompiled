; ============================================================================
; Function: sub_FFF0C94B
; Address:  0xFFF0C94B - 0xFFF0C95B (size=2366 bytes, chunks=3)
; Callers (4):
;   <- 0xFFF1CD10 (sub_FFF1CC36) [Code_Near_Call]
;   <- 0xFFF28CF3 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF29063 (sub_FFF28FBC) [Code_Near_Call]
;   <- 0xFFF29275 (sub_FFF29139) [Code_Near_Call]
; Callees (50):
;   -> 0xFFF0C95B (sub_FFF0C95B) [Code_Near_Call]
;   -> 0xFFF0CA6C (sub_FFF0CA6C) [Code_Near_Call]
;   -> 0xFFF0CAC9 (sub_FFF0CAC9) [Code_Near_Call]
;   -> 0xFFF0D353 (sub_FFF0D353) [Code_Near_Call]
;   -> 0xFFF0D6AF (sub_FFF0D6AF) [Code_Near_Call]
;   -> 0xFFF661CF (sub_FFF661CF) [Code_Near_Call]
;   -> 0xFFF5CFC9 (sub_FFF5CFC9) [Code_Near_Call]
;   -> 0xFFF5E13A (sub_FFF5E13A) [Code_Near_Call]
;   -> 0xFFF5E27D (sub_FFF5E27D) [Code_Near_Call]
;   -> 0xFFF29C7C (sub_FFF29C7C) [Code_Near_Call]
;   -> 0xFFF29C9F (sub_FFF29C9F) [Code_Near_Call]
;   -> 0xFFF0CA3F (sub_FFF0CA3F) [Code_Near_Call]
;   -> 0xFFF5CFDB (sub_FFF5CFDB) [Code_Near_Call]
;   -> 0xFFF1AE70 (sub_FFF1AE70) [Code_Near_Call]
;   -> 0xFFF29D18 (sub_FFF29D18) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF5E20D (sub_FFF5E20D) [Code_Near_Call]
;   -> 0xFFF7B621 (sub_FFF7B621) [Code_Near_Call]
;   -> 0xFFF1AEBA (sub_FFF1AEBA) [Code_Near_Call]
;   -> 0xFFF0DA02 (sub_FFF0DA02) [Code_Near_Call]
;   -> 0xFFF29C6C (sub_FFF29C6C) [Code_Near_Call]
;   -> 0xFFF0D815 (sub_FFF0D815) [Code_Near_Call]
;   -> 0xFFF1D4EB (sub_FFF1D4EB) [Code_Near_Call]
;   -> 0xFFF1D52B (sub_FFF1D52B) [Code_Near_Call]
;   -> 0xFFF5E1CD (sub_FFF5E1CD) [Code_Near_Call]
;   -> 0xFFF5E1E1 (sub_FFF5E1E1) [Code_Near_Call]
;   -> 0xFFF0C33E (sub_FFF0C33E) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF1754D (sub_FFF1754D) [Code_Near_Call]
;   -> 0xFFF6F26B (sub_FFF6F26B) [Code_Near_Call]
;   -> 0xFFF6D9D8 (sub_FFF6D9D8) [Code_Near_Call]
;   -> 0xFFF701FA (sub_FFF701FA) [Code_Near_Call]
;   -> 0xFFF5DC0C (sub_FFF5DC0C) [Code_Near_Call]
;   -> 0xFFF5E117 (sub_FFF5E117) [Code_Near_Call]
;   -> 0xFFF0D3B1 (sub_FFF0D3B1) [Code_Near_Call]
;   -> 0xFFF5CE59 (sub_FFF5CE59) [Code_Near_Call]
;   -> 0xFFF5DF48 (sub_FFF5DF48) [Code_Near_Call]
;   -> 0xFFF5E0D7 (sub_FFF5E0D7) [Code_Near_Call]
;   -> 0xFFF0DA4A (sub_FFF0DA4A) [Code_Near_Call]
;   -> 0xFFF5E175 (sub_FFF5E175) [Code_Near_Call]
;   -> 0xFFF0D89D (sub_FFF0D89D) [Code_Near_Call]
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
;   -> 0xFFF430F9 (sub_FFF430F9) [Code_Near_Call]
;   -> 0xFFF6B387 (sub_FFF6B387) [Code_Near_Call]
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF6593C (sub_FFF6593C) [Code_Near_Call]
;   -> 0xFFF65922 (sub_FFF65922) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
; Strings referenced (3):
;   0xFFF9DCB9: 'MapRev='
;   0xFFF9DCC1: 'EtcData='
;   0xFFF9DCCE: '#CD='
; ============================================================================

; --- Chunk 0xFFF0C94B..0xFFF0C95B ---
sub_FFF0C94B:
  ; XREF IN: 0xFFF1CD10(Code_Near_Call), 0xFFF28CF3(Code_Near_Call), 0xFFF29063(Code_Near_Call), 0xFFF29275(Code_Near_Call)
  FFF0C94B  FB426F8B0000      mov.l   #byte_8B6F, r4  ; XREF OUT: 0x00008B6F:byte_8B6F
  FFF0C951  5845              movu.b  [r4], r5
  FFF0C953  6105              cmp     #0, r5
  FFF0C955  14                beq.s   loc_FFF0C959  ; XREF OUT: 0xFFF0C959:loc_FFF0C959
  FFF0C956  38D911            bra.w   loc_FFF0DB2F  ; XREF OUT: 0xFFF0DB2F:loc_FFF0DB2F
loc_FFF0C959:
  ; XREF IN: 0xFFF0C955(Code_Near_Jump)
  FFF0C959  2EDA              bra.b   loc_FFF0C933  ; XREF OUT: 0xFFF0C933:loc_FFF0C933
; --- Chunk 0xFFF0C933..0xFFF0C94B ---
loc_FFF0C933:
  ; XREF IN: 0xFFF0C959(Code_Near_Jump)
  FFF0C933  7EA6              push.l  r6
  FFF0C935  392600            bsr.w   sub_FFF0C95B  ; XREF OUT: 0xFFF0C95B:sub_FFF0C95B
  FFF0C938  EF16              mov.l   r1, r6
  FFF0C93A  393201            bsr.w   sub_FFF0CA6C  ; XREF OUT: 0xFFF0CA6C:sub_FFF0CA6C
  FFF0C93D  398C01            bsr.w   sub_FFF0CAC9  ; XREF OUT: 0xFFF0CAC9:sub_FFF0CAC9
  FFF0C940  39130A            bsr.w   sub_FFF0D353  ; XREF OUT: 0xFFF0D353:sub_FFF0D353
  FFF0C943  396C0D            bsr.w   sub_FFF0D6AF  ; XREF OUT: 0xFFF0D6AF:sub_FFF0D6AF
  FFF0C946  EF61              mov.l   r6, r1
  FFF0C948  3F6601            rtsd    #4, r6-r6
; --- Chunk 0xFFF0DB2F..0xFFF0E445 ---
loc_FFF0DB2F:
  ; XREF IN: 0xFFF0C956(Code_Near_Jump)
  FFF0DB2F  6E69              pushm   r6-r9
  FFF0DB31  7100E8            add     #-18h, sp, sp
  FFF0DB34  FB826F8B0000      mov.l   #byte_8B6F, r8  ; XREF OUT: 0x00008B6F:byte_8B6F
  FFF0DB3A  5885              movu.b  [r8], r5
  FFF0DB3C  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF0DB42  6115              cmp     #1, r5
  FFF0DB44  3B3004            bne.w   loc_FFF0DF74  ; XREF OUT: 0xFFF0DF74:loc_FFF0DF74
  FFF0DB47  5845              movu.b  [r4], r5
  FFF0DB49  6105              cmp     #0, r5
  FFF0DB4B  12                beq.s   loc_FFF0DB55  ; XREF OUT: 0xFFF0DB55:loc_FFF0DB55
  FFF0DB4C  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF0DB52  F84400            mov.b   #0, [r4]
loc_FFF0DB55:
  ; XREF IN: 0xFFF0DB4B(Code_Near_Jump)
  FFF0DB55  FB92708B0000      mov.l   #byte_8B70, r9  ; XREF OUT: 0x00008B70:byte_8B70
  FFF0DB5B  5895              movu.b  [r9], r5
  FFF0DB5D  6195              cmp     #9, r5
  FFF0DB5F  2153              bne.b   loc_FFF0DBB2  ; XREF OUT: 0xFFF0DBB2:loc_FFF0DBB2
  FFF0DB61  056E8605          bsr.a   sub_FFF661CF  ; XREF OUT: 0xFFF661CF:sub_FFF661CF
  FFF0DB65  6101              cmp     #0, r1
  FFF0DB67  204B              beq.b   loc_FFF0DBB2  ; XREF OUT: 0xFFF0DBB2:loc_FFF0DBB2
  FFF0DB69  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF0DB6F  5845              movu.b  [r4], r5
  FFF0DB71  61E5              cmp     #0Eh, r5
  FFF0DB73  213F              bne.b   loc_FFF0DBB2  ; XREF OUT: 0xFFF0DBB2:loc_FFF0DBB2
  FFF0DB75  0554F404          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF0DB79  6101              cmp     #0, r1
  FFF0DB7B  2037              beq.b   loc_FFF0DBB2  ; XREF OUT: 0xFFF0DBB2:loc_FFF0DBB2
  FFF0DB7D  FB42C28A0000      mov.l   #byte_8AC2, r4  ; XREF OUT: 0x00008AC2:byte_8AC2
  FFF0DB83  5845              movu.b  [r4], r5
  FFF0DB85  6105              cmp     #0, r5
  FFF0DB87  2113              bne.b   loc_FFF0DB9A  ; XREF OUT: 0xFFF0DB9A:loc_FFF0DB9A
  FFF0DB89  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0DB8F  594533            movu.b  33h[r4], r5
  FFF0DB92  FB42C78B0000      mov.l   #byte_8BC7, r4  ; XREF OUT: 0x00008BC7:byte_8BC7
  FFF0DB98  C345              mov.b   r5, [r4]
loc_FFF0DB9A:
  ; XREF IN: 0xFFF0DB87(Code_Near_Jump)
  FFF0DB9A  6604              mov.l   #0, r4
  FFF0DB9C  FB3200040000      mov.l   #byte_400, r3  ; XREF OUT: 0x00000400:byte_400
  FFF0DBA2  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF0DBA8  EF42              mov.l   r4, r2
  FFF0DBAA  05900505          bsr.a   sub_FFF5E13A  ; XREF OUT: 0xFFF5E13A:sub_FFF5E13A
  FFF0DBAE  F89402            mov.b   #2, [r9]
  FFF0DBB1  0F                bra.s   loc_FFF0DBB8  ; XREF OUT: 0xFFF0DBB8:loc_FFF0DBB8
loc_FFF0DBB2:
  ; XREF IN: 0xFFF0DB5F(Code_Near_Jump), 0xFFF0DB67(Code_Near_Jump), 0xFFF0DB73(Code_Near_Jump), 0xFFF0DB7B(Code_Near_Jump)
  FFF0DBB2  5895              movu.b  [r9], r5
  FFF0DBB4  6125              cmp     #2, r5
  FFF0DBB6  215D              bne.b   loc_FFF0DC13  ; XREF OUT: 0xFFF0DC13:loc_FFF0DC13
loc_FFF0DBB8:
  ; XREF IN: 0xFFF0DBB1(Code_Near_Jump)
  FFF0DBB8  EF01              mov.l   sp, r1
  FFF0DBBA  05C30605          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF0DBBE  6101              cmp     #0, r1
  FFF0DBC0  2137              bne.b   loc_FFF0DBF7  ; XREF OUT: 0xFFF0DBF7:loc_FFF0DBF7
  FFF0DBC2  FB128C030000      mov.l   #byte_38C, r1  ; XREF OUT: 0x0000038C:byte_38C
  FFF0DBC8  05B4C001          bsr.a   sub_FFF29C7C  ; XREF OUT: 0xFFF29C7C:sub_FFF29C7C
  FFF0DBCC  FB223C82F9FF      mov.l   #unk_FFF9823C, r2  ; XREF OUT: 0xFFF9823C:unk_FFF9823C
  FFF0DBD2  FB128C030000      mov.l   #byte_38C, r1  ; XREF OUT: 0x0000038C:byte_38C
  FFF0DBD8  6663              mov.l   #6, r3
  FFF0DBDA  05C5C001          bsr.a   sub_FFF29C9F  ; XREF OUT: 0xFFF29C9F:sub_FFF29C9F
  FFF0DBDE  FB12C88B0000      mov.l   #byte_8BC8, r1  ; XREF OUT: 0x00008BC8:byte_8BC8
  FFF0DBE4  754310            mov.l   #10h, r3
  FFF0DBE7  6602              mov.l   #0, r2
  FFF0DBE9  7F88              sstr.b
  FFF0DBEB  FB42C38A0000      mov.l   #byte_8AC3, r4  ; XREF OUT: 0x00008AC3:byte_8AC3
  FFF0DBF1  F84401            mov.b   #1, [r4]
  FFF0DBF4  387202            bra.w   loc_FFF0DE66  ; XREF OUT: 0xFFF0DE66:loc_FFF0DE66
loc_FFF0DBF7:
  ; XREF IN: 0xFFF0DBC0(Code_Near_Jump)
  FFF0DBF7  7501FF            cmp     #-1, r1
  FFF0DBFA  2119              bne.b   loc_FFF0DC13  ; XREF OUT: 0xFFF0DC13:loc_FFF0DC13
  FFF0DBFC  6601              mov.l   #0, r1
  FFF0DBFE  3941EE            bsr.w   sub_FFF0CA3F  ; XREF OUT: 0xFFF0CA3F:sub_FFF0CA3F
  FFF0DC01  6605              mov.l   #0, r5
  FFF0DC03  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF0DC09  C395              mov.b   r5, [r9]
  FFF0DC0B  C345              mov.b   r5, [r4]
  FFF0DC0D  C385              mov.b   r5, [r8]
  FFF0DC0F  05CCF304          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
loc_FFF0DC13:
  ; XREF IN: 0xFFF0DBB6(Code_Near_Jump), 0xFFF0DBFA(Code_Near_Jump)
  FFF0DC13  5895              movu.b  [r9], r5
  FFF0DC15  6145              cmp     #4, r5
  FFF0DC17  3B5F02            bne.w   loc_FFF0DE76  ; XREF OUT: 0xFFF0DE76:loc_FFF0DE76
  FFF0DC1A  EF01              mov.l   sp, r1
  FFF0DC1C  05610605          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF0DC20  6101              cmp     #0, r1
  FFF0DC22  3B4902            bne.w   loc_FFF0DE6B  ; XREF OUT: 0xFFF0DE6B:loc_FFF0DE6B
  FFF0DC25  FB72718B0000      mov.l   #byte_8B71, r7  ; XREF OUT: 0x00008B71:byte_8B71
  FFF0DC2B  5875              movu.b  [r7], r5
  FFF0DC2D  FB8204040000      mov.l   #byte_404, r8  ; XREF OUT: 0x00000404:byte_404
  FFF0DC33  6105              cmp     #0, r5
  FFF0DC35  2160              bne.b   loc_FFF0DC95  ; XREF OUT: 0xFFF0DC95:loc_FFF0DC95
  FFF0DC37  EC85              mov.l   [r8], r5
  FFF0DC39  6195              cmp     #9, r5
  FFF0DC3B  3B3402            bne.w   loc_FFF0DE6F  ; XREF OUT: 0xFFF0DE6F:loc_FFF0DE6F
  FFF0DC3E  FB12748B0000      mov.l   #byte_8B74, r1  ; XREF OUT: 0x00008B74:byte_8B74
  FFF0DC44  6682              mov.l   #8, r2
  FFF0DC46  052AD200          bsr.a   sub_FFF1AE70  ; XREF OUT: 0xFFF1AE70:sub_FFF1AE70
  FFF0DC4A  6101              cmp     #0, r1
  FFF0DC4C  3A2302            beq.w   loc_FFF0DE6F  ; XREF OUT: 0xFFF0DE6F:loc_FFF0DE6F
  FFF0DC4F  6604              mov.l   #0, r4
  FFF0DC51  EF43              mov.l   r4, r3
  FFF0DC53  EF42              mov.l   r4, r2
loc_FFF0DC55:
  ; XREF IN: 0xFFF0DC6F(Code_Near_Jump)
  FFF0DC55  FBF2748B0000      mov.l   #byte_8B74, r15  ; XREF OUT: 0x00008B74:byte_8B74
  FFF0DC5B  FEC2F5            movu.b  [r2, r15], r5
  FFF0DC5E  5F44              movu.w  r4, r4
  FFF0DC60  6C44              shll    #4, r4
  FFF0DC62  7155D0            add     #-30h, r5, r5
  FFF0DC65  4B54              add     r5, r4
loc_FFF0DC67:
  ; XREF IN: 0xFFF0DC7D(Code_Near_Jump)
  FFF0DC67  6212              add     #1, r2
  FFF0DC69  6182              cmp     #8, r2
  FFF0DC6B  2814              bge.b   loc_FFF0DC7F  ; XREF OUT: 0xFFF0DC7F:loc_FFF0DC7F
  FFF0DC6D  6142              cmp     #4, r2
  FFF0DC6F  29E6              blt.b   loc_FFF0DC55  ; XREF OUT: 0xFFF0DC55:loc_FFF0DC55
  FFF0DC71  FEC2F5            movu.b  [r2, r15], r5
  FFF0DC74  5F33              movu.w  r3, r3
  FFF0DC76  6C43              shll    #4, r3
  FFF0DC78  7155D0            add     #-30h, r5, r5
  FFF0DC7B  4B53              add     r5, r3
  FFF0DC7D  2EEA              bra.b   loc_FFF0DC67  ; XREF OUT: 0xFFF0DC67:loc_FFF0DC67
loc_FFF0DC7F:
  ; XREF IN: 0xFFF0DC6B(Code_Near_Jump)
  FFF0DC7F  5F44              movu.w  r4, r4
  FFF0DC81  76049333          cmp     #3393h, r4
  FFF0DC85  3BEA01            bne.w   loc_FFF0DE6F  ; XREF OUT: 0xFFF0DE6F:loc_FFF0DE6F
  FFF0DC88  5F33              movu.w  r3, r3
  FFF0DC8A  6113              cmp     #1, r3
  FFF0DC8C  3BE301            bne.w   loc_FFF0DE6F  ; XREF OUT: 0xFFF0DE6F:loc_FFF0DE6F
  FFF0DC8F  F87401            mov.b   #1, [r7]
  FFF0DC92  38D401            bra.w   loc_FFF0DE66  ; XREF OUT: 0xFFF0DE66:loc_FFF0DE66
loc_FFF0DC95:
  ; XREF IN: 0xFFF0DC35(Code_Near_Jump)
  FFF0DC95  EC85              mov.l   [r8], r5
  FFF0DC97  6105              cmp     #0, r5
  FFF0DC99  2155              bne.b   loc_FFF0DCEE  ; XREF OUT: 0xFFF0DCEE:loc_FFF0DCEE
  FFF0DC9B  FB42C38A0000      mov.l   #byte_8AC3, r4  ; XREF OUT: 0x00008AC3:byte_8AC3
  FFF0DCA1  5845              movu.b  [r4], r5
  FFF0DCA3  6105              cmp     #0, r5
  FFF0DCA5  3A0D02            beq.w   loc_FFF0DEB2  ; XREF OUT: 0xFFF0DEB2:loc_FFF0DEB2
  FFF0DCA8  FB128C030000      mov.l   #byte_38C, r1  ; XREF OUT: 0x0000038C:byte_38C
  FFF0DCAE  056AC001          bsr.a   sub_FFF29D18  ; XREF OUT: 0xFFF29D18:sub_FFF29D18
  FFF0DCB2  FB22C88B0000      mov.l   #byte_8BC8, r2  ; XREF OUT: 0x00008BC8:byte_8BC8
  FFF0DCB8  FB12E4030000      mov.l   #byte_3E4, r1  ; XREF OUT: 0x000003E4:byte_3E4
  FFF0DCBE  754310            mov.l   #10h, r3
  FFF0DCC1  053AD906          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF0DCC5  6101              cmp     #0, r1
  FFF0DCC7  3BA801            bne.w   loc_FFF0DE6F  ; XREF OUT: 0xFFF0DE6F:loc_FFF0DE6F
  FFF0DCCA  FBF200040000      mov.l   #byte_400, r15  ; XREF OUT: 0x00000400:byte_400
  FFF0DCD0  6602              mov.l   #0, r2
  FFF0DCD2  FB42C38A0000      mov.l   #byte_8AC3, r4  ; XREF OUT: 0x00008AC3:byte_8AC3
  FFF0DCD8  ECF1              mov.l   [r15], r1
  FFF0DCDA  C342              mov.b   r2, [r4]
  FFF0DCDC  C372              mov.b   r2, [r7]
  FFF0DCDE  FB3204040000      mov.l   #byte_404, r3  ; XREF OUT: 0x00000404:byte_404
  FFF0DCE4  05290505          bsr.a   sub_FFF5E20D  ; XREF OUT: 0xFFF5E20D:sub_FFF5E20D
  FFF0DCE8  F89407            mov.b   #7, [r9]
  FFF0DCEB  389101            bra.w   loc_FFF0DE7C  ; XREF OUT: 0xFFF0DE7C:loc_FFF0DE7C
loc_FFF0DCEE:
  ; XREF IN: 0xFFF0DC99(Code_Near_Jump)
  FFF0DCEE  FB72748B0000      mov.l   #byte_8B74, r7  ; XREF OUT: 0x00008B74:byte_8B74
  FFF0DCF4  5875              movu.b  [r7], r5
  FFF0DCF6  755523            cmp     #23h, r5 ; '#'
  FFF0DCF9  3BD200            bne.w   loc_FFF0DDCB  ; XREF OUT: 0xFFF0DDCB:loc_FFF0DDCB
  FFF0DCFC  717601            add     #1, r7, r6
  FFF0DCFF  FB22B9DCF9FF      mov.l   #aMaprev, r2; "MapRev="  ; XREF OUT: 0xFFF9DCB9:aMaprev
  FFF0DD05  EF61              mov.l   r6, r1
  FFF0DD07  051AD906          bsr.a   sub_FFF7B621  ; XREF OUT: 0xFFF7B621:sub_FFF7B621
  FFF0DD0B  6101              cmp     #0, r1
  FFF0DD0D  202B              beq.b   loc_FFF0DD38  ; XREF OUT: 0xFFF0DD38:loc_FFF0DD38
  FFF0DD0F  EC81              mov.l   [r8], r1
  FFF0DD11  6682              mov.l   #8, r2
  FFF0DD13  6011              sub     #1, r1
  FFF0DD15  6604              mov.l   #0, r4
  FFF0DD17  2E10              bra.b   loc_FFF0DD27  ; XREF OUT: 0xFFF0DD27:loc_FFF0DD27
loc_FFF0DD19:
  ; XREF IN: 0xFFF0DD2B(Code_Near_Jump)
  FFF0DD19  FEC275            movu.b  [r2, r7], r5
  FFF0DD1C  EF43              mov.l   r4, r3
  FFF0DD1E  63A3              mul     #0Ah, r3
  FFF0DD20  7154D0            add     #-30h, r5, r4
  FFF0DD23  4B34              add     r3, r4
  FFF0DD25  6212              add     #1, r2
loc_FFF0DD27:
  ; XREF IN: 0xFFF0DD17(Code_Near_Jump)
  FFF0DD27  5B22              movu.b  r2, r2
  FFF0DD29  4712              cmp     r1, r2
  FFF0DD2B  21EE              bne.b   loc_FFF0DD19  ; XREF OUT: 0xFFF0DD19:loc_FFF0DD19
  FFF0DD2D  FB52C68B0000      mov.l   #byte_8BC6, r5  ; XREF OUT: 0x00008BC6:byte_8BC6
  FFF0DD33  C354              mov.b   r4, [r5]
  FFF0DD35  383101            bra.w   loc_FFF0DE66  ; XREF OUT: 0xFFF0DE66:loc_FFF0DE66
loc_FFF0DD38:
  ; XREF IN: 0xFFF0DD0D(Code_Near_Jump)
  FFF0DD38  FB22C1DCF9FF      mov.l   #aEtcdata, r2; "EtcData="  ; XREF OUT: 0xFFF9DCC1:aEtcdata
  FFF0DD3E  EF61              mov.l   r6, r1
  FFF0DD40  05E1D806          bsr.a   sub_FFF7B621  ; XREF OUT: 0xFFF7B621:sub_FFF7B621
  FFF0DD44  6101              cmp     #0, r1
  FFF0DD46  2061              beq.b   loc_FFF0DDA7  ; XREF OUT: 0xFFF0DDA7:loc_FFF0DDA7
  FFF0DD48  717809            add     #9, r7, r8
  FFF0DD4B  EF84              mov.l   r8, r4
  FFF0DD4D  6606              mov.l   #0, r6
  FFF0DD4F  6693              mov.l   #9, r3
loc_FFF0DD51:
  ; XREF IN: 0xFFF0DD6D(Code_Near_Jump)
  FFF0DD51  5845              movu.b  [r4], r5
  FFF0DD53  755530            cmp     #30h, r5 ; '0'
  FFF0DD56  2907              blt.b   loc_FFF0DD5D  ; XREF OUT: 0xFFF0DD5D:loc_FFF0DD5D
  FFF0DD58  755539            cmp     #39h, r5 ; '9'
  FFF0DD5B  2B0C              ble.b   loc_FFF0DD67  ; XREF OUT: 0xFFF0DD67:loc_FFF0DD67
loc_FFF0DD5D:
  ; XREF IN: 0xFFF0DD56(Code_Near_Jump)
  FFF0DD5D  755541            cmp     #41h, r5 ; 'A'
  FFF0DD60  290F              blt.b   loc_FFF0DD6F  ; XREF OUT: 0xFFF0DD6F:loc_FFF0DD6F
  FFF0DD62  755546            cmp     #46h, r5 ; 'F'
  FFF0DD65  2A0A              bgt.b   loc_FFF0DD6F  ; XREF OUT: 0xFFF0DD6F:loc_FFF0DD6F
loc_FFF0DD67:
  ; XREF IN: 0xFFF0DD5B(Code_Near_Jump)
  FFF0DD67  6216              add     #1, r6
  FFF0DD69  6214              add     #1, r4
  FFF0DD6B  6013              sub     #1, r3
  FFF0DD6D  21E4              bne.b   loc_FFF0DD51  ; XREF OUT: 0xFFF0DD51:loc_FFF0DD51
loc_FFF0DD6F:
  ; XREF IN: 0xFFF0DD60(Code_Near_Jump), 0xFFF0DD65(Code_Near_Jump)
  FFF0DD6F  5B66              movu.b  r6, r6
  FFF0DD71  EF67              mov.l   r6, r7
  FFF0DD73  6186              cmp     #8, r6
  FFF0DD75  250E              bleu.b  loc_FFF0DD83  ; XREF OUT: 0xFFF0DD83:loc_FFF0DD83
  FFF0DD77  FB4208040000      mov.l   #byte_408, r4  ; XREF OUT: 0x00000408:byte_408
  FFF0DD7D  F846FF            mov.l   #-1, [r4]
  FFF0DD80  38E600            bra.w   loc_FFF0DE66  ; XREF OUT: 0xFFF0DE66:loc_FFF0DE66
loc_FFF0DD83:
  ; XREF IN: 0xFFF0DD75(Code_Near_Jump)
  FFF0DD83  710104            add     #28h+var_24, sp, r1
  FFF0DD86  6683              mov.l   #8, r3
  FFF0DD88  754230            mov.l   #30h, r2 ; '0'
  FFF0DD8B  7F88              sstr.b
  FFF0DD8D  71010C            add     #28h+var_1C, sp, r1
  FFF0DD90  7E16              neg     r6
  FFF0DD92  4B61              add     r6, r1
  FFF0DD94  EF82              mov.l   r8, r2
  FFF0DD96  EF73              mov.l   r7, r3
  FFF0DD98  7F8F              smovf
  FFF0DD9A  710204            add     #28h+var_24, sp, r2
  FFF0DD9D  FB1208040000      mov.l   #byte_408, r1  ; XREF OUT: 0x00000408:byte_408
  FFF0DDA3  6683              mov.l   #8, r3
  FFF0DDA5  2E1F              bra.b   loc_FFF0DDC4  ; XREF OUT: 0xFFF0DDC4:loc_FFF0DDC4
loc_FFF0DDA7:
  ; XREF IN: 0xFFF0DD46(Code_Near_Jump)
  FFF0DDA7  FB22CADCF9FF      mov.l   #aCd, r2; "CD="  ; XREF OUT: 0xFFF9DCCA:aCd
  FFF0DDAD  EF61              mov.l   r6, r1
  FFF0DDAF  0572D806          bsr.a   sub_FFF7B621  ; XREF OUT: 0xFFF7B621:sub_FFF7B621
  FFF0DDB3  6101              cmp     #0, r1
  FFF0DDB5  3AB100            beq.w   loc_FFF0DE66  ; XREF OUT: 0xFFF0DE66:loc_FFF0DE66
  FFF0DDB8  717204            add     #4, r7, r2
  FFF0DDBB  FB12C88B0000      mov.l   #byte_8BC8, r1  ; XREF OUT: 0x00008BC8:byte_8BC8
  FFF0DDC1  754320            mov.l   #20h, r3 ; ' '
loc_FFF0DDC4:
  ; XREF IN: 0xFFF0DDA5(Code_Near_Jump)
  FFF0DDC4  05F6D000          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF0DDC8  389E00            bra.w   loc_FFF0DE66  ; XREF OUT: 0xFFF0DE66:loc_FFF0DE66
loc_FFF0DDCB:
  ; XREF IN: 0xFFF0DCF9(Code_Near_Jump)
  FFF0DDCB  FB42C58B0000      mov.l   #byte_8BC5, r4  ; XREF OUT: 0x00008BC5:byte_8BC5
  FFF0DDD1  5845              movu.b  [r4], r5
  FFF0DDD3  6616              mov.l   #1, r6
  FFF0DDD5  6105              cmp     #0, r5
  FFF0DDD7  2140              bne.b   loc_FFF0DE17  ; XREF OUT: 0xFFF0DE17:loc_FFF0DE17
  FFF0DDD9  FB52C68B0000      mov.l   #byte_8BC6, r5  ; XREF OUT: 0x00008BC6:byte_8BC6
  FFF0DDDF  5855              movu.b  [r5], r5
  FFF0DDE1  F84401            mov.b   #1, [r4]
  FFF0DDE4  6125              cmp     #2, r5
  FFF0DDE6  2B04              ble.b   loc_FFF0DDEA  ; XREF OUT: 0xFFF0DDEA:loc_FFF0DDEA
  FFF0DDE8  6606              mov.l   #0, r6
loc_FFF0DDEA:
  ; XREF IN: 0xFFF0DDE6(Code_Near_Jump)
  FFF0DDEA  FB4208040000      mov.l   #byte_408, r4  ; XREF OUT: 0x00000408:byte_408
  FFF0DDF0  EC41              mov.l   [r4], r1
  FFF0DDF2  71030C            add     #28h+var_1C, sp, r3
  FFF0DDF5  710210            add     #28h+var_18, sp, r2
  FFF0DDF8  390AFC            bsr.w   sub_FFF0DA02  ; XREF OUT: 0xFFF0DA02:sub_FFF0DA02
  FFF0DDFB  6101              cmp     #0, r1
  FFF0DDFD  12                beq.s   loc_FFF0DE07  ; XREF OUT: 0xFFF0DE07:loc_FFF0DE07
  FFF0DDFE  B489              movu.b  28h+var_15[sp], r1
  FFF0DE00  056CBE01          bsr.a   sub_FFF29C6C  ; XREF OUT: 0xFFF29C6C:sub_FFF29C6C
  FFF0DE04  6101              cmp     #0, r1
  FFF0DE06  1B                bne.s   loc_FFF0DE09  ; XREF OUT: 0xFFF0DE09:loc_FFF0DE09
loc_FFF0DE07:
  ; XREF IN: 0xFFF0DDFD(Code_Near_Jump)
  FFF0DE07  6606              mov.l   #0, r6
loc_FFF0DE09:
  ; XREF IN: 0xFFF0DE06(Code_Near_Jump)
  FFF0DE09  A905              mov.l   28h+var_18[sp], r5
  FFF0DE0B  FB42CB8A0000      mov.l   #byte_8ACB, r4  ; XREF OUT: 0x00008ACB:byte_8ACB
  FFF0DE11  C345              mov.b   r5, [r4]
  FFF0DE13  6106              cmp     #0, r6
  FFF0DE15  205A              beq.b   loc_FFF0DE6F  ; XREF OUT: 0xFFF0DE6F:loc_FFF0DE6F
loc_FFF0DE17:
  ; XREF IN: 0xFFF0DDD7(Code_Near_Jump)
  FFF0DE17  EC84              mov.l   [r8], r4
  FFF0DE19  7175FF            add     #-1, r7, r5
  FFF0DE1C  6603              mov.l   #0, r3
  FFF0DE1E  FE0453            mov.b   r3, [r4, r5]
  FFF0DE21  7143FF            add     #-1, r4, r3
  FFF0DE24  FB42C38A0000      mov.l   #byte_8AC3, r4  ; XREF OUT: 0x00008AC3:byte_8AC3
  FFF0DE2A  5845              movu.b  [r4], r5
  FFF0DE2C  6105              cmp     #0, r5
  FFF0DE2E  2031              beq.b   loc_FFF0DE5F  ; XREF OUT: 0xFFF0DE5F:loc_FFF0DE5F
  FFF0DE30  FB62D88B0000      mov.l   #byte_8BD8, r6  ; XREF OUT: 0x00008BD8:byte_8BD8
  FFF0DE36  EF72              mov.l   r7, r2
  FFF0DE38  EF61              mov.l   r6, r1
  FFF0DE3A  0580D000          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF0DE3E  EC83              mov.l   [r8], r3
  FFF0DE40  EF62              mov.l   r6, r2
  FFF0DE42  6013              sub     #1, r3
  FFF0DE44  FD748302          div     #2, r3
  FFF0DE48  FB128C030000      mov.l   #byte_38C, r1  ; XREF OUT: 0x0000038C:byte_38C
  FFF0DE4E  0551BE01          bsr.a   sub_FFF29C9F  ; XREF OUT: 0xFFF29C9F:sub_FFF29C9F
  FFF0DE52  FB42302C0000      mov.l   #byte_2C30, r4  ; XREF OUT: 0x00002C30:byte_2C30
  FFF0DE58  5C45              movu.w  [r4], r5
  FFF0DE5A  6215              add     #1, r5
  FFF0DE5C  D345              mov.w   r5, [r4]
  FFF0DE5E  08                bra.s   loc_FFF0DE66  ; XREF OUT: 0xFFF0DE66:loc_FFF0DE66
loc_FFF0DE5F:
  ; XREF IN: 0xFFF0DE2E(Code_Near_Jump)
  FFF0DE5F  EF71              mov.l   r7, r1
  FFF0DE61  5B32              movu.b  r3, r2
  FFF0DE63  39B2F9            bsr.w   sub_FFF0D815  ; XREF OUT: 0xFFF0D815:sub_FFF0D815
loc_FFF0DE66:
  ; XREF IN: 0xFFF0DBF4(Code_Near_Jump), 0xFFF0DC92(Code_Near_Jump), 0xFFF0DD35(Code_Near_Jump), 0xFFF0DD80(Code_Near_Jump), 0xFFF0DDB5(Code_Near_Jump), 0xFFF0DDC8(Code_Near_Jump), 0xFFF0DE5E(Code_Near_Jump)
  FFF0DE66  F89403            mov.b   #3, [r9]
  FFF0DE69  2E60              bra.b   loc_FFF0DEC9  ; XREF OUT: 0xFFF0DEC9:loc_FFF0DEC9
loc_FFF0DE6B:
  ; XREF IN: 0xFFF0DC22(Code_Near_Jump)
  FFF0DE6B  7501FF            cmp     #-1, r1
  FFF0DE6E  18                bne.s   loc_FFF0DE76  ; XREF OUT: 0xFFF0DE76:loc_FFF0DE76
loc_FFF0DE6F:
  ; XREF IN: 0xFFF0DC3B(Code_Near_Jump), 0xFFF0DC4C(Code_Near_Jump), 0xFFF0DC85(Code_Near_Jump), 0xFFF0DC8C(Code_Near_Jump), 0xFFF0DCC7(Code_Near_Jump), 0xFFF0DE15(Code_Near_Jump)
  FFF0DE6F  6601              mov.l   #0, r1
  FFF0DE71  39CEEB            bsr.w   sub_FFF0CA3F  ; XREF OUT: 0xFFF0CA3F:sub_FFF0CA3F
  FFF0DE74  2E3E              bra.b   loc_FFF0DEB2  ; XREF OUT: 0xFFF0DEB2:loc_FFF0DEB2
loc_FFF0DE76:
  ; XREF IN: 0xFFF0DC17(Code_Near_Jump), 0xFFF0DE6E(Code_Near_Jump)
  FFF0DE76  5895              movu.b  [r9], r5
  FFF0DE78  6175              cmp     #7, r5
  FFF0DE7A  2149              bne.b   loc_FFF0DEC3  ; XREF OUT: 0xFFF0DEC3:loc_FFF0DEC3
loc_FFF0DE7C:
  ; XREF IN: 0xFFF0DCEB(Code_Near_Jump)
  FFF0DE7C  EF01              mov.l   sp, r1
  FFF0DE7E  05FF0305          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF0DE82  6101              cmp     #0, r1
  FFF0DE84  2124              bne.b   loc_FFF0DEA8  ; XREF OUT: 0xFFF0DEA8:loc_FFF0DEA8
  FFF0DE86  F89403            mov.b   #3, [r9]
  FFF0DE89  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0DE8F  F15212            bset    #2, 12h[r5].b
  FFF0DE92  0559F600          bsr.a   sub_FFF1D4EB  ; XREF OUT: 0xFFF1D4EB:sub_FFF1D4EB
  FFF0DE96  FB42C08A0000      mov.l   #byte_8AC0, r4  ; XREF OUT: 0x00008AC0:byte_8AC0
  FFF0DE9C  5845              movu.b  [r4], r5
  FFF0DE9E  6125              cmp     #2, r5
  FFF0DEA0  2023              beq.b   loc_FFF0DEC3  ; XREF OUT: 0xFFF0DEC3:loc_FFF0DEC3
  FFF0DEA2  0589F600          bsr.a   sub_FFF1D52B  ; XREF OUT: 0xFFF1D52B:sub_FFF1D52B
  FFF0DEA6  2E1D              bra.b   loc_FFF0DEC3  ; XREF OUT: 0xFFF0DEC3:loc_FFF0DEC3
loc_FFF0DEA8:
  ; XREF IN: 0xFFF0DE84(Code_Near_Jump)
  FFF0DEA8  7501FF            cmp     #-1, r1
  FFF0DEAB  2118              bne.b   loc_FFF0DEC3  ; XREF OUT: 0xFFF0DEC3:loc_FFF0DEC3
  FFF0DEAD  6601              mov.l   #0, r1
  FFF0DEAF  3990EB            bsr.w   sub_FFF0CA3F  ; XREF OUT: 0xFFF0CA3F:sub_FFF0CA3F
loc_FFF0DEB2:
  ; XREF IN: 0xFFF0DCA5(Code_Near_Jump), 0xFFF0DE74(Code_Near_Jump)
  FFF0DEB2  FBF200040000      mov.l   #byte_400, r15  ; XREF OUT: 0x00000400:byte_400
  FFF0DEB8  ECF1              mov.l   [r15], r1
  FFF0DEBA  05130305          bsr.a   sub_FFF5E1CD  ; XREF OUT: 0xFFF5E1CD:sub_FFF5E1CD
  FFF0DEBE  F89405            mov.b   #5, [r9]
  FFF0DEC1  2E2E              bra.b   loc_FFF0DEEF  ; XREF OUT: 0xFFF0DEEF:loc_FFF0DEEF
loc_FFF0DEC3:
  ; XREF IN: 0xFFF0DE7A(Code_Near_Jump), 0xFFF0DEA0(Code_Near_Jump), 0xFFF0DEA6(Code_Near_Jump), 0xFFF0DEAB(Code_Near_Jump)
  FFF0DEC3  5895              movu.b  [r9], r5
  FFF0DEC5  6135              cmp     #3, r5
  FFF0DEC7  2123              bne.b   loc_FFF0DEEA  ; XREF OUT: 0xFFF0DEEA:loc_FFF0DEEA
loc_FFF0DEC9:
  ; XREF IN: 0xFFF0DE69(Code_Near_Jump)
  FFF0DEC9  FBF200040000      mov.l   #byte_400, r15  ; XREF OUT: 0x00000400:byte_400
  FFF0DECF  ECF1              mov.l   [r15], r1
  FFF0DED1  FB4204040000      mov.l   #byte_404, r4  ; XREF OUT: 0x00000404:byte_404
  FFF0DED7  FB22748B0000      mov.l   #byte_8B74, r2  ; XREF OUT: 0x00008B74:byte_8B74
  FFF0DEDD  754351            mov.l   #51h, r3 ; 'Q'
  FFF0DEE0  05010305          bsr.a   sub_FFF5E1E1  ; XREF OUT: 0xFFF5E1E1:sub_FFF5E1E1
  FFF0DEE4  F89404            mov.b   #4, [r9]
  FFF0DEE7  385905            bra.w   loc_FFF0E440  ; XREF OUT: 0xFFF0E440:loc_FFF0E440
loc_FFF0DEEA:
  ; XREF IN: 0xFFF0DEC7(Code_Near_Jump)
  FFF0DEEA  6155              cmp     #5, r5
  FFF0DEEC  3B5405            bne.w   loc_FFF0E440  ; XREF OUT: 0xFFF0E440:loc_FFF0E440
loc_FFF0DEEF:
  ; XREF IN: 0xFFF0DEC1(Code_Near_Jump)
  FFF0DEEF  EF01              mov.l   sp, r1
  FFF0DEF1  058C0305          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF0DEF5  6101              cmp     #0, r1
  FFF0DEF7  17                beq.s   loc_FFF0DEFE  ; XREF OUT: 0xFFF0DEFE:loc_FFF0DEFE
  FFF0DEF8  7501FF            cmp     #-1, r1
  FFF0DEFB  3B4505            bne.w   loc_FFF0E440  ; XREF OUT: 0xFFF0E440:loc_FFF0E440
loc_FFF0DEFE:
  ; XREF IN: 0xFFF0DEF7(Code_Near_Jump)
  FFF0DEFE  FBF200040000      mov.l   #byte_400, r15  ; XREF OUT: 0x00000400:byte_400
  FFF0DF04  FB4274030000      mov.l   #byte_374, r4  ; XREF OUT: 0x00000374:byte_374
  FFF0DF0A  F8F6FF            mov.l   #-1, [r15]
  FFF0DF0D  F89400            mov.b   #0, [r9]
  FFF0DF10  F54712            btst    #7, 12h[r4].b
  FFF0DF13  FCDB42            scgeu.l r4
  FFF0DF16  1E                bne.s   loc_FFF0DF1C  ; XREF OUT: 0xFFF0DF1C:loc_FFF0DF1C
  FFF0DF17  6601              mov.l   #0, r1
  FFF0DF19  3925E4            bsr.w   sub_FFF0C33E  ; XREF OUT: 0xFFF0C33E:sub_FFF0C33E
loc_FFF0DF1C:
  ; XREF IN: 0xFFF0DF16(Code_Near_Jump)
  FFF0DF1C  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0DF22  F55712            btst    #7, 12h[r5].b
  FFF0DF25  FCDB52            scgeu.l r5
  FFF0DF28  2014              beq.b   loc_FFF0DF3C  ; XREF OUT: 0xFFF0DF3C:loc_FFF0DF3C
  FFF0DF2A  754114            mov.l   #14h, r1
  FFF0DF2D  05A37CFF          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF0DF31  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF0DF37  F84400            mov.b   #0, [r4]
  FFF0DF3A  2E33              bra.b   loc_FFF0DF6D  ; XREF OUT: 0xFFF0DF6D:loc_FFF0DF6D
loc_FFF0DF3C:
  ; XREF IN: 0xFFF0DF28(Code_Near_Jump)
  FFF0DF3C  FB42C28A0000      mov.l   #byte_8AC2, r4  ; XREF OUT: 0x00008AC2:byte_8AC2
  FFF0DF42  5845              movu.b  [r4], r5
  FFF0DF44  6105              cmp     #0, r5
  FFF0DF46  2117              bne.b   loc_FFF0DF5D  ; XREF OUT: 0xFFF0DF5D:loc_FFF0DF5D
  FFF0DF48  6601              mov.l   #0, r1
  FFF0DF4A  731133CD01        add     #1CD33h, r1, r1
  FFF0DF4F  FB22C78B0000      mov.l   #byte_8BC7, r2  ; XREF OUT: 0x00008BC7:byte_8BC7
  FFF0DF55  6001              sub     #0, r1
  FFF0DF57  6613              mov.l   #1, r3
  FFF0DF59  05F49500          bsr.a   sub_FFF1754D  ; XREF OUT: 0xFFF1754D:sub_FFF1754D
loc_FFF0DF5D:
  ; XREF IN: 0xFFF0DF46(Code_Near_Jump)
  FFF0DF5D  754111            mov.l   #11h, r1
  FFF0DF60  05707CFF          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF0DF64  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF0DF6A  F8440F            mov.b   #0Fh, [r4]
loc_FFF0DF6D:
  ; XREF IN: 0xFFF0DF3A(Code_Near_Jump)
  FFF0DF6D  056EF004          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF0DF71  38CF04            bra.w   loc_FFF0E440  ; XREF OUT: 0xFFF0E440:loc_FFF0E440
loc_FFF0DF74:
  ; XREF IN: 0xFFF0DB44(Code_Near_Jump)
  FFF0DF74  5845              movu.b  [r4], r5
  FFF0DF76  6105              cmp     #0, r5
  FFF0DF78  3BEE03            bne.w   loc_FFF0E366  ; XREF OUT: 0xFFF0E366:loc_FFF0E366
  FFF0DF7B  FB92708B0000      mov.l   #byte_8B70, r9  ; XREF OUT: 0x00008B70:byte_8B70
  FFF0DF81  5895              movu.b  [r9], r5
  FFF0DF83  6195              cmp     #9, r5
  FFF0DF85  2140              bne.b   loc_FFF0DFC5  ; XREF OUT: 0xFFF0DFC5:loc_FFF0DFC5
  FFF0DF87  05488205          bsr.a   sub_FFF661CF  ; XREF OUT: 0xFFF661CF:sub_FFF661CF
  FFF0DF8B  6101              cmp     #0, r1
  FFF0DF8D  2038              beq.b   loc_FFF0DFC5  ; XREF OUT: 0xFFF0DFC5:loc_FFF0DFC5
  FFF0DF8F  05DC1206          bsr.a   sub_FFF6F26B  ; XREF OUT: 0xFFF6F26B:sub_FFF6F26B
  FFF0DF93  6101              cmp     #0, r1
  FFF0DF95  2130              bne.b   loc_FFF0DFC5  ; XREF OUT: 0xFFF0DFC5:loc_FFF0DFC5
  FFF0DF97  0541FA05          bsr.a   sub_FFF6D9D8  ; XREF OUT: 0xFFF6D9D8:sub_FFF6D9D8
  FFF0DF9B  6101              cmp     #0, r1
  FFF0DF9D  2128              bne.b   loc_FFF0DFC5  ; XREF OUT: 0xFFF0DFC5:loc_FFF0DFC5
  FFF0DF9F  055B2206          bsr.a   sub_FFF701FA  ; XREF OUT: 0xFFF701FA:sub_FFF701FA
  FFF0DFA3  6101              cmp     #0, r1
  FFF0DFA5  2120              bne.b   loc_FFF0DFC5  ; XREF OUT: 0xFFF0DFC5:loc_FFF0DFC5
  FFF0DFA7  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF0DFAD  5845              movu.b  [r4], r5
  FFF0DFAF  61D5              cmp     #0Dh, r5
  FFF0DFB1  2114              bne.b   loc_FFF0DFC5  ; XREF OUT: 0xFFF0DFC5:loc_FFF0DFC5
  FFF0DFB3  0516F004          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF0DFB7  6101              cmp     #0, r1
  FFF0DFB9  200C              beq.b   loc_FFF0DFC5  ; XREF OUT: 0xFFF0DFC5:loc_FFF0DFC5
  FFF0DFBB  6621              mov.l   #2, r1
  FFF0DFBD  054FFC04          bsr.a   sub_FFF5DC0C  ; XREF OUT: 0xFFF5DC0C:sub_FFF5DC0C
  FFF0DFC1  F89406            mov.b   #6, [r9]
  FFF0DFC4  0F                bra.s   loc_FFF0DFCB  ; XREF OUT: 0xFFF0DFCB:loc_FFF0DFCB
loc_FFF0DFC5:
  ; XREF IN: 0xFFF0DF85(Code_Near_Jump), 0xFFF0DF8D(Code_Near_Jump), 0xFFF0DF95(Code_Near_Jump), 0xFFF0DF9D(Code_Near_Jump), 0xFFF0DFA5(Code_Near_Jump), 0xFFF0DFB1(Code_Near_Jump), 0xFFF0DFB9(Code_Near_Jump)
  FFF0DFC5  5895              movu.b  [r9], r5
  FFF0DFC7  6165              cmp     #6, r5
  FFF0DFC9  2145              bne.b   loc_FFF0E00E  ; XREF OUT: 0xFFF0E00E:loc_FFF0E00E
loc_FFF0DFCB:
  ; XREF IN: 0xFFF0DFC4(Code_Near_Jump)
  FFF0DFCB  EF01              mov.l   sp, r1
  FFF0DFCD  05B00205          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF0DFD1  6101              cmp     #0, r1
  FFF0DFD3  2113              bne.b   loc_FFF0DFE6  ; XREF OUT: 0xFFF0DFE6:loc_FFF0DFE6
  FFF0DFD5  6602              mov.l   #0, r2
  FFF0DFD7  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF0DFDD  053A0105          bsr.a   sub_FFF5E117  ; XREF OUT: 0xFFF5E117:sub_FFF5E117
  FFF0DFE1  F89401            mov.b   #1, [r9]
  FFF0DFE4  2E30              bra.b   loc_FFF0E014  ; XREF OUT: 0xFFF0E014:loc_FFF0E014
loc_FFF0DFE6:
  ; XREF IN: 0xFFF0DFD3(Code_Near_Jump)
  FFF0DFE6  7501FF            cmp     #-1, r1
  FFF0DFE9  2125              bne.b   loc_FFF0E00E  ; XREF OUT: 0xFFF0E00E:loc_FFF0E00E
  FFF0DFEB  CC05              mov.b   28h+var_28[sp], r5
  FFF0DFED  7505F9            cmp     #-7, r5
  FFF0DFF0  210C              bne.b   loc_FFF0DFFC  ; XREF OUT: 0xFFF0DFFC:loc_FFF0DFFC
  FFF0DFF2  FB42728B0000      mov.l   #byte_8B72, r4  ; XREF OUT: 0x00008B72:byte_8B72
  FFF0DFF8  F84401            mov.b   #1, [r4]
  FFF0DFFB  0A                bra.s   loc_FFF0E005  ; XREF OUT: 0xFFF0E005:loc_FFF0E005
loc_FFF0DFFC:
  ; XREF IN: 0xFFF0DFF0(Code_Near_Jump)
  FFF0DFFC  FB42738B0000      mov.l   #byte_8B73, r4  ; XREF OUT: 0x00008B73:byte_8B73
  FFF0E002  F84401            mov.b   #1, [r4]
loc_FFF0E005:
  ; XREF IN: 0xFFF0DFFB(Code_Near_Jump)
  FFF0E005  6605              mov.l   #0, r5
  FFF0E007  C395              mov.b   r5, [r9]
  FFF0E009  C385              mov.b   r5, [r8]
  FFF0E00B  39A6F3            bsr.w   sub_FFF0D3B1  ; XREF OUT: 0xFFF0D3B1:sub_FFF0D3B1
loc_FFF0E00E:
  ; XREF IN: 0xFFF0DFC9(Code_Near_Jump), 0xFFF0DFE9(Code_Near_Jump)
  FFF0E00E  5895              movu.b  [r9], r5
  FFF0E010  6115              cmp     #1, r5
  FFF0E012  2173              bne.b   loc_FFF0E085  ; XREF OUT: 0xFFF0E085:loc_FFF0E085
loc_FFF0E014:
  ; XREF IN: 0xFFF0DFE4(Code_Near_Jump)
  FFF0E014  EF01              mov.l   sp, r1
  FFF0E016  05670205          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF0E01A  6101              cmp     #0, r1
  FFF0E01C  2121              bne.b   loc_FFF0E03D  ; XREF OUT: 0xFFF0E03D:loc_FFF0E03D
  FFF0E01E  053BEE04          bsr.a   sub_FFF5CE59  ; XREF OUT: 0xFFF5CE59:sub_FFF5CE59
  FFF0E022  6604              mov.l   #0, r4
  FFF0E024  FB3200040000      mov.l   #byte_400, r3  ; XREF OUT: 0x00000400:byte_400
  FFF0E02A  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF0E030  FB2A0104          mov.l   #401h, r2
  FFF0E034  05060105          bsr.a   sub_FFF5E13A  ; XREF OUT: 0xFFF5E13A:sub_FFF5E13A
  FFF0E038  F8940B            mov.b   #0Bh, [r9]
  FFF0E03B  2E50              bra.b   loc_FFF0E08B  ; XREF OUT: 0xFFF0E08B:loc_FFF0E08B
loc_FFF0E03D:
  ; XREF IN: 0xFFF0E01C(Code_Near_Jump)
  FFF0E03D  CC05              mov.b   28h+var_28[sp], r5
  FFF0E03F  7505FA            cmp     #-6, r5
  FFF0E042  211D              bne.b   loc_FFF0E05F  ; XREF OUT: 0xFFF0E05F:loc_FFF0E05F
  FFF0E044  6604              mov.l   #0, r4
  FFF0E046  FB3200040000      mov.l   #byte_400, r3  ; XREF OUT: 0x00000400:byte_400
  FFF0E04C  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF0E052  FB2A0104          mov.l   #401h, r2
  FFF0E056  05E40005          bsr.a   sub_FFF5E13A  ; XREF OUT: 0xFFF5E13A:sub_FFF5E13A
  FFF0E05A  F8940C            mov.b   #0Ch, [r9]
  FFF0E05D  2E7B              bra.b   loc_FFF0E0D8  ; XREF OUT: 0xFFF0E0D8:loc_FFF0E0D8
loc_FFF0E05F:
  ; XREF IN: 0xFFF0E042(Code_Near_Jump)
  FFF0E05F  7501FF            cmp     #-1, r1
  FFF0E062  2123              bne.b   loc_FFF0E085  ; XREF OUT: 0xFFF0E085:loc_FFF0E085
  FFF0E064  7505F9            cmp     #-7, r5
  FFF0E067  210C              bne.b   loc_FFF0E073  ; XREF OUT: 0xFFF0E073:loc_FFF0E073
  FFF0E069  FB42728B0000      mov.l   #byte_8B72, r4  ; XREF OUT: 0x00008B72:byte_8B72
  FFF0E06F  F84401            mov.b   #1, [r4]
  FFF0E072  0A                bra.s   loc_FFF0E07C  ; XREF OUT: 0xFFF0E07C:loc_FFF0E07C
loc_FFF0E073:
  ; XREF IN: 0xFFF0E067(Code_Near_Jump)
  FFF0E073  FB42738B0000      mov.l   #byte_8B73, r4  ; XREF OUT: 0x00008B73:byte_8B73
  FFF0E079  F84401            mov.b   #1, [r4]
loc_FFF0E07C:
  ; XREF IN: 0xFFF0E072(Code_Near_Jump)
  FFF0E07C  6605              mov.l   #0, r5
  FFF0E07E  C395              mov.b   r5, [r9]
  FFF0E080  C385              mov.b   r5, [r8]
  FFF0E082  392FF3            bsr.w   sub_FFF0D3B1  ; XREF OUT: 0xFFF0D3B1:sub_FFF0D3B1
loc_FFF0E085:
  ; XREF IN: 0xFFF0E012(Code_Near_Jump), 0xFFF0E062(Code_Near_Jump)
  FFF0E085  5895              movu.b  [r9], r5
  FFF0E087  61B5              cmp     #0Bh, r5
  FFF0E089  212D              bne.b   loc_FFF0E0B6  ; XREF OUT: 0xFFF0E0B6:loc_FFF0E0B6
loc_FFF0E08B:
  ; XREF IN: 0xFFF0E03B(Code_Near_Jump)
  FFF0E08B  EF01              mov.l   sp, r1
  FFF0E08D  05F00105          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF0E091  6101              cmp     #0, r1
  FFF0E093  3A7E00            beq.w   loc_FFF0E111  ; XREF OUT: 0xFFF0E111:loc_FFF0E111
  FFF0E096  7501FF            cmp     #-1, r1
  FFF0E099  211D              bne.b   loc_FFF0E0B6  ; XREF OUT: 0xFFF0E0B6:loc_FFF0E0B6
  FFF0E09B  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF0E0A1  6623              mov.l   #2, r3
  FFF0E0A3  6602              mov.l   #0, r2
  FFF0E0A5  05A3FE04          bsr.a   sub_FFF5DF48  ; XREF OUT: 0xFFF5DF48:sub_FFF5DF48
  FFF0E0A9  FB42738B0000      mov.l   #byte_8B73, r4  ; XREF OUT: 0x00008B73:byte_8B73
  FFF0E0AF  F84401            mov.b   #1, [r4]
  FFF0E0B2  F8940A            mov.b   #0Ah, [r9]
  FFF0E0B5  0F                bra.s   loc_FFF0E0BC  ; XREF OUT: 0xFFF0E0BC:loc_FFF0E0BC
loc_FFF0E0B6:
  ; XREF IN: 0xFFF0E089(Code_Near_Jump), 0xFFF0E099(Code_Near_Jump)
  FFF0E0B6  5895              movu.b  [r9], r5
  FFF0E0B8  61A5              cmp     #0Ah, r5
  FFF0E0BA  2118              bne.b   loc_FFF0E0D2  ; XREF OUT: 0xFFF0E0D2:loc_FFF0E0D2
loc_FFF0E0BC:
  ; XREF IN: 0xFFF0E0B5(Code_Near_Jump)
  FFF0E0BC  EF01              mov.l   sp, r1
  FFF0E0BE  05BF0105          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF0E0C2  6101              cmp     #0, r1
  FFF0E0C4  15                beq.s   loc_FFF0E0C9  ; XREF OUT: 0xFFF0E0C9:loc_FFF0E0C9
  FFF0E0C5  7501FF            cmp     #-1, r1
  FFF0E0C8  1A                bne.s   loc_FFF0E0D2  ; XREF OUT: 0xFFF0E0D2:loc_FFF0E0D2
loc_FFF0E0C9:
  ; XREF IN: 0xFFF0E0C4(Code_Near_Jump)
  FFF0E0C9  6605              mov.l   #0, r5
  FFF0E0CB  C395              mov.b   r5, [r9]
  FFF0E0CD  C385              mov.b   r5, [r8]
  FFF0E0CF  39E2F2            bsr.w   sub_FFF0D3B1  ; XREF OUT: 0xFFF0D3B1:sub_FFF0D3B1
loc_FFF0E0D2:
  ; XREF IN: 0xFFF0E0BA(Code_Near_Jump), 0xFFF0E0C8(Code_Near_Jump)
  FFF0E0D2  5895              movu.b  [r9], r5
  FFF0E0D4  61C5              cmp     #0Ch, r5
  FFF0E0D6  2163              bne.b   loc_FFF0E139  ; XREF OUT: 0xFFF0E139:loc_FFF0E139
loc_FFF0E0D8:
  ; XREF IN: 0xFFF0E05D(Code_Near_Jump)
  FFF0E0D8  EF01              mov.l   sp, r1
  FFF0E0DA  05A30105          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF0E0DE  6101              cmp     #0, r1
  FFF0E0E0  2031              beq.b   loc_FFF0E111  ; XREF OUT: 0xFFF0E111:loc_FFF0E111
  FFF0E0E2  7501FF            cmp     #-1, r1
  FFF0E0E5  2154              bne.b   loc_FFF0E139  ; XREF OUT: 0xFFF0E139:loc_FFF0E139
  FFF0E0E7  CC05              mov.b   28h+var_28[sp], r5
  FFF0E0E9  7505F8            cmp     #-8, r5
  FFF0E0EC  2111              bne.b   loc_FFF0E0FD  ; XREF OUT: 0xFFF0E0FD:loc_FFF0E0FD
  FFF0E0EE  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF0E0F4  05E3FF04          bsr.a   sub_FFF5E0D7  ; XREF OUT: 0xFFF5E0D7:sub_FFF5E0D7
  FFF0E0F8  F89408            mov.b   #8, [r9]
  FFF0E0FB  2E44              bra.b   loc_FFF0E13F  ; XREF OUT: 0xFFF0E13F:loc_FFF0E13F
loc_FFF0E0FD:
  ; XREF IN: 0xFFF0E0EC(Code_Near_Jump)
  FFF0E0FD  FB42738B0000      mov.l   #byte_8B73, r4  ; XREF OUT: 0x00008B73:byte_8B73
  FFF0E103  6605              mov.l   #0, r5
  FFF0E105  F84401            mov.b   #1, [r4]
  FFF0E108  C395              mov.b   r5, [r9]
  FFF0E10A  C385              mov.b   r5, [r8]
  FFF0E10C  39A5F2            bsr.w   sub_FFF0D3B1  ; XREF OUT: 0xFFF0D3B1:sub_FFF0D3B1
  FFF0E10F  2E2A              bra.b   loc_FFF0E139  ; XREF OUT: 0xFFF0E139:loc_FFF0E139
loc_FFF0E111:
  ; XREF IN: 0xFFF0E093(Code_Near_Jump), 0xFFF0E0E0(Code_Near_Jump)
  FFF0E111  FB62C88A0000      mov.l   #byte_8AC8, r6  ; XREF OUT: 0x00008AC8:byte_8AC8
  FFF0E117  F86400            mov.b   #0, [r6]
  FFF0E11A  FB128C030000      mov.l   #byte_38C, r1  ; XREF OUT: 0x0000038C:byte_38C
  FFF0E120  055CBB01          bsr.a   sub_FFF29C7C  ; XREF OUT: 0xFFF29C7C:sub_FFF29C7C
  FFF0E124  FB223C82F9FF      mov.l   #unk_FFF9823C, r2  ; XREF OUT: 0xFFF9823C:unk_FFF9823C
  FFF0E12A  FB128C030000      mov.l   #byte_38C, r1  ; XREF OUT: 0x0000038C:byte_38C
  FFF0E130  6663              mov.l   #6, r3
  FFF0E132  056DBB01          bsr.a   sub_FFF29C9F  ; XREF OUT: 0xFFF29C9F:sub_FFF29C9F
  FFF0E136  38B300            bra.w   loc_FFF0E1E9  ; XREF OUT: 0xFFF0E1E9:loc_FFF0E1E9
loc_FFF0E139:
  ; XREF IN: 0xFFF0E0D6(Code_Near_Jump), 0xFFF0E0E5(Code_Near_Jump), 0xFFF0E10F(Code_Near_Jump)
  FFF0E139  5895              movu.b  [r9], r5
  FFF0E13B  6185              cmp     #8, r5
  FFF0E13D  2146              bne.b   loc_FFF0E183  ; XREF OUT: 0xFFF0E183:loc_FFF0E183
loc_FFF0E13F:
  ; XREF IN: 0xFFF0E0FB(Code_Near_Jump)
  FFF0E13F  EF01              mov.l   sp, r1
  FFF0E141  053C0105          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF0E145  6101              cmp     #0, r1
  FFF0E147  211E              bne.b   loc_FFF0E165  ; XREF OUT: 0xFFF0E165:loc_FFF0E165
  FFF0E149  6604              mov.l   #0, r4
  FFF0E14B  FB3200040000      mov.l   #byte_400, r3  ; XREF OUT: 0x00000400:byte_400
  FFF0E151  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF0E157  FB2A0104          mov.l   #401h, r2
  FFF0E15B  05DFFF04          bsr.a   sub_FFF5E13A  ; XREF OUT: 0xFFF5E13A:sub_FFF5E13A
  FFF0E15F  F8940C            mov.b   #0Ch, [r9]
  FFF0E162  386B02            bra.w   loc_FFF0E3CD  ; XREF OUT: 0xFFF0E3CD:loc_FFF0E3CD
loc_FFF0E165:
  ; XREF IN: 0xFFF0E147(Code_Near_Jump)
  FFF0E165  7501FF            cmp     #-1, r1
  FFF0E168  211B              bne.b   loc_FFF0E183  ; XREF OUT: 0xFFF0E183:loc_FFF0E183
  FFF0E16A  FBF200040000      mov.l   #byte_400, r15  ; XREF OUT: 0x00000400:byte_400
  FFF0E170  ECF1              mov.l   [r15], r1
  FFF0E172  055B0005          bsr.a   sub_FFF5E1CD  ; XREF OUT: 0xFFF5E1CD:sub_FFF5E1CD
  FFF0E176  FB42738B0000      mov.l   #byte_8B73, r4  ; XREF OUT: 0x00008B73:byte_8B73
  FFF0E17C  F84401            mov.b   #1, [r4]
  FFF0E17F  F8940D            mov.b   #0Dh, [r9]
  FFF0E182  0F                bra.s   loc_FFF0E189  ; XREF OUT: 0xFFF0E189:loc_FFF0E189
loc_FFF0E183:
  ; XREF IN: 0xFFF0E13D(Code_Near_Jump), 0xFFF0E168(Code_Near_Jump)
  FFF0E183  5895              movu.b  [r9], r5
  FFF0E185  61D5              cmp     #0Dh, r5
  FFF0E187  2122              bne.b   loc_FFF0E1A9  ; XREF OUT: 0xFFF0E1A9:loc_FFF0E1A9
loc_FFF0E189:
  ; XREF IN: 0xFFF0E182(Code_Near_Jump)
  FFF0E189  EF01              mov.l   sp, r1
  FFF0E18B  05F20005          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF0E18F  6101              cmp     #0, r1
  FFF0E191  16                beq.s   loc_FFF0E197  ; XREF OUT: 0xFFF0E197:loc_FFF0E197
  FFF0E192  7501FF            cmp     #-1, r1
  FFF0E195  2114              bne.b   loc_FFF0E1A9  ; XREF OUT: 0xFFF0E1A9:loc_FFF0E1A9
loc_FFF0E197:
  ; XREF IN: 0xFFF0E191(Code_Near_Jump)
  FFF0E197  FBF200040000      mov.l   #byte_400, r15  ; XREF OUT: 0x00000400:byte_400
  FFF0E19D  6605              mov.l   #0, r5
  FFF0E19F  F8F6FF            mov.l   #-1, [r15]
  FFF0E1A2  C395              mov.b   r5, [r9]
  FFF0E1A4  C385              mov.b   r5, [r8]
  FFF0E1A6  390BF2            bsr.w   sub_FFF0D3B1  ; XREF OUT: 0xFFF0D3B1:sub_FFF0D3B1
loc_FFF0E1A9:
  ; XREF IN: 0xFFF0E187(Code_Near_Jump), 0xFFF0E195(Code_Near_Jump)
  FFF0E1A9  5895              movu.b  [r9], r5
  FFF0E1AB  6145              cmp     #4, r5
  FFF0E1AD  2141              bne.b   loc_FFF0E1EE  ; XREF OUT: 0xFFF0E1EE:loc_FFF0E1EE
  FFF0E1AF  EF01              mov.l   sp, r1
  FFF0E1B1  05CC0005          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF0E1B5  6101              cmp     #0, r1
  FFF0E1B7  2032              beq.b   loc_FFF0E1E9  ; XREF OUT: 0xFFF0E1E9:loc_FFF0E1E9
  FFF0E1B9  7501FF            cmp     #-1, r1
  FFF0E1BC  2132              bne.b   loc_FFF0E1EE  ; XREF OUT: 0xFFF0E1EE:loc_FFF0E1EE
  FFF0E1BE  CC05              mov.b   28h+var_28[sp], r5
  FFF0E1C0  7505F9            cmp     #-7, r5
  FFF0E1C3  210C              bne.b   loc_FFF0E1CF  ; XREF OUT: 0xFFF0E1CF:loc_FFF0E1CF
  FFF0E1C5  FB42728B0000      mov.l   #byte_8B72, r4  ; XREF OUT: 0x00008B72:byte_8B72
  FFF0E1CB  F84401            mov.b   #1, [r4]
  FFF0E1CE  0A                bra.s   loc_FFF0E1D8  ; XREF OUT: 0xFFF0E1D8:loc_FFF0E1D8
loc_FFF0E1CF:
  ; XREF IN: 0xFFF0E1C3(Code_Near_Jump)
  FFF0E1CF  FB42738B0000      mov.l   #byte_8B73, r4  ; XREF OUT: 0x00008B73:byte_8B73
  FFF0E1D5  F84401            mov.b   #1, [r4]
loc_FFF0E1D8:
  ; XREF IN: 0xFFF0E1CE(Code_Near_Jump)
  FFF0E1D8  FBF200040000      mov.l   #byte_400, r15  ; XREF OUT: 0x00000400:byte_400
  FFF0E1DE  ECF1              mov.l   [r15], r1
  FFF0E1E0  05EDFF04          bsr.a   sub_FFF5E1CD  ; XREF OUT: 0xFFF5E1CD:sub_FFF5E1CD
  FFF0E1E4  F8940E            mov.b   #0Eh, [r9]
  FFF0E1E7  2E0D              bra.b   loc_FFF0E1F4  ; XREF OUT: 0xFFF0E1F4:loc_FFF0E1F4
loc_FFF0E1E9:
  ; XREF IN: 0xFFF0E136(Code_Near_Jump), 0xFFF0E1B7(Code_Near_Jump)
  FFF0E1E9  F89403            mov.b   #3, [r9]
  FFF0E1EC  2E56              bra.b   loc_FFF0E242  ; XREF OUT: 0xFFF0E242:loc_FFF0E242
loc_FFF0E1EE:
  ; XREF IN: 0xFFF0E1AD(Code_Near_Jump), 0xFFF0E1BC(Code_Near_Jump)
  FFF0E1EE  5895              movu.b  [r9], r5
  FFF0E1F0  61E5              cmp     #0Eh, r5
  FFF0E1F2  2149              bne.b   loc_FFF0E23B  ; XREF OUT: 0xFFF0E23B:loc_FFF0E23B
loc_FFF0E1F4:
  ; XREF IN: 0xFFF0E1E7(Code_Near_Jump)
  FFF0E1F4  EF01              mov.l   sp, r1
  FFF0E1F6  05870005          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF0E1FA  6101              cmp     #0, r1
  FFF0E1FC  211F              bne.b   loc_FFF0E21B  ; XREF OUT: 0xFFF0E21B:loc_FFF0E21B
  FFF0E1FE  FBF200040000      mov.l   #byte_400, r15  ; XREF OUT: 0x00000400:byte_400
  FFF0E204  F8F6FF            mov.l   #-1, [r15]
  FFF0E207  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF0E20D  6623              mov.l   #2, r3
  FFF0E20F  6602              mov.l   #0, r2
  FFF0E211  0537FD04          bsr.a   sub_FFF5DF48  ; XREF OUT: 0xFFF5DF48:sub_FFF5DF48
  FFF0E215  F8940A            mov.b   #0Ah, [r9]
  FFF0E218  38B501            bra.w   loc_FFF0E3CD  ; XREF OUT: 0xFFF0E3CD:loc_FFF0E3CD
loc_FFF0E21B:
  ; XREF IN: 0xFFF0E1FC(Code_Near_Jump)
  FFF0E21B  7501FF            cmp     #-1, r1
  FFF0E21E  211D              bne.b   loc_FFF0E23B  ; XREF OUT: 0xFFF0E23B:loc_FFF0E23B
  FFF0E220  FBF200040000      mov.l   #byte_400, r15  ; XREF OUT: 0x00000400:byte_400
  FFF0E226  FB42738B0000      mov.l   #byte_8B73, r4  ; XREF OUT: 0x00008B73:byte_8B73
  FFF0E22C  6605              mov.l   #0, r5
  FFF0E22E  F8F6FF            mov.l   #-1, [r15]
  FFF0E231  F84401            mov.b   #1, [r4]
  FFF0E234  C395              mov.b   r5, [r9]
  FFF0E236  C385              mov.b   r5, [r8]
  FFF0E238  3979F1            bsr.w   sub_FFF0D3B1  ; XREF OUT: 0xFFF0D3B1:sub_FFF0D3B1
loc_FFF0E23B:
  ; XREF IN: 0xFFF0E1F2(Code_Near_Jump), 0xFFF0E21E(Code_Near_Jump)
  FFF0E23B  5895              movu.b  [r9], r5
  FFF0E23D  6135              cmp     #3, r5
  FFF0E23F  3BFF00            bne.w   loc_FFF0E33E  ; XREF OUT: 0xFFF0E33E:loc_FFF0E33E
loc_FFF0E242:
  ; XREF IN: 0xFFF0E1EC(Code_Near_Jump)
  FFF0E242  FB62C88A0000      mov.l   #byte_8AC8, r6  ; XREF OUT: 0x00008AC8:byte_8AC8
  FFF0E248  5865              movu.b  [r6], r5
  FFF0E24A  6105              cmp     #0, r5
  FFF0E24C  2017              beq.b   loc_FFF0E263  ; XREF OUT: 0xFFF0E263:loc_FFF0E263
  FFF0E24E  FBF200040000      mov.l   #byte_400, r15  ; XREF OUT: 0x00000400:byte_400
  FFF0E254  ECF1              mov.l   [r15], r1
  FFF0E256  F86400            mov.b   #0, [r6]
  FFF0E259  0574FF04          bsr.a   sub_FFF5E1CD  ; XREF OUT: 0xFFF5E1CD:sub_FFF5E1CD
  FFF0E25D  F8940F            mov.b   #0Fh, [r9]
  FFF0E260  38E300            bra.w   loc_FFF0E343  ; XREF OUT: 0xFFF0E343:loc_FFF0E343
loc_FFF0E263:
  ; XREF IN: 0xFFF0E24C(Code_Near_Jump)
  FFF0E263  FB72718B0000      mov.l   #byte_8B71, r7  ; XREF OUT: 0x00008B71:byte_8B71
  FFF0E269  5875              movu.b  [r7], r5
  FFF0E26B  6105              cmp     #0, r5
  FFF0E26D  2130              bne.b   loc_FFF0E29D  ; XREF OUT: 0xFFF0E29D:loc_FFF0E29D
  FFF0E26F  FB12748B0000      mov.l   #byte_8B74, r1  ; XREF OUT: 0x00008B74:byte_8B74
  FFF0E275  39D5F7            bsr.w   sub_FFF0DA4A  ; XREF OUT: 0xFFF0DA4A:sub_FFF0DA4A
  FFF0E278  FBF200040000      mov.l   #byte_400, r15  ; XREF OUT: 0x00000400:byte_400
  FFF0E27E  8501              mov.b   r1, 28h+var_14[sp]
  FFF0E280  EF13              mov.l   r1, r3
  FFF0E282  ECF1              mov.l   [r15], r1
  FFF0E284  FB4204040000      mov.l   #byte_404, r4  ; XREF OUT: 0x00000404:byte_404
  FFF0E28A  FB22748B0000      mov.l   #byte_8B74, r2  ; XREF OUT: 0x00008B74:byte_8B74
  FFF0E290  05E5FE04          bsr.a   sub_FFF5E175  ; XREF OUT: 0xFFF5E175:sub_FFF5E175
  FFF0E294  F89404            mov.b   #4, [r9]
  FFF0E297  F87401            mov.b   #1, [r7]
  FFF0E29A  383301            bra.w   loc_FFF0E3CD  ; XREF OUT: 0xFFF0E3CD:loc_FFF0E3CD
loc_FFF0E29D:
  ; XREF IN: 0xFFF0E26D(Code_Near_Jump)
  FFF0E29D  FB72748B0000      mov.l   #byte_8B74, r7  ; XREF OUT: 0x00008B74:byte_8B74
  FFF0E2A3  710214            add     #28h+var_14, sp, r2
  FFF0E2A6  EF71              mov.l   r7, r1
  FFF0E2A8  39F5F5            bsr.w   sub_FFF0D89D  ; XREF OUT: 0xFFF0D89D:sub_FFF0D89D
  FFF0E2AB  6101              cmp     #0, r1
  FFF0E2AD  2044              beq.b   loc_FFF0E2F1  ; XREF OUT: 0xFFF0E2F1:loc_FFF0E2F1
  FFF0E2AF  B503              movu.b  28h+var_14[sp], r3
  FFF0E2B1  FB62D88B0000      mov.l   #byte_8BD8, r6  ; XREF OUT: 0x00008BD8:byte_8BD8
  FFF0E2B7  6023              sub     #2, r3
  FFF0E2B9  EF72              mov.l   r7, r2
  FFF0E2BB  EF61              mov.l   r6, r1
  FFF0E2BD  05FDCB00          bsr.a   sub_FFF1AEBA  ; XREF OUT: 0xFFF1AEBA:sub_FFF1AEBA
  FFF0E2C1  B503              movu.b  28h+var_14[sp], r3
  FFF0E2C3  EF62              mov.l   r6, r2
  FFF0E2C5  6023              sub     #2, r3
  FFF0E2C7  FD748302          div     #2, r3
  FFF0E2CB  FB128C030000      mov.l   #byte_38C, r1  ; XREF OUT: 0x0000038C:byte_38C
  FFF0E2D1  05CEB901          bsr.a   sub_FFF29C9F  ; XREF OUT: 0xFFF29C9F:sub_FFF29C9F
  FFF0E2D5  FBF200040000      mov.l   #byte_400, r15  ; XREF OUT: 0x00000400:byte_400
  FFF0E2DB  B503              movu.b  28h+var_14[sp], r3
  FFF0E2DD  ECF1              mov.l   [r15], r1
  FFF0E2DF  FB4204040000      mov.l   #byte_404, r4  ; XREF OUT: 0x00000404:byte_404
  FFF0E2E5  EF72              mov.l   r7, r2
  FFF0E2E7  058EFE04          bsr.a   sub_FFF5E175  ; XREF OUT: 0xFFF5E175:sub_FFF5E175
  FFF0E2EB  F89404            mov.b   #4, [r9]
  FFF0E2EE  38DF00            bra.w   loc_FFF0E3CD  ; XREF OUT: 0xFFF0E3CD:loc_FFF0E3CD
loc_FFF0E2F1:
  ; XREF IN: 0xFFF0E2AD(Code_Near_Jump)
  FFF0E2F1  FB128C030000      mov.l   #byte_38C, r1  ; XREF OUT: 0x0000038C:byte_38C
  FFF0E2F7  0521BA01          bsr.a   sub_FFF29D18  ; XREF OUT: 0xFFF29D18:sub_FFF29D18
  FFF0E2FB  EF71              mov.l   r7, r1
  FFF0E2FD  FB22CEDCF9FF      mov.l   #aCd_0, r2; "#CD="  ; XREF OUT: 0xFFF9DCCE:aCd_0
  FFF0E303  6653              mov.l   #5, r3
  FFF0E305  7F87              smovu
  FFF0E307  FB22E4030000      mov.l   #byte_3E4, r2  ; XREF OUT: 0x000003E4:byte_3E4
  FFF0E30D  717104            add     #4, r7, r1
  FFF0E310  754310            mov.l   #10h, r3
  FFF0E313  05BFC900          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF0E317  FBF200040000      mov.l   #byte_400, r15  ; XREF OUT: 0x00000400:byte_400
  FFF0E31D  754326            mov.l   #26h, r3 ; '&'
  FFF0E320  ECF1              mov.l   [r15], r1
  FFF0E322  F979120A0D        mov.w   #0D0Ah, 24h[r7]
  FFF0E327  8503              mov.b   r3, 28h+var_14[sp]
  FFF0E329  FB4204040000      mov.l   #byte_404, r4  ; XREF OUT: 0x00000404:byte_404
  FFF0E32F  EF72              mov.l   r7, r2
  FFF0E331  0544FE04          bsr.a   sub_FFF5E175  ; XREF OUT: 0xFFF5E175:sub_FFF5E175
  FFF0E335  F89404            mov.b   #4, [r9]
  FFF0E338  F86401            mov.b   #1, [r6]
  FFF0E33B  389200            bra.w   loc_FFF0E3CD  ; XREF OUT: 0xFFF0E3CD:loc_FFF0E3CD
loc_FFF0E33E:
  ; XREF IN: 0xFFF0E23F(Code_Near_Jump)
  FFF0E33E  61F5              cmp     #0Fh, r5
  FFF0E340  3B8D00            bne.w   loc_FFF0E3CD  ; XREF OUT: 0xFFF0E3CD:loc_FFF0E3CD
loc_FFF0E343:
  ; XREF IN: 0xFFF0E260(Code_Near_Jump)
  FFF0E343  EF01              mov.l   sp, r1
  FFF0E345  0538FF04          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF0E349  6101              cmp     #0, r1
  FFF0E34B  17                beq.s   loc_FFF0E352  ; XREF OUT: 0xFFF0E352:loc_FFF0E352
  FFF0E34C  7501FF            cmp     #-1, r1
  FFF0E34F  3B7E00            bne.w   loc_FFF0E3CD  ; XREF OUT: 0xFFF0E3CD:loc_FFF0E3CD
loc_FFF0E352:
  ; XREF IN: 0xFFF0E34B(Code_Near_Jump)
  FFF0E352  FBF200040000      mov.l   #byte_400, r15  ; XREF OUT: 0x00000400:byte_400
  FFF0E358  6605              mov.l   #0, r5
  FFF0E35A  F8F6FF            mov.l   #-1, [r15]
  FFF0E35D  C395              mov.b   r5, [r9]
  FFF0E35F  C385              mov.b   r5, [r8]
  FFF0E361  3950F0            bsr.w   sub_FFF0D3B1  ; XREF OUT: 0xFFF0D3B1:sub_FFF0D3B1
  FFF0E364  2E69              bra.b   loc_FFF0E3CD  ; XREF OUT: 0xFFF0E3CD:loc_FFF0E3CD
loc_FFF0E366:
  ; XREF IN: 0xFFF0DF78(Code_Near_Jump), 0xFFF0E373(Code_Near_Jump)
  FFF0E366  EF01              mov.l   sp, r1
  FFF0E368  0515FF04          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF0E36C  6101              cmp     #0, r1
  FFF0E36E  17                beq.s   loc_FFF0E375  ; XREF OUT: 0xFFF0E375:loc_FFF0E375
  FFF0E36F  058A4D03          bsr.a   sub_FFF430F9  ; XREF OUT: 0xFFF430F9:sub_FFF430F9
  FFF0E373  2EF3              bra.b   loc_FFF0E366  ; XREF OUT: 0xFFF0E366:loc_FFF0E366
loc_FFF0E375:
  ; XREF IN: 0xFFF0E36E(Code_Near_Jump)
  FFF0E375  FBF200040000      mov.l   #byte_400, r15  ; XREF OUT: 0x00000400:byte_400
  FFF0E37B  ECF1              mov.l   [r15], r1
  FFF0E37D  7501FF            cmp     #-1, r1
  FFF0E380  203B              beq.b   loc_FFF0E3BB  ; XREF OUT: 0xFFF0E3BB:loc_FFF0E3BB
  FFF0E382  054BFE04          bsr.a   sub_FFF5E1CD  ; XREF OUT: 0xFFF5E1CD:sub_FFF5E1CD
  FFF0E386  0D                bra.s   loc_FFF0E38B  ; XREF OUT: 0xFFF0E38B:loc_FFF0E38B
loc_FFF0E387:
  ; XREF IN: 0xFFF0E393(Code_Near_Jump)
  FFF0E387  05724D03          bsr.a   sub_FFF430F9  ; XREF OUT: 0xFFF430F9:sub_FFF430F9
loc_FFF0E38B:
  ; XREF IN: 0xFFF0E386(Code_Near_Jump)
  FFF0E38B  EF01              mov.l   sp, r1
  FFF0E38D  05F0FE04          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF0E391  6101              cmp     #0, r1
  FFF0E393  2AF4              bgt.b   loc_FFF0E387  ; XREF OUT: 0xFFF0E387:loc_FFF0E387
  FFF0E395  FBF200040000      mov.l   #byte_400, r15  ; XREF OUT: 0x00000400:byte_400
  FFF0E39B  F8F6FF            mov.l   #-1, [r15]
  FFF0E39E  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF0E3A4  6623              mov.l   #2, r3
  FFF0E3A6  6602              mov.l   #0, r2
  FFF0E3A8  05A0FB04          bsr.a   sub_FFF5DF48  ; XREF OUT: 0xFFF5DF48:sub_FFF5DF48
  FFF0E3AC  0D                bra.s   loc_FFF0E3B1  ; XREF OUT: 0xFFF0E3B1:loc_FFF0E3B1
loc_FFF0E3AD:
  ; XREF IN: 0xFFF0E3B9(Code_Near_Jump)
  FFF0E3AD  054C4D03          bsr.a   sub_FFF430F9  ; XREF OUT: 0xFFF430F9:sub_FFF430F9
loc_FFF0E3B1:
  ; XREF IN: 0xFFF0E3AC(Code_Near_Jump)
  FFF0E3B1  EF01              mov.l   sp, r1
  FFF0E3B3  05CAFE04          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF0E3B7  6101              cmp     #0, r1
  FFF0E3B9  2AF4              bgt.b   loc_FFF0E3AD  ; XREF OUT: 0xFFF0E3AD:loc_FFF0E3AD
loc_FFF0E3BB:
  ; XREF IN: 0xFFF0E380(Code_Near_Jump)
  FFF0E3BB  6605              mov.l   #0, r5
  FFF0E3BD  FB92708B0000      mov.l   #byte_8B70, r9  ; XREF OUT: 0x00008B70:byte_8B70
  FFF0E3C3  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF0E3C9  C395              mov.b   r5, [r9]
  FFF0E3CB  C345              mov.b   r5, [r4]
loc_FFF0E3CD:
  ; XREF IN: 0xFFF0E162(Code_Near_Jump), 0xFFF0E218(Code_Near_Jump), 0xFFF0E29A(Code_Near_Jump), 0xFFF0E2EE(Code_Near_Jump), 0xFFF0E33B(Code_Near_Jump), 0xFFF0E340(Code_Near_Jump), 0xFFF0E34F(Code_Near_Jump), 0xFFF0E364(Code_Near_Jump)
  FFF0E3CD  5885              movu.b  [r8], r5
  FFF0E3CF  6105              cmp     #0, r5
  FFF0E3D1  216F              bne.b   loc_FFF0E440  ; XREF OUT: 0xFFF0E440:loc_FFF0E440
  FFF0E3D3  05B4CF05          bsr.a   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF0E3D7  6101              cmp     #0, r1
  FFF0E3D9  2118              bne.b   loc_FFF0E3F1  ; XREF OUT: 0xFFF0E3F1:loc_FFF0E3F1
  FFF0E3DB  05732C00          bsr.a   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF0E3DF  05FF8F02          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF0E3E3  6601              mov.l   #0, r1
  FFF0E3E5  05577505          bsr.a   sub_FFF6593C  ; XREF OUT: 0xFFF6593C:sub_FFF6593C
  FFF0E3E9  6611              mov.l   #1, r1
  FFF0E3EB  05377505          bsr.a   sub_FFF65922  ; XREF OUT: 0xFFF65922:sub_FFF65922
  FFF0E3EF  2E33              bra.b   loc_FFF0E422  ; XREF OUT: 0xFFF0E422:loc_FFF0E422
loc_FFF0E3F1:
  ; XREF IN: 0xFFF0E3D9(Code_Near_Jump)
  FFF0E3F1  FB42728B0000      mov.l   #byte_8B72, r4  ; XREF OUT: 0x00008B72:byte_8B72
  FFF0E3F7  5845              movu.b  [r4], r5
  FFF0E3F9  6105              cmp     #0, r5
  FFF0E3FB  12                beq.s   loc_FFF0E405  ; XREF OUT: 0xFFF0E405:loc_FFF0E405
  FFF0E3FC  6603              mov.l   #0, r3
  FFF0E3FE  EF32              mov.l   r3, r2
  FFF0E400  75412A            mov.l   #2Ah, r1 ; '*'
  FFF0E403  2E15              bra.b   loc_FFF0E418  ; XREF OUT: 0xFFF0E418:loc_FFF0E418
loc_FFF0E405:
  ; XREF IN: 0xFFF0E3FB(Code_Near_Jump)
  FFF0E405  FB42738B0000      mov.l   #byte_8B73, r4  ; XREF OUT: 0x00008B73:byte_8B73
  FFF0E40B  5845              movu.b  [r4], r5
  FFF0E40D  6105              cmp     #0, r5
  FFF0E40F  2013              beq.b   loc_FFF0E422  ; XREF OUT: 0xFFF0E422:loc_FFF0E422
  FFF0E411  6603              mov.l   #0, r3
  FFF0E413  EF32              mov.l   r3, r2
  FFF0E415  754128            mov.l   #28h, r1 ; '('
loc_FFF0E418:
  ; XREF IN: 0xFFF0E403(Code_Near_Jump)
  FFF0E418  05962B00          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF0E41C  6621              mov.l   #2, r1
  FFF0E41E  05B277FF          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF0E422:
  ; XREF IN: 0xFFF0E3EF(Code_Near_Jump), 0xFFF0E40F(Code_Near_Jump)
  FFF0E422  6605              mov.l   #0, r5
  FFF0E424  FB42728B0000      mov.l   #byte_8B72, r4  ; XREF OUT: 0x00008B72:byte_8B72
  FFF0E42A  C345              mov.b   r5, [r4]
  FFF0E42C  FB42738B0000      mov.l   #byte_8B73, r4  ; XREF OUT: 0x00008B73:byte_8B73
  FFF0E432  C345              mov.b   r5, [r4]
  FFF0E434  053BDB02          bsr.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF0E438  FB5206D90000      mov.l   #byte_D906, r5  ; XREF OUT: 0x0000D906:byte_D906
  FFF0E43E  F056              bset    #6, [r5].b
loc_FFF0E440:
  ; XREF IN: 0xFFF0DEE7(Code_Near_Jump), 0xFFF0DEEC(Code_Near_Jump), 0xFFF0DEFB(Code_Near_Jump), 0xFFF0DF71(Code_Near_Jump), 0xFFF0E3D1(Code_Near_Jump)
  FFF0E440  6601              mov.l   #0, r1
  FFF0E442  3F690A            rtsd    #28h, r6-r9 ; '('
