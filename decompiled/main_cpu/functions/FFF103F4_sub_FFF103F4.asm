; ============================================================================
; Function: sub_FFF103F4
; Address:  0xFFF103F4 - 0xFFF10487 (size=147 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F743 (sub_FFF0F487) [Code_Near_Call]
; Callees (7):
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF2103B (sub_FFF2103B) [Code_Near_Call]
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF39EE5 (sub_FFF39EE5) [Code_Near_Jump]
;   -> 0xFFF4CB5E (sub_FFF4CB5E) [Code_Near_Jump]
; ============================================================================

sub_FFF103F4:
  ; XREF IN: 0xFFF0F743(Code_Near_Call)
  FFF103F4  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF103FA  F457              btst    #7, [r5].b
  FFF103FC  3B8A00            bne.w   loc_FFF10486  ; XREF OUT: 0xFFF10486:loc_FFF10486
  FFF103FF  F456              btst    #6, [r5].b
  FFF10401  3B8500            bne.w   loc_FFF10486  ; XREF OUT: 0xFFF10486:loc_FFF10486
  FFF10404  0527A404          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF10408  6101              cmp     #0, r1
  FFF1040A  217C              bne.b   loc_FFF10486  ; XREF OUT: 0xFFF10486:loc_FFF10486
  FFF1040C  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF10412  F444              btst    #4, [r4].b
  FFF10414  2172              bne.b   loc_FFF10486  ; XREF OUT: 0xFFF10486:loc_FFF10486
  FFF10416  05250C01          bsr.a   sub_FFF2103B  ; XREF OUT: 0xFFF2103B:sub_FFF2103B
  FFF1041A  6101              cmp     #0, r1
  FFF1041C  216A              bne.b   loc_FFF10486  ; XREF OUT: 0xFFF10486:loc_FFF10486
  FFF1041E  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF10424  F55732            btst    #7, 32h[r5].b
  FFF10427  2041              beq.b   loc_FFF10468  ; XREF OUT: 0xFFF10468:loc_FFF10468
  FFF10429  6671              mov.l   #7, r1
  FFF1042B  398B09            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF1042E  398B09            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF10431  39BD09            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF10434  6101              cmp     #0, r1
  FFF10436  2050              beq.b   loc_FFF10486  ; XREF OUT: 0xFFF10486:loc_FFF10486
  FFF10438  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF1043E  5A453E01          movu.b  13Eh[r4], r5
  FFF10442  6105              cmp     #0, r5
  FFF10444  2020              beq.b   loc_FFF10464  ; XREF OUT: 0xFFF10464:loc_FFF10464
  FFF10446  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF1044C  F457              btst    #7, [r5].b
  FFF1044E  FCDB52            scgeu.l r5
  FFF10451  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF10457  C74537            mov.b   r5, 37h[r4]
  FFF1045A  FB42C0D50000      mov.l   #byte_D5C0, r4  ; XREF OUT: 0x0000D5C0:byte_D5C0
  FFF10460  F84401            mov.b   #1, [r4]
  FFF10463  02                rts
loc_FFF10464:
  ; XREF IN: 0xFFF10444(Code_Near_Jump)
  FFF10464  04819A02          bra.a   sub_FFF39EE5  ; XREF OUT: 0xFFF39EE5:sub_FFF39EE5
loc_FFF10468:
  ; XREF IN: 0xFFF10427(Code_Near_Jump)
  FFF10468  66E1              mov.l   #0Eh, r1
  FFF1046A  394C09            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF1046D  394C09            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF10470  397E09            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF10473  6101              cmp     #0, r1
  FFF10475  2011              beq.b   loc_FFF10486  ; XREF OUT: 0xFFF10486:loc_FFF10486
  FFF10477  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF1047D  F457              btst    #7, [r5].b
  FFF1047F  FCDB12            scgeu.l r1
  FFF10482  04DCC603          bra.a   sub_FFF4CB5E  ; XREF OUT: 0xFFF4CB5E:sub_FFF4CB5E
loc_FFF10486:
  ; XREF IN: 0xFFF103FC(Code_Near_Jump), 0xFFF10401(Code_Near_Jump), 0xFFF1040A(Code_Near_Jump), 0xFFF10414(Code_Near_Jump), 0xFFF1041C(Code_Near_Jump), 0xFFF10436(Code_Near_Jump), 0xFFF10475(Code_Near_Jump)
  FFF10486  02                rts
