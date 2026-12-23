; ============================================================================
; Function: sub_FFF470BC
; Address:  0xFFF470BC - 0xFFF47120 (size=1452 bytes, chunks=3)
; Callers (1):
;   <- 0xFFF47148 (sub_FFF47120) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF4F491 (sub_FFF4F491) [Code_Near_Call]
;   -> 0xFFF47422 (sub_FFF47422) [Code_Near_Call]
;   -> 0xFFF470A6 (sub_FFF470A6) [Code_Near_Call]
;   -> 0xFFF47935 (sub_FFF47935) [Code_Near_Call]
;   -> 0xFFF464B5 (sub_FFF464B5) [Code_Near_Call]
;   -> 0xFFF461A7 (sub_FFF461A7) [Code_Near_Call]
;   -> 0xFFF464C3 (sub_FFF464C3) [Code_Near_Call]
;   -> 0xFFF46499 (sub_FFF46499) [Code_Near_Call]
;   -> 0xFFF46211 (sub_FFF46211) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF470BC..0xFFF47120 ---
sub_FFF470BC:
  ; XREF IN: 0xFFF47148(Code_Near_Call)
  FFF470BC  05D58300          bsr.a   sub_FFF4F491  ; XREF OUT: 0xFFF4F491:sub_FFF4F491
  FFF470C0  6101              cmp     #0, r1
  FFF470C2  2157              bne.b   loc_FFF47119  ; XREF OUT: 0xFFF47119:loc_FFF47119
  FFF470C4  395E03            bsr.w   sub_FFF47422  ; XREF OUT: 0xFFF47422:sub_FFF47422
  FFF470C7  FB5200DD0000      mov.l   #byte_DD00, r5  ; XREF OUT: 0x0000DD00:byte_DD00
  FFF470CD  5851              movu.b  [r5], r1
  FFF470CF  39D7FF            bsr.w   sub_FFF470A6  ; XREF OUT: 0xFFF470A6:sub_FFF470A6
  FFF470D2  FB42D2380000      mov.l   #byte_38D2, r4  ; XREF OUT: 0x000038D2:byte_38D2
  FFF470D8  5C45              movu.w  [r4], r5
  FFF470DA  6105              cmp     #0, r5
  FFF470DC  2043              beq.b   loc_FFF4711F  ; XREF OUT: 0xFFF4711F:loc_FFF4711F
  FFF470DE  FB422EDD0000      mov.l   #byte_DD2E, r4  ; XREF OUT: 0x0000DD2E:byte_DD2E
  FFF470E4  5845              movu.b  [r4], r5
  FFF470E6  6115              cmp     #1, r5
  FFF470E8  201C              beq.b   loc_FFF47104  ; XREF OUT: 0xFFF47104:loc_FFF47104
  FFF470EA  6125              cmp     #2, r5
  FFF470EC  201B              beq.b   loc_FFF47107  ; XREF OUT: 0xFFF47107:loc_FFF47107
  FFF470EE  6135              cmp     #3, r5
  FFF470F0  201A              beq.b   loc_FFF4710A  ; XREF OUT: 0xFFF4710A:loc_FFF4710A
  FFF470F2  6145              cmp     #4, r5
  FFF470F4  2019              beq.b   loc_FFF4710D  ; XREF OUT: 0xFFF4710D:loc_FFF4710D
  FFF470F6  6155              cmp     #5, r5
  FFF470F8  2018              beq.b   loc_FFF47110  ; XREF OUT: 0xFFF47110:loc_FFF47110
  FFF470FA  6165              cmp     #6, r5
  FFF470FC  2017              beq.b   loc_FFF47113  ; XREF OUT: 0xFFF47113:loc_FFF47113
  FFF470FE  6175              cmp     #7, r5
  FFF47100  2016              beq.b   loc_FFF47116  ; XREF OUT: 0xFFF47116:loc_FFF47116
  FFF47102  2E1D              bra.b   loc_FFF4711F  ; XREF OUT: 0xFFF4711F:loc_FFF4711F
loc_FFF47104:
  ; XREF IN: 0xFFF470E8(Code_Near_Jump)
  FFF47104  387403            bra.w   loc_FFF47478  ; XREF OUT: 0xFFF47478:loc_FFF47478
loc_FFF47107:
  ; XREF IN: 0xFFF470EC(Code_Near_Jump)
  FFF47107  384004            bra.w   loc_FFF47547  ; XREF OUT: 0xFFF47547:loc_FFF47547
loc_FFF4710A:
  ; XREF IN: 0xFFF470F0(Code_Near_Jump)
  FFF4710A  38F304            bra.w   loc_FFF475FD  ; XREF OUT: 0xFFF475FD:loc_FFF475FD
loc_FFF4710D:
  ; XREF IN: 0xFFF470F4(Code_Near_Jump)
  FFF4710D  38A705            bra.w   loc_FFF476B4  ; XREF OUT: 0xFFF476B4:loc_FFF476B4
loc_FFF47110:
  ; XREF IN: 0xFFF470F8(Code_Near_Jump)
  FFF47110  386006            bra.w   loc_FFF47770  ; XREF OUT: 0xFFF47770:loc_FFF47770
loc_FFF47113:
  ; XREF IN: 0xFFF470FC(Code_Near_Jump)
  FFF47113  38F006            bra.w   loc_FFF47803  ; XREF OUT: 0xFFF47803:loc_FFF47803
loc_FFF47116:
  ; XREF IN: 0xFFF47100(Code_Near_Jump)
  FFF47116  388207            bra.w   loc_FFF47898  ; XREF OUT: 0xFFF47898:loc_FFF47898
loc_FFF47119:
  ; XREF IN: 0xFFF470C2(Code_Near_Jump)
  FFF47119  391C08            bsr.w   sub_FFF47935  ; XREF OUT: 0xFFF47935:sub_FFF47935
  FFF4711C  384B08            bra.w   loc_FFF47967  ; XREF OUT: 0xFFF47967:loc_FFF47967
loc_FFF4711F:
  ; XREF IN: 0xFFF470DC(Code_Near_Jump), 0xFFF47102(Code_Near_Jump)
  FFF4711F  02                rts
