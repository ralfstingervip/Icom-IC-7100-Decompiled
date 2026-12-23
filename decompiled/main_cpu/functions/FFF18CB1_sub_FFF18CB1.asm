; ============================================================================
; Function: sub_FFF18CB1
; Address:  0xFFF18CB1 - 0xFFF18D60 (size=175 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF18DDF (sub_FFF18D60) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF18BBE (sub_FFF18BBE) [Code_Near_Call]
;   -> 0xFFF4DE39 (sub_FFF4DE39) [Code_Near_Call]
;   -> 0xFFF18C93 (sub_FFF18C93) [Code_Near_Call]
;   -> 0xFFF18CA3 (sub_FFF18CA3) [Code_Near_Call]
; ============================================================================

sub_FFF18CB1:
  ; XREF IN: 0xFFF18DDF(Code_Near_Call)
  FFF18CB1  6E67              pushm   r6-r7
  FFF18CB3  6040              sub     #4, sp
  FFF18CB5  EF27              mov.l   r2, r7
  FFF18CB7  EF16              mov.l   r1, r6
  FFF18CB9  3905FF            bsr.w   sub_FFF18BBE  ; XREF OUT: 0xFFF18BBE:sub_FFF18BBE
  FFF18CBC  6101              cmp     #0, r1
  FFF18CBE  2041              beq.b   loc_FFF18CFF  ; XREF OUT: 0xFFF18CFF:loc_FFF18CFF
  FFF18CC0  FB423EC30000      mov.l   #byte_C33E, r4  ; XREF OUT: 0x0000C33E:byte_C33E
  FFF18CC6  5845              movu.b  [r4], r5
  FFF18CC8  F007              bset    #7, [sp].b
  FFF18CCA  6125              cmp     #2, r5
  FFF18CCC  3A8000            beq.w   loc_FFF18D4C  ; XREF OUT: 0xFFF18D4C:loc_FFF18D4C
  FFF18CCF  6115              cmp     #1, r5
  FFF18CD1  200C              beq.b   loc_FFF18CDD  ; XREF OUT: 0xFFF18CDD:loc_FFF18CDD
  FFF18CD3  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF18CD9  F450              btst    #0, [r5].b
  FFF18CDB  2071              beq.b   loc_FFF18D4C  ; XREF OUT: 0xFFF18D4C:loc_FFF18D4C
loc_FFF18CDD:
  ; XREF IN: 0xFFF18CD1(Code_Near_Jump)
  FFF18CDD  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF18CE3  F456              btst    #6, [r5].b
  FFF18CE5  206C              beq.b   loc_FFF18D51  ; XREF OUT: 0xFFF18D51:loc_FFF18D51
  FFF18CE7  FB42B3D50000      mov.l   #byte_D5B3, r4  ; XREF OUT: 0x0000D5B3:byte_D5B3
  FFF18CED  5845              movu.b  [r4], r5
  FFF18CEF  6105              cmp     #0, r5
  FFF18CF1  2060              beq.b   loc_FFF18D51  ; XREF OUT: 0xFFF18D51:loc_FFF18D51
  FFF18CF3  FB5218D60000      mov.l   #byte_D618, r5  ; XREF OUT: 0x0000D618:byte_D618
  FFF18CF9  F056              bset    #6, [r5].b
  FFF18CFB  F00E              bclr    #6, [sp].b
  FFF18CFD  2E56              bra.b   loc_FFF18D53  ; XREF OUT: 0xFFF18D53:loc_FFF18D53
loc_FFF18CFF:
  ; XREF IN: 0xFFF18CBE(Code_Near_Jump)
  FFF18CFF  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF18D05  F451              btst    #1, [r5].b
  FFF18D07  2028              beq.b   loc_FFF18D2F  ; XREF OUT: 0xFFF18D2F:loc_FFF18D2F
  FFF18D09  F450              btst    #0, [r5].b
  FFF18D0B  2124              bne.b   loc_FFF18D2F  ; XREF OUT: 0xFFF18D2F:loc_FFF18D2F
  FFF18D0D  FB423EC30000      mov.l   #byte_C33E, r4  ; XREF OUT: 0x0000C33E:byte_C33E
  FFF18D13  B145              movu.b  4[r4], r5
  FFF18D15  6105              cmp     #0, r5
  FFF18D17  2018              beq.b   loc_FFF18D2F  ; XREF OUT: 0xFFF18D2F:loc_FFF18D2F
  FFF18D19  05205103          bsr.a   sub_FFF4DE39  ; XREF OUT: 0xFFF4DE39:sub_FFF4DE39
  FFF18D1D  6101              cmp     #0, r1
  FFF18D1F  2110              bne.b   loc_FFF18D2F  ; XREF OUT: 0xFFF18D2F:loc_FFF18D2F
  FFF18D21  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF18D27  5845              movu.b  [r4], r5
  FFF18D29  6105              cmp     #0, r5
  FFF18D2B  211F              bne.b   loc_FFF18D4A  ; XREF OUT: 0xFFF18D4A:loc_FFF18D4A
  FFF18D2D  2E22              bra.b   loc_FFF18D4F  ; XREF OUT: 0xFFF18D4F:loc_FFF18D4F
loc_FFF18D2F:
  ; XREF IN: 0xFFF18D07(Code_Near_Jump), 0xFFF18D0B(Code_Near_Jump), 0xFFF18D17(Code_Near_Jump), 0xFFF18D1F(Code_Near_Jump)
  FFF18D2F  FB42B0D50000      mov.l   #byte_D5B0, r4  ; XREF OUT: 0x0000D5B0:byte_D5B0
  FFF18D35  5845              movu.b  [r4], r5
  FFF18D37  6105              cmp     #0, r5
  FFF18D39  2016              beq.b   loc_FFF18D4F  ; XREF OUT: 0xFFF18D4F:loc_FFF18D4F
  FFF18D3B  3958FF            bsr.w   sub_FFF18C93  ; XREF OUT: 0xFFF18C93:sub_FFF18C93
  FFF18D3E  6101              cmp     #0, r1
  FFF18D40  12                beq.s   loc_FFF18D4A  ; XREF OUT: 0xFFF18D4A:loc_FFF18D4A
  FFF18D41  3962FF            bsr.w   sub_FFF18CA3  ; XREF OUT: 0xFFF18CA3:sub_FFF18CA3
  FFF18D44  6101              cmp     #0, r1
  FFF18D46  1C                bne.s   loc_FFF18D4A  ; XREF OUT: 0xFFF18D4A:loc_FFF18D4A
  FFF18D47  F007              bset    #7, [sp].b
  FFF18D49  08                bra.s   loc_FFF18D51  ; XREF OUT: 0xFFF18D51:loc_FFF18D51
loc_FFF18D4A:
  ; XREF IN: 0xFFF18D2B(Code_Near_Jump), 0xFFF18D40(Code_Near_Jump), 0xFFF18D46(Code_Near_Jump)
  FFF18D4A  F007              bset    #7, [sp].b
loc_FFF18D4C:
  ; XREF IN: 0xFFF18CCC(Code_Near_Jump), 0xFFF18CDB(Code_Near_Jump)
  FFF18D4C  F00E              bclr    #6, [sp].b
  FFF18D4E  0D                bra.s   loc_FFF18D53  ; XREF OUT: 0xFFF18D53:loc_FFF18D53
loc_FFF18D4F:
  ; XREF IN: 0xFFF18D2D(Code_Near_Jump), 0xFFF18D39(Code_Near_Jump)
  FFF18D4F  F00F              bclr    #7, [sp].b
loc_FFF18D51:
  ; XREF IN: 0xFFF18CE5(Code_Near_Jump), 0xFFF18CF1(Code_Near_Jump), 0xFFF18D49(Code_Near_Jump)
  FFF18D51  F006              bset    #6, [sp].b
loc_FFF18D53:
  ; XREF IN: 0xFFF18CFD(Code_Near_Jump), 0xFFF18D4E(Code_Near_Jump)
  FFF18D53  F407              btst    #7, [sp].b
  FFF18D55  FCD062            scgeu.b [r6]
  FFF18D58  F406              btst    #6, [sp].b
  FFF18D5A  FCD072            scgeu.b [r7]
  FFF18D5D  3F6703            rtsd    #0Ch, r6-r7
