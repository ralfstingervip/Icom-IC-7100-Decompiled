; ============================================================================
; Function: sub_FFF1FD72
; Address:  0xFFF1FD72 - 0xFFF1FDE8 (size=118 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF6BE93 (sub_FFF6BE93) [Code_Near_Call]
;   -> 0xFFF659E5 (sub_FFF659E5) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF63129 (sub_FFF63129) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1FD72:
  ; XREF IN: 0xFFF7F7C4(Data_Offset)
  FFF1FD72  7EA6              push.l  r6
  FFF1FD74  051FC104          bsr.a   sub_FFF6BE93  ; XREF OUT: 0xFFF6BE93:sub_FFF6BE93
  FFF1FD78  6626              mov.l   #2, r6
  FFF1FD7A  6101              cmp     #0, r1
  FFF1FD7C  1D                bne.s   loc_FFF1FD81  ; XREF OUT: 0xFFF1FD81:loc_FFF1FD81
  FFF1FD7D  6606              mov.l   #0, r6
  FFF1FD7F  2E64              bra.b   loc_FFF1FDE3  ; XREF OUT: 0xFFF1FDE3:loc_FFF1FDE3
loc_FFF1FD81:
  ; XREF IN: 0xFFF1FD7C(Code_Near_Jump)
  FFF1FD81  05645C04          bsr.a   sub_FFF659E5  ; XREF OUT: 0xFFF659E5:sub_FFF659E5
  FFF1FD85  6101              cmp     #0, r1
  FFF1FD87  200F              beq.b   loc_FFF1FD96  ; XREF OUT: 0xFFF1FD96:loc_FFF1FD96
  FFF1FD89  6603              mov.l   #0, r3
  FFF1FD8B  6612              mov.l   #1, r2
  FFF1FD8D  75413E            mov.l   #3Eh, r1 ; '>'
  FFF1FD90  051E12FF          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF1FD94  2E4F              bra.b   loc_FFF1FDE3  ; XREF OUT: 0xFFF1FDE3:loc_FFF1FDE3
loc_FFF1FD96:
  ; XREF IN: 0xFFF1FD87(Code_Near_Jump)
  FFF1FD96  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF1FD9C  5845              movu.b  [r4], r5
  FFF1FD9E  6135              cmp     #3, r5
  FFF1FDA0  15                beq.s   loc_FFF1FDA5  ; XREF OUT: 0xFFF1FDA5:loc_FFF1FDA5
  FFF1FDA1  6145              cmp     #4, r5
  FFF1FDA3  2140              bne.b   loc_FFF1FDE3  ; XREF OUT: 0xFFF1FDE3:loc_FFF1FDE3
loc_FFF1FDA5:
  ; XREF IN: 0xFFF1FDA0(Code_Near_Jump)
  FFF1FDA5  FB42D71A0100      mov.l   #byte_11AD7, r4  ; XREF OUT: 0x00011AD7:byte_11AD7
  FFF1FDAB  5845              movu.b  [r4], r5
  FFF1FDAD  6105              cmp     #0, r5
  FFF1FDAF  2134              bne.b   loc_FFF1FDE3  ; XREF OUT: 0xFFF1FDE3:loc_FFF1FDE3
  FFF1FDB1  FB42D61A0100      mov.l   #byte_11AD6, r4  ; XREF OUT: 0x00011AD6:byte_11AD6
  FFF1FDB7  5845              movu.b  [r4], r5
  FFF1FDB9  6105              cmp     #0, r5
  FFF1FDBB  2128              bne.b   loc_FFF1FDE3  ; XREF OUT: 0xFFF1FDE3:loc_FFF1FDE3
  FFF1FDBD  056C3304          bsr.a   sub_FFF63129  ; XREF OUT: 0xFFF63129:sub_FFF63129
  FFF1FDC1  6101              cmp     #0, r1
  FFF1FDC3  2A20              bgt.b   loc_FFF1FDE3  ; XREF OUT: 0xFFF1FDE3:loc_FFF1FDE3
  FFF1FDC5  FB42B81A0000      mov.l   #byte_1AB8, r4  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF1FDCB  5845              movu.b  [r4], r5
  FFF1FDCD  6105              cmp     #0, r5
  FFF1FDCF  2114              bne.b   loc_FFF1FDE3  ; XREF OUT: 0xFFF1FDE3:loc_FFF1FDE3
  FFF1FDD1  FB22E8FDF1FF      mov.l   #sub_FFF1FDE8, r2  ; XREF OUT: 0xFFF1FDE8:sub_FFF1FDE8
  FFF1FDD7  6604              mov.l   #0, r4
  FFF1FDD9  754325            mov.l   #25h, r3 ; '%'
  FFF1FDDC  EF21              mov.l   r2, r1
  FFF1FDDE  3972EE            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1FDE1  6616              mov.l   #1, r6
loc_FFF1FDE3:
  ; XREF IN: 0xFFF1FD7F(Code_Near_Jump), 0xFFF1FD94(Code_Near_Jump), 0xFFF1FDA3(Code_Near_Jump), 0xFFF1FDAF(Code_Near_Jump), 0xFFF1FDBB(Code_Near_Jump), 0xFFF1FDC3(Code_Near_Jump), 0xFFF1FDCF(Code_Near_Jump)
  FFF1FDE3  EF61              mov.l   r6, r1
  FFF1FDE5  3F6601            rtsd    #4, r6-r6
