; ============================================================================
; Function: sub_FFF046B2
; Address:  0xFFF046B2 - 0xFFF0474E (size=156 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF038F8 (sub_FFF038F8) [Code_Near_Call]
;   -> 0xFFF35692 (sub_FFF35692) [Code_Near_Call]
;   -> 0xFFF047E9 (sub_FFF047E9) [Code_Near_Call]
;   -> 0xFFF047FC (sub_FFF047FC) [Code_Near_Call]
; ============================================================================

sub_FFF046B2:
  ; XREF IN: 0xFFF7D00C(Data_Offset)
  FFF046B2  6E69              pushm   r6-r9
  FFF046B4  FB92102C0000      mov.l   #byte_2C10, r9  ; XREF OUT: 0x00002C10:byte_2C10
  FFF046BA  EF16              mov.l   r1, r6
  FFF046BC  5D9102            movu.w  4[r9], r1
  FFF046BF  5B66              movu.b  r6, r6
  FFF046C1  3937F2            bsr.w   sub_FFF038F8  ; XREF OUT: 0xFFF038F8:sub_FFF038F8
  FFF046C4  6607              mov.l   #0, r7
  FFF046C6  EF18              mov.l   r1, r8
  FFF046C8  6106              cmp     #0, r6
  FFF046CA  211A              bne.b   loc_FFF046E4  ; XREF OUT: 0xFFF046E4:loc_FFF046E4
  FFF046CC  FB32202C0000      mov.l   #byte_2C20, r3  ; XREF OUT: 0x00002C20:byte_2C20
  FFF046D2  6216              add     #1, r6
  FFF046D4  F88400            mov.b   #0, [r8]
  FFF046D7  F83EFFFF00        mov.l   #byte_FFFF, [r3]  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF046DC  3C3400            mov.b   #0, 4[r3]
  FFF046DF  C79607            mov.b   r6, 7[r9]
  FFF046E2  2E36              bra.b   loc_FFF04718  ; XREF OUT: 0xFFF04718:loc_FFF04718
loc_FFF046E4:
  ; XREF IN: 0xFFF046CA(Code_Near_Jump)
  FFF046E4  05AE0F03          bsr.a   sub_FFF35692  ; XREF OUT: 0xFFF35692:sub_FFF35692
  FFF046E8  FB32202C0000      mov.l   #byte_2C20, r3  ; XREF OUT: 0x00002C20:byte_2C20
  FFF046EE  B83D              movu.w  2[r3], r5
  FFF046F0  5884              movu.b  [r8], r4
  FFF046F2  4751              cmp     r5, r1
  FFF046F4  280B              bge.b   loc_FFF046FF  ; XREF OUT: 0xFFF046FF:loc_FFF046FF
  FFF046F6  C334              mov.b   r4, [r3]
  FFF046F8  9039              mov.w   r1, 2[r3]
  FFF046FA  3C3400            mov.b   #0, 4[r3]
  FFF046FD  2E10              bra.b   loc_FFF0470D  ; XREF OUT: 0xFFF0470D:loc_FFF0470D
loc_FFF046FF:
  ; XREF IN: 0xFFF046F4(Code_Near_Jump)
  FFF046FF  4751              cmp     r5, r1
  FFF04701  2B0E              ble.b   loc_FFF0470F  ; XREF OUT: 0xFFF0470F:loc_FFF0470F
  FFF04703  B135              movu.b  4[r3], r5
  FFF04705  6105              cmp     #0, r5
  FFF04707  18                bne.s   loc_FFF0470F  ; XREF OUT: 0xFFF0470F:loc_FFF0470F
  FFF04708  803C              mov.b   r4, 1[r3]
  FFF0470A  3C3401            mov.b   #1, 4[r3]
loc_FFF0470D:
  ; XREF IN: 0xFFF046FD(Code_Near_Jump)
  FFF0470D  5884              movu.b  [r8], r4
loc_FFF0470F:
  ; XREF IN: 0xFFF04701(Code_Near_Jump), 0xFFF04707(Code_Near_Jump)
  FFF0470F  7554FF            cmp     #-1, r4
  FFF04712  2018              beq.b   loc_FFF0472A  ; XREF OUT: 0xFFF0472A:loc_FFF0472A
  FFF04714  6214              add     #1, r4
  FFF04716  C384              mov.b   r4, [r8]
loc_FFF04718:
  ; XREF IN: 0xFFF046E2(Code_Near_Jump)
  FFF04718  F9950564          mov.w   #64h, 0Ah[r9] ; 'd'
  FFF0471C  39CD00            bsr.w   sub_FFF047E9  ; XREF OUT: 0xFFF047E9:sub_FFF047E9
  FFF0471F  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF04725  F055              bset    #5, [r5].b
  FFF04727  F054              bset    #4, [r5].b
  FFF04729  0A                bra.s   loc_FFF04733  ; XREF OUT: 0xFFF04733:loc_FFF04733
loc_FFF0472A:
  ; XREF IN: 0xFFF04712(Code_Near_Jump)
  FFF0472A  B135              movu.b  4[r3], r5
  FFF0472C  6105              cmp     #0, r5
  FFF0472E  1B                bne.s   loc_FFF04731  ; XREF OUT: 0xFFF04731:loc_FFF04731
  FFF0472F  803C              mov.b   r4, 1[r3]
loc_FFF04731:
  ; XREF IN: 0xFFF0472E(Code_Near_Jump)
  FFF04731  6617              mov.l   #1, r7
loc_FFF04733:
  ; XREF IN: 0xFFF04729(Code_Near_Jump)
  FFF04733  6107              cmp     #0, r7
  FFF04735  2016              beq.b   loc_FFF0474B  ; XREF OUT: 0xFFF0474B:loc_FFF0474B
  FFF04737  FB32202C0000      mov.l   #byte_2C20, r3  ; XREF OUT: 0x00002C20:byte_2C20
  FFF0473D  5835              movu.b  [r3], r5
  FFF0473F  6611              mov.l   #1, r1
  FFF04741  493501            add     1[r3], r5
  FFF04744  6815              shlr    #1, r5
  FFF04746  C385              mov.b   r5, [r8]
  FFF04748  39B400            bsr.w   sub_FFF047FC  ; XREF OUT: 0xFFF047FC:sub_FFF047FC
loc_FFF0474B:
  ; XREF IN: 0xFFF04735(Code_Near_Jump)
  FFF0474B  3F6904            rtsd    #10h, r6-r9
