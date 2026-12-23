; ============================================================================
; Function: sub_FFF3FD80
; Address:  0xFFF3FD80 - 0xFFF3FDAC (size=44 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2AA9D (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF2AAA3 (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF2AAAF (sub_FFF2A9CC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
; ============================================================================

sub_FFF3FD80:
  ; XREF IN: 0xFFF2AA9D(Code_Near_Call), 0xFFF2AAA3(Code_Near_Call), 0xFFF2AAAF(Code_Near_Call)
  FFF3FD80  6E67              pushm   r6-r7
  FFF3FD82  5B17              movu.b  r1, r7
  FFF3FD84  EF75              mov.l   r7, r5
  FFF3FD86  751524            mul     #24h, r5 ; '$'
  FFF3FD89  FB620CD40000      mov.l   #byte_D40C, r6  ; XREF OUT: 0x0000D40C:byte_D40C
  FFF3FD8F  4B56              add     r5, r6
  FFF3FD91  EC61              mov.l   [r6], r1
  FFF3FD93  62A6              add     #0Ah, r6
  FFF3FD95  3940F7            bsr.w   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF3FD98  EF75              mov.l   r7, r5
  FFF3FD9A  EC64              mov.l   [r6], r4
  FFF3FD9C  6335              mul     #3, r5
  FFF3FD9E  FB32BBBD0000      mov.l   #byte_BDBB, r3  ; XREF OUT: 0x0000BDBB:byte_BDBB
  FFF3FDA4  4B15              add     r1, r5
  FFF3FDA6  FE2534            mov.l   r4, [r5, r3]
  FFF3FDA9  3F6702            rtsd    #8, r6-r7