; --- Chunk 0xFFF47478..0xFFF47935 ---
loc_FFF47478:
  ; XREF IN: 0xFFF47104(Code_Near_Jump)
  FFF47478  6E67              pushm   r6-r7
  FFF4747A  FB62D2380000      mov.l   #byte_38D2, r6  ; XREF OUT: 0x000038D2:byte_38D2
  FFF47480  5B17              movu.b  r1, r7
  FFF47482  F56201            btst    #2, 1[r6].b
  FFF47485  3A9800            beq.w   loc_FFF4751D  ; XREF OUT: 0xFFF4751D:loc_FFF4751D
  FFF47488  FB5230DD0000      mov.l   #byte_DD30, r5  ; XREF OUT: 0x0000DD30:byte_DD30
  FFF4748E  5854              movu.b  [r5], r4
  FFF47490  FB3237DD0000      mov.l   #byte_DD37, r3  ; XREF OUT: 0x0000DD37:byte_DD37
  FFF47496  4434              cmp     [r3], r4
  FFF47498  204A              beq.b   loc_FFF474E2  ; XREF OUT: 0xFFF474E2:loc_FFF474E2
  FFF4749A  FB5271DB0000      mov.l   #byte_DB71, r5  ; XREF OUT: 0x0000DB71:byte_DB71
  FFF474A0  F457              btst    #7, [r5].b
  FFF474A2  200D              beq.b   loc_FFF474AF  ; XREF OUT: 0xFFF474AF:loc_FFF474AF
  FFF474A4  FB422FDD0000      mov.l   #byte_DD2F, r4  ; XREF OUT: 0x0000DD2F:byte_DD2F
  FFF474AA  5845              movu.b  [r4], r5
  FFF474AC  6105              cmp     #0, r5
  FFF474AE  1A                bne.s   loc_FFF474B8  ; XREF OUT: 0xFFF474B8:loc_FFF474B8
loc_FFF474AF:
  ; XREF IN: 0xFFF474A2(Code_Near_Jump)
  FFF474AF  0506F0FF          bsr.a   sub_FFF464B5  ; XREF OUT: 0xFFF464B5:sub_FFF464B5
  FFF474B3  6101              cmp     #0, r1
  FFF474B5  3A8F00            beq.w   loc_FFF47544  ; XREF OUT: 0xFFF47544:loc_FFF47544
loc_FFF474B8:
  ; XREF IN: 0xFFF474AE(Code_Near_Jump)
  FFF474B8  FB3237DD0000      mov.l   #byte_DD37, r3  ; XREF OUT: 0x0000DD37:byte_DD37
  FFF474BE  FB2230DD0000      mov.l   #byte_DD30, r2  ; XREF OUT: 0x0000DD30:byte_DD30
  FFF474C4  FB12F0DD0000      mov.l   #byte_DDF0, r1  ; XREF OUT: 0x0000DDF0:byte_DDF0
  FFF474CA  05DDECFF          bsr.a   sub_FFF461A7  ; XREF OUT: 0xFFF461A7:sub_FFF461A7
  FFF474CE  F061              bset    #1, [r6].b
  FFF474D0  6611              mov.l   #1, r1
  FFF474D2  05F1EFFF          bsr.a   sub_FFF464C3  ; XREF OUT: 0xFFF464C3:sub_FFF464C3
  FFF474D6  FB32CDE90000      mov.l   #byte_E9CD, r3  ; XREF OUT: 0x0000E9CD:byte_E9CD
  FFF474DC  F83428            mov.b   #28h, [r3] ; '('
  FFF474DF  3F6702            rtsd    #8, r6-r7
loc_FFF474E2:
  ; XREF IN: 0xFFF47498(Code_Near_Jump)
  FFF474E2  F461              btst    #1, [r6].b
  FFF474E4  2060              beq.b   loc_FFF47544  ; XREF OUT: 0xFFF47544:loc_FFF47544
  FFF474E6  FB32CDE90000      mov.l   #byte_E9CD, r3  ; XREF OUT: 0x0000E9CD:byte_E9CD
  FFF474EC  5835              movu.b  [r3], r5
  FFF474EE  6105              cmp     #0, r5
  FFF474F0  2154              bne.b   loc_FFF47544  ; XREF OUT: 0xFFF47544:loc_FFF47544
  FFF474F2  05A7EFFF          bsr.a   sub_FFF46499  ; XREF OUT: 0xFFF46499:sub_FFF46499
  FFF474F6  6101              cmp     #0, r1
  FFF474F8  214C              bne.b   loc_FFF47544  ; XREF OUT: 0xFFF47544:loc_FFF47544
  FFF474FA  F069              bclr    #1, [r6].b
  FFF474FC  F16A01            bclr    #2, 1[r6].b
  FFF474FF  F060              bset    #0, [r6].b
  FFF47501  6127              cmp     #2, r7
  FFF47503  2235              bgeu.b  loc_FFF47538  ; XREF OUT: 0xFFF47538:loc_FFF47538
  FFF47505  FB420BE20000      mov.l   #byte_E20B, r4  ; XREF OUT: 0x0000E20B:byte_E20B
  FFF4750B  5845              movu.b  [r4], r5
  FFF4750D  6105              cmp     #0, r5
  FFF4750F  211E              bne.b   loc_FFF4752D  ; XREF OUT: 0xFFF4752D:loc_FFF4752D
  FFF47511  FB422EDD0000      mov.l   #byte_DD2E, r4  ; XREF OUT: 0x0000DD2E:byte_DD2E
  FFF47517  F84407            mov.b   #7, [r4]
  FFF4751A  3F6702            rtsd    #8, r6-r7
loc_FFF4751D:
  ; XREF IN: 0xFFF47485(Code_Near_Jump)
  FFF4751D  6127              cmp     #2, r7
  FFF4751F  2219              bgeu.b  loc_FFF47538  ; XREF OUT: 0xFFF47538:loc_FFF47538
  FFF47521  FB420BE20000      mov.l   #byte_E20B, r4  ; XREF OUT: 0x0000E20B:byte_E20B
  FFF47527  5845              movu.b  [r4], r5
  FFF47529  6105              cmp     #0, r5
  FFF4752B  2019              beq.b   loc_FFF47544  ; XREF OUT: 0xFFF47544:loc_FFF47544
loc_FFF4752D:
  ; XREF IN: 0xFFF4750F(Code_Near_Jump)
  FFF4752D  FB422EDD0000      mov.l   #byte_DD2E, r4  ; XREF OUT: 0x0000DD2E:byte_DD2E
  FFF47533  F84404            mov.b   #4, [r4]
  FFF47536  2E0E              bra.b   loc_FFF47544  ; XREF OUT: 0xFFF47544:loc_FFF47544
loc_FFF47538:
  ; XREF IN: 0xFFF47503(Code_Near_Jump), 0xFFF4751F(Code_Near_Jump)
  FFF47538  FB422EDD0000      mov.l   #byte_DD2E, r4  ; XREF OUT: 0x0000DD2E:byte_DD2E
  FFF4753E  F84402            mov.b   #2, [r4]
  FFF47541  3F6702            rtsd    #8, r6-r7
loc_FFF47544:
  ; XREF IN: 0xFFF474B5(Code_Near_Jump), 0xFFF474E4(Code_Near_Jump), 0xFFF474F0(Code_Near_Jump), 0xFFF474F8(Code_Near_Jump), 0xFFF4752B(Code_Near_Jump), 0xFFF47536(Code_Near_Jump)
  FFF47544  3F6702            rtsd    #8, r6-r7
