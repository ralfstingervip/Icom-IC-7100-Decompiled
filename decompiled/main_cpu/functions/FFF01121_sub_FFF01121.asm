; ============================================================================
; Function: sub_FFF01121
; Address:  0xFFF01121 - 0xFFF01136 (size=21 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF009C5 (sub_FFF0097A) [Code_Near_Call]
;   <- 0xFFF00DE1 (sub_FFF00DCC) [Code_Near_Call]
; ============================================================================

sub_FFF01121:
  ; XREF IN: 0xFFF009C5(Code_Near_Call), 0xFFF00DE1(Code_Near_Call)
  FFF01121  FB42C8350100      mov.l   #byte_135C8, r4  ; XREF OUT: 0x000135C8:byte_135C8
  FFF01127  5B11              movu.b  r1, r1
  FFF01129  4B14              add     r1, r4
  FFF0112B  5845              movu.b  [r4], r5
  FFF0112D  7555FF            cmp     #-1, r5
  FFF01130  15                beq.s   loc_FFF01135  ; XREF OUT: 0xFFF01135:loc_FFF01135
  FFF01131  6215              add     #1, r5
  FFF01133  C345              mov.b   r5, [r4]
loc_FFF01135:
  ; XREF IN: 0xFFF01130(Code_Near_Jump)
  FFF01135  02                rts
