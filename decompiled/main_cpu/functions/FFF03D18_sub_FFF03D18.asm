; ============================================================================
; Function: sub_FFF03D18
; Address:  0xFFF03D18 - 0xFFF03DED (size=213 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF047D4 (sub_FFF047D4) [Code_Near_Call]
;   -> 0xFFF03CEC (sub_FFF03CEC) [Code_Near_Call]
;   -> 0xFFF04A1C (sub_FFF04A1C) [Code_Near_Call]
;   -> 0xFFF047E9 (sub_FFF047E9) [Code_Near_Call]
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Call]
; ============================================================================

sub_FFF03D18:
  ; XREF IN: 0xFFF7CFB8(Data_Offset)
  FFF03D18  6E68              pushm   r6-r8
  FFF03D1A  FB32102C0000      mov.l   #byte_2C10, r3  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03D20  B8B4              movu.w  4[r3], r4
  FFF03D22  FB32F0D2F7FF      mov.l   #unk_FFF7D2F0, r3  ; XREF OUT: 0xFFF7D2F0:unk_FFF7D2F0
  FFF03D28  6064              sub     #6, r4
  FFF03D2A  5F44              movu.w  r4, r4
  FFF03D2C  5B15              movu.b  r1, r5
  FFF03D2E  6607              mov.l   #0, r7
  FFF03D30  FE6438            mov.l   [r4, r3], r8
  FFF03D33  6105              cmp     #0, r5
  FFF03D35  10                beq.s   loc_FFF03D3D  ; XREF OUT: 0xFFF03D3D:loc_FFF03D3D
  FFF03D36  6115              cmp     #1, r5
  FFF03D38  200E              beq.b   loc_FFF03D46  ; XREF OUT: 0xFFF03D46:loc_FFF03D46
  FFF03D3A  38A800            bra.w   loc_FFF03DE2  ; XREF OUT: 0xFFF03DE2:loc_FFF03DE2
loc_FFF03D3D:
  ; XREF IN: 0xFFF03D35(Code_Near_Jump)
  FFF03D3D  F88400            mov.b   #0, [r8]
  FFF03D40  39940A            bsr.w   sub_FFF047D4  ; XREF OUT: 0xFFF047D4:sub_FFF047D4
  FFF03D43  389F00            bra.w   loc_FFF03DE2  ; XREF OUT: 0xFFF03DE2:loc_FFF03DE2
loc_FFF03D46:
  ; XREF IN: 0xFFF03D38(Code_Near_Jump)
  FFF03D46  FB321F74F9FF      mov.l   #unk_FFF9741F, r3  ; XREF OUT: 0xFFF9741F:unk_FFF9741F
  FFF03D4C  FEC435            movu.b  [r4, r3], r5
  FFF03D4F  6115              cmp     #1, r5
  FFF03D51  17                beq.s   loc_FFF03D58  ; XREF OUT: 0xFFF03D58:loc_FFF03D58
  FFF03D52  6125              cmp     #2, r5
  FFF03D54  201A              beq.b   loc_FFF03D6E  ; XREF OUT: 0xFFF03D6E:loc_FFF03D6E
  FFF03D56  2E2D              bra.b   loc_FFF03D83  ; XREF OUT: 0xFFF03D83:loc_FFF03D83
loc_FFF03D58:
  ; XREF IN: 0xFFF03D51(Code_Near_Jump)
  FFF03D58  FB5259D40000      mov.l   #byte_D459, r5  ; XREF OUT: 0x0000D459:byte_D459
  FFF03D5E  FB2255D40000      mov.l   #byte_D455, r2  ; XREF OUT: 0x0000D455:byte_D455
  FFF03D64  B05D              movu.b  1[r5], r5
  FFF03D66  B1A3              movu.b  6[r2], r3
  FFF03D68  4B35              add     r3, r5
  FFF03D6A  63A5              mul     #0Ah, r5
  FFF03D6C  2E0C              bra.b   loc_FFF03D78  ; XREF OUT: 0xFFF03D78:loc_FFF03D78
loc_FFF03D6E:
  ; XREF IN: 0xFFF03D54(Code_Near_Jump)
  FFF03D6E  FB2255D40000      mov.l   #byte_D455, r2  ; XREF OUT: 0x0000D455:byte_D455
  FFF03D74  B1A5              movu.b  6[r2], r5
  FFF03D76  63A5              mul     #0Ah, r5