loc_FFF47547:
  ; XREF IN: 0xFFF47107(Code_Near_Jump)
  FFF47547  6E67              pushm   r6-r7
  FFF47549  FB62D2380000      mov.l   #byte_38D2, r6  ; XREF OUT: 0x000038D2:byte_38D2
  FFF4754F  EF17              mov.l   r1, r7
  FFF47551  F56301            btst    #3, 1[r6].b
  FFF47554  207A              beq.b   loc_FFF475CE  ; XREF OUT: 0xFFF475CE:loc_FFF475CE
  FFF47556  FB5231DD0000      mov.l   #byte_DD31, r5  ; XREF OUT: 0x0000DD31:byte_DD31
  FFF4755C  5854              movu.b  [r5], r4
  FFF4755E  FB3238DD0000      mov.l   #byte_DD38, r3  ; XREF OUT: 0x0000DD38:byte_DD38
  FFF47564  4434              cmp     [r3], r4
  FFF47566  2049              beq.b   loc_FFF475AF  ; XREF OUT: 0xFFF475AF:loc_FFF475AF
  FFF47568  FB5271DB0000      mov.l   #byte_DB71, r5  ; XREF OUT: 0x0000DB71:byte_DB71
  FFF4756E  F457              btst    #7, [r5].b
  FFF47570  200D              beq.b   loc_FFF4757D  ; XREF OUT: 0xFFF4757D:loc_FFF4757D
  FFF47572  FB422FDD0000      mov.l   #byte_DD2F, r4  ; XREF OUT: 0x0000DD2F:byte_DD2F
  FFF47578  5845              movu.b  [r4], r5
  FFF4757A  6105              cmp     #0, r5
  FFF4757C  19                bne.s   loc_FFF47585  ; XREF OUT: 0xFFF47585:loc_FFF47585
loc_FFF4757D:
  ; XREF IN: 0xFFF47570(Code_Near_Jump)
  FFF4757D  0538EFFF          bsr.a   sub_FFF464B5  ; XREF OUT: 0xFFF464B5:sub_FFF464B5
  FFF47581  6101              cmp     #0, r1
  FFF47583  2077              beq.b   loc_FFF475FA  ; XREF OUT: 0xFFF475FA:loc_FFF475FA
loc_FFF47585:
  ; XREF IN: 0xFFF4757C(Code_Near_Jump)
  FFF47585  FB3238DD0000      mov.l   #byte_DD38, r3  ; XREF OUT: 0x0000DD38:byte_DD38
  FFF4758B  FB2231DD0000      mov.l   #byte_DD31, r2  ; XREF OUT: 0x0000DD31:byte_DD31
  FFF47591  FB129CDE0000      mov.l   #byte_DE9C, r1  ; XREF OUT: 0x0000DE9C:byte_DE9C
  FFF47597  0510ECFF          bsr.a   sub_FFF461A7  ; XREF OUT: 0xFFF461A7:sub_FFF461A7
  FFF4759B  F062              bset    #2, [r6].b
  FFF4759D  6611              mov.l   #1, r1
  FFF4759F  0524EFFF          bsr.a   sub_FFF464C3  ; XREF OUT: 0xFFF464C3:sub_FFF464C3
  FFF475A3  FB32CDE90000      mov.l   #byte_E9CD, r3  ; XREF OUT: 0x0000E9CD:byte_E9CD
  FFF475A9  F83428            mov.b   #28h, [r3] ; '('
  FFF475AC  3F6702            rtsd    #8, r6-r7
loc_FFF475AF:
  ; XREF IN: 0xFFF47566(Code_Near_Jump)
  FFF475AF  F462              btst    #2, [r6].b
  FFF475B1  2049              beq.b   loc_FFF475FA  ; XREF OUT: 0xFFF475FA:loc_FFF475FA
  FFF475B3  FB32CDE90000      mov.l   #byte_E9CD, r3  ; XREF OUT: 0x0000E9CD:byte_E9CD
  FFF475B9  5835              movu.b  [r3], r5
  FFF475BB  6105              cmp     #0, r5
  FFF475BD  213D              bne.b   loc_FFF475FA  ; XREF OUT: 0xFFF475FA:loc_FFF475FA
  FFF475BF  05DAEEFF          bsr.a   sub_FFF46499  ; XREF OUT: 0xFFF46499:sub_FFF46499
  FFF475C3  6101              cmp     #0, r1
  FFF475C5  2135              bne.b   loc_FFF475FA  ; XREF OUT: 0xFFF475FA:loc_FFF475FA
  FFF475C7  F06A              bclr    #2, [r6].b
  FFF475C9  F060              bset    #0, [r6].b
  FFF475CB  F16B01            bclr    #3, 1[r6].b
loc_FFF475CE:
  ; XREF IN: 0xFFF47554(Code_Near_Jump)
  FFF475CE  5B75              movu.b  r7, r5
  FFF475D0  6135              cmp     #3, r5
  FFF475D2  230E              bltu.b  loc_FFF475E0  ; XREF OUT: 0xFFF475E0:loc_FFF475E0
  FFF475D4  FB422EDD0000      mov.l   #byte_DD2E, r4  ; XREF OUT: 0x0000DD2E:byte_DD2E
  FFF475DA  F84403            mov.b   #3, [r4]
  FFF475DD  3F6702            rtsd    #8, r6-r7
loc_FFF475E0:
  ; XREF IN: 0xFFF475D2(Code_Near_Jump)
  FFF475E0  FB420BE20000      mov.l   #byte_E20B, r4  ; XREF OUT: 0x0000E20B:byte_E20B
  FFF475E6  5845              movu.b  [r4], r5
  FFF475E8  FB422EDD0000      mov.l   #byte_DD2E, r4  ; XREF OUT: 0x0000DD2E:byte_DD2E
  FFF475EE  6105              cmp     #0, r5
  FFF475F0  17                beq.s   loc_FFF475F7  ; XREF OUT: 0xFFF475F7:loc_FFF475F7
  FFF475F1  F84404            mov.b   #4, [r4]
  FFF475F4  3F6702            rtsd    #8, r6-r7
loc_FFF475F7:
  ; XREF IN: 0xFFF475F0(Code_Near_Jump)
  FFF475F7  F84407            mov.b   #7, [r4]
loc_FFF475FA:
  ; XREF IN: 0xFFF47583(Code_Near_Jump), 0xFFF475B1(Code_Near_Jump), 0xFFF475BD(Code_Near_Jump), 0xFFF475C5(Code_Near_Jump)
  FFF475FA  3F6702            rtsd    #8, r6-r7
