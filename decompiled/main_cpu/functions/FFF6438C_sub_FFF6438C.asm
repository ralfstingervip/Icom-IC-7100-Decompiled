; ============================================================================
; Function: sub_FFF6438C
; Address:  0xFFF6438C - 0xFFF643B8 (size=44 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF62A2E (sub_FFF628F9) [Code_Near_Call]
;   <- 0xFFF62AA0 (sub_FFF628F9) [Code_Near_Call]
;   <- 0xFFF62C53 (sub_FFF62B00) [Code_Near_Call]
;   <- 0xFFF62C94 (sub_FFF62B00) [Code_Near_Call]
;   <- 0xFFF62D18 (sub_FFF62B00) [Code_Near_Call]
;   <- 0xFFF63C54 (sub_FFF63BCD) [Code_Near_Call]
;   <- 0xFFF64978 (sub_FFF64968) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF61566 (sub_FFF61566) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Jump]
; ============================================================================

sub_FFF6438C:
  ; XREF IN: 0xFFF62A2E(Code_Near_Call), 0xFFF62AA0(Code_Near_Call), 0xFFF62C53(Code_Near_Call), 0xFFF62C94(Code_Near_Call), 0xFFF62D18(Code_Near_Call), 0xFFF63C54(Code_Near_Call), 0xFFF64978(Code_Near_Call)
  FFF6438C  6E68              pushm   r6-r8
  FFF6438E  EF17              mov.l   r1, r7
  FFF64390  FB12081A0000      mov.l   #byte_1A08, r1  ; XREF OUT: 0x00001A08:byte_1A08
  FFF64396  EF36              mov.l   r3, r6
  FFF64398  EF28              mov.l   r2, r8
  FFF6439A  05608AFF          bsr.a   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF6439E  FB42081A0000      mov.l   #byte_1A08, r4  ; XREF OUT: 0x00001A08:byte_1A08
  FFF643A4  A0CE              mov.l   r6, 0Ch[r4]
  FFF643A6  6602              mov.l   #0, r2
  FFF643A8  EF71              mov.l   r7, r1
  FFF643AA  EF83              mov.l   r8, r3
  FFF643AC  05BAD1FF          bsr.a   sub_FFF61566  ; XREF OUT: 0xFFF61566:sub_FFF61566
  FFF643B0  754246            mov.l   #46h, r2 ; 'F'
  FFF643B3  6F68              popm    r6-r8
  FFF643B5  3862E4            bra.w   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
