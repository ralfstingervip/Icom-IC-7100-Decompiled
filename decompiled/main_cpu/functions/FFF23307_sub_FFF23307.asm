; ============================================================================
; Function: sub_FFF23307
; Address:  0xFFF23307 - 0xFFF2331B (size=175 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF23383 (sub_FFF2332F) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3E4C5 (sub_FFF3E4C5) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF23307..0xFFF2331B ---
sub_FFF23307:
  ; XREF IN: 0xFFF23383(Code_Near_Call), 0xFFF7F49C(Data_Offset)
  FFF23307  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF2330D  5845              movu.b  [r4], r5
  FFF2330F  6611              mov.l   #1, r1
  FFF23311  755530            cmp     #30h, r5 ; '0'
  FFF23314  13                beq.s   loc_FFF23317  ; XREF OUT: 0xFFF23317:loc_FFF23317
  FFF23315  6601              mov.l   #0, r1
loc_FFF23317:
  ; XREF IN: 0xFFF23314(Code_Near_Jump)
  FFF23317  04176801          bra.a   loc_FFF39B2E  ; XREF OUT: 0xFFF39B2E:loc_FFF39B2E
; --- Chunk 0xFFF39B2E..0xFFF39BC9 ---
loc_FFF39B2E:
  ; XREF IN: 0xFFF23317(Code_Near_Jump)
  FFF39B2E  6E67              pushm   r6-r7
  FFF39B30  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF39B36  5B16              movu.b  r1, r6
  FFF39B38  6627              mov.l   #2, r7
  FFF39B3A  F457              btst    #7, [r5].b
  FFF39B3C  2151              bne.b   loc_FFF39B8D  ; XREF OUT: 0xFFF39B8D:loc_FFF39B8D
  FFF39B3E  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF39B44  F457              btst    #7, [r5].b
  FFF39B46  2147              bne.b   loc_FFF39B8D  ; XREF OUT: 0xFFF39B8D:loc_FFF39B8D
  FFF39B48  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF39B4E  F457              btst    #7, [r5].b
  FFF39B50  213D              bne.b   loc_FFF39B8D  ; XREF OUT: 0xFFF39B8D:loc_FFF39B8D
  FFF39B52  05734900          bsr.a   sub_FFF3E4C5  ; XREF OUT: 0xFFF3E4C5:sub_FFF3E4C5
  FFF39B56  6101              cmp     #0, r1
  FFF39B58  2135              bne.b   loc_FFF39B8D  ; XREF OUT: 0xFFF39B8D:loc_FFF39B8D
  FFF39B5A  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39B60  F55732            btst    #7, 32h[r5].b
  FFF39B63  212A              bne.b   loc_FFF39B8D  ; XREF OUT: 0xFFF39B8D:loc_FFF39B8D
  FFF39B65  FB22FF9BF3FF      mov.l   #sub_FFF39BFF, r2  ; XREF OUT: 0xFFF39BFF:sub_FFF39BFF
  FFF39B6B  6106              cmp     #0, r6
  FFF39B6D  210F              bne.b   loc_FFF39B7C  ; XREF OUT: 0xFFF39B7C:loc_FFF39B7C
  FFF39B6F  FB12E49BF3FF      mov.l   #sub_FFF39BE4, r1  ; XREF OUT: 0xFFF39BE4:sub_FFF39BE4
  FFF39B75  6604              mov.l   #0, r4
  FFF39B77  75437D            mov.l   #7Dh, r3 ; '}'
  FFF39B7A  2E0D              bra.b   loc_FFF39B87  ; XREF OUT: 0xFFF39B87:loc_FFF39B87
loc_FFF39B7C:
  ; XREF IN: 0xFFF39B6D(Code_Near_Jump)
  FFF39B7C  FB12C99BF3FF      mov.l   #sub_FFF39BC9, r1  ; XREF OUT: 0xFFF39BC9:sub_FFF39BC9
  FFF39B82  6604              mov.l   #0, r4
  FFF39B84  7543C8            mov.l   #-38h, r3
loc_FFF39B87:
  ; XREF IN: 0xFFF39B7A(Code_Near_Jump)
  FFF39B87  05C950FE          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF39B8B  2E37              bra.b   loc_FFF39BC2  ; XREF OUT: 0xFFF39BC2:loc_FFF39BC2
loc_FFF39B8D:
  ; XREF IN: 0xFFF39B3C(Code_Near_Jump), 0xFFF39B46(Code_Near_Jump), 0xFFF39B50(Code_Near_Jump), 0xFFF39B58(Code_Near_Jump), 0xFFF39B63(Code_Near_Jump)
  FFF39B8D  6106              cmp     #0, r6
  FFF39B8F  2012              beq.b   loc_FFF39BA1  ; XREF OUT: 0xFFF39BA1:loc_FFF39BA1
  FFF39B91  6602              mov.l   #0, r2
  FFF39B93  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF39B99  6614              mov.l   #1, r4
  FFF39B9B  EF23              mov.l   r2, r3
  FFF39B9D  05B350FE          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF39BA1:
  ; XREF IN: 0xFFF39B8F(Code_Near_Jump)
  FFF39BA1  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39BA7  F55732            btst    #7, 32h[r5].b
  FFF39BAA  201A              beq.b   loc_FFF39BC4  ; XREF OUT: 0xFFF39BC4:loc_FFF39BC4
  FFF39BAC  39DF05            bsr.w   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF39BAF  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39BB5  595432            movu.b  32h[r5], r4
  FFF39BB8  FDD945            shll    #19h, r4, r5
  FFF39BBB  69C5              shlr    #1Ch, r5
  FFF39BBD  6435              and     #3, r5
  FFF39BBF  6105              cmp     #0, r5
  FFF39BC1  13                beq.s   loc_FFF39BC4  ; XREF OUT: 0xFFF39BC4:loc_FFF39BC4
loc_FFF39BC2:
  ; XREF IN: 0xFFF39B8B(Code_Near_Jump)
  FFF39BC2  6617              mov.l   #1, r7
loc_FFF39BC4:
  ; XREF IN: 0xFFF39BAA(Code_Near_Jump), 0xFFF39BC1(Code_Near_Jump)
  FFF39BC4  EF71              mov.l   r7, r1
  FFF39BC6  3F6702            rtsd    #8, r6-r7
