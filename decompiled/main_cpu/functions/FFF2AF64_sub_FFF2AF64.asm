; ============================================================================
; Function: sub_FFF2AF64
; Address:  0xFFF2AF64 - 0xFFF2AF85 (size=33 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0B1A2 (sub_FFF0B146) [Code_Near_Call]
;   <- 0xFFF2A8CA (sub_FFF2A711) [Code_Near_Call]
;   <- 0xFFF2AF90 (sub_FFF2AF85) [Code_Near_Jump]
;   <- 0xFFF2D1F2 (sub_FFF2D1AC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
; ============================================================================

sub_FFF2AF64:
  ; XREF IN: 0xFFF0B1A2(Code_Near_Call), 0xFFF2A8CA(Code_Near_Call), 0xFFF2AF90(Code_Near_Jump), 0xFFF2D1F2(Code_Near_Call)
  FFF2AF64  5B23              movu.b  r2, r3
  FFF2AF66  EF14              mov.l   r1, r4
  FFF2AF68  755364            cmp     #64h, r3 ; 'd'
  FFF2AF6B  2904              blt.b   loc_FFF2AF6F  ; XREF OUT: 0xFFF2AF6F:loc_FFF2AF6F
  FFF2AF6D  6604              mov.l   #0, r4
loc_FFF2AF6F:
  ; XREF IN: 0xFFF2AF6B(Code_Near_Jump)
  FFF2AF6F  5B45              movu.b  r4, r5
  FFF2AF71  63E5              mul     #0Eh, r5
  FFF2AF73  FB12C8B90000      mov.l   #byte_B9C8, r1  ; XREF OUT: 0x0000B9C8:byte_B9C8
  FFF2AF79  7132FF            add     #-1, r3, r2
  FFF2AF7C  4B51              add     r5, r1
  FFF2AF7E  050BFBFE          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
  FFF2AF82  5B11              movu.b  r1, r1
  FFF2AF84  02                rts