loc_FFF475FD:
  ; XREF IN: 0xFFF4710A(Code_Near_Jump)
  FFF475FD  6E67              pushm   r6-r7
  FFF475FF  FB62D2380000      mov.l   #byte_38D2, r6  ; XREF OUT: 0x000038D2:byte_38D2
  FFF47605  5B17              movu.b  r1, r7
  FFF47607  F56401            btst    #4, 1[r6].b
  FFF4760A  3A8000            beq.w   loc_FFF4768A  ; XREF OUT: 0xFFF4768A:loc_FFF4768A
  FFF4760D  FB5232DD0000      mov.l   #byte_DD32, r5  ; XREF OUT: 0x0000DD32:byte_DD32
  FFF47613  5854              movu.b  [r5], r4
  FFF47615  FB3239DD0000      mov.l   #byte_DD39, r3  ; XREF OUT: 0x0000DD39:byte_DD39
  FFF4761B  4434              cmp     [r3], r4
  FFF4761D  2049              beq.b   loc_FFF47666  ; XREF OUT: 0xFFF47666:loc_FFF47666
  FFF4761F  FB5271DB0000      mov.l   #byte_DB71, r5  ; XREF OUT: 0x0000DB71:byte_DB71
  FFF47625  F457              btst    #7, [r5].b
  FFF47627  200D              beq.b   loc_FFF47634  ; XREF OUT: 0xFFF47634:loc_FFF47634
  FFF47629  FB422FDD0000      mov.l   #byte_DD2F, r4  ; XREF OUT: 0x0000DD2F:byte_DD2F
  FFF4762F  5845              movu.b  [r4], r5
  FFF47631  6105              cmp     #0, r5
  FFF47633  19                bne.s   loc_FFF4763C  ; XREF OUT: 0xFFF4763C:loc_FFF4763C
loc_FFF47634:
  ; XREF IN: 0xFFF47627(Code_Near_Jump)
  FFF47634  0581EEFF          bsr.a   sub_FFF464B5  ; XREF OUT: 0xFFF464B5:sub_FFF464B5
  FFF47638  6101              cmp     #0, r1
  FFF4763A  2077              beq.b   loc_FFF476B1  ; XREF OUT: 0xFFF476B1:loc_FFF476B1
loc_FFF4763C:
  ; XREF IN: 0xFFF47633(Code_Near_Jump)
  FFF4763C  FB3239DD0000      mov.l   #byte_DD39, r3  ; XREF OUT: 0x0000DD39:byte_DD39
  FFF47642  FB2232DD0000      mov.l   #byte_DD32, r2  ; XREF OUT: 0x0000DD32:byte_DD32
  FFF47648  FB1248DF0000      mov.l   #byte_DF48, r1  ; XREF OUT: 0x0000DF48:byte_DF48
  FFF4764E  0559EBFF          bsr.a   sub_FFF461A7  ; XREF OUT: 0xFFF461A7:sub_FFF461A7
  FFF47652  F063              bset    #3, [r6].b
  FFF47654  6611              mov.l   #1, r1
  FFF47656  056DEEFF          bsr.a   sub_FFF464C3  ; XREF OUT: 0xFFF464C3:sub_FFF464C3
  FFF4765A  FB32CDE90000      mov.l   #byte_E9CD, r3  ; XREF OUT: 0x0000E9CD:byte_E9CD
  FFF47660  F83428            mov.b   #28h, [r3] ; '('
  FFF47663  3F6702            rtsd    #8, r6-r7
loc_FFF47666:
  ; XREF IN: 0xFFF4761D(Code_Near_Jump)
  FFF47666  F463              btst    #3, [r6].b
  FFF47668  2049              beq.b   loc_FFF476B1  ; XREF OUT: 0xFFF476B1:loc_FFF476B1
  FFF4766A  FB32CDE90000      mov.l   #byte_E9CD, r3  ; XREF OUT: 0x0000E9CD:byte_E9CD
  FFF47670  5835              movu.b  [r3], r5
  FFF47672  6105              cmp     #0, r5
  FFF47674  213D              bne.b   loc_FFF476B1  ; XREF OUT: 0xFFF476B1:loc_FFF476B1
  FFF47676  0523EEFF          bsr.a   sub_FFF46499  ; XREF OUT: 0xFFF46499:sub_FFF46499
  FFF4767A  6101              cmp     #0, r1
  FFF4767C  2135              bne.b   loc_FFF476B1  ; XREF OUT: 0xFFF476B1:loc_FFF476B1
  FFF4767E  F06B              bclr    #3, [r6].b
  FFF47680  F16C01            bclr    #4, 1[r6].b
  FFF47683  F060              bset    #0, [r6].b
  FFF47685  6147              cmp     #4, r7
  FFF47687  221E              bgeu.b  loc_FFF476A5  ; XREF OUT: 0xFFF476A5:loc_FFF476A5
  FFF47689  0D                bra.s   loc_FFF4768E  ; XREF OUT: 0xFFF4768E:loc_FFF4768E
loc_FFF4768A:
  ; XREF IN: 0xFFF4760A(Code_Near_Jump)
  FFF4768A  6147              cmp     #4, r7
  FFF4768C  2819              bge.b   loc_FFF476A5  ; XREF OUT: 0xFFF476A5:loc_FFF476A5
loc_FFF4768E:
  ; XREF IN: 0xFFF47689(Code_Near_Jump)
  FFF4768E  FB420BE20000      mov.l   #byte_E20B, r4  ; XREF OUT: 0x0000E20B:byte_E20B
  FFF47694  5845              movu.b  [r4], r5
  FFF47696  6105              cmp     #0, r5
  FFF47698  210D              bne.b   loc_FFF476A5  ; XREF OUT: 0xFFF476A5:loc_FFF476A5
  FFF4769A  FB422EDD0000      mov.l   #byte_DD2E, r4  ; XREF OUT: 0x0000DD2E:byte_DD2E
  FFF476A0  F84407            mov.b   #7, [r4]
  FFF476A3  2E0E              bra.b   loc_FFF476B1  ; XREF OUT: 0xFFF476B1:loc_FFF476B1
loc_FFF476A5:
  ; XREF IN: 0xFFF47687(Code_Near_Jump), 0xFFF4768C(Code_Near_Jump), 0xFFF47698(Code_Near_Jump)
  FFF476A5  FB422EDD0000      mov.l   #byte_DD2E, r4  ; XREF OUT: 0x0000DD2E:byte_DD2E
  FFF476AB  F84404            mov.b   #4, [r4]
  FFF476AE  3F6702            rtsd    #8, r6-r7
loc_FFF476B1:
  ; XREF IN: 0xFFF4763A(Code_Near_Jump), 0xFFF47668(Code_Near_Jump), 0xFFF47674(Code_Near_Jump), 0xFFF4767C(Code_Near_Jump), 0xFFF476A3(Code_Near_Jump)
  FFF476B1  3F6702            rtsd    #8, r6-r7