loc_FFF03D78:
  ; XREF IN: 0xFFF03D6C(Code_Near_Jump)
  FFF03D78  7615FF03          mul     #3FFh, r5
  FFF03D7C  FD7895E40C        divu    #0CE4h, r5
  FFF03D81  2E1B              bra.b   loc_FFF03D9C  ; XREF OUT: 0xFFF03D9C:loc_FFF03D9C
loc_FFF03D83:
  ; XREF IN: 0xFFF03D56(Code_Near_Jump)
  FFF03D83  FB5259D40000      mov.l   #byte_D459, r5  ; XREF OUT: 0x0000D459:byte_D459
  FFF03D89  5855              movu.b  [r5], r5
  FFF03D8B  FB2255D40000      mov.l   #byte_D455, r2  ; XREF OUT: 0x0000D455:byte_D455
  FFF03D91  63A5              mul     #0Ah, r5
  FFF03D93  7615FF03          mul     #3FFh, r5
  FFF03D97  FD7895E40C        divu    #0CE4h, r5
loc_FFF03D9C:
  ; XREF IN: 0xFFF03D81(Code_Near_Jump)
  FFF03D9C  B82E              movu.w  2[r2], r6
  FFF03D9E  4B56              add     r5, r6
  FFF03DA0  394CFF            bsr.w   sub_FFF03CEC  ; XREF OUT: 0xFFF03CEC:sub_FFF03CEC
  FFF03DA3  5F66              movu.w  r6, r6
  FFF03DA5  4716              cmp     r1, r6
  FFF03DA7  2A06              bgt.b   loc_FFF03DAD  ; XREF OUT: 0xFFF03DAD:loc_FFF03DAD
  FFF03DA9  6617              mov.l   #1, r7
  FFF03DAB  2E37              bra.b   loc_FFF03DE2  ; XREF OUT: 0xFFF03DE2:loc_FFF03DE2
loc_FFF03DAD:
  ; XREF IN: 0xFFF03DA7(Code_Near_Jump)
  FFF03DAD  5885              movu.b  [r8], r5
  FFF03DAF  7555FF            cmp     #-1, r5
  FFF03DB2  1D                bne.s   loc_FFF03DB7  ; XREF OUT: 0xFFF03DB7:loc_FFF03DB7
  FFF03DB3  6627              mov.l   #2, r7
  FFF03DB5  2E2D              bra.b   loc_FFF03DE2  ; XREF OUT: 0xFFF03DE2:loc_FFF03DE2
loc_FFF03DB7:
  ; XREF IN: 0xFFF03DB2(Code_Near_Jump)
  FFF03DB7  715101            add     #1, r5, r1
  FFF03DBA  C381              mov.b   r1, [r8]
  FFF03DBC  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03DC2  B8C5              movu.w  4[r4], r5
  FFF03DC4  6195              cmp     #9, r5
  FFF03DC6  1E                bne.s   loc_FFF03DCC  ; XREF OUT: 0xFFF03DCC:loc_FFF03DCC
  FFF03DC7  5B11              movu.b  r1, r1
  FFF03DC9  39530C            bsr.w   sub_FFF04A1C  ; XREF OUT: 0xFFF04A1C:sub_FFF04A1C
loc_FFF03DCC:
  ; XREF IN: 0xFFF03DC6(Code_Near_Jump)
  FFF03DCC  FB42102C0000      mov.l   #byte_2C10, r4  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03DD2  3D4514            mov.w   #14h, 0Ah[r4]
  FFF03DD5  39140A            bsr.w   sub_FFF047E9  ; XREF OUT: 0xFFF047E9:sub_FFF047E9
  FFF03DD8  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF03DDE  F054              bset    #4, [r5].b
  FFF03DE0  F055              bset    #5, [r5].b
loc_FFF03DE2:
  ; XREF IN: 0xFFF03D3A(Code_Near_Jump), 0xFFF03D43(Code_Near_Jump), 0xFFF03DAB(Code_Near_Jump), 0xFFF03DB5(Code_Near_Jump)
  FFF03DE2  6107              cmp     #0, r7
  FFF03DE4  16                beq.s   loc_FFF03DEA  ; XREF OUT: 0xFFF03DEA:loc_FFF03DEA
  FFF03DE5  EF71              mov.l   r7, r1
  FFF03DE7  39150A            bsr.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
loc_FFF03DEA:
  ; XREF IN: 0xFFF03DE4(Code_Near_Jump)
  FFF03DEA  3F6803            rtsd    #0Ch, r6-r8
