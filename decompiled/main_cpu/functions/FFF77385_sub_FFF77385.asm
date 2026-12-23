; ============================================================================
; Function: sub_FFF77385
; Address:  0xFFF77385 - 0xFFF773A0 (size=27 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF7227F (sub_FFF7220D) [Code_Near_Call]
;   <- 0xFFF7231E (sub_FFF7220D) [Code_Near_Call]
;   <- 0xFFF73501 (sub_FFF73486) [Code_Near_Call]
;   <- 0xFFF73A2F (sub_FFF738C0) [Code_Near_Call]
;   <- 0xFFF745F9 (sub_FFF745AD) [Code_Near_Call]
;   <- 0xFFF74850 (sub_FFF747FB) [Code_Near_Call]
;   <- 0xFFF74962 (sub_FFF748B9) [Code_Near_Call]
;   <- 0xFFF74AC0 (sub_FFF74A9C) [Code_Near_Call]
;   <- 0xFFF74B53 (sub_FFF74B29) [Code_Near_Call]
;   <- 0xFFF77ABD (sub_FFF77A28) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF76EA5 (sub_FFF76EA5) [Code_Near_Call]
; ============================================================================

sub_FFF77385:
  ; XREF IN: 0xFFF7227F(Code_Near_Call), 0xFFF7231E(Code_Near_Call), 0xFFF73501(Code_Near_Call), 0xFFF73A2F(Code_Near_Call), 0xFFF745F9(Code_Near_Call), 0xFFF74850(Code_Near_Call), 0xFFF74962(Code_Near_Call), 0xFFF74AC0(Code_Near_Call), ... (+2)
  FFF77385  7EA6              push.l  r6
  FFF77387  EC16              mov.l   [r1], r6
  FFF77389  0A                bra.s   loc_FFF77393  ; XREF OUT: 0xFFF77393:loc_FFF77393
loc_FFF7738A:
  ; XREF IN: 0xFFF77397(Code_Near_Jump)
  FFF7738A  78E4              bset    #0Eh, r4
  FFF7738C  9164              mov.w   r4, 8[r6]
  FFF7738E  EF61              mov.l   r6, r1
  FFF77390  3915FB            bsr.w   sub_FFF76EA5  ; XREF OUT: 0xFFF76EA5:sub_FFF76EA5
loc_FFF77393:
  ; XREF IN: 0xFFF77389(Code_Near_Jump)
  FFF77393  B964              movu.w  8[r6], r4
  FFF77395  7C94              btst    #9, r4
  FFF77397  21F3              bne.b   loc_FFF7738A  ; XREF OUT: 0xFFF7738A:loc_FFF7738A
  FFF77399  7894              bset    #9, r4
  FFF7739B  9164              mov.w   r4, 8[r6]
  FFF7739D  3F6601            rtsd    #4, r6-r6
