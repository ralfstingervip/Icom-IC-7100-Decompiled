; ============================================================================
; Function: sub_FFF59FB1
; Address:  0xFFF59FB1 - 0xFFF59FCD (size=28 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF1FFB3 (sub_FFF1FFB3) [Code_Near_Call]
;   <- 0xFFF30096 (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF4B365 (sub_FFF4B361) [Code_Near_Call]
;   <- 0xFFF4B46E (sub_FFF4B46E) [Code_Near_Call]
;   <- 0xFFF4B54C (sub_FFF4B548) [Code_Near_Call]
;   <- 0xFFF4D373 (sub_FFF4D373) [Code_Near_Jump]
;   <- 0xFFF4FC22 (sub_FFF4FE07) [Code_Near_Call]
;   <- 0xFFF59FD9 (sub_FFF59FCD) [Code_Near_Call]
;   <- 0xFFF5A1DA (sub_FFF5A1D4) [Code_Near_Call]
; ============================================================================

sub_FFF59FB1:
  ; XREF IN: 0xFFF1FFB3(Code_Near_Call), 0xFFF30096(Code_Near_Call), 0xFFF4B365(Code_Near_Call), 0xFFF4B46E(Code_Near_Call), 0xFFF4B54C(Code_Near_Call), 0xFFF4D373(Code_Near_Jump), 0xFFF4FC22(Code_Near_Call), 0xFFF59FD9(Code_Near_Call), ... (+1)
  FFF59FB1  6601              mov.l   #0, r1
  FFF59FB3  754332            mov.l   #32h, r3 ; '2'
  FFF59FB6  FB420CD00000      mov.l   #byte_D00C, r4  ; XREF OUT: 0x0000D00C:byte_D00C
loc_FFF59FBC:
  ; XREF IN: 0xFFF59FC8(Code_Near_Jump)
  FFF59FBC  5845              movu.b  [r4], r5
  FFF59FBE  7555FF            cmp     #-1, r5
  FFF59FC1  13                beq.s   loc_FFF59FC4  ; XREF OUT: 0xFFF59FC4:loc_FFF59FC4
  FFF59FC2  6211              add     #1, r1
loc_FFF59FC4:
  ; XREF IN: 0xFFF59FC1(Code_Near_Jump)
  FFF59FC4  6214              add     #1, r4
  FFF59FC6  6013              sub     #1, r3
  FFF59FC8  21F4              bne.b   loc_FFF59FBC  ; XREF OUT: 0xFFF59FBC:loc_FFF59FBC
  FFF59FCA  5B11              movu.b  r1, r1
  FFF59FCC  02                rts
