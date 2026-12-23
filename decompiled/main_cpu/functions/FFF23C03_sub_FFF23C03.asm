; ============================================================================
; Function: sub_FFF23C03
; Address:  0xFFF23C03 - 0xFFF23CAC (size=169 bytes, chunks=1)
; Callees (10):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF15742 (sub_FFF15742) [Code_Near_Call]
;   -> 0xFFF156E3 (sub_FFF156E3) [Code_Near_Call]
;   -> 0xFFF158E9 (sub_FFF158E9) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
;   -> 0xFFF16F90 (sub_FFF16F90) [Code_Near_Call]
;   -> 0xFFF17286 (sub_FFF17286) [Code_Near_Call]
;   -> 0xFFF16B2A (sub_FFF16B2A) [Code_Near_Call]
;   -> 0xFFF1D881 (sub_FFF1D881) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF23C03:
  ; XREF IN: 0xFFF7F954(Data_Offset)
  FFF23C03  7EA6              push.l  r6
  FFF23C05  6602              mov.l   #0, r2
  FFF23C07  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF23C0D  6614              mov.l   #1, r4
  FFF23C0F  EF23              mov.l   r2, r3
  FFF23C11  393FB0            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23C14  FB4240050000      mov.l   #byte_540, r4  ; XREF OUT: 0x00000540:byte_540
  FFF23C1A  B0C5              movu.b  2[r4], r5
  FFF23C1C  6105              cmp     #0, r5
  FFF23C1E  2154              bne.b   loc_FFF23C72  ; XREF OUT: 0xFFF23C72:loc_FFF23C72
  FFF23C20  5845              movu.b  [r4], r5
  FFF23C22  755512            cmp     #12h, r5
  FFF23C25  2110              bne.b   loc_FFF23C35  ; XREF OUT: 0xFFF23C35:loc_FFF23C35
  FFF23C27  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF23C2D  5851              movu.b  [r5], r1
  FFF23C2F  05131BFF          bsr.a   sub_FFF15742  ; XREF OUT: 0xFFF15742:sub_FFF15742
  FFF23C33  2E20              bra.b   loc_FFF23C53  ; XREF OUT: 0xFFF23C53:loc_FFF23C53
loc_FFF23C35:
  ; XREF IN: 0xFFF23C25(Code_Near_Jump)
  FFF23C35  6175              cmp     #7, r5
  FFF23C37  2110              bne.b   loc_FFF23C47  ; XREF OUT: 0xFFF23C47:loc_FFF23C47
  FFF23C39  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF23C3F  5851              movu.b  [r5], r1
  FFF23C41  05A21AFF          bsr.a   sub_FFF156E3  ; XREF OUT: 0xFFF156E3:sub_FFF156E3
  FFF23C45  2E0E              bra.b   loc_FFF23C53  ; XREF OUT: 0xFFF23C53:loc_FFF23C53
loc_FFF23C47:
  ; XREF IN: 0xFFF23C37(Code_Near_Jump)
  FFF23C47  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF23C4D  5851              movu.b  [r5], r1
  FFF23C4F  059A1CFF          bsr.a   sub_FFF158E9  ; XREF OUT: 0xFFF158E9:sub_FFF158E9
loc_FFF23C53:
  ; XREF IN: 0xFFF23C33(Code_Near_Jump), 0xFFF23C45(Code_Near_Jump)
  FFF23C53  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF23C59  594596            movu.b  96h[r4], r5
  FFF23C5C  EF16              mov.l   r1, r6
  FFF23C5E  6105              cmp     #0, r5
  FFF23C60  12                beq.s   loc_FFF23C6A  ; XREF OUT: 0xFFF23C6A:loc_FFF23C6A
  FFF23C61  5945A3            movu.b  0A3h[r4], r5
  FFF23C64  61B5              cmp     #0Bh, r5
  FFF23C66  14                beq.s   loc_FFF23C6A  ; XREF OUT: 0xFFF23C6A:loc_FFF23C6A
  FFF23C67  6601              mov.l   #0, r1
  FFF23C69  0B                bra.s   loc_FFF23C6C  ; XREF OUT: 0xFFF23C6C:loc_FFF23C6C
