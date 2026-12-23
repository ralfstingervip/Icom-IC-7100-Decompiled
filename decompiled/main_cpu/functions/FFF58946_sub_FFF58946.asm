; ============================================================================
; Function: sub_FFF58946
; Address:  0xFFF58946 - 0xFFF58960 (size=26 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF5898E (sub_FFF58960) [Code_Near_Call]
;   <- 0xFFF58A06 (sub_FFF589CC) [Code_Near_Call]
;   <- 0xFFF58A52 (sub_FFF58A22) [Code_Near_Call]
;   <- 0xFFF58A78 (sub_FFF58A22) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF58610 (sub_FFF58610) [Code_Near_Call]
; ============================================================================

sub_FFF58946:
  ; XREF IN: 0xFFF5898E(Code_Near_Call), 0xFFF58A06(Code_Near_Call), 0xFFF58A52(Code_Near_Call), 0xFFF58A78(Code_Near_Call)
  FFF58946  7EA6              push.l  r6
  FFF58948  EF16              mov.l   r1, r6
  FFF5894A  EF21              mov.l   r2, r1
  FFF5894C  5B32              movu.b  r3, r2
  FFF5894E  39C2FC            bsr.w   sub_FFF58610  ; XREF OUT: 0xFFF58610:sub_FFF58610
  FFF58951  7551FF            cmp     #-1, r1
  FFF58954  11                beq.s   loc_FFF5895D  ; XREF OUT: 0xFFF5895D:loc_FFF5895D
  FFF58955  3C6100            mov.b   #0, 1[r6]
  FFF58958  9069              mov.w   r1, 2[r6]
  FFF5895A  F86401            mov.b   #1, [r6]
loc_FFF5895D:
  ; XREF IN: 0xFFF58954(Code_Near_Jump)
  FFF5895D  3F6601            rtsd    #4, r6-r6
