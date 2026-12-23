; ============================================================================
; Function: sub_FFF42500
; Address:  0xFFF42500 - 0xFFF42566 (size=102 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4239D (sub_FFF42300) [Code_Near_Call]
;   <- 0xFFF42411 (sub_FFF423C3) [Code_Near_Call]
;   <- 0xFFF424FA (sub_FFF423C3) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0E601 (sub_FFF0E601) [Code_Near_Call]
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
; ============================================================================

sub_FFF42500:
  ; XREF IN: 0xFFF4239D(Code_Near_Call), 0xFFF42411(Code_Near_Call), 0xFFF424FA(Code_Near_Call)
  FFF42500  7EA6              push.l  r6
  FFF42502  6605              mov.l   #0, r5
  FFF42504  FB421DD90000      mov.l   #byte_D91D, r4  ; XREF OUT: 0x0000D91D:byte_D91D
  FFF4250A  FB62CFC00000      mov.l   #byte_C0CF, r6  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF42510  C345              mov.b   r5, [r4]
  FFF42512  FB421ED90000      mov.l   #byte_D91E, r4  ; XREF OUT: 0x0000D91E:byte_D91E
  FFF42518  596132            movu.b  32h[r6], r1
  FFF4251B  C345              mov.b   r5, [r4]
  FFF4251D  FB42C0D50000      mov.l   #byte_D5C0, r4  ; XREF OUT: 0x0000D5C0:byte_D5C0
  FFF42523  FB5224DA0000      mov.l   #byte_DA24, r5  ; XREF OUT: 0x0000DA24:byte_DA24
  FFF42529  F84400            mov.b   #0, [r4]
  FFF4252C  6431              and     #3, r1
  FFF4252E  3C5100            mov.b   #0, 1[r5]
  FFF42531  05D0C0FC          bsr.a   sub_FFF0E601  ; XREF OUT: 0xFFF0E601:sub_FFF0E601
  FFF42535  FB5202C10000      mov.l   #byte_C102, r5  ; XREF OUT: 0x0000C102:byte_C102
  FFF4253B  EF13              mov.l   r1, r3
  FFF4253D  5851              movu.b  [r5], r1
  FFF4253F  F56331            btst    #3, 31h[r6].b
  FFF42542  FCDB42            scgeu.l r4
  FFF42545  6602              mov.l   #0, r2
  FFF42547  051787FD          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF4254B  FB5202C10000      mov.l   #byte_C102, r5  ; XREF OUT: 0x0000C102:byte_C102
  FFF42551  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF42557  C351              mov.b   r1, [r5]
  FFF42559  5845              movu.b  [r4], r5
  FFF4255B  753570            or      #70h, r5 ; 'p'
  FFF4255E  C345              mov.b   r5, [r4]
  FFF42560  F16232            bset    #2, 32h[r6].b
  FFF42563  3F6601            rtsd    #4, r6-r6