loc_FFF23C6A:
  ; XREF IN: 0xFFF23C60(Code_Near_Jump), 0xFFF23C66(Code_Near_Jump)
  FFF23C6A  6611              mov.l   #1, r1
loc_FFF23C6C:
  ; XREF IN: 0xFFF23C69(Code_Near_Jump)
  FFF23C6C  051B09FF          bsr.a   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF23C70  2E21              bra.b   loc_FFF23C91  ; XREF OUT: 0xFFF23C91:loc_FFF23C91
loc_FFF23C72:
  ; XREF IN: 0xFFF23C1E(Code_Near_Jump)
  FFF23C72  FB52FBAA0000      mov.l   #byte_AAFB, r5  ; XREF OUT: 0x0000AAFB:byte_AAFB
  FFF23C78  5851              movu.b  [r5], r1
  FFF23C7A  6191              cmp     #9, r1
  FFF23C7C  1F                bne.s   loc_FFF23C83  ; XREF OUT: 0xFFF23C83:loc_FFF23C83
  FFF23C7D  051333FF          bsr.a   sub_FFF16F90  ; XREF OUT: 0xFFF16F90:sub_FFF16F90
  FFF23C81  2E0E              bra.b   loc_FFF23C8F  ; XREF OUT: 0xFFF23C8F:loc_FFF23C8F
loc_FFF23C83:
  ; XREF IN: 0xFFF23C7C(Code_Near_Jump)
  FFF23C83  61B1              cmp     #0Bh, r1
  FFF23C85  1E                bne.s   loc_FFF23C8B  ; XREF OUT: 0xFFF23C8B:loc_FFF23C8B
  FFF23C86  050036FF          bsr.a   sub_FFF17286  ; XREF OUT: 0xFFF17286:sub_FFF17286
  FFF23C8A  0D                bra.s   loc_FFF23C8F  ; XREF OUT: 0xFFF23C8F:loc_FFF23C8F
loc_FFF23C8B:
  ; XREF IN: 0xFFF23C85(Code_Near_Jump)
  FFF23C8B  059F2EFF          bsr.a   sub_FFF16B2A  ; XREF OUT: 0xFFF16B2A:sub_FFF16B2A
loc_FFF23C8F:
  ; XREF IN: 0xFFF23C81(Code_Near_Jump), 0xFFF23C8A(Code_Near_Jump)
  FFF23C8F  EF16              mov.l   r1, r6
loc_FFF23C91:
  ; XREF IN: 0xFFF23C70(Code_Near_Jump)
  FFF23C91  6126              cmp     #2, r6
  FFF23C93  15                beq.s   loc_FFF23C98  ; XREF OUT: 0xFFF23C98:loc_FFF23C98
  FFF23C94  6146              cmp     #4, r6
  FFF23C96  15                beq.s   loc_FFF23C9B  ; XREF OUT: 0xFFF23C9B:loc_FFF23C9B
  FFF23C97  0A                bra.s   loc_FFF23CA1  ; XREF OUT: 0xFFF23CA1:loc_FFF23CA1
loc_FFF23C98:
  ; XREF IN: 0xFFF23C93(Code_Near_Jump)
  FFF23C98  6626              mov.l   #2, r6
  FFF23C9A  09                bra.s   loc_FFF23CA3  ; XREF OUT: 0xFFF23CA3:loc_FFF23CA3
loc_FFF23C9B:
  ; XREF IN: 0xFFF23C96(Code_Near_Jump)
  FFF23C9B  39E69B            bsr.w   sub_FFF1D881  ; XREF OUT: 0xFFF1D881:sub_FFF1D881
  FFF23C9E  6606              mov.l   #0, r6
  FFF23CA0  0B                bra.s   loc_FFF23CA3  ; XREF OUT: 0xFFF23CA3:loc_FFF23CA3
loc_FFF23CA1:
  ; XREF IN: 0xFFF23C97(Code_Near_Jump)
  FFF23CA1  6616              mov.l   #1, r6
loc_FFF23CA3:
  ; XREF IN: 0xFFF23C9A(Code_Near_Jump), 0xFFF23CA0(Code_Near_Jump)
  FFF23CA3  0565A102          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF23CA7  EF61              mov.l   r6, r1
  FFF23CA9  3F6601            rtsd    #4, r6-r6
