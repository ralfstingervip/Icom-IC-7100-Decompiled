; ============================================================================
; Function: sub_FFF56ED0
; Address:  0xFFF56ED0 - 0xFFF56EFB (size=43 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF4FC85 (sub_FFF4FE07) [Code_Near_Call]
;   <- 0xFFF568B1 (sub_FFF5683D) [Code_Near_Call]
;   <- 0xFFF569FC (sub_FFF569C3) [Code_Near_Call]
;   <- 0xFFF56A7D (sub_FFF56A9E) [Code_Near_Call]
;   <- 0xFFF56B0F (sub_FFF56AAE) [Code_Near_Call]
;   <- 0xFFF56B5A (sub_FFF56AAE) [Code_Near_Call]
;   <- 0xFFF56BC6 (sub_FFF56BA0) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1B259 (sub_FFF1B259) [Code_Near_Call]
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Jump]
; ============================================================================

sub_FFF56ED0:
  ; XREF IN: 0xFFF4FC85(Code_Near_Call), 0xFFF568B1(Code_Near_Call), 0xFFF569FC(Code_Near_Call), 0xFFF56A7D(Code_Near_Call), 0xFFF56B0F(Code_Near_Call), 0xFFF56B5A(Code_Near_Call), 0xFFF56BC6(Code_Near_Call)
  FFF56ED0  7EA6              push.l  r6
  FFF56ED2  EF23              mov.l   r2, r3
  FFF56ED4  EF16              mov.l   r1, r6
  FFF56ED6  FB12C9F60000      mov.l   #byte_F6C9, r1  ; XREF OUT: 0x0000F6C9:byte_F6C9
  FFF56EDC  754232            mov.l   #32h, r2 ; '2'
  FFF56EDF  5B33              movu.b  r3, r3
  FFF56EE1  057843FC          bsr.a   sub_FFF1B259  ; XREF OUT: 0xFFF1B259:sub_FFF1B259
  FFF56EE5  6011              sub     #1, r1
  FFF56EE7  5B15              movu.b  r1, r5
  FFF56EE9  FB22A1F20000      mov.l   #byte_F2A1, r2  ; XREF OUT: 0x0000F2A1:byte_F2A1
  FFF56EEF  6375              mul     #7, r5
  FFF56EF1  4B52              add     r5, r2
  FFF56EF3  EF61              mov.l   r6, r1
  FFF56EF5  7EB6              pop     r6
  FFF56EF7  04760C00          bra.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
