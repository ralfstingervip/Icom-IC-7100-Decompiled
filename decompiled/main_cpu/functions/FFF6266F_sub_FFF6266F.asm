; ============================================================================
; Function: sub_FFF6266F
; Address:  0xFFF6266F - 0xFFF62688 (size=25 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF61B2F (sub_FFF61B27) [Code_Near_Call]
;   <- 0xFFF61B8A (sub_FFF61B27) [Code_Near_Call]
;   <- 0xFFF61BDD (sub_FFF61B27) [Code_Near_Call]
;   <- 0xFFF61C06 (sub_FFF61B27) [Code_Near_Call]
;   <- 0xFFF62690 (sub_FFF62688) [Code_Near_Call]
;   <- 0xFFF626B4 (sub_FFF62688) [Code_Near_Call]
;   <- 0xFFF626CA (sub_FFF62688) [Code_Near_Call]
;   <- 0xFFF6271C (sub_FFF626F8) [Code_Near_Call]
;   <- 0xFFF62791 (sub_FFF6276A) [Code_Near_Call]
;   <- 0xFFF637C5 (sub_FFF636E1) [Code_Near_Call]
;   <- 0xFFF637FF (sub_FFF636E1) [Code_Near_Call]
;   <- 0xFFF6382F (sub_FFF636E1) [Code_Near_Call]
;   <- 0xFFF64266 (sub_FFF641EA) [Code_Near_Call]
; ============================================================================

sub_FFF6266F:
  ; XREF IN: 0xFFF61B2F(Code_Near_Call), 0xFFF61B8A(Code_Near_Call), 0xFFF61BDD(Code_Near_Call), 0xFFF61C06(Code_Near_Call), 0xFFF62690(Code_Near_Call), 0xFFF626B4(Code_Near_Call), 0xFFF626CA(Code_Near_Call), 0xFFF6271C(Code_Near_Call), ... (+5)
  FFF6266F  EF13              mov.l   r1, r3
  FFF62671  FD3834            movu.b  [r3+], r4
  FFF62674  FD3835            movu.b  [r3+], r5
  FFF62677  6C85              shll    #8, r5
  FFF62679  4B54              add     r5, r4
  FFF6267B  5835              movu.b  [r3], r5
  FFF6267D  B039              movu.b  1[r3], r1
  FFF6267F  6D05              shll    #10h, r5
  FFF62681  4B54              add     r5, r4
  FFF62683  6D81              shll    #18h, r1
  FFF62685  4B41              add     r4, r1
  FFF62687  02                rts
