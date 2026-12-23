; ============================================================================
; Function: sub_FFF2688F
; Address:  0xFFF2688F - 0xFFF268BA (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26846 (sub_FFF26811) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF10C0D (sub_FFF10C0D) [Code_Near_Call]
;   -> 0xFFF25349 (sub_FFF25349) [Code_Near_Jump]
; ============================================================================

sub_FFF2688F:
  ; XREF IN: 0xFFF26846(Code_Near_Call)
  FFF2688F  7EA6              push.l  r6
  FFF26891  FB6265B50000      mov.l   #byte_B565, r6  ; XREF OUT: 0x0000B565:byte_B565
  FFF26897  EF61              mov.l   r6, r1
  FFF26899  6643              mov.l   #4, r3
  FFF2689B  754220            mov.l   #20h, r2 ; ' '
  FFF2689E  7F88              sstr.b
  FFF268A0  056DA3FE          bsr.a   sub_FFF10C0D  ; XREF OUT: 0xFFF10C0D:sub_FFF10C0D
  FFF268A4  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF268AA  EF12              mov.l   r1, r2
  FFF268AC  F456              btst    #6, [r5].b
  FFF268AE  FCDB32            scgeu.l r3
  FFF268B1  6614              mov.l   #1, r4
  FFF268B3  EF61              mov.l   r6, r1
  FFF268B5  7EB6              pop     r6
  FFF268B7  3892EA            bra.w   sub_FFF25349  ; XREF OUT: 0xFFF25349:sub_FFF25349
