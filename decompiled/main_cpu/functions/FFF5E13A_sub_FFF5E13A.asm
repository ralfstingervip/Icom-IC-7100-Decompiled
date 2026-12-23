; ============================================================================
; Function: sub_FFF5E13A
; Address:  0xFFF5E13A - 0xFFF5E175 (size=59 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0DBAA (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E034 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E056 (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF0E15B (sub_FFF0C94B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E13A:
  ; XREF IN: 0xFFF0DBAA(Code_Near_Call), 0xFFF0E034(Code_Near_Call), 0xFFF0E056(Code_Near_Call), 0xFFF0E15B(Code_Near_Call)
  FFF5E13A  6E68              pushm   r6-r8
  FFF5E13C  EF37              mov.l   r3, r7
  FFF5E13E  FB3221160100      mov.l   #byte_11621, r3  ; XREF OUT: 0x00011621:byte_11621
  FFF5E144  EF26              mov.l   r2, r6
  FFF5E146  EF12              mov.l   r1, r2
  FFF5E148  F83423            mov.b   #23h, [r3] ; '#'
  FFF5E14B  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5E151  FB36FF            mov.l   #-1, r3
  FFF5E154  EF48              mov.l   r4, r8
  FFF5E156  7F87              smovu
  FFF5E158  FB52A4140000      mov.l   #byte_14A4, r5  ; XREF OUT: 0x000014A4:byte_14A4
  FFF5E15E  E356              mov.l   r6, [r5]
  FFF5E160  FB52A8140000      mov.l   #byte_14A8, r5  ; XREF OUT: 0x000014A8:byte_14A8
  FFF5E166  E357              mov.l   r7, [r5]
  FFF5E168  FB5254150000      mov.l   #byte_1554, r5  ; XREF OUT: 0x00001554:byte_1554
  FFF5E16E  E358              mov.l   r8, [r5]
  FFF5E170  6F68              popm    r6-r8
  FFF5E172  38F9F9            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
