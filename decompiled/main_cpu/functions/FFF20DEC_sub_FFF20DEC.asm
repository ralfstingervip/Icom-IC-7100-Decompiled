; ============================================================================
; Function: sub_FFF20DEC
; Address:  0xFFF20DEC - 0xFFF20DFF (size=149 bytes, chunks=2)
; Callees (3):
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF20C9D (sub_FFF20C9D) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF20DEC..0xFFF20DFF ---
sub_FFF20DEC:
  ; XREF IN: 0xFFF7F44C(Data_Offset)
  FFF20DEC  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF20DF2  5845              movu.b  [r4], r5
  FFF20DF4  6611              mov.l   #1, r1
  FFF20DF6  755530            cmp     #30h, r5 ; '0'
  FFF20DF9  13                beq.s   loc_FFF20DFC  ; XREF OUT: 0xFFF20DFC:loc_FFF20DFC
  FFF20DFA  6601              mov.l   #0, r1
loc_FFF20DFC:
  ; XREF IN: 0xFFF20DF9(Code_Near_Jump)
  FFF20DFC  386EFF            bra.w   loc_FFF20D6A  ; XREF OUT: 0xFFF20D6A:loc_FFF20D6A
; --- Chunk 0xFFF20D6A..0xFFF20DEC ---
loc_FFF20D6A:
  ; XREF IN: 0xFFF20DFC(Code_Near_Jump)
  FFF20D6A  6E67              pushm   r6-r7
  FFF20D6C  5B17              movu.b  r1, r7
  FFF20D6E  396FC9            bsr.w   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF20D71  6626              mov.l   #2, r6
  FFF20D73  6141              cmp     #4, r1
  FFF20D75  215B              bne.b   loc_FFF20DD0  ; XREF OUT: 0xFFF20DD0:loc_FFF20DD0
  FFF20D77  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF20D7D  F55202            btst    #2, 2[r5].b
  FFF20D80  200C              beq.b   loc_FFF20D8C  ; XREF OUT: 0xFFF20D8C:loc_FFF20D8C
  FFF20D82  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF20D88  F457              btst    #7, [r5].b
  FFF20D8A  2120              bne.b   loc_FFF20DAA  ; XREF OUT: 0xFFF20DAA:loc_FFF20DAA
loc_FFF20D8C:
  ; XREF IN: 0xFFF20D80(Code_Near_Jump)
  FFF20D8C  FB12FF0DF2FF      mov.l   #sub_FFF20DFF, r1  ; XREF OUT: 0xFFF20DFF:sub_FFF20DFF
  FFF20D92  FB223D0EF2FF      mov.l   #sub_FFF20E3D, r2  ; XREF OUT: 0xFFF20E3D:sub_FFF20E3D
  FFF20D98  6604              mov.l   #0, r4
  FFF20D9A  7543C8            mov.l   #-38h, r3
  FFF20D9D  6107              cmp     #0, r7
  FFF20D9F  1C                bne.s   loc_FFF20DA3  ; XREF OUT: 0xFFF20DA3:loc_FFF20DA3
  FFF20DA0  75437D            mov.l   #7Dh, r3 ; '}'
loc_FFF20DA3:
  ; XREF IN: 0xFFF20D9F(Code_Near_Jump)
  FFF20DA3  39ADDE            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF20DA6  6616              mov.l   #1, r6
  FFF20DA8  2E3F              bra.b   loc_FFF20DE7  ; XREF OUT: 0xFFF20DE7:loc_FFF20DE7
loc_FFF20DAA:
  ; XREF IN: 0xFFF20D8A(Code_Near_Jump)
  FFF20DAA  FB527EDA0000      mov.l   #byte_DA7E, r5  ; XREF OUT: 0x0000DA7E:byte_DA7E
  FFF20DB0  F451              btst    #1, [r5].b
  FFF20DB2  211A              bne.b   loc_FFF20DCC  ; XREF OUT: 0xFFF20DCC:loc_FFF20DCC
  FFF20DB4  6611              mov.l   #1, r1
  FFF20DB6  39E7FE            bsr.w   sub_FFF20C9D  ; XREF OUT: 0xFFF20C9D:sub_FFF20C9D
  FFF20DB9  6107              cmp     #0, r7
  FFF20DBB  2011              beq.b   loc_FFF20DCC  ; XREF OUT: 0xFFF20DCC:loc_FFF20DCC
  FFF20DBD  6602              mov.l   #0, r2
  FFF20DBF  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF20DC5  6614              mov.l   #1, r4
  FFF20DC7  EF23              mov.l   r2, r3
  FFF20DC9  3987DE            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF20DCC:
  ; XREF IN: 0xFFF20DB2(Code_Near_Jump), 0xFFF20DBB(Code_Near_Jump)
  FFF20DCC  6606              mov.l   #0, r6
  FFF20DCE  2E19              bra.b   loc_FFF20DE7  ; XREF OUT: 0xFFF20DE7:loc_FFF20DE7
loc_FFF20DD0:
  ; XREF IN: 0xFFF20D75(Code_Near_Jump)
  FFF20DD0  6161              cmp     #6, r1
  FFF20DD2  2115              bne.b   loc_FFF20DE7  ; XREF OUT: 0xFFF20DE7:loc_FFF20DE7
  FFF20DD4  6107              cmp     #0, r7
  FFF20DD6  2011              beq.b   loc_FFF20DE7  ; XREF OUT: 0xFFF20DE7:loc_FFF20DE7
  FFF20DD8  6602              mov.l   #0, r2
  FFF20DDA  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF20DE0  6614              mov.l   #1, r4
  FFF20DE2  EF23              mov.l   r2, r3
  FFF20DE4  396CDE            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF20DE7:
  ; XREF IN: 0xFFF20DA8(Code_Near_Jump), 0xFFF20DCE(Code_Near_Jump), 0xFFF20DD2(Code_Near_Jump), 0xFFF20DD6(Code_Near_Jump)
  FFF20DE7  EF61              mov.l   r6, r1
  FFF20DE9  3F6702            rtsd    #8, r6-r7
