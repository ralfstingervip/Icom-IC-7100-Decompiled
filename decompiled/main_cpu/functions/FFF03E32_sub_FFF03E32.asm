; ============================================================================
; Function: sub_FFF03E32
; Address:  0xFFF03E32 - 0xFFF03EDD (size=171 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF047E9 (sub_FFF047E9) [Code_Near_Call]
;   -> 0xFFF038F8 (sub_FFF038F8) [Code_Near_Call]
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Call]
;   -> 0xFFF047D4 (sub_FFF047D4) [Code_Near_Call]
; ============================================================================

sub_FFF03E32:
  ; XREF IN: 0xFFF7CFC0(Data_Offset)
  FFF03E32  7EA6              push.l  r6
  FFF03E34  5B11              movu.b  r1, r1
  FFF03E36  6111              cmp     #1, r1
  FFF03E38  10                beq.s   loc_FFF03E40  ; XREF OUT: 0xFFF03E40:loc_FFF03E40
  FFF03E39  6121              cmp     #2, r1
  FFF03E3B  2055              beq.b   loc_FFF03E90  ; XREF OUT: 0xFFF03E90:loc_FFF03E90
  FFF03E3D  387F00            bra.w   loc_FFF03EBC  ; XREF OUT: 0xFFF03EBC:loc_FFF03EBC
loc_FFF03E40:
  ; XREF IN: 0xFFF03E38(Code_Near_Jump)
  FFF03E40  FB52888D0000      mov.l   #byte_8D88, r5  ; XREF OUT: 0x00008D88:byte_8D88
  FFF03E46  FB22202C0000      mov.l   #byte_2C20, r2  ; XREF OUT: 0x00002C20:byte_2C20
  FFF03E4C  5854              movu.b  [r5], r4
  FFF03E4E  B02D              movu.b  1[r2], r5
  FFF03E50  5745              or      r4, r5
  FFF03E52  802D              mov.b   r5, 1[r2]
  FFF03E54  6105              cmp     #0, r5
  FFF03E56  15                beq.s   loc_FFF03E5B  ; XREF OUT: 0xFFF03E5B:loc_FFF03E5B
  FFF03E57  6104              cmp     #0, r4
  FFF03E59  2022              beq.b   loc_FFF03E7B  ; XREF OUT: 0xFFF03E7B:loc_FFF03E7B
loc_FFF03E5B:
  ; XREF IN: 0xFFF03E56(Code_Near_Jump)
  FFF03E5B  FB322E2C0000      mov.l   #byte_2C2E, r3  ; XREF OUT: 0x00002C2E:byte_2C2E
  FFF03E61  5C35              movu.w  [r3], r5
  FFF03E63  76052B01          cmp     #12Bh, r5
  FFF03E67  2824              bge.b   loc_FFF03E8B  ; XREF OUT: 0xFFF03E8B:loc_FFF03E8B
  FFF03E69  398009            bsr.w   sub_FFF047E9  ; XREF OUT: 0xFFF047E9:sub_FFF047E9
  FFF03E6C  FB322E2C0000      mov.l   #byte_2C2E, r3  ; XREF OUT: 0x00002C2E:byte_2C2E
  FFF03E72  5C35              movu.w  [r3], r5
  FFF03E74  6215              add     #1, r5
  FFF03E76  D335              mov.w   r5, [r3]
  FFF03E78  3F6601            rtsd    #4, r6-r6
loc_FFF03E7B:
  ; XREF IN: 0xFFF03E59(Code_Near_Jump)
  FFF03E7B  FB42898D0000      mov.l   #byte_8D89, r4  ; XREF OUT: 0x00008D89:byte_8D89
  FFF03E81  5845              movu.b  [r4], r5
  FFF03E83  6105              cmp     #0, r5
  FFF03E85  1E                bne.s   loc_FFF03E8B  ; XREF OUT: 0xFFF03E8B:loc_FFF03E8B
  FFF03E86  F82401            mov.b   #1, [r2]
  FFF03E89  2E4E              bra.b   loc_FFF03ED7  ; XREF OUT: 0xFFF03ED7:loc_FFF03ED7
loc_FFF03E8B:
  ; XREF IN: 0xFFF03E67(Code_Near_Jump), 0xFFF03E85(Code_Near_Jump)
  FFF03E8B  F82402            mov.b   #2, [r2]
  FFF03E8E  2E49              bra.b   loc_FFF03ED7  ; XREF OUT: 0xFFF03ED7:loc_FFF03ED7
loc_FFF03E90:
  ; XREF IN: 0xFFF03E3B(Code_Near_Jump)
  FFF03E90  FB52878D0000      mov.l   #byte_8D87, r5  ; XREF OUT: 0x00008D87:byte_8D87
  FFF03E96  5856              movu.b  [r5], r6
  FFF03E98  FB52102C0000      mov.l   #byte_2C10, r5  ; XREF OUT: 0x00002C10:byte_2C10
  FFF03E9E  B8D1              movu.w  4[r5], r1
  FFF03EA0  3958FA            bsr.w   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF03EA3  C316              mov.b   r6, [r1]
  FFF03EA5  FB22202C0000      mov.l   #byte_2C20, r2  ; XREF OUT: 0x00002C20:byte_2C20
  FFF03EAB  FB42858D0000      mov.l   #byte_8D85, r4  ; XREF OUT: 0x00008D85:byte_8D85
  FFF03EB1  5821              movu.b  [r2], r1
  FFF03EB3  F84401            mov.b   #1, [r4]
  FFF03EB6  394609            bsr.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
  FFF03EB9  3F6601            rtsd    #4, r6-r6
loc_FFF03EBC:
  ; XREF IN: 0xFFF03E3D(Code_Near_Jump)
  FFF03EBC  6605              mov.l   #0, r5
  FFF03EBE  FB322E2C0000      mov.l   #byte_2C2E, r3  ; XREF OUT: 0x00002C2E:byte_2C2E
  FFF03EC4  FB22202C0000      mov.l   #byte_2C20, r2  ; XREF OUT: 0x00002C20:byte_2C20
  FFF03ECA  FB42F8880000      mov.l   #byte_88F8, r4  ; XREF OUT: 0x000088F8:byte_88F8
  FFF03ED0  D335              mov.w   r5, [r3]
  FFF03ED2  802D              mov.b   r5, 1[r2]
  FFF03ED4  F84401            mov.b   #1, [r4]
loc_FFF03ED7:
  ; XREF IN: 0xFFF03E89(Code_Near_Jump), 0xFFF03E8E(Code_Near_Jump)
  FFF03ED7  39FD08            bsr.w   sub_FFF047D4  ; XREF OUT: 0xFFF047D4:sub_FFF047D4
  FFF03EDA  3F6601            rtsd    #4, r6-r6
