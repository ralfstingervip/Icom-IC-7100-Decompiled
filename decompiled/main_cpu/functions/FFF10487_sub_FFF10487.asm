; ============================================================================
; Function: sub_FFF10487
; Address:  0xFFF10487 - 0xFFF104E2 (size=91 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F74F (sub_FFF0F487) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF2103B (sub_FFF2103B) [Code_Near_Call]
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF39EE5 (sub_FFF39EE5) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF10487:
  ; XREF IN: 0xFFF0F74F(Code_Near_Call)
  FFF10487  7EA6              push.l  r6
  FFF10489  FB62CFC00000      mov.l   #byte_C0CF, r6  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1048F  F464              btst    #4, [r6].b
  FFF10491  214E              bne.b   loc_FFF104DF  ; XREF OUT: 0xFFF104DF:loc_FFF104DF
  FFF10493  05A80B01          bsr.a   sub_FFF2103B  ; XREF OUT: 0xFFF2103B:sub_FFF2103B
  FFF10497  6101              cmp     #0, r1
  FFF10499  2146              bne.b   loc_FFF104DF  ; XREF OUT: 0xFFF104DF:loc_FFF104DF
  FFF1049B  F56732            btst    #7, 32h[r6].b
  FFF1049E  203E              beq.b   loc_FFF104DC  ; XREF OUT: 0xFFF104DC:loc_FFF104DC
  FFF104A0  6671              mov.l   #7, r1
  FFF104A2  391409            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF104A5  391409            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF104A8  394609            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF104AB  6101              cmp     #0, r1
  FFF104AD  2032              beq.b   loc_FFF104DF  ; XREF OUT: 0xFFF104DF:loc_FFF104DF
  FFF104AF  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF104B5  5A453E01          movu.b  13Eh[r4], r5
  FFF104B9  6105              cmp     #0, r5
  FFF104BB  201A              beq.b   loc_FFF104D5  ; XREF OUT: 0xFFF104D5:loc_FFF104D5
  FFF104BD  FB425D8D0000      mov.l   #byte_8D5D, r4  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF104C3  F447              btst    #7, [r4].b
  FFF104C5  FCF16231          bmgeu   #4, 31h[r6].b
  FFF104C9  FB42C0D50000      mov.l   #byte_D5C0, r4  ; XREF OUT: 0x0000D5C0:byte_D5C0
  FFF104CF  F84401            mov.b   #1, [r4]
  FFF104D2  3F6601            rtsd    #4, r6-r6
loc_FFF104D5:
  ; XREF IN: 0xFFF104BB(Code_Near_Jump)
  FFF104D5  05109A02          bsr.a   sub_FFF39EE5  ; XREF OUT: 0xFFF39EE5:sub_FFF39EE5
  FFF104D9  3F6601            rtsd    #4, r6-r6
loc_FFF104DC:
  ; XREF IN: 0xFFF1049E(Code_Near_Jump)
  FFF104DC  3909EF            bsr.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF104DF:
  ; XREF IN: 0xFFF10491(Code_Near_Jump), 0xFFF10499(Code_Near_Jump), 0xFFF104AD(Code_Near_Jump)
  FFF104DF  3F6601            rtsd    #4, r6-r6
