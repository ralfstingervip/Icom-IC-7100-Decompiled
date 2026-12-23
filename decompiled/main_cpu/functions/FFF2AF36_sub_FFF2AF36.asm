; ============================================================================
; Function: sub_FFF2AF36
; Address:  0xFFF2AF36 - 0xFFF2AF57 (size=33 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF0B17E (sub_FFF0B146) [Code_Near_Call]
;   <- 0xFFF1F77C (sub_FFF1F761) [Code_Near_Call]
;   <- 0xFFF1F7CC (sub_FFF1F7F5) [Code_Near_Call]
;   <- 0xFFF271BA (sub_FFF27052) [Code_Near_Call]
;   <- 0xFFF272F6 (sub_FFF27237) [Code_Near_Call]
;   <- 0xFFF2A836 (sub_FFF2A711) [Code_Near_Call]
;   <- 0xFFF2A855 (sub_FFF2A711) [Code_Near_Call]
;   <- 0xFFF2A8B3 (sub_FFF2A711) [Code_Near_Call]
;   <- 0xFFF2AF62 (sub_FFF2AF57) [Code_Near_Jump]
;   <- 0xFFF2B0C5 (sub_FFF2B094) [Code_Near_Call]
;   <- 0xFFF2B1D9 (sub_FFF2B1CD) [Code_Near_Call]
;   <- 0xFFF2D1E8 (sub_FFF2D1AC) [Code_Near_Call]
;   <- 0xFFF3B0BB (sub_FFF3B0A1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
; ============================================================================

sub_FFF2AF36:
  ; XREF IN: 0xFFF0B17E(Code_Near_Call), 0xFFF1F77C(Code_Near_Call), 0xFFF1F7CC(Code_Near_Call), 0xFFF271BA(Code_Near_Call), 0xFFF272F6(Code_Near_Call), 0xFFF2A836(Code_Near_Call), 0xFFF2A855(Code_Near_Call), 0xFFF2A8B3(Code_Near_Call), ... (+5)
  FFF2AF36  5B23              movu.b  r2, r3
  FFF2AF38  EF14              mov.l   r1, r4
  FFF2AF3A  755364            cmp     #64h, r3 ; 'd'
  FFF2AF3D  2904              blt.b   loc_FFF2AF41  ; XREF OUT: 0xFFF2AF41:loc_FFF2AF41
  FFF2AF3F  6604              mov.l   #0, r4
loc_FFF2AF41:
  ; XREF IN: 0xFFF2AF3D(Code_Near_Jump)
  FFF2AF41  5B45              movu.b  r4, r5
  FFF2AF43  63E5              mul     #0Eh, r5
  FFF2AF45  FB1282B90000      mov.l   #byte_B982, r1  ; XREF OUT: 0x0000B982:byte_B982
  FFF2AF4B  7132FF            add     #-1, r3, r2
  FFF2AF4E  4B51              add     r5, r1
  FFF2AF50  0539FBFE          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF2AF54  5B11              movu.b  r1, r1
  FFF2AF56  02                rts
