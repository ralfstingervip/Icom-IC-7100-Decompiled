; ============================================================================
; Function: sub_1180BE56
; Address:  0x1180BE56 - 0x1180BE6C (size=22 bytes, chunks=1)
; Callers (3):
;   <- 0x1180BE24 (sub_1180BBB0) [Code_Near_Jump]
;   <- 0x1180BE38 (sub_1180BBB0) [Code_Near_Jump]
;   <- 0x1180BE54 (sub_1180BBB0) [Code_Near_Jump]
; ============================================================================

sub_1180BE56:
  1180BE56  418E                      ADD     .L2    -4, B4, B4
loc_1180BE58:
  ; XREF IN: 0x1180BE38(Code_Near_Jump)
  1180BE58  670C                      SPLOOPD        1
  1180BE5A  6FDA              ||      MVC     .S2    B4, ILC
  1180BE5C  309090EF          .fphead p, l, W, BU, br, nosat, 1111100b
  1180BE60  3C0C                      LDW     .D1    *A4++(4), A3
  1180BE62  C791                      MV      .L2X   A3, B4
  1180BE64  66DC                      SPKERNEL        6,0
  1180BE66  C51C              ||      STW     .D2    B4, *B5++(4)
loc_1180BE68:
  ; XREF IN: 0x1180BE24(Code_Near_Jump), 0x1180BE54(Code_Near_Jump)
  1180BE68  62A38C00                  BNOP    .S2    B3, 5
