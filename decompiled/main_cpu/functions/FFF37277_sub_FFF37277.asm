; ============================================================================
; Function: sub_FFF37277
; Address:  0xFFF37277 - 0xFFF37293 (size=28 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1F83D (sub_FFF1F829) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF37194 (sub_FFF37194) [Code_Near_Call]
;   -> 0xFFF37248 (sub_FFF37248) [Code_Near_Call]
; ============================================================================

sub_FFF37277:
  ; XREF IN: 0xFFF1F83D(Code_Near_Call)
  FFF37277  7EA6              push.l  r6
  FFF37279  391BFF            bsr.w   sub_FFF37194  ; XREF OUT: 0xFFF37194:sub_FFF37194
  FFF3727C  6606              mov.l   #0, r6
  FFF3727E  6101              cmp     #0, r1
  FFF37280  200E              beq.b   loc_FFF3728E  ; XREF OUT: 0xFFF3728E:loc_FFF3728E
  FFF37282  7551FF            cmp     #-1, r1
  FFF37285  17                beq.s   loc_FFF3728C  ; XREF OUT: 0xFFF3728C:loc_FFF3728C
  FFF37286  39C2FF            bsr.w   sub_FFF37248  ; XREF OUT: 0xFFF37248:sub_FFF37248
  FFF37289  6101              cmp     #0, r1
  FFF3728B  13                beq.s   loc_FFF3728E  ; XREF OUT: 0xFFF3728E:loc_FFF3728E
loc_FFF3728C:
  ; XREF IN: 0xFFF37285(Code_Near_Jump)
  FFF3728C  6616              mov.l   #1, r6
loc_FFF3728E:
  ; XREF IN: 0xFFF37280(Code_Near_Jump), 0xFFF3728B(Code_Near_Jump)
  FFF3728E  EF61              mov.l   r6, r1
  FFF37290  3F6601            rtsd    #4, r6-r6
