; ============================================================================
; Function: sub_FFF0E6FF
; Address:  0xFFF0E6FF - 0xFFF0E754 (size=85 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C81A (sub_FFF1C774) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
; ============================================================================

sub_FFF0E6FF:
  ; XREF IN: 0xFFF1C81A(Code_Near_Call)
  FFF0E6FF  6E6A              pushm   r6-r10
  FFF0E701  FB32CFC00000      mov.l   #byte_C0CF, r3  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF0E707  F13E40            bclr    #6, 40h[r3].b
  FFF0E70A  593540            movu.b  40h[r3], r5
  FFF0E70D  5B11              movu.b  r1, r1
  FFF0E70F  7625C300          and     #0C3h, r5
  FFF0E713  7825              bset    #2, r5
  FFF0E715  F9343F08          mov.b   #8, 3Fh[r3]
  FFF0E719  C73540            mov.b   r5, 40h[r3]
  FFF0E71C  6101              cmp     #0, r1
  FFF0E71E  2133              bne.b   loc_FFF0E751  ; XREF OUT: 0xFFF0E751:loc_FFF0E751
  FFF0E720  6609              mov.l   #0, r9
  FFF0E722  EF98              mov.l   r9, r8
  FFF0E724  668A              mov.l   #8, r10
loc_FFF0E726:
  ; XREF IN: 0xFFF0E74F(Code_Near_Jump)
  FFF0E726  FB628ED10000      mov.l   #byte_D18E, r6  ; XREF OUT: 0x0000D18E:byte_D18E
  FFF0E72C  4B86              add     r8, r6
  FFF0E72E  FB72F4DDF7FF      mov.l   #byte_FFF7DDF4, r7; BE32 data -> 0xFFF9DCD4  ; XREF OUT: 0xFFF7DDF4:byte_FFF7DDF4
  FFF0E734  754346            mov.l   #46h, r3 ; 'F'
  FFF0E737  754220            mov.l   #20h, r2 ; ' '
  FFF0E73A  EF61              mov.l   r6, r1
  FFF0E73C  4B97              add     r9, r7
  FFF0E73E  7F88              sstr.b
  FFF0E740  EF61              mov.l   r6, r1
  FFF0E742  EC72              mov.l   [r7], r2
  FFF0E744  718846            add     #46h, r8, r8 ; 'F'
  FFF0E747  05C0C300          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF0E74B  6249              add     #4, r9
  FFF0E74D  601A              sub     #1, r10
  FFF0E74F  21D7              bne.b   loc_FFF0E726  ; XREF OUT: 0xFFF0E726:loc_FFF0E726
loc_FFF0E751:
  ; XREF IN: 0xFFF0E71E(Code_Near_Jump)
  FFF0E751  3F6A05            rtsd    #14h, r6-r10
