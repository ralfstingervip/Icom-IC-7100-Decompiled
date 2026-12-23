; ============================================================================
; Function: sub_FFF3FD54
; Address:  0xFFF3FD54 - 0xFFF3FD80 (size=44 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF2AA0D (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF2AA13 (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF2AA43 (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF3EA70 (sub_FFF3EA31) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
; ============================================================================

sub_FFF3FD54:
  ; XREF IN: 0xFFF2AA0D(Code_Near_Call), 0xFFF2AA13(Code_Near_Call), 0xFFF2AA43(Code_Near_Call), 0xFFF3EA70(Code_Near_Call)
  FFF3FD54  6E67              pushm   r6-r7
  FFF3FD56  5B17              movu.b  r1, r7
  FFF3FD58  EF75              mov.l   r7, r5
  FFF3FD5A  751524            mul     #24h, r5 ; '$'
  FFF3FD5D  FB62BFD30000      mov.l   #byte_D3BF, r6  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3FD63  4B56              add     r5, r6
  FFF3FD65  EC61              mov.l   [r6], r1
  FFF3FD67  62A6              add     #0Ah, r6
  FFF3FD69  396CF7            bsr.w   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF3FD6C  EF75              mov.l   r7, r5
  FFF3FD6E  EC64              mov.l   [r6], r4
  FFF3FD70  6335              mul     #3, r5
  FFF3FD72  FB32A3BD0000      mov.l   #byte_BDA3, r3  ; XREF OUT: 0x0000BDA3:byte_BDA3
  FFF3FD78  4B15              add     r1, r5
  FFF3FD7A  FE2534            mov.l   r4, [r5, r3]
  FFF3FD7D  3F6702            rtsd    #8, r6-r7