loc_FFF476B4:
  ; XREF IN: 0xFFF4710D(Code_Near_Jump)
  FFF476B4  7EA6              push.l  r6
  FFF476B6  FB62D2380000      mov.l   #byte_38D2, r6  ; XREF OUT: 0x000038D2:byte_38D2
  FFF476BC  F56501            btst    #5, 1[r6].b
  FFF476BF  3A8D00            beq.w   loc_FFF4774C  ; XREF OUT: 0xFFF4774C:loc_FFF4774C
  FFF476C2  FB5233DD0000      mov.l   #byte_DD33, r5  ; XREF OUT: 0x0000DD33:byte_DD33
  FFF476C8  5854              movu.b  [r5], r4
  FFF476CA  6104              cmp     #0, r4
  FFF476CC  206B              beq.b   loc_FFF47737  ; XREF OUT: 0xFFF47737:loc_FFF47737
  FFF476CE  FB323ADD0000      mov.l   #byte_DD3A, r3  ; XREF OUT: 0x0000DD3A:byte_DD3A
  FFF476D4  4434              cmp     [r3], r4
  FFF476D6  2049              beq.b   loc_FFF4771F  ; XREF OUT: 0xFFF4771F:loc_FFF4771F
  FFF476D8  FB5271DB0000      mov.l   #byte_DB71, r5  ; XREF OUT: 0x0000DB71:byte_DB71
  FFF476DE  F457              btst    #7, [r5].b
  FFF476E0  200D              beq.b   loc_FFF476ED  ; XREF OUT: 0xFFF476ED:loc_FFF476ED
  FFF476E2  FB422FDD0000      mov.l   #byte_DD2F, r4  ; XREF OUT: 0x0000DD2F:byte_DD2F
  FFF476E8  5845              movu.b  [r4], r5
  FFF476EA  6105              cmp     #0, r5
  FFF476EC  19                bne.s   loc_FFF476F5  ; XREF OUT: 0xFFF476F5:loc_FFF476F5
loc_FFF476ED:
  ; XREF IN: 0xFFF476E0(Code_Near_Jump)
  FFF476ED  05C8EDFF          bsr.a   sub_FFF464B5  ; XREF OUT: 0xFFF464B5:sub_FFF464B5
  FFF476F1  6101              cmp     #0, r1
  FFF476F3  207A              beq.b   loc_FFF4776D  ; XREF OUT: 0xFFF4776D:loc_FFF4776D
loc_FFF476F5:
  ; XREF IN: 0xFFF476EC(Code_Near_Jump)
  FFF476F5  FB323ADD0000      mov.l   #byte_DD3A, r3  ; XREF OUT: 0x0000DD3A:byte_DD3A
  FFF476FB  FB2233DD0000      mov.l   #byte_DD33, r2  ; XREF OUT: 0x0000DD33:byte_DD33
  FFF47701  FB12F4DF0000      mov.l   #byte_DFF4, r1  ; XREF OUT: 0x0000DFF4:byte_DFF4
  FFF47707  05A0EAFF          bsr.a   sub_FFF461A7  ; XREF OUT: 0xFFF461A7:sub_FFF461A7
  FFF4770B  F064              bset    #4, [r6].b
  FFF4770D  6611              mov.l   #1, r1
  FFF4770F  05B4EDFF          bsr.a   sub_FFF464C3  ; XREF OUT: 0xFFF464C3:sub_FFF464C3
  FFF47713  FB32CDE90000      mov.l   #byte_E9CD, r3  ; XREF OUT: 0x0000E9CD:byte_E9CD
  FFF47719  F83428            mov.b   #28h, [r3] ; '('
  FFF4771C  3F6601            rtsd    #4, r6-r6
loc_FFF4771F:
  ; XREF IN: 0xFFF476D6(Code_Near_Jump)
  FFF4771F  F464              btst    #4, [r6].b
  FFF47721  204C              beq.b   loc_FFF4776D  ; XREF OUT: 0xFFF4776D:loc_FFF4776D
  FFF47723  FB32CDE90000      mov.l   #byte_E9CD, r3  ; XREF OUT: 0x0000E9CD:byte_E9CD
  FFF47729  5835              movu.b  [r3], r5
  FFF4772B  6105              cmp     #0, r5
  FFF4772D  2140              bne.b   loc_FFF4776D  ; XREF OUT: 0xFFF4776D:loc_FFF4776D
  FFF4772F  056AEDFF          bsr.a   sub_FFF46499  ; XREF OUT: 0xFFF46499:sub_FFF46499
  FFF47733  6101              cmp     #0, r1
  FFF47735  2138              bne.b   loc_FFF4776D  ; XREF OUT: 0xFFF4776D:loc_FFF4776D
loc_FFF47737:
  ; XREF IN: 0xFFF476CC(Code_Near_Jump)
  FFF47737  FB420BE20000      mov.l   #byte_E20B, r4  ; XREF OUT: 0x0000E20B:byte_E20B
  FFF4773D  5845              movu.b  [r4], r5
  FFF4773F  F16D01            bclr    #5, 1[r6].b
  FFF47742  F060              bset    #0, [r6].b
  FFF47744  6105              cmp     #0, r5
  FFF47746  2112              bne.b   loc_FFF47758  ; XREF OUT: 0xFFF47758:loc_FFF47758
  FFF47748  F06C              bclr    #4, [r6].b
  FFF4774A  2E1A              bra.b   loc_FFF47764  ; XREF OUT: 0xFFF47764:loc_FFF47764
loc_FFF4774C:
  ; XREF IN: 0xFFF476BF(Code_Near_Jump)
  FFF4774C  FB420BE20000      mov.l   #byte_E20B, r4  ; XREF OUT: 0x0000E20B:byte_E20B
  FFF47752  5845              movu.b  [r4], r5
  FFF47754  6105              cmp     #0, r5
  FFF47756  200E              beq.b   loc_FFF47764  ; XREF OUT: 0xFFF47764:loc_FFF47764
loc_FFF47758:
  ; XREF IN: 0xFFF47746(Code_Near_Jump)
  FFF47758  FB422EDD0000      mov.l   #byte_DD2E, r4  ; XREF OUT: 0x0000DD2E:byte_DD2E
  FFF4775E  F84405            mov.b   #5, [r4]
  FFF47761  3F6601            rtsd    #4, r6-r6
loc_FFF47764:
  ; XREF IN: 0xFFF4774A(Code_Near_Jump), 0xFFF47756(Code_Near_Jump)
  FFF47764  FB422EDD0000      mov.l   #byte_DD2E, r4  ; XREF OUT: 0x0000DD2E:byte_DD2E
  FFF4776A  F84407            mov.b   #7, [r4]
loc_FFF4776D:
  ; XREF IN: 0xFFF476F3(Code_Near_Jump), 0xFFF47721(Code_Near_Jump), 0xFFF4772D(Code_Near_Jump), 0xFFF47735(Code_Near_Jump)
  FFF4776D  3F6601            rtsd    #4, r6-r6
