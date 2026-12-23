; ============================================================================
; Function: sub_FFF1F829
; Address:  0xFFF1F829 - 0xFFF1F84C (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1F91C (sub_FFF1F914) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF37277 (sub_FFF37277) [Code_Near_Call]
; ============================================================================

sub_FFF1F829:
  ; XREF IN: 0xFFF1F91C(Code_Near_Call)
  FFF1F829  7EA6              push.l  r6
  FFF1F82B  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF1F831  5F11              movu.w  r1, r1
  FFF1F833  5C46              movu.w  [r4], r6
  FFF1F835  7701FFFF00        cmp     #0FFFFh, r1
  FFF1F83A  13                beq.s   loc_FFF1F83D  ; XREF OUT: 0xFFF1F83D:loc_FFF1F83D
  FFF1F83B  D341              mov.w   r1, [r4]
loc_FFF1F83D:
  ; XREF IN: 0xFFF1F83A(Code_Near_Jump)
  FFF1F83D  053A7A01          bsr.a   sub_FFF37277  ; XREF OUT: 0xFFF37277:sub_FFF37277
  FFF1F841  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF1F847  D346              mov.w   r6, [r4]
  FFF1F849  3F6601            rtsd    #4, r6-r6
