; ============================================================================
; Function: sub_FFF035C6
; Address:  0xFFF035C6 - 0xFFF035E6 (size=32 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF24568 (sub_FFF24568) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF035E6 (sub_FFF035E6) [Code_Near_Call]
; ============================================================================

sub_FFF035C6:
  ; XREF IN: 0xFFF7FA84(Data_Offset)
  FFF035C6  05A20F02          bsr.a   sub_FFF24568  ; XREF OUT: 0xFFF24568:sub_FFF24568
  FFF035CA  6101              cmp     #0, r1
  FFF035CC  2014              beq.b   loc_FFF035E0  ; XREF OUT: 0xFFF035E0:loc_FFF035E0
  FFF035CE  FB22E635F0FF      mov.l   #sub_FFF035E6, r2  ; XREF OUT: 0xFFF035E6:sub_FFF035E6
  FFF035D4  6604              mov.l   #0, r4
  FFF035D6  754325            mov.l   #25h, r3 ; '%'
  FFF035D9  EF21              mov.l   r2, r1
  FFF035DB  0575B601          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF035DF  0C                bra.s   loc_FFF035E3  ; XREF OUT: 0xFFF035E3:loc_FFF035E3
loc_FFF035E0:
  ; XREF IN: 0xFFF035CC(Code_Near_Jump)
  FFF035E0  390600            bsr.w   sub_FFF035E6  ; XREF OUT: 0xFFF035E6:sub_FFF035E6
loc_FFF035E3:
  ; XREF IN: 0xFFF035DF(Code_Near_Jump)
  FFF035E3  66F1              mov.l   #0Fh, r1
  FFF035E5  02                rts