loc_FFF47770:
  ; XREF IN: 0xFFF47110(Code_Near_Jump)
  FFF47770  7EA6              push.l  r6
  FFF47772  FB62D2380000      mov.l   #byte_38D2, r6  ; XREF OUT: 0x000038D2:byte_38D2
  FFF47778  F56601            btst    #6, 1[r6].b
  FFF4777B  207C              beq.b   loc_FFF477F7  ; XREF OUT: 0xFFF477F7:loc_FFF477F7
  FFF4777D  FB5234DD0000      mov.l   #byte_DD34, r5  ; XREF OUT: 0x0000DD34:byte_DD34
  FFF47783  5854              movu.b  [r5], r4
  FFF47785  6104              cmp     #0, r4
  FFF47787  206B              beq.b   loc_FFF477F2  ; XREF OUT: 0xFFF477F2:loc_FFF477F2
  FFF47789  FB323BDD0000      mov.l   #byte_DD3B, r3  ; XREF OUT: 0x0000DD3B:byte_DD3B
  FFF4778F  4434              cmp     [r3], r4
  FFF47791  2049              beq.b   loc_FFF477DA  ; XREF OUT: 0xFFF477DA:loc_FFF477DA
  FFF47793  FB5271DB0000      mov.l   #byte_DB71, r5  ; XREF OUT: 0x0000DB71:byte_DB71
  FFF47799  F457              btst    #7, [r5].b
  FFF4779B  200D              beq.b   loc_FFF477A8  ; XREF OUT: 0xFFF477A8:loc_FFF477A8
  FFF4779D  FB422FDD0000      mov.l   #byte_DD2F, r4  ; XREF OUT: 0x0000DD2F:byte_DD2F
  FFF477A3  5845              movu.b  [r4], r5
  FFF477A5  6105              cmp     #0, r5
  FFF477A7  19                bne.s   loc_FFF477B0  ; XREF OUT: 0xFFF477B0:loc_FFF477B0
loc_FFF477A8:
  ; XREF IN: 0xFFF4779B(Code_Near_Jump)
  FFF477A8  050DEDFF          bsr.a   sub_FFF464B5  ; XREF OUT: 0xFFF464B5:sub_FFF464B5
  FFF477AC  6101              cmp     #0, r1
  FFF477AE  2052              beq.b   loc_FFF47800  ; XREF OUT: 0xFFF47800:loc_FFF47800
loc_FFF477B0:
  ; XREF IN: 0xFFF477A7(Code_Near_Jump)
  FFF477B0  FB323BDD0000      mov.l   #byte_DD3B, r3  ; XREF OUT: 0x0000DD3B:byte_DD3B
  FFF477B6  FB2234DD0000      mov.l   #byte_DD34, r2  ; XREF OUT: 0x0000DD34:byte_DD34
  FFF477BC  FB12A0E00000      mov.l   #byte_E0A0, r1  ; XREF OUT: 0x0000E0A0:byte_E0A0
  FFF477C2  05E5E9FF          bsr.a   sub_FFF461A7  ; XREF OUT: 0xFFF461A7:sub_FFF461A7
  FFF477C6  F064              bset    #4, [r6].b
  FFF477C8  6611              mov.l   #1, r1
  FFF477CA  05F9ECFF          bsr.a   sub_FFF464C3  ; XREF OUT: 0xFFF464C3:sub_FFF464C3
  FFF477CE  FB32CDE90000      mov.l   #byte_E9CD, r3  ; XREF OUT: 0x0000E9CD:byte_E9CD
  FFF477D4  F83428            mov.b   #28h, [r3] ; '('
  FFF477D7  3F6601            rtsd    #4, r6-r6
loc_FFF477DA:
  ; XREF IN: 0xFFF47791(Code_Near_Jump)
  FFF477DA  F464              btst    #4, [r6].b
  FFF477DC  2024              beq.b   loc_FFF47800  ; XREF OUT: 0xFFF47800:loc_FFF47800
  FFF477DE  FB32CDE90000      mov.l   #byte_E9CD, r3  ; XREF OUT: 0x0000E9CD:byte_E9CD
  FFF477E4  5835              movu.b  [r3], r5
  FFF477E6  6105              cmp     #0, r5
  FFF477E8  2118              bne.b   loc_FFF47800  ; XREF OUT: 0xFFF47800:loc_FFF47800
  FFF477EA  05AFECFF          bsr.a   sub_FFF46499  ; XREF OUT: 0xFFF46499:sub_FFF46499
  FFF477EE  6101              cmp     #0, r1
  FFF477F0  2110              bne.b   loc_FFF47800  ; XREF OUT: 0xFFF47800:loc_FFF47800
loc_FFF477F2:
  ; XREF IN: 0xFFF47787(Code_Near_Jump)
  FFF477F2  F16E01            bclr    #6, 1[r6].b
  FFF477F5  F060              bset    #0, [r6].b
loc_FFF477F7:
  ; XREF IN: 0xFFF4777B(Code_Near_Jump)
  FFF477F7  FB422EDD0000      mov.l   #byte_DD2E, r4  ; XREF OUT: 0x0000DD2E:byte_DD2E
  FFF477FD  F84406            mov.b   #6, [r4]
loc_FFF47800:
  ; XREF IN: 0xFFF477AE(Code_Near_Jump), 0xFFF477DC(Code_Near_Jump), 0xFFF477E8(Code_Near_Jump), 0xFFF477F0(Code_Near_Jump)
  FFF47800  3F6601            rtsd    #4, r6-r6
loc_FFF47803:
  ; XREF IN: 0xFFF47113(Code_Near_Jump)
  FFF47803  7EA6              push.l  r6
  FFF47805  FB62D2380000      mov.l   #byte_38D2, r6  ; XREF OUT: 0x000038D2:byte_38D2
  FFF4780B  F56701            btst    #7, 1[r6].b
  FFF4780E  207C              beq.b   loc_FFF4788A  ; XREF OUT: 0xFFF4788A:loc_FFF4788A
  FFF47810  FB5235DD0000      mov.l   #byte_DD35, r5  ; XREF OUT: 0x0000DD35:byte_DD35
  FFF47816  5854              movu.b  [r5], r4
  FFF47818  6104              cmp     #0, r4
  FFF4781A  206B              beq.b   loc_FFF47885  ; XREF OUT: 0xFFF47885:loc_FFF47885
  FFF4781C  FB323CDD0000      mov.l   #byte_DD3C, r3  ; XREF OUT: 0x0000DD3C:byte_DD3C
  FFF47822  4434              cmp     [r3], r4
  FFF47824  2049              beq.b   loc_FFF4786D  ; XREF OUT: 0xFFF4786D:loc_FFF4786D
  FFF47826  FB5271DB0000      mov.l   #byte_DB71, r5  ; XREF OUT: 0x0000DB71:byte_DB71
  FFF4782C  F457              btst    #7, [r5].b
  FFF4782E  200D              beq.b   loc_FFF4783B  ; XREF OUT: 0xFFF4783B:loc_FFF4783B
  FFF47830  FB422FDD0000      mov.l   #byte_DD2F, r4  ; XREF OUT: 0x0000DD2F:byte_DD2F
  FFF47836  5845              movu.b  [r4], r5
  FFF47838  6105              cmp     #0, r5
  FFF4783A  19                bne.s   loc_FFF47843  ; XREF OUT: 0xFFF47843:loc_FFF47843
loc_FFF4783B:
  ; XREF IN: 0xFFF4782E(Code_Near_Jump)
  FFF4783B  057AECFF          bsr.a   sub_FFF464B5  ; XREF OUT: 0xFFF464B5:sub_FFF464B5
  FFF4783F  6101              cmp     #0, r1
  FFF47841  2054              beq.b   loc_FFF47895  ; XREF OUT: 0xFFF47895:loc_FFF47895
