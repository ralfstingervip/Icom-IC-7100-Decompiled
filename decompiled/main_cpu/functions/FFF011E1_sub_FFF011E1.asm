; ============================================================================
; Function: sub_FFF011E1
; Address:  0xFFF011E1 - 0xFFF01224 (size=67 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF00E5E (sub_FFF00E04) [Code_Near_Call]
;   <- 0xFFF00E9D (sub_FFF00E04) [Code_Near_Call]
; ============================================================================

sub_FFF011E1:
  ; XREF IN: 0xFFF00E5E(Code_Near_Call), 0xFFF00E9D(Code_Near_Call)
  FFF011E1  5B11              movu.b  r1, r1
  FFF011E3  FBF208360100      mov.l   #byte_13608, r15  ; XREF OUT: 0x00013608:byte_13608
  FFF011E9  4B1F              add     r1, r15
  FFF011EB  CCF5              mov.b   [r15], r5
  FFF011ED  FB22C0340100      mov.l   #byte_134C0, r2  ; XREF OUT: 0x000134C0:byte_134C0
  FFF011F3  FE6123            mov.l   [r1, r2], r3
  FFF011F6  715401            add     #1, r5, r4
  FFF011F9  6C25              shll    #2, r5
  FFF011FB  C3F4              mov.b   r4, [r15]
  FFF011FD  4B53              add     r5, r3
  FFF011FF  EC32              mov.l   [r3], r2
  FFF01201  FB3206360100      mov.l   #byte_13606, r3  ; XREF OUT: 0x00013606:byte_13606
  FFF01207  4B13              add     r1, r3
  FFF01209  CC35              mov.b   [r3], r5
  FFF0120B  CF44              mov.b   r4, r4
  FFF0120D  6015              sub     #1, r5
  FFF0120F  C335              mov.b   r5, [r3]
  FFF01211  FB3205360100      mov.l   #byte_13605, r3  ; XREF OUT: 0x00013605:byte_13605
  FFF01217  FE4135            mov.b   [r1, r3], r5
  FFF0121A  4754              cmp     r5, r4
  FFF0121C  2905              blt.b   loc_FFF01221  ; XREF OUT: 0xFFF01221:loc_FFF01221
  FFF0121E  F8F400            mov.b   #0, [r15]
loc_FFF01221:
  ; XREF IN: 0xFFF0121C(Code_Near_Jump)
  FFF01221  EF21              mov.l   r2, r1
  FFF01223  02                rts
