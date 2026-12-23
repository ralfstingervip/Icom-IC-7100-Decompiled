; ============================================================================
; Function: sub_FFF217A8
; Address:  0xFFF217A8 - 0xFFF2183A (size=146 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3EB83 (sub_FFF3EB83) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF217A8:
  ; XREF IN: 0xFFF7F2DC(Data_Offset)
  FFF217A8  7EA6              push.l  r6
  FFF217AA  058AD101          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF217AE  0564D201          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF217B2  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF217B8  5A45B105          movu.b  5B1h[r4], r5
  FFF217BC  6626              mov.l   #2, r6
  FFF217BE  6105              cmp     #0, r5
  FFF217C0  2159              bne.b   loc_FFF21819  ; XREF OUT: 0xFFF21819:loc_FFF21819
  FFF217C2  05C1D301          bsr.a   sub_FFF3EB83  ; XREF OUT: 0xFFF3EB83:sub_FFF3EB83
  FFF217C6  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF217CC  5843              movu.b  [r4], r3
  FFF217CE  6101              cmp     #0, r1
  FFF217D0  2149              bne.b   loc_FFF21819  ; XREF OUT: 0xFFF21819:loc_FFF21819
  FFF217D2  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF217D8  B145              movu.b  4[r4], r5
  FFF217DA  FB224718F2FF      mov.l   #sub_FFF21847, r2  ; XREF OUT: 0xFFF21847:sub_FFF21847
  FFF217E0  64F5              and     #0Fh, r5
  FFF217E2  6185              cmp     #8, r5
  FFF217E4  2119              bne.b   loc_FFF217FD  ; XREF OUT: 0xFFF217FD:loc_FFF217FD
  FFF217E6  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF217EC  F457              btst    #7, [r5].b
  FFF217EE  200F              beq.b   loc_FFF217FD  ; XREF OUT: 0xFFF217FD:loc_FFF217FD
  FFF217F0  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF217F6  755330            cmp     #30h, r3 ; '0'
  FFF217F9  210E              bne.b   loc_FFF21807  ; XREF OUT: 0xFFF21807:loc_FFF21807
  FFF217FB  2E12              bra.b   loc_FFF2180D  ; XREF OUT: 0xFFF2180D:loc_FFF2180D
loc_FFF217FD:
  ; XREF IN: 0xFFF217E4(Code_Near_Jump), 0xFFF217EE(Code_Near_Jump)
  FFF217FD  FB123A18F2FF      mov.l   #sub_FFF2183A, r1  ; XREF OUT: 0xFFF2183A:sub_FFF2183A
  FFF21803  755330            cmp     #30h, r3 ; '0'
  FFF21806  17                beq.s   loc_FFF2180D  ; XREF OUT: 0xFFF2180D:loc_FFF2180D
loc_FFF21807:
  ; XREF IN: 0xFFF217F9(Code_Near_Jump)
  FFF21807  6604              mov.l   #0, r4
  FFF21809  75437D            mov.l   #7Dh, r3 ; '}'
  FFF2180C  0E                bra.s   loc_FFF21812  ; XREF OUT: 0xFFF21812:loc_FFF21812
loc_FFF2180D:
  ; XREF IN: 0xFFF217FB(Code_Near_Jump), 0xFFF21806(Code_Near_Jump)
  FFF2180D  6604              mov.l   #0, r4
  FFF2180F  7543C8            mov.l   #-38h, r3
loc_FFF21812:
  ; XREF IN: 0xFFF2180C(Code_Near_Jump)
  FFF21812  393ED4            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF21815  6616              mov.l   #1, r6
  FFF21817  2E1E              bra.b   loc_FFF21835  ; XREF OUT: 0xFFF21835:loc_FFF21835
loc_FFF21819:
  ; XREF IN: 0xFFF217C0(Code_Near_Jump), 0xFFF217D0(Code_Near_Jump)
  FFF21819  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF2181F  5845              movu.b  [r4], r5
  FFF21821  755530            cmp     #30h, r5 ; '0'
  FFF21824  2111              bne.b   loc_FFF21835  ; XREF OUT: 0xFFF21835:loc_FFF21835
  FFF21826  6602              mov.l   #0, r2
  FFF21828  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF2182E  6614              mov.l   #1, r4
  FFF21830  EF23              mov.l   r2, r3
  FFF21832  391ED4            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF21835:
  ; XREF IN: 0xFFF21817(Code_Near_Jump), 0xFFF21824(Code_Near_Jump)
  FFF21835  EF61              mov.l   r6, r1
  FFF21837  3F6601            rtsd    #4, r6-r6