loc_FFF47843:
  ; XREF IN: 0xFFF4783A(Code_Near_Jump)
  FFF47843  FB323CDD0000      mov.l   #byte_DD3C, r3  ; XREF OUT: 0x0000DD3C:byte_DD3C
  FFF47849  FB2235DD0000      mov.l   #byte_DD35, r2  ; XREF OUT: 0x0000DD35:byte_DD35
  FFF4784F  FB124CE10000      mov.l   #byte_E14C, r1  ; XREF OUT: 0x0000E14C:byte_E14C
  FFF47855  0552E9FF          bsr.a   sub_FFF461A7  ; XREF OUT: 0xFFF461A7:sub_FFF461A7
  FFF47859  F064              bset    #4, [r6].b
  FFF4785B  6611              mov.l   #1, r1
  FFF4785D  0566ECFF          bsr.a   sub_FFF464C3  ; XREF OUT: 0xFFF464C3:sub_FFF464C3
  FFF47861  FB32CDE90000      mov.l   #byte_E9CD, r3  ; XREF OUT: 0x0000E9CD:byte_E9CD
  FFF47867  F83428            mov.b   #28h, [r3] ; '('
  FFF4786A  3F6601            rtsd    #4, r6-r6
loc_FFF4786D:
  ; XREF IN: 0xFFF47824(Code_Near_Jump)
  FFF4786D  F464              btst    #4, [r6].b
  FFF4786F  2026              beq.b   loc_FFF47895  ; XREF OUT: 0xFFF47895:loc_FFF47895
  FFF47871  FB32CDE90000      mov.l   #byte_E9CD, r3  ; XREF OUT: 0x0000E9CD:byte_E9CD
  FFF47877  5835              movu.b  [r3], r5
  FFF47879  6105              cmp     #0, r5
  FFF4787B  211A              bne.b   loc_FFF47895  ; XREF OUT: 0xFFF47895:loc_FFF47895
  FFF4787D  051CECFF          bsr.a   sub_FFF46499  ; XREF OUT: 0xFFF46499:sub_FFF46499
  FFF47881  6101              cmp     #0, r1
  FFF47883  2112              bne.b   loc_FFF47895  ; XREF OUT: 0xFFF47895:loc_FFF47895
loc_FFF47885:
  ; XREF IN: 0xFFF4781A(Code_Near_Jump)
  FFF47885  F16F01            bclr    #7, 1[r6].b
  FFF47888  F060              bset    #0, [r6].b
loc_FFF4788A:
  ; XREF IN: 0xFFF4780E(Code_Near_Jump)
  FFF4788A  FB422EDD0000      mov.l   #byte_DD2E, r4  ; XREF OUT: 0x0000DD2E:byte_DD2E
  FFF47890  F84407            mov.b   #7, [r4]
  FFF47893  F06C              bclr    #4, [r6].b
loc_FFF47895:
  ; XREF IN: 0xFFF47841(Code_Near_Jump), 0xFFF4786F(Code_Near_Jump), 0xFFF4787B(Code_Near_Jump), 0xFFF47883(Code_Near_Jump)
  FFF47895  3F6601            rtsd    #4, r6-r6
loc_FFF47898:
  ; XREF IN: 0xFFF47116(Code_Near_Jump)
  FFF47898  7EA6              push.l  r6
  FFF4789A  FB62D2380000      mov.l   #byte_38D2, r6  ; XREF OUT: 0x000038D2:byte_38D2
  FFF478A0  F460              btst    #0, [r6].b
  FFF478A2  3A8700            beq.w   loc_FFF47929  ; XREF OUT: 0xFFF47929:loc_FFF47929
  FFF478A5  FB5236DD0000      mov.l   #byte_DD36, r5  ; XREF OUT: 0x0000DD36:byte_DD36
  FFF478AB  5854              movu.b  [r5], r4
  FFF478AD  FB223DDD0000      mov.l   #byte_DD3D, r2  ; XREF OUT: 0x0000DD3D:byte_DD3D
  FFF478B3  4424              cmp     [r2], r4
  FFF478B5  2049              beq.b   loc_FFF478FE  ; XREF OUT: 0xFFF478FE:loc_FFF478FE
  FFF478B7  FB5271DB0000      mov.l   #byte_DB71, r5  ; XREF OUT: 0x0000DB71:byte_DB71
  FFF478BD  F457              btst    #7, [r5].b
  FFF478BF  200D              beq.b   loc_FFF478CC  ; XREF OUT: 0xFFF478CC:loc_FFF478CC
  FFF478C1  FB422FDD0000      mov.l   #byte_DD2F, r4  ; XREF OUT: 0x0000DD2F:byte_DD2F
  FFF478C7  5845              movu.b  [r4], r5
  FFF478C9  6105              cmp     #0, r5
  FFF478CB  19                bne.s   loc_FFF478D4  ; XREF OUT: 0xFFF478D4:loc_FFF478D4
loc_FFF478CC:
  ; XREF IN: 0xFFF478BF(Code_Near_Jump)
  FFF478CC  05E9EBFF          bsr.a   sub_FFF464B5  ; XREF OUT: 0xFFF464B5:sub_FFF464B5
  FFF478D0  6101              cmp     #0, r1
  FFF478D2  2060              beq.b   loc_FFF47932  ; XREF OUT: 0xFFF47932:loc_FFF47932
loc_FFF478D4:
  ; XREF IN: 0xFFF478CB(Code_Near_Jump)
  FFF478D4  FB323DDD0000      mov.l   #byte_DD3D, r3  ; XREF OUT: 0x0000DD3D:byte_DD3D
  FFF478DA  FB2236DD0000      mov.l   #byte_DD36, r2  ; XREF OUT: 0x0000DD36:byte_DD36
  FFF478E0  FB121BE20000      mov.l   #byte_E21B, r1  ; XREF OUT: 0x0000E21B:byte_E21B
  FFF478E6  05C1E8FF          bsr.a   sub_FFF461A7  ; XREF OUT: 0xFFF461A7:sub_FFF461A7
  FFF478EA  F067              bset    #7, [r6].b
  FFF478EC  6611              mov.l   #1, r1
  FFF478EE  05D5EBFF          bsr.a   sub_FFF464C3  ; XREF OUT: 0xFFF464C3:sub_FFF464C3
  FFF478F2  FB32CDE90000      mov.l   #byte_E9CD, r3  ; XREF OUT: 0x0000E9CD:byte_E9CD
  FFF478F8  F83428            mov.b   #28h, [r3] ; '('
  FFF478FB  3F6601            rtsd    #4, r6-r6
