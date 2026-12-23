; ============================================================================
; Function: sub_FFF359DB
; Address:  0xFFF359DB - 0xFFF35AB1 (size=214 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28E13 (sub_FFF28C7C) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
;   -> 0xFFF12613 (sub_FFF12613) [Code_Near_Call]
;   -> 0xFFF39B07 (sub_FFF39B07) [Code_Near_Call]
;   -> 0xFFF39B0A (sub_FFF39B0A) [Code_Near_Call]
;   -> 0xFFF35AB1 (sub_FFF35AB1) [Code_Near_Call]
;   -> 0xFFF0EF02 (sub_FFF0EF02) [Code_Near_Call]
; ============================================================================

sub_FFF359DB:
  ; XREF IN: 0xFFF28E13(Code_Near_Call)
  FFF359DB  7EA6              push.l  r6
  FFF359DD  6040              sub     #4, sp
  FFF359DF  6611              mov.l   #1, r1
  FFF359E1  0549DE00          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF359E5  6101              cmp     #0, r1
  FFF359E7  213D              bne.b   loc_FFF35A24  ; XREF OUT: 0xFFF35A24:loc_FFF35A24
  FFF359E9  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF359EF  B251              movu.b  8[r5], r1
  FFF359F1  64F1              and     #0Fh, r1
  FFF359F3  05868AFD          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF359F7  6121              cmp     #2, r1
  FFF359F9  212B              bne.b   loc_FFF35A24  ; XREF OUT: 0xFFF35A24:loc_FFF35A24
  FFF359FB  FB420CC40000      mov.l   #byte_C40C, r4  ; XREF OUT: 0x0000C40C:byte_C40C
  FFF35A01  5845              movu.b  [r4], r5
  FFF35A03  6125              cmp     #2, r5
  FFF35A05  211F              bne.b   loc_FFF35A24  ; XREF OUT: 0xFFF35A24:loc_FFF35A24
  FFF35A07  B04D              movu.b  1[r4], r5
  FFF35A09  6105              cmp     #0, r5
  FFF35A0B  2119              bne.b   loc_FFF35A24  ; XREF OUT: 0xFFF35A24:loc_FFF35A24
  FFF35A0D  FB228CB10000      mov.l   #byte_B18C, r2  ; XREF OUT: 0x0000B18C:byte_B18C
  FFF35A13  5824              movu.b  [r2], r4
  FFF35A15  6104              cmp     #0, r4
  FFF35A17  2125              bne.b   loc_FFF35A3C  ; XREF OUT: 0xFFF35A3C:loc_FFF35A3C
  FFF35A19  6614              mov.l   #1, r4
  FFF35A1B  F8290001          mov.w   #100h, [r2]
  FFF35A1F  3C2200            mov.b   #0, 2[r2]
  FFF35A22  2E12              bra.b   loc_FFF35A34  ; XREF OUT: 0xFFF35A34:loc_FFF35A34
loc_FFF35A24:
  ; XREF IN: 0xFFF359E7(Code_Near_Jump), 0xFFF359F9(Code_Near_Jump), 0xFFF35A05(Code_Near_Jump), 0xFFF35A0B(Code_Near_Jump)
  FFF35A24  FB228CB10000      mov.l   #byte_B18C, r2  ; XREF OUT: 0x0000B18C:byte_B18C
  FFF35A2A  5824              movu.b  [r2], r4
  FFF35A2C  6104              cmp     #0, r4
  FFF35A2E  200E              beq.b   loc_FFF35A3C  ; XREF OUT: 0xFFF35A3C:loc_FFF35A3C
  FFF35A30  6604              mov.l   #0, r4
  FFF35A32  C324              mov.b   r4, [r2]
loc_FFF35A34:
  ; XREF IN: 0xFFF35A22(Code_Near_Jump)
  FFF35A34  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF35A3A  F054              bset    #4, [r5].b
loc_FFF35A3C:
  ; XREF IN: 0xFFF35A17(Code_Near_Jump), 0xFFF35A2E(Code_Near_Jump)
  FFF35A3C  6104              cmp     #0, r4
  FFF35A3E  2070              beq.b   loc_FFF35AAE  ; XREF OUT: 0xFFF35AAE:loc_FFF35AAE
  FFF35A40  FB4216DA0000      mov.l   #byte_DA16, r4  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF35A46  B145              movu.b  4[r4], r5
  FFF35A48  75551E            cmp     #1Eh, r5
  FFF35A4B  2963              blt.b   loc_FFF35AAE  ; XREF OUT: 0xFFF35AAE:loc_FFF35AAE
  FFF35A4D  3C4400            mov.b   #0, 4[r4]
  FFF35A50  05C3CBFD          bsr.a   sub_FFF12613  ; XREF OUT: 0xFFF12613:sub_FFF12613
  FFF35A54  6101              cmp     #0, r1
  FFF35A56  2031              beq.b   loc_FFF35A87  ; XREF OUT: 0xFFF35A87:loc_FFF35A87
  FFF35A58  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF35A5E  F456              btst    #6, [r5].b
  FFF35A60  2027              beq.b   loc_FFF35A87  ; XREF OUT: 0xFFF35A87:loc_FFF35A87
  FFF35A62  FB42C9B10000      mov.l   #byte_B1C9, r4  ; XREF OUT: 0x0000B1C9:byte_B1C9
  FFF35A68  5845              movu.b  [r4], r5
  FFF35A6A  6105              cmp     #0, r5
  FFF35A6C  211B              bne.b   loc_FFF35A87  ; XREF OUT: 0xFFF35A87:loc_FFF35A87
  FFF35A6E  05994000          bsr.a   sub_FFF39B07  ; XREF OUT: 0xFFF39B07:sub_FFF39B07
  FFF35A72  C301              mov.b   r1, 4+var_4[sp]
  FFF35A74  05964000          bsr.a   sub_FFF39B0A  ; XREF OUT: 0xFFF39B0A:sub_FFF39B0A
  FFF35A78  8009              mov.b   r1, 4+var_3[sp]
  FFF35A7A  5801              movu.b  4+var_4[sp], r1
  FFF35A7C  393500            bsr.w   sub_FFF35AB1  ; XREF OUT: 0xFFF35AB1:sub_FFF35AB1
  FFF35A7F  EF16              mov.l   r1, r6
  FFF35A81  B009              movu.b  4+var_3[sp], r1
  FFF35A83  392E00            bsr.w   sub_FFF35AB1  ; XREF OUT: 0xFFF35AB1:sub_FFF35AB1
  FFF35A86  0D                bra.s   loc_FFF35A8B  ; XREF OUT: 0xFFF35A8B:loc_FFF35A8B
loc_FFF35A87:
  ; XREF IN: 0xFFF35A56(Code_Near_Jump), 0xFFF35A60(Code_Near_Jump), 0xFFF35A6C(Code_Near_Jump)
  FFF35A87  6606              mov.l   #0, r6
  FFF35A89  EF61              mov.l   r6, r1
loc_FFF35A8B:
  ; XREF IN: 0xFFF35A86(Code_Near_Jump)
  FFF35A8B  FB228CB10000      mov.l   #byte_B18C, r2  ; XREF OUT: 0x0000B18C:byte_B18C
  FFF35A91  452601            cmp     1[r2], r6
  FFF35A94  1E                bne.s   loc_FFF35A9A  ; XREF OUT: 0xFFF35A9A:loc_FFF35A9A
  FFF35A95  452102            cmp     2[r2], r1
  FFF35A98  2016              beq.b   loc_FFF35AAE  ; XREF OUT: 0xFFF35AAE:loc_FFF35AAE
loc_FFF35A9A:
  ; XREF IN: 0xFFF35A94(Code_Near_Jump)
  FFF35A9A  802E              mov.b   r6, 1[r2]
  FFF35A9C  80A1              mov.b   r1, 2[r2]
  FFF35A9E  056494FD          bsr.a   sub_FFF0EF02  ; XREF OUT: 0xFFF0EF02:sub_FFF0EF02
  FFF35AA2  755112            cmp     #12h, r1
  FFF35AA5  19                bne.s   loc_FFF35AAE  ; XREF OUT: 0xFFF35AAE:loc_FFF35AAE
  FFF35AA6  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF35AAC  F054              bset    #4, [r5].b
loc_FFF35AAE:
  ; XREF IN: 0xFFF35A3E(Code_Near_Jump), 0xFFF35A4B(Code_Near_Jump), 0xFFF35A98(Code_Near_Jump), 0xFFF35AA5(Code_Near_Jump)
  FFF35AAE  3F6602            rtsd    #8, r6-r6
