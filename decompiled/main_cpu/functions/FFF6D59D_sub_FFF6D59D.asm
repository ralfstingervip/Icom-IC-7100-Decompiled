; ============================================================================
; Function: sub_FFF6D59D
; Address:  0xFFF6D59D - 0xFFF6D6CF (size=306 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6D1E2 (sub_FFF6D174) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF6DE4D (sub_FFF6DE4D) [Code_Near_Call]
;   -> 0xFFF6DD9D (sub_FFF6DD9D) [Code_Near_Call]
;   -> 0xFFF6DE71 (sub_FFF6DE71) [Code_Near_Call]
;   -> 0xFFF6C5D9 (sub_FFF6C5D9) [Code_Near_Call]
;   -> 0xFFF6DDA4 (sub_FFF6DDA4) [Code_Near_Call]
;   -> 0xFFF6C663 (sub_FFF6C663) [Code_Near_Call]
;   -> 0xFFF6D6CF (sub_FFF6D6CF) [Code_Near_Call]
;   -> 0xFFF6D753 (sub_FFF6D753) [Code_Near_Call]
; ============================================================================

sub_FFF6D59D:
  ; XREF IN: 0xFFF6D1E2(Code_Near_Call)
  FFF6D59D  6E6B              pushm   r6-r11
  FFF6D59F  6040              sub     #4, sp
  FFF6D5A1  FB42B6200100      mov.l   #byte_120B6, r4  ; XREF OUT: 0x000120B6:byte_120B6
  FFF6D5A7  F84402            mov.b   #2, [r4]
  FFF6D5AA  FB42CE880000      mov.l   #byte_88CE, r4  ; XREF OUT: 0x000088CE:byte_88CE
  FFF6D5B0  FBB2C0880000      mov.l   #byte_88C0, r11  ; XREF OUT: 0x000088C0:byte_88C0
  FFF6D5B6  FB5264260000      mov.l   #byte_2664, r5  ; XREF OUT: 0x00002664:byte_2664
  FFF6D5BC  FB7268250000      mov.l   #byte_2568, r7  ; XREF OUT: 0x00002568:byte_2568
  FFF6D5C2  EF1A              mov.l   r1, r10
  FFF6D5C4  6608              mov.l   #0, r8
  FFF6D5C6  D44B02            mov.w   [r4], 4[r11]
  FFF6D5C9  EC59              mov.l   [r5], r9
  FFF6D5CB  F477              btst    #7, [r7].b
  FFF6D5CD  2151              bne.b   loc_FFF6D61E  ; XREF OUT: 0xFFF6D61E:loc_FFF6D61E
  FFF6D5CF  FB1220260000      mov.l   #byte_2620, r1  ; XREF OUT: 0x00002620:byte_2620
  FFF6D5D5  0525F8FE          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF6D5D9  FB4258260000      mov.l   #byte_2658, r4  ; XREF OUT: 0x00002658:byte_2658
  FFF6D5DF  EC45              mov.l   [r4], r5
  FFF6D5E1  FB4220260000      mov.l   #byte_2620, r4  ; XREF OUT: 0x00002620:byte_2620
  FFF6D5E7  A0CD              mov.l   r5, 0Ch[r4]
  FFF6D5E9  FB3290250000      mov.l   #byte_2590, r3  ; XREF OUT: 0x00002590:byte_2590
  FFF6D5EF  FB1269250000      mov.l   #byte_2569, r1  ; XREF OUT: 0x00002569:byte_2569
  FFF6D5F5  6692              mov.l   #9, r2
  FFF6D5F7  05560800          bsr.a   sub_FFF6DE4D  ; XREF OUT: 0xFFF6DE4D:sub_FFF6DE4D
  FFF6D5FB  711500            add     #0, r1, r5
  FFF6D5FE  3BC500            bne.w   loc_FFF6D6C3  ; XREF OUT: 0xFFF6D6C3:loc_FFF6D6C3
  FFF6D601  FB5202DA0000      mov.l   #byte_DA02, r5  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF6D607  FB32E0250000      mov.l   #byte_25E0, r3  ; XREF OUT: 0x000025E0:byte_25E0
  FFF6D60D  3C5C00            mov.b   #0, 0Ch[r5]
  FFF6D610  AAB5              mov.l   28h[r3], r5
  FFF6D612  F077              bset    #7, [r7].b
  FFF6D614  06853509          cmp     24h[r3].l, r5
  FFF6D618  2206              bgeu.b  loc_FFF6D61E  ; XREF OUT: 0xFFF6D61E:loc_FFF6D61E
  FFF6D61A  F9342C00          mov.b   #0, 2Ch[r3]
loc_FFF6D61E:
  ; XREF IN: 0xFFF6D5CD(Code_Near_Jump), 0xFFF6D618(Code_Near_Jump)
  FFF6D61E  057F0700          bsr.a   sub_FFF6DD9D  ; XREF OUT: 0xFFF6DD9D:sub_FFF6DD9D
  FFF6D622  EF16              mov.l   r1, r6
  FFF6D624  F475              btst    #5, [r7].b
  FFF6D626  201C              beq.b   loc_FFF6D642  ; XREF OUT: 0xFFF6D642:loc_FFF6D642
  FFF6D628  F07D              bclr    #5, [r7].b
  FFF6D62A  FBF268250000      mov.l   #byte_2568, r15  ; XREF OUT: 0x00002568:byte_2568
  FFF6D630  6602              mov.l   #0, r2
  FFF6D632  EDF10A            mov.l   28h[r15], r1
  FFF6D635  E7F20B            mov.l   r2, 2Ch[r15]
  FFF6D638  05390800          bsr.a   sub_FFF6DE71  ; XREF OUT: 0xFFF6DE71:sub_FFF6DE71
  FFF6D63C  711500            add     #0, r1, r5
  FFF6D63F  3B8400            bne.w   loc_FFF6D6C3  ; XREF OUT: 0xFFF6D6C3:loc_FFF6D6C3
loc_FFF6D642:
  ; XREF IN: 0xFFF6D626(Code_Near_Jump)
  FFF6D642  F476              btst    #6, [r7].b
  FFF6D644  202C              beq.b   loc_FFF6D670  ; XREF OUT: 0xFFF6D670:loc_FFF6D670
  FFF6D646  58B2              movu.b  [r11], r2
  FFF6D648  EF61              mov.l   r6, r1
  FFF6D64A  058FEFFF          bsr.a   sub_FFF6C5D9  ; XREF OUT: 0xFFF6C5D9:sub_FFF6C5D9
  FFF6D64E  7EA0              push.l  sp
  FFF6D650  FBF268250000      mov.l   #byte_2568, r15  ; XREF OUT: 0x00002568:byte_2568
  FFF6D656  EF14              mov.l   r1, r4
  FFF6D658  EDF10A            mov.l   28h[r15], r1
  FFF6D65B  FB3294250000      mov.l   #byte_2594, r3  ; XREF OUT: 0x00002594:byte_2594
  FFF6D661  EF62              mov.l   r6, r2
  FFF6D663  05410700          bsr.a   sub_FFF6DDA4  ; XREF OUT: 0xFFF6DDA4:sub_FFF6DDA4
  FFF6D667  6240              add     #4, sp
  FFF6D669  711500            add     #0, r1, r5
  FFF6D66C  2157              bne.b   loc_FFF6D6C3  ; XREF OUT: 0xFFF6D6C3:loc_FFF6D6C3
  FFF6D66E  F07E              bclr    #6, [r7].b
loc_FFF6D670:
  ; XREF IN: 0xFFF6D644(Code_Near_Jump)
  FFF6D670  FB32C0880000      mov.l   #byte_88C0, r3  ; XREF OUT: 0x000088C0:byte_88C0
  FFF6D676  EF92              mov.l   r9, r2
  FFF6D678  EF61              mov.l   r6, r1
  FFF6D67A  05E9EFFF          bsr.a   sub_FFF6C663  ; XREF OUT: 0xFFF6C663:sub_FFF6C663
  FFF6D67E  FBF268250000      mov.l   #byte_2568, r15  ; XREF OUT: 0x00002568:byte_2568
  FFF6D684  EDF40B            mov.l   2Ch[r15], r4
  FFF6D687  FF2514            add     r1, r4, r5
  FFF6D68A  740500000080      cmp     #80000000h, r5
  FFF6D690  221F              bgeu.b  loc_FFF6D6AF  ; XREF OUT: 0xFFF6D6AF:loc_FFF6D6AF
  FFF6D692  4745              cmp     r4, r5
  FFF6D694  231B              bltu.b  loc_FFF6D6AF  ; XREF OUT: 0xFFF6D6AF:loc_FFF6D6AF
  FFF6D696  7EA0              push.l  sp
  FFF6D698  EF14              mov.l   r1, r4
  FFF6D69A  EDF10A            mov.l   28h[r15], r1
  FFF6D69D  FB3294250000      mov.l   #byte_2594, r3  ; XREF OUT: 0x00002594:byte_2594
  FFF6D6A3  EF62              mov.l   r6, r2
  FFF6D6A5  05FF0600          bsr.a   sub_FFF6DDA4  ; XREF OUT: 0xFFF6DDA4:sub_FFF6DDA4
  FFF6D6A9  6240              add     #4, sp
  FFF6D6AB  EF15              mov.l   r1, r5
  FFF6D6AD  2E11              bra.b   loc_FFF6D6BE  ; XREF OUT: 0xFFF6D6BE:loc_FFF6D6BE
loc_FFF6D6AF:
  ; XREF IN: 0xFFF6D690(Code_Near_Jump), 0xFFF6D694(Code_Near_Jump)
  FFF6D6AF  6601              mov.l   #0, r1
  FFF6D6B1  391E00            bsr.w   sub_FFF6D6CF  ; XREF OUT: 0xFFF6D6CF:sub_FFF6D6CF
  FFF6D6B4  EF15              mov.l   r1, r5
  FFF6D6B6  CF11              mov.b   r1, r1
  FFF6D6B8  6101              cmp     #0, r1
  FFF6D6BA  1C                bne.s   loc_FFF6D6BE  ; XREF OUT: 0xFFF6D6BE:loc_FFF6D6BE
  FFF6D6BB  F8A401            mov.b   #1, [r10]
loc_FFF6D6BE:
  ; XREF IN: 0xFFF6D6AD(Code_Near_Jump), 0xFFF6D6BA(Code_Near_Jump)
  FFF6D6BE  CF55              mov.b   r5, r5
  FFF6D6C0  6105              cmp     #0, r5
  FFF6D6C2  10                beq.s   loc_FFF6D6CA  ; XREF OUT: 0xFFF6D6CA:loc_FFF6D6CA
loc_FFF6D6C3:
  ; XREF IN: 0xFFF6D5FE(Code_Near_Jump), 0xFFF6D63F(Code_Near_Jump), 0xFFF6D66C(Code_Near_Jump)
  FFF6D6C3  EF51              mov.l   r5, r1
  FFF6D6C5  398E00            bsr.w   sub_FFF6D753  ; XREF OUT: 0xFFF6D753:sub_FFF6D753
  FFF6D6C8  EF18              mov.l   r1, r8
loc_FFF6D6CA:
  ; XREF IN: 0xFFF6D6C2(Code_Near_Jump)
  FFF6D6CA  EF81              mov.l   r8, r1
  FFF6D6CC  3F6B07            rtsd    #1Ch, r6-r11
