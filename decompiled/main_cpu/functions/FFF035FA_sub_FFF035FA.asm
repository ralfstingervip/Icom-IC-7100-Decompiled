; ============================================================================
; Function: sub_FFF035FA
; Address:  0xFFF035FA - 0xFFF0361A (size=32 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF24568 (sub_FFF24568) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF0361A (sub_FFF0361A) [Code_Near_Call]
; ============================================================================

sub_FFF035FA:
  ; XREF IN: 0xFFF7FA8C(Data_Offset)
  FFF035FA  056E0F02          bsr.a   sub_FFF24568  ; XREF OUT: 0xFFF24568:sub_FFF24568
  FFF035FE  6101              cmp     #0, r1
  FFF03600  2014              beq.b   loc_FFF03614  ; XREF OUT: 0xFFF03614:loc_FFF03614
  FFF03602  FB221A36F0FF      mov.l   #sub_FFF0361A, r2  ; XREF OUT: 0xFFF0361A:sub_FFF0361A
  FFF03608  6604              mov.l   #0, r4
  FFF0360A  754325            mov.l   #25h, r3 ; '%'
  FFF0360D  EF21              mov.l   r2, r1
  FFF0360F  0541B601          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF03613  0C                bra.s   loc_FFF03617  ; XREF OUT: 0xFFF03617:loc_FFF03617
loc_FFF03614:
  ; XREF IN: 0xFFF03600(Code_Near_Jump)
  FFF03614  390600            bsr.w   sub_FFF0361A  ; XREF OUT: 0xFFF0361A:sub_FFF0361A
loc_FFF03617:
  ; XREF IN: 0xFFF03613(Code_Near_Jump)
  FFF03617  66F1              mov.l   #0Fh, r1
  FFF03619  02                rts
