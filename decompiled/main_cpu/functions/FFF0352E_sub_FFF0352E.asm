; ============================================================================
; Function: sub_FFF0352E
; Address:  0xFFF0352E - 0xFFF0354E (size=32 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF24568 (sub_FFF24568) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF0354E (sub_FFF0354E) [Code_Near_Call]
; ============================================================================

sub_FFF0352E:
  ; XREF IN: 0xFFF7FA7C(Data_Offset)
  FFF0352E  053A1002          bsr.a   sub_FFF24568  ; XREF OUT: 0xFFF24568:sub_FFF24568
  FFF03532  6101              cmp     #0, r1
  FFF03534  2014              beq.b   loc_FFF03548  ; XREF OUT: 0xFFF03548:loc_FFF03548
  FFF03536  FB224E35F0FF      mov.l   #sub_FFF0354E, r2  ; XREF OUT: 0xFFF0354E:sub_FFF0354E
  FFF0353C  6604              mov.l   #0, r4
  FFF0353E  754325            mov.l   #25h, r3 ; '%'
  FFF03541  EF21              mov.l   r2, r1
  FFF03543  050DB701          bsr.a   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF03547  0C                bra.s   loc_FFF0354B  ; XREF OUT: 0xFFF0354B:loc_FFF0354B
loc_FFF03548:
  ; XREF IN: 0xFFF03534(Code_Near_Jump)
  FFF03548  390600            bsr.w   sub_FFF0354E  ; XREF OUT: 0xFFF0354E:sub_FFF0354E
loc_FFF0354B:
  ; XREF IN: 0xFFF03547(Code_Near_Jump)
  FFF0354B  66F1              mov.l   #0Fh, r1
  FFF0354D  02                rts
