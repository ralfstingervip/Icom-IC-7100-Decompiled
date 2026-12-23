; ============================================================================
; Function: sub_FFF589CC
; Address:  0xFFF589CC - 0xFFF58A22 (size=86 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF57E02 (sub_FFF57D52) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF58922 (sub_FFF58922) [Code_Near_Call]
;   -> 0xFFF58946 (sub_FFF58946) [Code_Near_Call]
;   -> 0xFFF58904 (sub_FFF58904) [Code_Near_Call]
; ============================================================================

sub_FFF589CC:
  ; XREF IN: 0xFFF57E02(Code_Near_Call)
  FFF589CC  FB424A430000      mov.l   #byte_434A, r4  ; XREF OUT: 0x0000434A:byte_434A
  FFF589D2  5B11              movu.b  r1, r1
  FFF589D4  3C4C00            mov.b   #0, 0Ch[r4]
  FFF589D7  6101              cmp     #0, r1
  FFF589D9  2010              beq.b   loc_FFF589E9  ; XREF OUT: 0xFFF589E9:loc_FFF589E9
  FFF589DB  6111              cmp     #1, r1
  FFF589DD  2016              beq.b   loc_FFF589F3  ; XREF OUT: 0xFFF589F3:loc_FFF589F3
  FFF589DF  6121              cmp     #2, r1
  FFF589E1  201D              beq.b   loc_FFF589FE  ; XREF OUT: 0xFFF589FE:loc_FFF589FE
  FFF589E3  6131              cmp     #3, r1
  FFF589E5  2025              beq.b   loc_FFF58A0A  ; XREF OUT: 0xFFF58A0A:loc_FFF58A0A
  FFF589E7  2E2C              bra.b   loc_FFF58A13  ; XREF OUT: 0xFFF58A13:loc_FFF58A13
loc_FFF589E9:
  ; XREF IN: 0xFFF589D9(Code_Near_Jump)
  FFF589E9  FB1256430000      mov.l   #byte_4356, r1  ; XREF OUT: 0x00004356:byte_4356
  FFF589EF  6603              mov.l   #0, r3
  FFF589F1  2E15              bra.b   loc_FFF58A06  ; XREF OUT: 0xFFF58A06:loc_FFF58A06
loc_FFF589F3:
  ; XREF IN: 0xFFF589DD(Code_Near_Jump)
  FFF589F3  FB1256430000      mov.l   #byte_4356, r1  ; XREF OUT: 0x00004356:byte_4356
  FFF589F9  3929FF            bsr.w   sub_FFF58922  ; XREF OUT: 0xFFF58922:sub_FFF58922
  FFF589FC  2E17              bra.b   loc_FFF58A13  ; XREF OUT: 0xFFF58A13:loc_FFF58A13
loc_FFF589FE:
  ; XREF IN: 0xFFF589E1(Code_Near_Jump)
  FFF589FE  FB1256430000      mov.l   #byte_4356, r1  ; XREF OUT: 0x00004356:byte_4356
  FFF58A04  6613              mov.l   #1, r3
loc_FFF58A06:
  ; XREF IN: 0xFFF589F1(Code_Near_Jump)
  FFF58A06  3940FF            bsr.w   sub_FFF58946  ; XREF OUT: 0xFFF58946:sub_FFF58946
  FFF58A09  0A                bra.s   loc_FFF58A13  ; XREF OUT: 0xFFF58A13:loc_FFF58A13
loc_FFF58A0A:
  ; XREF IN: 0xFFF589E5(Code_Near_Jump)
  FFF58A0A  FB1256430000      mov.l   #byte_4356, r1  ; XREF OUT: 0x00004356:byte_4356
  FFF58A10  39F4FE            bsr.w   sub_FFF58904  ; XREF OUT: 0xFFF58904:sub_FFF58904
loc_FFF58A13:
  ; XREF IN: 0xFFF589E7(Code_Near_Jump), 0xFFF589FC(Code_Near_Jump), 0xFFF58A09(Code_Near_Jump)
  FFF58A13  FB424A430000      mov.l   #byte_434A, r4  ; XREF OUT: 0x0000434A:byte_434A
  FFF58A19  B345              movu.b  0Ch[r4], r5
  FFF58A1B  6105              cmp     #0, r5
  FFF58A1D  1C                bne.s   loc_FFF58A21  ; XREF OUT: 0xFFF58A21:loc_FFF58A21
  FFF58A1E  3C4C03            mov.b   #3, 0Ch[r4]
loc_FFF58A21:
  ; XREF IN: 0xFFF58A1D(Code_Near_Jump)
  FFF58A21  02                rts
