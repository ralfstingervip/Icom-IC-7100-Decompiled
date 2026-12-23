; ============================================================================
; Function: sub_FFF5EB51
; Address:  0xFFF5EB51 - 0xFFF5EC97 (size=326 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5EE61 (sub_FFF5EE5C) [Code_Near_Call]
; ============================================================================

sub_FFF5EB51:
  ; XREF IN: 0xFFF5EE61(Code_Near_Call)
  FFF5EB51  7EA6              push.l  r6
  FFF5EB53  FB5226160100      mov.l   #byte_11626, r5  ; XREF OUT: 0x00011626:byte_11626
  FFF5EB59  5854              movu.b  [r5], r4
  FFF5EB5B  6616              mov.l   #1, r6
  FFF5EB5D  6114              cmp     #1, r4
  FFF5EB5F  215F              bne.b   loc_FFF5EBBE  ; XREF OUT: 0xFFF5EBBE:loc_FFF5EBBE
  FFF5EB61  FB5208160100      mov.l   #byte_11608, r5  ; XREF OUT: 0x00011608:byte_11608
  FFF5EB67  5855              movu.b  [r5], r5
  FFF5EB69  6105              cmp     #0, r5
  FFF5EB6B  2153              bne.b   loc_FFF5EBBE  ; XREF OUT: 0xFFF5EBBE:loc_FFF5EBBE
  FFF5EB6D  FB4284140000      mov.l   #byte_1484, r4  ; XREF OUT: 0x00001484:byte_1484
  FFF5EB73  EC45              mov.l   [r4], r5
  FFF5EB75  6105              cmp     #0, r5
  FFF5EB77  11                beq.s   loc_FFF5EB80  ; XREF OUT: 0xFFF5EB80:loc_FFF5EB80
  FFF5EB78  FB3228140000      mov.l   #byte_1428, r3  ; XREF OUT: 0x00001428:byte_1428
  FFF5EB7E  E035              mov.l   [r3], [r5]
loc_FFF5EB80:
  ; XREF IN: 0xFFF5EB77(Code_Near_Jump)
  FFF5EB80  FB428C140000      mov.l   #byte_148C, r4  ; XREF OUT: 0x0000148C:byte_148C
  FFF5EB86  EC45              mov.l   [r4], r5
  FFF5EB88  6105              cmp     #0, r5
  FFF5EB8A  11                beq.s   loc_FFF5EB93  ; XREF OUT: 0xFFF5EB93:loc_FFF5EB93
  FFF5EB8B  FB32BC140000      mov.l   #byte_14BC, r3  ; XREF OUT: 0x000014BC:byte_14BC
  FFF5EB91  E035              mov.l   [r3], [r5]
loc_FFF5EB93:
  ; XREF IN: 0xFFF5EB8A(Code_Near_Jump)
  FFF5EB93  FB4288140000      mov.l   #byte_1488, r4  ; XREF OUT: 0x00001488:byte_1488
  FFF5EB99  EC45              mov.l   [r4], r5
  FFF5EB9B  6105              cmp     #0, r5
  FFF5EB9D  11                beq.s   loc_FFF5EBA6  ; XREF OUT: 0xFFF5EBA6:loc_FFF5EBA6
  FFF5EB9E  FB32C0140000      mov.l   #byte_14C0, r3  ; XREF OUT: 0x000014C0:byte_14C0
  FFF5EBA4  E035              mov.l   [r3], [r5]
loc_FFF5EBA6:
  ; XREF IN: 0xFFF5EB9D(Code_Near_Jump)
  FFF5EBA6  FB4298140000      mov.l   #byte_1498, r4  ; XREF OUT: 0x00001498:byte_1498
  FFF5EBAC  EC45              mov.l   [r4], r5
  FFF5EBAE  6105              cmp     #0, r5
  FFF5EBB0  3AE000            beq.w   loc_FFF5EC90  ; XREF OUT: 0xFFF5EC90:loc_FFF5EC90
  FFF5EBB3  FB323A690000      mov.l   #byte_693A, r3  ; XREF OUT: 0x0000693A:byte_693A
  FFF5EBB9  D035              mov.w   [r3], [r5]
  FFF5EBBB  38D500            bra.w   loc_FFF5EC90  ; XREF OUT: 0xFFF5EC90:loc_FFF5EC90
loc_FFF5EBBE:
  ; XREF IN: 0xFFF5EB5F(Code_Near_Jump), 0xFFF5EB6B(Code_Near_Jump)
  FFF5EBBE  6124              cmp     #2, r4
  FFF5EBC0  3BD200            bne.w   loc_FFF5EC92  ; XREF OUT: 0xFFF5EC92:loc_FFF5EC92
  FFF5EBC3  FB4225160100      mov.l   #byte_11625, r4  ; XREF OUT: 0x00011625:byte_11625
  FFF5EBC9  5845              movu.b  [r4], r5
  FFF5EBCB  6115              cmp     #1, r5
  FFF5EBCD  2177              bne.b   loc_FFF5EC44  ; XREF OUT: 0xFFF5EC44:loc_FFF5EC44
  FFF5EBCF  FB1272160100      mov.l   #byte_11672, r1  ; XREF OUT: 0x00011672:byte_11672
  FFF5EBD5  5815              movu.b  [r1], r5
  FFF5EBD7  6105              cmp     #0, r5
  FFF5EBD9  206B              beq.b   loc_FFF5EC44  ; XREF OUT: 0xFFF5EC44:loc_FFF5EC44
  FFF5EBDB  FB2209160100      mov.l   #byte_11609, r2  ; XREF OUT: 0x00011609:byte_11609
  FFF5EBE1  FB36FF            mov.l   #-1, r3
  FFF5EBE4  7F83              scmpu
  FFF5EBE6  215E              bne.b   loc_FFF5EC44  ; XREF OUT: 0xFFF5EC44:loc_FFF5EC44
  FFF5EBE8  FB4284140000      mov.l   #byte_1484, r4  ; XREF OUT: 0x00001484:byte_1484
  FFF5EBEE  EC45              mov.l   [r4], r5
  FFF5EBF0  6105              cmp     #0, r5
  FFF5EBF2  11                beq.s   loc_FFF5EBFB  ; XREF OUT: 0xFFF5EBFB:loc_FFF5EBFB
  FFF5EBF3  FB3228140000      mov.l   #byte_1428, r3  ; XREF OUT: 0x00001428:byte_1428
  FFF5EBF9  E035              mov.l   [r3], [r5]
loc_FFF5EBFB:
  ; XREF IN: 0xFFF5EBF2(Code_Near_Jump)
  FFF5EBFB  FB428C140000      mov.l   #byte_148C, r4  ; XREF OUT: 0x0000148C:byte_148C
  FFF5EC01  EC45              mov.l   [r4], r5
  FFF5EC03  6105              cmp     #0, r5
  FFF5EC05  11                beq.s   loc_FFF5EC0E  ; XREF OUT: 0xFFF5EC0E:loc_FFF5EC0E
  FFF5EC06  FB32BC140000      mov.l   #byte_14BC, r3  ; XREF OUT: 0x000014BC:byte_14BC
  FFF5EC0C  E035              mov.l   [r3], [r5]
loc_FFF5EC0E:
  ; XREF IN: 0xFFF5EC05(Code_Near_Jump)
  FFF5EC0E  FB4288140000      mov.l   #byte_1488, r4  ; XREF OUT: 0x00001488:byte_1488
  FFF5EC14  EC45              mov.l   [r4], r5
  FFF5EC16  6105              cmp     #0, r5
  FFF5EC18  11                beq.s   loc_FFF5EC21  ; XREF OUT: 0xFFF5EC21:loc_FFF5EC21
  FFF5EC19  FB32C0140000      mov.l   #byte_14C0, r3  ; XREF OUT: 0x000014C0:byte_14C0
  FFF5EC1F  E035              mov.l   [r3], [r5]
loc_FFF5EC21:
  ; XREF IN: 0xFFF5EC18(Code_Near_Jump)
  FFF5EC21  FB4298140000      mov.l   #byte_1498, r4  ; XREF OUT: 0x00001498:byte_1498
  FFF5EC27  EC45              mov.l   [r4], r5
  FFF5EC29  6105              cmp     #0, r5
  FFF5EC2B  11                beq.s   loc_FFF5EC34  ; XREF OUT: 0xFFF5EC34:loc_FFF5EC34
  FFF5EC2C  FB323C690000      mov.l   #byte_693C, r3  ; XREF OUT: 0x0000693C:byte_693C
  FFF5EC32  D035              mov.w   [r3], [r5]
loc_FFF5EC34:
  ; XREF IN: 0xFFF5EC2B(Code_Near_Jump)
  FFF5EC34  FB32C0140000      mov.l   #byte_14C0, r3  ; XREF OUT: 0x000014C0:byte_14C0
  FFF5EC3A  FB422C140000      mov.l   #byte_142C, r4  ; XREF OUT: 0x0000142C:byte_142C
  FFF5EC40  E034              mov.l   [r3], [r4]
  FFF5EC42  2E4E              bra.b   loc_FFF5EC90  ; XREF OUT: 0xFFF5EC90:loc_FFF5EC90
loc_FFF5EC44:
  ; XREF IN: 0xFFF5EBCD(Code_Near_Jump), 0xFFF5EBD9(Code_Near_Jump), 0xFFF5EBE6(Code_Near_Jump)
  FFF5EC44  FB4225160100      mov.l   #byte_11625, r4  ; XREF OUT: 0x00011625:byte_11625
  FFF5EC4A  5845              movu.b  [r4], r5
  FFF5EC4C  6125              cmp     #2, r5
  FFF5EC4E  2144              bne.b   loc_FFF5EC92  ; XREF OUT: 0xFFF5EC92:loc_FFF5EC92
  FFF5EC50  FB4289160100      mov.l   #byte_11689, r4  ; XREF OUT: 0x00011689:byte_11689
  FFF5EC56  5845              movu.b  [r4], r5
  FFF5EC58  6105              cmp     #0, r5
  FFF5EC5A  2138              bne.b   loc_FFF5EC92  ; XREF OUT: 0xFFF5EC92:loc_FFF5EC92
  FFF5EC5C  FB428C140000      mov.l   #byte_148C, r4  ; XREF OUT: 0x0000148C:byte_148C
  FFF5EC62  EC45              mov.l   [r4], r5
  FFF5EC64  6105              cmp     #0, r5
  FFF5EC66  11                beq.s   loc_FFF5EC6F  ; XREF OUT: 0xFFF5EC6F:loc_FFF5EC6F
  FFF5EC67  FB32C4140000      mov.l   #byte_14C4, r3  ; XREF OUT: 0x000014C4:byte_14C4
  FFF5EC6D  E035              mov.l   [r3], [r5]
loc_FFF5EC6F:
  ; XREF IN: 0xFFF5EC66(Code_Near_Jump)
  FFF5EC6F  FB4288140000      mov.l   #byte_1488, r4  ; XREF OUT: 0x00001488:byte_1488
  FFF5EC75  EC45              mov.l   [r4], r5
  FFF5EC77  6105              cmp     #0, r5
  FFF5EC79  11                beq.s   loc_FFF5EC82  ; XREF OUT: 0xFFF5EC82:loc_FFF5EC82
  FFF5EC7A  FB32C8140000      mov.l   #byte_14C8, r3  ; XREF OUT: 0x000014C8:byte_14C8
  FFF5EC80  E035              mov.l   [r3], [r5]
loc_FFF5EC82:
  ; XREF IN: 0xFFF5EC79(Code_Near_Jump)
  FFF5EC82  FB32C8140000      mov.l   #byte_14C8, r3  ; XREF OUT: 0x000014C8:byte_14C8
  FFF5EC88  FB422C140000      mov.l   #byte_142C, r4  ; XREF OUT: 0x0000142C:byte_142C
  FFF5EC8E  E034              mov.l   [r3], [r4]
loc_FFF5EC90:
  ; XREF IN: 0xFFF5EBB0(Code_Near_Jump), 0xFFF5EBBB(Code_Near_Jump), 0xFFF5EC42(Code_Near_Jump)
  FFF5EC90  6606              mov.l   #0, r6
loc_FFF5EC92:
  ; XREF IN: 0xFFF5EBC0(Code_Near_Jump), 0xFFF5EC4E(Code_Near_Jump), 0xFFF5EC5A(Code_Near_Jump)
  FFF5EC92  EF61              mov.l   r6, r1
  FFF5EC94  3F6601            rtsd    #4, r6-r6
