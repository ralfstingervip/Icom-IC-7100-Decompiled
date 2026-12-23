; ============================================================================
; Function: sub_FFF6B3F3
; Address:  0xFFF6B3F3 - 0xFFF6B42E (size=59 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF22CFC (sub_FFF22CFC) [Code_Near_Call]
;   <- 0xFFF22D37 (sub_FFF22D37) [Code_Near_Call]
;   <- 0xFFF22D73 (sub_FFF22D73) [Code_Near_Call]
;   <- 0xFFF22E50 (sub_FFF22E6C) [Code_Near_Call]
;   <- 0xFFF3C612 (sub_FFF3C603) [Code_Near_Call]
;   <- 0xFFF6ACC1 (sub_FFF6AC8C) [Code_Near_Call]
;   <- 0xFFF6ACE9 (sub_FFF6ACDE) [Code_Near_Jump]
;   <- 0xFFF6AD2A (sub_FFF6AD1F) [Code_Near_Jump]
;   <- 0xFFF6AD85 (sub_FFF6AD60) [Code_Near_Jump]
;   <- 0xFFF6ADD5 (sub_FFF6ADB0) [Code_Near_Jump]
;   <- 0xFFF6B017 (sub_FFF6AFB8) [Code_Near_Jump]
;   <- 0xFFF6B04C (sub_FFF6B01A) [Code_Near_Jump]
;   <- 0xFFF6B07A (sub_FFF6B062) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF6B387 (sub_FFF6B387) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Jump]
; ============================================================================

sub_FFF6B3F3:
  ; XREF IN: 0xFFF22CFC(Code_Near_Call), 0xFFF22D37(Code_Near_Call), 0xFFF22D73(Code_Near_Call), 0xFFF22E50(Code_Near_Call), 0xFFF3C612(Code_Near_Call), 0xFFF6ACC1(Code_Near_Call), 0xFFF6ACE9(Code_Near_Jump), 0xFFF6AD2A(Code_Near_Jump), ... (+5)
  FFF6B3F3  3994FF            bsr.w   sub_FFF6B387  ; XREF OUT: 0xFFF6B387:sub_FFF6B387
  FFF6B3F6  6101              cmp     #0, r1
  FFF6B3F8  2010              beq.b   loc_FFF6B408  ; XREF OUT: 0xFFF6B408:loc_FFF6B408
  FFF6B3FA  6111              cmp     #1, r1
  FFF6B3FC  2015              beq.b   loc_FFF6B411  ; XREF OUT: 0xFFF6B411:loc_FFF6B411
  FFF6B3FE  6131              cmp     #3, r1
  FFF6B400  201A              beq.b   loc_FFF6B41A  ; XREF OUT: 0xFFF6B41A:loc_FFF6B41A
  FFF6B402  6141              cmp     #4, r1
  FFF6B404  201E              beq.b   loc_FFF6B422  ; XREF OUT: 0xFFF6B422:loc_FFF6B422
  FFF6B406  2E27              bra.b   loc_FFF6B42D  ; XREF OUT: 0xFFF6B42D:loc_FFF6B42D
loc_FFF6B408:
  ; XREF IN: 0xFFF6B3F8(Code_Near_Jump)
  FFF6B408  6603              mov.l   #0, r3
  FFF6B40A  6612              mov.l   #1, r2
  FFF6B40C  754110            mov.l   #10h, r1
  FFF6B40F  2E1A              bra.b   loc_FFF6B429  ; XREF OUT: 0xFFF6B429:loc_FFF6B429
loc_FFF6B411:
  ; XREF IN: 0xFFF6B3FC(Code_Near_Jump)
  FFF6B411  6603              mov.l   #0, r3
  FFF6B413  6612              mov.l   #1, r2
  FFF6B415  754111            mov.l   #11h, r1
  FFF6B418  2E11              bra.b   loc_FFF6B429  ; XREF OUT: 0xFFF6B429:loc_FFF6B429
loc_FFF6B41A:
  ; XREF IN: 0xFFF6B400(Code_Near_Jump)
  FFF6B41A  6603              mov.l   #0, r3
  FFF6B41C  6612              mov.l   #1, r2
  FFF6B41E  754112            mov.l   #12h, r1
  FFF6B421  08                bra.s   loc_FFF6B429  ; XREF OUT: 0xFFF6B429:loc_FFF6B429
loc_FFF6B422:
  ; XREF IN: 0xFFF6B404(Code_Near_Jump)
  FFF6B422  6603              mov.l   #0, r3
  FFF6B424  6612              mov.l   #1, r2
  FFF6B426  75413E            mov.l   #3Eh, r1 ; '>'
loc_FFF6B429:
  ; XREF IN: 0xFFF6B40F(Code_Near_Jump), 0xFFF6B418(Code_Near_Jump), 0xFFF6B421(Code_Near_Jump)
  FFF6B429  04855BFA          bra.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF6B42D:
  ; XREF IN: 0xFFF6B406(Code_Near_Jump)
  FFF6B42D  02                rts
