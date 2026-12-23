; ============================================================================
; Function: sub_FFF20532
; Address:  0xFFF20532 - 0xFFF20567 (size=53 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF09A7B (sub_FFF099E7) [Code_Near_Call]
;   <- 0xFFF20861 (sub_FFF2076D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E487 (sub_FFF0E487) [Code_Near_Call]
; ============================================================================

sub_FFF20532:
  ; XREF IN: 0xFFF09A7B(Code_Near_Call), 0xFFF20861(Code_Near_Call)
  FFF20532  7EA6              push.l  r6
  FFF20534  FB32E7D50000      mov.l   #byte_D5E7, r3  ; XREF OUT: 0x0000D5E7:byte_D5E7
  FFF2053A  5835              movu.b  [r3], r5
  FFF2053C  FB42D473F8FF      mov.l   #unk_FFF873D4, r4  ; XREF OUT: 0xFFF873D4:unk_FFF873D4
  FFF20542  6C45              shll    #4, r5
  FFF20544  FEC545            movu.b  [r5, r4], r5
  FFF20547  FB62CFC00000      mov.l   #byte_C0CF, r6  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2054D  6C35              shll    #3, r5
  FFF2054F  5B11              movu.b  r1, r1
  FFF20551  5B22              movu.b  r2, r2
  FFF20553  4B56              add     r5, r6
  FFF20555  0532DFFE          bsr.a   sub_FFF0E487  ; XREF OUT: 0xFFF0E487:sub_FFF0E487
  FFF20559  4B16              add     r1, r6
  FFF2055B  596146            movu.b  46h[r6], r1
  FFF2055E  FD745102          min     #2, r1
  FFF20562  5B11              movu.b  r1, r1
  FFF20564  3F6601            rtsd    #4, r6-r6
