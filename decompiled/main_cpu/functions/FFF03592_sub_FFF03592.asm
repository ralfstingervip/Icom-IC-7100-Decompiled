; ============================================================================
; Function: sub_FFF03592
; Address:  0xFFF03592 - 0xFFF035B2 (size=32 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF24568 (sub_FFF24568) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF035B2 (sub_FFF035B2) [Code_Near_Call]
; ============================================================================

sub_FFF03592:
  ; XREF IN: 0xFFF7FA94(Data_Offset)
  FFF03592  05D60F02          bsr.a   sub_FFF24568  ; XREF OUT: 0xFFF24568:sub_FFF24568
  FFF03596  6101              cmp     #0, r1
  FFF03598  2014              beq.b   loc_FFF035AC  ; XREF OUT: 0xFFF035AC:loc_FFF035AC
  FFF0359A  FB22B235F0FF      mov.l   #sub_FFF035B2, r2  ; XREF OUT: 0xFFF035B2:sub_FFF035B2
  FFF035A0  6604              mov.l   #0, r4
  FFF035A2  754325            mov.l   #25h, r3 ; '%'
  FFF035A5  EF21              mov.l   r2, r1
  FFF035A7  05A9B601          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF035AB  0C                bra.s   loc_FFF035AF  ; XREF OUT: 0xFFF035AF:loc_FFF035AF
loc_FFF035AC:
  ; XREF IN: 0xFFF03598(Code_Near_Jump)
  FFF035AC  390600            bsr.w   sub_FFF035B2  ; XREF OUT: 0xFFF035B2:sub_FFF035B2
loc_FFF035AF:
  ; XREF IN: 0xFFF035AB(Code_Near_Jump)
  FFF035AF  66F1              mov.l   #0Fh, r1
  FFF035B1  02                rts
