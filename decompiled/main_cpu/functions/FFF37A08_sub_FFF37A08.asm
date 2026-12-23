; ============================================================================
; Function: sub_FFF37A08
; Address:  0xFFF37A08 - 0xFFF37A7E (size=118 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF1F33F (sub_FFF1F33F) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF3799D (sub_FFF3799D) [Code_Near_Call]
; ============================================================================

sub_FFF37A08:
  ; XREF IN: 0xFFF7FE48(Data_Offset)
  FFF37A08  7EA6              push.l  r6
  FFF37A0A  FB5212B6F9FF      mov.l   #unk_FFF9B612, r5  ; XREF OUT: 0xFFF9B612:unk_FFF9B612
  FFF37A10  5B11              movu.b  r1, r1
  FFF37A12  FEC154            movu.b  [r1, r5], r4
  FFF37A15  6606              mov.l   #0, r6
  FFF37A17  755411            cmp     #11h, r4
  FFF37A1A  200E              beq.b   loc_FFF37A28  ; XREF OUT: 0xFFF37A28:loc_FFF37A28
  FFF37A1C  755414            cmp     #14h, r4
  FFF37A1F  201C              beq.b   loc_FFF37A3B  ; XREF OUT: 0xFFF37A3B:loc_FFF37A3B
  FFF37A21  755415            cmp     #15h, r4
  FFF37A24  2032              beq.b   loc_FFF37A56  ; XREF OUT: 0xFFF37A56:loc_FFF37A56
  FFF37A26  2E4C              bra.b   loc_FFF37A72  ; XREF OUT: 0xFFF37A72:loc_FFF37A72
loc_FFF37A28:
  ; XREF IN: 0xFFF37A1A(Code_Near_Jump)
  FFF37A28  051779FE          bsr.a   sub_FFF1F33F  ; XREF OUT: 0xFFF1F33F:sub_FFF1F33F
  FFF37A2C  6101              cmp     #0, r1
  FFF37A2E  11                beq.s   loc_FFF37A37  ; XREF OUT: 0xFFF37A37:loc_FFF37A37
  FFF37A2F  057BBB00          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF37A33  6101              cmp     #0, r1
  FFF37A35  2044              beq.b   loc_FFF37A79  ; XREF OUT: 0xFFF37A79:loc_FFF37A79
loc_FFF37A37:
  ; XREF IN: 0xFFF37A2E(Code_Near_Jump)
  FFF37A37  6616              mov.l   #1, r6
  FFF37A39  2E40              bra.b   loc_FFF37A79  ; XREF OUT: 0xFFF37A79:loc_FFF37A79
loc_FFF37A3B:
  ; XREF IN: 0xFFF37A1F(Code_Near_Jump)
  FFF37A3B  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF37A41  6616              mov.l   #1, r6
  FFF37A43  F5574A            btst    #7, 4Ah[r5].b
  FFF37A46  1E                bne.s   loc_FFF37A4C  ; XREF OUT: 0xFFF37A4C:loc_FFF37A4C
  FFF37A47  F5564A            btst    #6, 4Ah[r5].b
  FFF37A4A  202F              beq.b   loc_FFF37A79  ; XREF OUT: 0xFFF37A79:loc_FFF37A79
loc_FFF37A4C:
  ; XREF IN: 0xFFF37A46(Code_Near_Jump)
  FFF37A4C  05D543FF          bsr.a   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF37A50  6101              cmp     #0, r1
  FFF37A52  211D              bne.b   loc_FFF37A6F  ; XREF OUT: 0xFFF37A6F:loc_FFF37A6F
  FFF37A54  2E25              bra.b   loc_FFF37A79  ; XREF OUT: 0xFFF37A79:loc_FFF37A79
loc_FFF37A56:
  ; XREF IN: 0xFFF37A24(Code_Near_Jump)
  FFF37A56  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF37A5C  6616              mov.l   #1, r6
  FFF37A5E  F5574A            btst    #7, 4Ah[r5].b
  FFF37A61  1E                bne.s   loc_FFF37A67  ; XREF OUT: 0xFFF37A67:loc_FFF37A67
  FFF37A62  F5564A            btst    #6, 4Ah[r5].b
  FFF37A65  2014              beq.b   loc_FFF37A79  ; XREF OUT: 0xFFF37A79:loc_FFF37A79
loc_FFF37A67:
  ; XREF IN: 0xFFF37A61(Code_Near_Jump)
  FFF37A67  05BA43FF          bsr.a   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF37A6B  6111              cmp     #1, r1
  FFF37A6D  200C              beq.b   loc_FFF37A79  ; XREF OUT: 0xFFF37A79:loc_FFF37A79
loc_FFF37A6F:
  ; XREF IN: 0xFFF37A52(Code_Near_Jump)
  FFF37A6F  6606              mov.l   #0, r6
  FFF37A71  08                bra.s   loc_FFF37A79  ; XREF OUT: 0xFFF37A79:loc_FFF37A79
loc_FFF37A72:
  ; XREF IN: 0xFFF37A26(Code_Near_Jump)
  FFF37A72  EF41              mov.l   r4, r1
  FFF37A74  3929FF            bsr.w   sub_FFF3799D  ; XREF OUT: 0xFFF3799D:sub_FFF3799D
  FFF37A77  EF16              mov.l   r1, r6
loc_FFF37A79:
  ; XREF IN: 0xFFF37A35(Code_Near_Jump), 0xFFF37A39(Code_Near_Jump), 0xFFF37A4A(Code_Near_Jump), 0xFFF37A54(Code_Near_Jump), 0xFFF37A65(Code_Near_Jump), 0xFFF37A6D(Code_Near_Jump), 0xFFF37A71(Code_Near_Jump)
  FFF37A79  EF61              mov.l   r6, r1
  FFF37A7B  3F6601            rtsd    #4, r6-r6