loc_FFF478FE:
  ; XREF IN: 0xFFF478B5(Code_Near_Jump)
  FFF478FE  F467              btst    #7, [r6].b
  FFF47900  2032              beq.b   loc_FFF47932  ; XREF OUT: 0xFFF47932:loc_FFF47932
  FFF47902  FB32CDE90000      mov.l   #byte_E9CD, r3  ; XREF OUT: 0x0000E9CD:byte_E9CD
  FFF47908  5835              movu.b  [r3], r5
  FFF4790A  6105              cmp     #0, r5
  FFF4790C  2126              bne.b   loc_FFF47932  ; XREF OUT: 0xFFF47932:loc_FFF47932
  FFF4790E  058BEBFF          bsr.a   sub_FFF46499  ; XREF OUT: 0xFFF46499:sub_FFF46499
  FFF47912  6101              cmp     #0, r1
  FFF47914  211E              bne.b   loc_FFF47932  ; XREF OUT: 0xFFF47932:loc_FFF47932
  FFF47916  6601              mov.l   #0, r1
  FFF47918  05ABEBFF          bsr.a   sub_FFF464C3  ; XREF OUT: 0xFFF464C3:sub_FFF464C3
  FFF4791C  F06F              bclr    #7, [r6].b
  FFF4791E  FB223DDD0000      mov.l   #byte_DD3D, r2  ; XREF OUT: 0x0000DD3D:byte_DD3D
  FFF47924  F82400            mov.b   #0, [r2]
  FFF47927  F068              bclr    #0, [r6].b
loc_FFF47929:
  ; XREF IN: 0xFFF478A2(Code_Near_Jump)
  FFF47929  FB422EDD0000      mov.l   #byte_DD2E, r4  ; XREF OUT: 0x0000DD2E:byte_DD2E
  FFF4792F  F84401            mov.b   #1, [r4]
loc_FFF47932:
  ; XREF IN: 0xFFF478D2(Code_Near_Jump), 0xFFF47900(Code_Near_Jump), 0xFFF4790C(Code_Near_Jump), 0xFFF47914(Code_Near_Jump)
  FFF47932  3F6601            rtsd    #4, r6-r6
; --- Chunk 0xFFF47967..0xFFF479F2 ---
loc_FFF47967:
  ; XREF IN: 0xFFF4711C(Code_Near_Jump)
  FFF47967  7EA6              push.l  r6
  FFF47969  FB6238E40000      mov.l   #byte_E438, r6  ; XREF OUT: 0x0000E438:byte_E438
  FFF4796F  F466              btst    #6, [r6].b
  FFF47971  207E              beq.b   loc_FFF479EF  ; XREF OUT: 0xFFF479EF:loc_FFF479EF
  FFF47973  FB52C2390000      mov.l   #byte_39C2, r5  ; XREF OUT: 0x000039C2:byte_39C2
  FFF47979  5C54              movu.w  [r5], r4
  FFF4797B  FB32C4390000      mov.l   #byte_39C4, r3  ; XREF OUT: 0x000039C4:byte_39C4
  FFF47981  06C434            cmp     [r3].uw, r4
  FFF47984  2049              beq.b   loc_FFF479CD  ; XREF OUT: 0xFFF479CD:loc_FFF479CD
  FFF47986  FB5271DB0000      mov.l   #byte_DB71, r5  ; XREF OUT: 0x0000DB71:byte_DB71
  FFF4798C  F457              btst    #7, [r5].b
  FFF4798E  200D              beq.b   loc_FFF4799B  ; XREF OUT: 0xFFF4799B:loc_FFF4799B
  FFF47990  FB422FDD0000      mov.l   #byte_DD2F, r4  ; XREF OUT: 0x0000DD2F:byte_DD2F
  FFF47996  5845              movu.b  [r4], r5
  FFF47998  6105              cmp     #0, r5
  FFF4799A  19                bne.s   loc_FFF479A3  ; XREF OUT: 0xFFF479A3:loc_FFF479A3
loc_FFF4799B:
  ; XREF IN: 0xFFF4798E(Code_Near_Jump)
  FFF4799B  051AEBFF          bsr.a   sub_FFF464B5  ; XREF OUT: 0xFFF464B5:sub_FFF464B5
  FFF4799F  6101              cmp     #0, r1
  FFF479A1  204E              beq.b   loc_FFF479EF  ; XREF OUT: 0xFFF479EF:loc_FFF479EF
loc_FFF479A3:
  ; XREF IN: 0xFFF4799A(Code_Near_Jump)
  FFF479A3  FB32C4390000      mov.l   #byte_39C4, r3  ; XREF OUT: 0x000039C4:byte_39C4
  FFF479A9  FB22C2390000      mov.l   #byte_39C2, r2  ; XREF OUT: 0x000039C2:byte_39C2
  FFF479AF  FB123AE40000      mov.l   #byte_E43A, r1  ; XREF OUT: 0x0000E43A:byte_E43A
  FFF479B5  055CE8FF          bsr.a   sub_FFF46211  ; XREF OUT: 0xFFF46211:sub_FFF46211
  FFF479B9  F067              bset    #7, [r6].b
  FFF479BB  6611              mov.l   #1, r1
  FFF479BD  0506EBFF          bsr.a   sub_FFF464C3  ; XREF OUT: 0xFFF464C3:sub_FFF464C3
  FFF479C1  FB32CDE90000      mov.l   #byte_E9CD, r3  ; XREF OUT: 0x0000E9CD:byte_E9CD
  FFF479C7  F83428            mov.b   #28h, [r3] ; '('
  FFF479CA  3F6601            rtsd    #4, r6-r6
loc_FFF479CD:
  ; XREF IN: 0xFFF47984(Code_Near_Jump)
  FFF479CD  F467              btst    #7, [r6].b
  FFF479CF  2020              beq.b   loc_FFF479EF  ; XREF OUT: 0xFFF479EF:loc_FFF479EF
  FFF479D1  FB32CDE90000      mov.l   #byte_E9CD, r3  ; XREF OUT: 0x0000E9CD:byte_E9CD
  FFF479D7  5835              movu.b  [r3], r5
  FFF479D9  6105              cmp     #0, r5
  FFF479DB  2114              bne.b   loc_FFF479EF  ; XREF OUT: 0xFFF479EF:loc_FFF479EF
  FFF479DD  05BCEAFF          bsr.a   sub_FFF46499  ; XREF OUT: 0xFFF46499:sub_FFF46499
  FFF479E1  6101              cmp     #0, r1
  FFF479E3  210C              bne.b   loc_FFF479EF  ; XREF OUT: 0xFFF479EF:loc_FFF479EF
  FFF479E5  6601              mov.l   #0, r1
  FFF479E7  05DCEAFF          bsr.a   sub_FFF464C3  ; XREF OUT: 0xFFF464C3:sub_FFF464C3
  FFF479EB  F06E              bclr    #6, [r6].b
  FFF479ED  F06F              bclr    #7, [r6].b
loc_FFF479EF:
  ; XREF IN: 0xFFF47971(Code_Near_Jump), 0xFFF479A1(Code_Near_Jump), 0xFFF479CF(Code_Near_Jump), 0xFFF479DB(Code_Near_Jump), 0xFFF479E3(Code_Near_Jump)
  FFF479EF  3F6601            rtsd    #4, r6-r6
