; ============================================================================
; Function: sub_FFF28A97
; Address:  0xFFF28A97 - 0xFFF28BA7 (size=272 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF24D34 (sub_FFF24B9F) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF4F9B7 (sub_FFF4F9B7) [Code_Near_Call]
;   -> 0xFFF4FAB6 (sub_FFF4FAB6) [Code_Near_Call]
;   -> 0xFFF4E0DF (sub_FFF4E0DF) [Code_Near_Call]
;   -> 0xFFF4F9C0 (sub_FFF4F9C0) [Code_Near_Call]
;   -> 0xFFF4F9C9 (sub_FFF4F9C9) [Code_Near_Call]
;   -> 0xFFF4F9D2 (sub_FFF4F9D2) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
; ============================================================================

sub_FFF28A97:
  ; XREF IN: 0xFFF24D34(Code_Near_Call)
  FFF28A97  6E68              pushm   r6-r8
  FFF28A99  6040              sub     #4, sp
  FFF28A9B  051C6F02          bsr.a   sub_FFF4F9B7  ; XREF OUT: 0xFFF4F9B7:sub_FFF4F9B7
  FFF28A9F  FB821DD60000      mov.l   #byte_D61D, r8  ; XREF OUT: 0x0000D61D:byte_D61D
  FFF28AA5  6606              mov.l   #0, r6
  FFF28AA7  E301              mov.l   r1, 4+var_4[sp]
  FFF28AA9  F58748            btst    #7, 48h[r8].b
  FFF28AAC  2037              beq.b   loc_FFF28AE3  ; XREF OUT: 0xFFF28AE3:loc_FFF28AE3
  FFF28AAE  5807              movu.b  4+var_4[sp], r7
  FFF28AB0  6107              cmp     #0, r7
  FFF28AB2  2031              beq.b   loc_FFF28AE3  ; XREF OUT: 0xFFF28AE3:loc_FFF28AE3
  FFF28AB4  FB621DD60000      mov.l   #byte_D61D, r6  ; XREF OUT: 0x0000D61D:byte_D61D
  FFF28ABA  EF61              mov.l   r6, r1
  FFF28ABC  754312            mov.l   #12h, r3
  FFF28ABF  754220            mov.l   #20h, r2 ; ' '
  FFF28AC2  7F88              sstr.b
  FFF28AC4  EC02              mov.l   4+var_4[sp], r2
  FFF28AC6  EF61              mov.l   r6, r1
  FFF28AC8  05EE6F02          bsr.a   sub_FFF4FAB6  ; XREF OUT: 0xFFF4FAB6:sub_FFF4FAB6
  FFF28ACC  6127              cmp     #2, r7
  FFF28ACE  2110              bne.b   loc_FFF28ADE  ; XREF OUT: 0xFFF28ADE:loc_FFF28ADE
  FFF28AD0  B00D              movu.b  4+var_3[sp], r5
  FFF28AD2  6105              cmp     #0, r5
  FFF28AD4  12                beq.s   loc_FFF28ADE  ; XREF OUT: 0xFFF28ADE:loc_FFF28ADE
  FFF28AD5  EF61              mov.l   r6, r1
  FFF28AD7  754212            mov.l   #12h, r2
  FFF28ADA  05055602          bsr.a   sub_FFF4E0DF  ; XREF OUT: 0xFFF4E0DF:sub_FFF4E0DF
loc_FFF28ADE:
  ; XREF IN: 0xFFF28ACE(Code_Near_Jump), 0xFFF28AD4(Code_Near_Jump)
  FFF28ADE  F18F48            bclr    #7, 48h[r8].b
  FFF28AE1  6616              mov.l   #1, r6
loc_FFF28AE3:
  ; XREF IN: 0xFFF28AAC(Code_Near_Jump), 0xFFF28AB2(Code_Near_Jump)
  FFF28AE3  05DD6E02          bsr.a   sub_FFF4F9C0  ; XREF OUT: 0xFFF4F9C0:sub_FFF4F9C0
  FFF28AE7  E301              mov.l   r1, 4+var_4[sp]
  FFF28AE9  F58648            btst    #6, 48h[r8].b
  FFF28AEC  2027              beq.b   loc_FFF28B13  ; XREF OUT: 0xFFF28B13:loc_FFF28B13
  FFF28AEE  5805              movu.b  4+var_4[sp], r5
  FFF28AF0  6105              cmp     #0, r5
  FFF28AF2  2021              beq.b   loc_FFF28B13  ; XREF OUT: 0xFFF28B13:loc_FFF28B13
  FFF28AF4  FB122FD60000      mov.l   #byte_D62F, r1  ; XREF OUT: 0x0000D62F:byte_D62F
  FFF28AFA  754312            mov.l   #12h, r3
  FFF28AFD  754220            mov.l   #20h, r2 ; ' '
  FFF28B00  7F88              sstr.b
  FFF28B02  EC02              mov.l   4+var_4[sp], r2
  FFF28B04  FB122FD60000      mov.l   #byte_D62F, r1  ; XREF OUT: 0x0000D62F:byte_D62F
  FFF28B0A  05AC6F02          bsr.a   sub_FFF4FAB6  ; XREF OUT: 0xFFF4FAB6:sub_FFF4FAB6
  FFF28B0E  F18E48            bclr    #6, 48h[r8].b
  FFF28B11  6616              mov.l   #1, r6
loc_FFF28B13:
  ; XREF IN: 0xFFF28AEC(Code_Near_Jump), 0xFFF28AF2(Code_Near_Jump)
  FFF28B13  05B66E02          bsr.a   sub_FFF4F9C9  ; XREF OUT: 0xFFF4F9C9:sub_FFF4F9C9
  FFF28B17  E301              mov.l   r1, 4+var_4[sp]
  FFF28B19  F58548            btst    #5, 48h[r8].b
  FFF28B1C  2037              beq.b   loc_FFF28B53  ; XREF OUT: 0xFFF28B53:loc_FFF28B53
  FFF28B1E  5807              movu.b  4+var_4[sp], r7
  FFF28B20  6107              cmp     #0, r7
  FFF28B22  2031              beq.b   loc_FFF28B53  ; XREF OUT: 0xFFF28B53:loc_FFF28B53
  FFF28B24  FB6241D60000      mov.l   #byte_D641, r6  ; XREF OUT: 0x0000D641:byte_D641
  FFF28B2A  EF61              mov.l   r6, r1
  FFF28B2C  754312            mov.l   #12h, r3
  FFF28B2F  754220            mov.l   #20h, r2 ; ' '
  FFF28B32  7F88              sstr.b
  FFF28B34  EC02              mov.l   4+var_4[sp], r2
  FFF28B36  EF61              mov.l   r6, r1
  FFF28B38  057E6F02          bsr.a   sub_FFF4FAB6  ; XREF OUT: 0xFFF4FAB6:sub_FFF4FAB6
  FFF28B3C  6127              cmp     #2, r7
  FFF28B3E  2110              bne.b   loc_FFF28B4E  ; XREF OUT: 0xFFF28B4E:loc_FFF28B4E
  FFF28B40  B00D              movu.b  4+var_3[sp], r5
  FFF28B42  6105              cmp     #0, r5
  FFF28B44  12                beq.s   loc_FFF28B4E  ; XREF OUT: 0xFFF28B4E:loc_FFF28B4E
  FFF28B45  EF61              mov.l   r6, r1
  FFF28B47  754212            mov.l   #12h, r2
  FFF28B4A  05955502          bsr.a   sub_FFF4E0DF  ; XREF OUT: 0xFFF4E0DF:sub_FFF4E0DF
loc_FFF28B4E:
  ; XREF IN: 0xFFF28B3E(Code_Near_Jump), 0xFFF28B44(Code_Near_Jump)
  FFF28B4E  F18D48            bclr    #5, 48h[r8].b
  FFF28B51  6616              mov.l   #1, r6
loc_FFF28B53:
  ; XREF IN: 0xFFF28B1C(Code_Near_Jump), 0xFFF28B22(Code_Near_Jump)
  FFF28B53  057F6E02          bsr.a   sub_FFF4F9D2  ; XREF OUT: 0xFFF4F9D2:sub_FFF4F9D2
  FFF28B57  E301              mov.l   r1, 4+var_4[sp]
  FFF28B59  F58448            btst    #4, 48h[r8].b
  FFF28B5C  2037              beq.b   loc_FFF28B93  ; XREF OUT: 0xFFF28B93:loc_FFF28B93
  FFF28B5E  5807              movu.b  4+var_4[sp], r7
  FFF28B60  6107              cmp     #0, r7
  FFF28B62  2031              beq.b   loc_FFF28B93  ; XREF OUT: 0xFFF28B93:loc_FFF28B93
  FFF28B64  FB6253D60000      mov.l   #byte_D653, r6  ; XREF OUT: 0x0000D653:byte_D653
  FFF28B6A  EF61              mov.l   r6, r1
  FFF28B6C  754312            mov.l   #12h, r3
  FFF28B6F  754220            mov.l   #20h, r2 ; ' '
  FFF28B72  7F88              sstr.b
  FFF28B74  EC02              mov.l   4+var_4[sp], r2
  FFF28B76  EF61              mov.l   r6, r1
  FFF28B78  053E6F02          bsr.a   sub_FFF4FAB6  ; XREF OUT: 0xFFF4FAB6:sub_FFF4FAB6
  FFF28B7C  6127              cmp     #2, r7
  FFF28B7E  2110              bne.b   loc_FFF28B8E  ; XREF OUT: 0xFFF28B8E:loc_FFF28B8E
  FFF28B80  B00D              movu.b  4+var_3[sp], r5
  FFF28B82  6105              cmp     #0, r5
  FFF28B84  12                beq.s   loc_FFF28B8E  ; XREF OUT: 0xFFF28B8E:loc_FFF28B8E
  FFF28B85  EF61              mov.l   r6, r1
  FFF28B87  754212            mov.l   #12h, r2
  FFF28B8A  05555502          bsr.a   sub_FFF4E0DF  ; XREF OUT: 0xFFF4E0DF:sub_FFF4E0DF
loc_FFF28B8E:
  ; XREF IN: 0xFFF28B7E(Code_Near_Jump), 0xFFF28B84(Code_Near_Jump)
  FFF28B8E  F18C48            bclr    #4, 48h[r8].b
  FFF28B91  6616              mov.l   #1, r6
loc_FFF28B93:
  ; XREF IN: 0xFFF28B5C(Code_Near_Jump), 0xFFF28B62(Code_Near_Jump)
  FFF28B93  6106              cmp     #0, r6
  FFF28B95  200F              beq.b   loc_FFF28BA4  ; XREF OUT: 0xFFF28BA4:loc_FFF28BA4
  FFF28B97  6601              mov.l   #0, r1
  FFF28B99  39C0FB            bsr.w   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF28B9C  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF28BA2  F054              bset    #4, [r5].b
loc_FFF28BA4:
  ; XREF IN: 0xFFF28B95(Code_Near_Jump)
  FFF28BA4  3F6804            rtsd    #10h, r6-r8
