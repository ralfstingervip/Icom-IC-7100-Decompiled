; ============================================================================
; Function: sub_FFF5ED70
; Address:  0xFFF5ED70 - 0xFFF5EE5C (size=236 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5EECA (sub_FFF5EE5C) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5E9FB (sub_FFF5E9FB) [Code_Near_Call]
;   -> 0xFFF5EA8C (sub_FFF5EA8C) [Code_Near_Call]
; ============================================================================

sub_FFF5ED70:
  ; XREF IN: 0xFFF5EECA(Code_Near_Call)
  FFF5ED70  7EA6              push.l  r6
  FFF5ED72  FB4226160100      mov.l   #byte_11626, r4  ; XREF OUT: 0x00011626:byte_11626
  FFF5ED78  5845              movu.b  [r4], r5
  FFF5ED7A  6115              cmp     #1, r5
  FFF5ED7C  214E              bne.b   loc_FFF5EDCA  ; XREF OUT: 0xFFF5EDCA:loc_FFF5EDCA
  FFF5ED7E  FB3284140000      mov.l   #byte_1484, r3  ; XREF OUT: 0x00001484:byte_1484
  FFF5ED84  EC35              mov.l   [r3], r5
  FFF5ED86  FB1200000007      mov.l   #7000000h, r1
  FFF5ED8C  EC52              mov.l   [r5], r2
  FFF5ED8E  396DFC            bsr.w   sub_FFF5E9FB  ; XREF OUT: 0xFFF5E9FB:sub_FFF5E9FB
  FFF5ED91  FB3284140000      mov.l   #byte_1484, r3  ; XREF OUT: 0x00001484:byte_1484
  FFF5ED97  EC34              mov.l   [r3], r4
  FFF5ED99  EC45              mov.l   [r4], r5
  FFF5ED9B  FB4228140000      mov.l   #byte_1428, r4  ; XREF OUT: 0x00001428:byte_1428
  FFF5EDA1  E345              mov.l   r5, [r4]
  FFF5EDA3  FB528C140000      mov.l   #byte_148C, r5  ; XREF OUT: 0x0000148C:byte_148C
  FFF5EDA9  EC54              mov.l   [r5], r4
  FFF5EDAB  EC45              mov.l   [r4], r5
  FFF5EDAD  FB42BC140000      mov.l   #byte_14BC, r4  ; XREF OUT: 0x000014BC:byte_14BC
  FFF5EDB3  E345              mov.l   r5, [r4]
  FFF5EDB5  FB4298140000      mov.l   #byte_1498, r4  ; XREF OUT: 0x00001498:byte_1498
  FFF5EDBB  EC45              mov.l   [r4], r5
  FFF5EDBD  5C54              movu.w  [r5], r4
  FFF5EDBF  FB523A690000      mov.l   #byte_693A, r5  ; XREF OUT: 0x0000693A:byte_693A
  FFF5EDC5  D354              mov.w   r4, [r5]
  FFF5EDC7  3F6601            rtsd    #4, r6-r6
loc_FFF5EDCA:
  ; XREF IN: 0xFFF5ED7C(Code_Near_Jump)
  FFF5EDCA  6125              cmp     #2, r5
  FFF5EDCC  3B8D00            bne.w   loc_FFF5EE59  ; XREF OUT: 0xFFF5EE59:loc_FFF5EE59
  FFF5EDCF  FB4225160100      mov.l   #byte_11625, r4  ; XREF OUT: 0x00011625:byte_11625
  FFF5EDD5  FB6288140000      mov.l   #byte_1488, r6  ; XREF OUT: 0x00001488:byte_1488
  FFF5EDDB  5845              movu.b  [r4], r5
  FFF5EDDD  EC64              mov.l   [r6], r4
  FFF5EDDF  EC42              mov.l   [r4], r2
  FFF5EDE1  6115              cmp     #1, r5
  FFF5EDE3  213A              bne.b   loc_FFF5EE1D  ; XREF OUT: 0xFFF5EE1D:loc_FFF5EE1D
  FFF5EDE5  FB12A00F0007      mov.l   #7000FA0h, r1
  FFF5EDEB  3910FC            bsr.w   sub_FFF5E9FB  ; XREF OUT: 0xFFF5E9FB:sub_FFF5E9FB
  FFF5EDEE  FB1209160100      mov.l   #byte_11609, r1  ; XREF OUT: 0x00011609:byte_11609
  FFF5EDF4  FB2272160100      mov.l   #byte_11672, r2  ; XREF OUT: 0x00011672:byte_11672
  FFF5EDFA  FB36FF            mov.l   #-1, r3
  FFF5EDFD  7F87              smovu
  FFF5EDFF  FB4298140000      mov.l   #byte_1498, r4  ; XREF OUT: 0x00001498:byte_1498
  FFF5EE05  EC45              mov.l   [r4], r5
  FFF5EE07  FB32C0140000      mov.l   #byte_14C0, r3  ; XREF OUT: 0x000014C0:byte_14C0
  FFF5EE0D  5C54              movu.w  [r5], r4
  FFF5EE0F  FB523C690000      mov.l   #byte_693C, r5  ; XREF OUT: 0x0000693C:byte_693C
  FFF5EE15  D354              mov.w   r4, [r5]
  FFF5EE17  EC65              mov.l   [r6], r5
  FFF5EE19  E053              mov.l   [r5], [r3]
  FFF5EE1B  2E34              bra.b   loc_FFF5EE4F  ; XREF OUT: 0xFFF5EE4F:loc_FFF5EE4F
loc_FFF5EE1D:
  ; XREF IN: 0xFFF5EDE3(Code_Near_Jump)
  FFF5EE1D  6125              cmp     #2, r5
  FFF5EE1F  2132              bne.b   loc_FFF5EE51  ; XREF OUT: 0xFFF5EE51:loc_FFF5EE51
  FFF5EE21  FB1220350007      mov.l   #7003520h, r1
  FFF5EE27  3965FC            bsr.w   sub_FFF5EA8C  ; XREF OUT: 0xFFF5EA8C:sub_FFF5EA8C
  FFF5EE2A  FB4289160100      mov.l   #byte_11689, r4  ; XREF OUT: 0x00011689:byte_11689
  FFF5EE30  FB528C140000      mov.l   #byte_148C, r5  ; XREF OUT: 0x0000148C:byte_148C
  FFF5EE36  F84400            mov.b   #0, [r4]
  FFF5EE39  EC54              mov.l   [r5], r4
  FFF5EE3B  FB32C8140000      mov.l   #byte_14C8, r3  ; XREF OUT: 0x000014C8:byte_14C8
  FFF5EE41  EC45              mov.l   [r4], r5
  FFF5EE43  FB42C4140000      mov.l   #byte_14C4, r4  ; XREF OUT: 0x000014C4:byte_14C4
  FFF5EE49  E345              mov.l   r5, [r4]
  FFF5EE4B  EC65              mov.l   [r6], r5
  FFF5EE4D  E053              mov.l   [r5], [r3]
loc_FFF5EE4F:
  ; XREF IN: 0xFFF5EE1B(Code_Near_Jump)
  FFF5EE4F  EC52              mov.l   [r5], r2
loc_FFF5EE51:
  ; XREF IN: 0xFFF5EE1F(Code_Near_Jump)
  FFF5EE51  FB522C140000      mov.l   #byte_142C, r5  ; XREF OUT: 0x0000142C:byte_142C
  FFF5EE57  E352              mov.l   r2, [r5]
loc_FFF5EE59:
  ; XREF IN: 0xFFF5EDCC(Code_Near_Jump)
  FFF5EE59  3F6601            rtsd    #4, r6-r6
