; ============================================================================
; Function: sub_FFF145D5
; Address:  0xFFF145D5 - 0xFFF1469E (size=201 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26909 (sub_FFF268D9) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2BE21 (sub_FFF2BE21) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Jump]
; ============================================================================

sub_FFF145D5:
  ; XREF IN: 0xFFF26909(Code_Near_Call)
  FFF145D5  6E6A              pushm   r6-r10
  FFF145D7  054A7801          bsr.a   sub_FFF2BE21  ; XREF OUT: 0xFFF2BE21:sub_FFF2BE21
  FFF145DB  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF145E1  FB9241B40000      mov.l   #byte_B441, r9  ; XREF OUT: 0x0000B441:byte_B441
  FFF145E7  6111              cmp     #1, r1
  FFF145E9  FCFE515002        bmne    #7, 250h[r5].b
  FFF145EE  EF96              mov.l   r9, r6
  FFF145F0  6608              mov.l   #0, r8
  FFF145F2  66E7              mov.l   #0Eh, r7
loc_FFF145F4:
  ; XREF IN: 0xFFF14601(Code_Near_Jump)
  FFF145F4  EF61              mov.l   r6, r1
  FFF145F6  6663              mov.l   #6, r3
  FFF145F8  754220            mov.l   #20h, r2 ; ' '
  FFF145FB  7F88              sstr.b
  FFF145FD  6266              add     #6, r6
  FFF145FF  6017              sub     #1, r7
  FFF14601  21F3              bne.b   loc_FFF145F4  ; XREF OUT: 0xFFF145F4:loc_FFF145F4
  FFF14603  FBA250050000      mov.l   #byte_550, r10  ; XREF OUT: 0x00000550:byte_550
  FFF14609  59A297            movu.b  97h[r10], r2
  FFF1460C  6122              cmp     #2, r2
  FFF1460E  2B05              ble.b   loc_FFF14613  ; XREF OUT: 0xFFF14613:loc_FFF14613
  FFF14610  388000            bra.w   loc_FFF14690  ; XREF OUT: 0xFFF14690:loc_FFF14690
loc_FFF14613:
  ; XREF IN: 0xFFF1460E(Code_Near_Jump)
  FFF14613  EF24              mov.l   r2, r4
  FFF14615  63E4              mul     #0Eh, r4
  FFF14617  6606              mov.l   #0, r6
  FFF14619  EF97              mov.l   r9, r7
  FFF1461B  FBF2E9ACF9FF      mov.l   #unk_FFF9ACE9, r15  ; XREF OUT: 0xFFF9ACE9:unk_FFF9ACE9
loc_FFF14621:
  ; XREF IN: 0xFFF1465E(Code_Near_Jump)
  FFF14621  FF2564            add     r6, r4, r5
  FFF14624  FEC5F3            movu.b  [r5, r15], r3
  FFF14627  7553FF            cmp     #-1, r3
  FFF1462A  202E              beq.b   loc_FFF14658  ; XREF OUT: 0xFFF14658:loc_FFF14658
  FFF1462C  FB425CF1F7FF      mov.l   #unk_FFF7F15C, r4  ; XREF OUT: 0xFFF7F15C:unk_FFF7F15C
  FFF14632  6C33              shll    #3, r3
  FFF14634  4B34              add     r3, r4
  FFF14636  A84A              mov.l   4[r4], r2
  FFF14638  5843              movu.b  [r4], r3
  FFF1463A  EF71              mov.l   r7, r1
  FFF1463C  7F8F              smovf
  FFF1463E  FBF2E9ACF9FF      mov.l   #unk_FFF9ACE9, r15  ; XREF OUT: 0xFFF9ACE9:unk_FFF9ACE9
  FFF14644  59A297            movu.b  97h[r10], r2
  FFF14647  EF25              mov.l   r2, r5
  FFF14649  63E5              mul     #0Eh, r5
  FFF1464B  EF54              mov.l   r5, r4
  FFF1464D  4B65              add     r6, r5
  FFF1464F  FEC5F3            movu.b  [r5, r15], r3
  FFF14652  45A3A7            cmp     0A7h[r10], r3
  FFF14655  1B                bne.s   loc_FFF14658  ; XREF OUT: 0xFFF14658:loc_FFF14658
  FFF14656  EF68              mov.l   r6, r8
loc_FFF14658:
  ; XREF IN: 0xFFF1462A(Code_Near_Jump), 0xFFF14655(Code_Near_Jump)
  FFF14658  6216              add     #1, r6
  FFF1465A  6267              add     #6, r7
  FFF1465C  61E6              cmp     #0Eh, r6
  FFF1465E  29C3              blt.b   loc_FFF14621  ; XREF OUT: 0xFFF14621:loc_FFF14621
  FFF14660  6122              cmp     #2, r2
  FFF14662  2111              bne.b   loc_FFF14673  ; XREF OUT: 0xFFF14673:loc_FFF14673
  FFF14664  FB52ECF1F7FF      mov.l   #unk_FFF7F1EC, r5  ; XREF OUT: 0xFFF7F1EC:unk_FFF7F1EC
  FFF1466A  A85A              mov.l   4[r5], r2
  FFF1466C  5853              movu.b  [r5], r3
  FFF1466E  719106            add     #6, r9, r1
  FFF14671  7F8F              smovf
loc_FFF14673:
  ; XREF IN: 0xFFF14662(Code_Near_Jump)
  FFF14673  59A5A9            movu.b  0A9h[r10], r5
  FFF14676  6115              cmp     #1, r5
  FFF14678  210C              bne.b   loc_FFF14684  ; XREF OUT: 0xFFF14684:loc_FFF14684
  FFF1467A  FB423FB40000      mov.l   #byte_B43F, r4  ; XREF OUT: 0x0000B43F:byte_B43F
  FFF14680  C348              mov.b   r8, [r4]
  FFF14682  2E0E              bra.b   loc_FFF14690  ; XREF OUT: 0xFFF14690:loc_FFF14690
loc_FFF14684:
  ; XREF IN: 0xFFF14678(Code_Near_Jump)
  FFF14684  6125              cmp     #2, r5
  FFF14686  1A                bne.s   loc_FFF14690  ; XREF OUT: 0xFFF14690:loc_FFF14690
  FFF14687  FB423FB40000      mov.l   #byte_B43F, r4  ; XREF OUT: 0x0000B43F:byte_B43F
  FFF1468D  F8440E            mov.b   #0Eh, [r4]
loc_FFF14690:
  ; XREF IN: 0xFFF14610(Code_Near_Jump), 0xFFF14682(Code_Near_Jump), 0xFFF14686(Code_Near_Jump)
  FFF14690  FB2295B40000      mov.l   #byte_B495, r2  ; XREF OUT: 0x0000B495:byte_B495
  FFF14696  6621              mov.l   #2, r1
  FFF14698  6F6A              popm    r6-r10
  FFF1469A  04850901          bra.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
