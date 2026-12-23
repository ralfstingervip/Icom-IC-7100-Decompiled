; ============================================================================
; Function: sub_FFF498AF
; Address:  0xFFF498AF - 0xFFF49930 (size=129 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4619A (sub_FFF46159) [Code_Near_Call]
; ============================================================================

sub_FFF498AF:
  ; XREF IN: 0xFFF4619A(Code_Near_Call)
  FFF498AF  6E68              pushm   r6-r8
  FFF498B1  FB420EE20000      mov.l   #byte_E20E, r4  ; XREF OUT: 0x0000E20E:byte_E20E
  FFF498B7  5845              movu.b  [r4], r5
  FFF498B9  6105              cmp     #0, r5
  FFF498BB  2072              beq.b   loc_FFF4992D  ; XREF OUT: 0xFFF4992D:loc_FFF4992D
  FFF498BD  F84400            mov.b   #0, [r4]
  FFF498C0  FB12FA370000      mov.l   #byte_37FA, r1  ; XREF OUT: 0x000037FA:byte_37FA
  FFF498C6  FB22D4380000      mov.l   #byte_38D4, r2  ; XREF OUT: 0x000038D4:byte_38D4
  FFF498CC  7543D8            mov.l   #-28h, r3
  FFF498CF  7F8F              smovf
  FFF498D1  754824            mov.l   #24h, r8 ; '$'
  FFF498D4  FB72FA370000      mov.l   #byte_37FA, r7  ; XREF OUT: 0x000037FA:byte_37FA
loc_FFF498DA:
  ; XREF IN: 0xFFF4991F(Code_Near_Jump)
  FFF498DA  5874              movu.b  [r7], r4
  FFF498DC  660F              mov.l   #0, r15
  FFF498DE  6104              cmp     #0, r4
  FFF498E0  2B38              ble.b   loc_FFF49918  ; XREF OUT: 0xFFF49918:loc_FFF49918
  FFF498E2  B0FD              movu.b  3[r7], r5
  FFF498E4  B8F3              movu.w  4[r7], r3
  FFF498E6  66C6              mov.l   #0Ch, r6
  FFF498E8  FB120FE20000      mov.l   #byte_E20F, r1  ; XREF OUT: 0x0000E20F:byte_E20F
loc_FFF498EE:
  ; XREF IN: 0xFFF49916(Code_Near_Jump)
  FFF498EE  5812              movu.b  [r1], r2
  FFF498F0  6102              cmp     #0, r2
  FFF498F2  2018              beq.b   loc_FFF4990A  ; XREF OUT: 0xFFF4990A:loc_FFF4990A
  FFF498F4  755263            cmp     #63h, r2 ; 'c'
  FFF498F7  2A13              bgt.b   loc_FFF4990A  ; XREF OUT: 0xFFF4990A:loc_FFF4990A
  FFF498F9  4724              cmp     r2, r4
  FFF498FB  210F              bne.b   loc_FFF4990A  ; XREF OUT: 0xFFF4990A:loc_FFF4990A
  FFF498FD  B0F5              movu.b  2[r7], r5
  FFF498FF  662F              mov.l   #2, r15
  FFF49901  755526            cmp     #26h, r5 ; '&'
  FFF49904  2914              blt.b   loc_FFF49918  ; XREF OUT: 0xFFF49918:loc_FFF49918
  FFF49906  663F              mov.l   #3, r15
  FFF49908  2E10              bra.b   loc_FFF49918  ; XREF OUT: 0xFFF49918:loc_FFF49918
loc_FFF4990A:
  ; XREF IN: 0xFFF498F2(Code_Near_Jump), 0xFFF498F7(Code_Near_Jump), 0xFFF498FB(Code_Near_Jump)
  FFF4990A  6105              cmp     #0, r5
  FFF4990C  1C                bne.s   loc_FFF49910  ; XREF OUT: 0xFFF49910:loc_FFF49910
  FFF4990D  6103              cmp     #0, r3
  FFF4990F  13                beq.s   loc_FFF49912  ; XREF OUT: 0xFFF49912:loc_FFF49912
loc_FFF49910:
  ; XREF IN: 0xFFF4990C(Code_Near_Jump)
  FFF49910  661F              mov.l   #1, r15
loc_FFF49912:
  ; XREF IN: 0xFFF4990F(Code_Near_Jump)
  FFF49912  6211              add     #1, r1
  FFF49914  6016              sub     #1, r6
  FFF49916  21D8              bne.b   loc_FFF498EE  ; XREF OUT: 0xFFF498EE:loc_FFF498EE
loc_FFF49918:
  ; XREF IN: 0xFFF498E0(Code_Near_Jump), 0xFFF49904(Code_Near_Jump), 0xFFF49908(Code_Near_Jump)
  FFF49918  C77F01            mov.b   r15, 1[r7]
  FFF4991B  6267              add     #6, r7
  FFF4991D  6018              sub     #1, r8
  FFF4991F  21BB              bne.b   loc_FFF498DA  ; XREF OUT: 0xFFF498DA:loc_FFF498DA
  FFF49921  FB42100B0000      mov.l   #byte_B10, r4  ; XREF OUT: 0x00000B10:byte_B10
  FFF49927  3C4201            mov.b   #1, 2[r4]
  FFF4992A  3F6803            rtsd    #0Ch, r6-r8
loc_FFF4992D:
  ; XREF IN: 0xFFF498BB(Code_Near_Jump)
  FFF4992D  3F6803            rtsd    #0Ch, r6-r8
