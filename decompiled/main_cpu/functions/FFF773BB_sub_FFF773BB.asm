; ============================================================================
; Function: sub_FFF773BB
; Address:  0xFFF773BB - 0xFFF773D6 (size=27 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF72D2A (sub_FFF72CBC) [Code_Near_Call]
;   <- 0xFFF72DEB (sub_FFF72CBC) [Code_Near_Call]
;   <- 0xFFF72EA5 (sub_FFF72E94) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF76EA5 (sub_FFF76EA5) [Code_Near_Call]
; ============================================================================

sub_FFF773BB:
  ; XREF IN: 0xFFF72D2A(Code_Near_Call), 0xFFF72DEB(Code_Near_Call), 0xFFF72EA5(Code_Near_Call)
  FFF773BB  7EA6              push.l  r6
  FFF773BD  EF16              mov.l   r1, r6
  FFF773BF  0A                bra.s   loc_FFF773C9  ; XREF OUT: 0xFFF773C9:loc_FFF773C9
loc_FFF773C0:
  ; XREF IN: 0xFFF773CD(Code_Near_Jump)
  FFF773C0  7894              bset    #9, r4
  FFF773C2  90E4              mov.w   r4, 4[r6]
  FFF773C4  EF61              mov.l   r6, r1
  FFF773C6  39DFFA            bsr.w   sub_FFF76EA5  ; XREF OUT: 0xFFF76EA5:sub_FFF76EA5
loc_FFF773C9:
  ; XREF IN: 0xFFF773BF(Code_Near_Jump)
  FFF773C9  B8E4              movu.w  4[r6], r4
  FFF773CB  7C84              btst    #8, r4
  FFF773CD  21F3              bne.b   loc_FFF773C0  ; XREF OUT: 0xFFF773C0:loc_FFF773C0
  FFF773CF  7884              bset    #8, r4
  FFF773D1  90E4              mov.w   r4, 4[r6]
  FFF773D3  3F6601            rtsd    #4, r6-r6
