; ============================================================================
; Function: sub_FFF5C64A
; Address:  0xFFF5C64A - 0xFFF5C672 (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4938A (sub_FFF46DA1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Jump]
; ============================================================================

sub_FFF5C64A:
  ; XREF IN: 0xFFF4938A(Code_Near_Call)
  FFF5C64A  6E67              pushm   r6-r7
  FFF5C64C  EF16              mov.l   r1, r6
  FFF5C64E  EF27              mov.l   r2, r7
  FFF5C650  05A796FD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF5C654  FB1227150100      mov.l   #byte_11527, r1  ; XREF OUT: 0x00011527:byte_11527
  FFF5C65A  6693              mov.l   #9, r3
  FFF5C65C  EF62              mov.l   r6, r2
  FFF5C65E  7F8F              smovf
  FFF5C660  FB1230150100      mov.l   #byte_11530, r1  ; XREF OUT: 0x00011530:byte_11530
  FFF5C666  66A3              mov.l   #0Ah, r3
  FFF5C668  EF72              mov.l   r7, r2
  FFF5C66A  7F8F              smovf
  FFF5C66C  6F67              popm    r6-r7
  FFF5C66E  04A696FD          bra.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
