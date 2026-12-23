; ============================================================================
; Function: sub_FFF2800A
; Address:  0xFFF2800A - 0xFFF28039 (size=47 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF11B91 (sub_FFF11B43) [Code_Near_Call]
;   <- 0xFFF11D23 (sub_FFF11C5D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9E91C: '    '
; ============================================================================

sub_FFF2800A:
  ; XREF IN: 0xFFF11B91(Code_Near_Call), 0xFFF11D23(Code_Near_Call)
  FFF2800A  6E68              pushm   r6-r8
  FFF2800C  EF36              mov.l   r3, r6
  FFF2800E  6683              mov.l   #8, r3
  FFF28010  EF28              mov.l   r2, r8
  FFF28012  EF17              mov.l   r1, r7
  FFF28014  7F8F              smovf
  FFF28016  5B66              movu.b  r6, r6
  FFF28018  6106              cmp     #0, r6
  FFF2801A  2114              bne.b   loc_FFF2802E  ; XREF OUT: 0xFFF2802E:loc_FFF2802E
  FFF2801C  FB221CE9F9FF      mov.l   #asc_FFF9E91C, r2; "    "  ; XREF OUT: 0xFFF9E91C:asc_FFF9E91C
  FFF28022  718108            add     #8, r8, r1
  FFF28025  6643              mov.l   #4, r3
  FFF28027  05D43505          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2802B  6101              cmp     #0, r1
  FFF2802D  11                beq.s   loc_FFF28036  ; XREF OUT: 0xFFF28036:loc_FFF28036
loc_FFF2802E:
  ; XREF IN: 0xFFF2801A(Code_Near_Jump)
  FFF2802E  3C782F            mov.b   #2Fh, 8[r7] ; '/'
  FFF28031  6297              add     #9, r7
  FFF28033  E18702            mov.l   8[r8], [r7]
loc_FFF28036:
  ; XREF IN: 0xFFF2802D(Code_Near_Jump)
  FFF28036  3F6803            rtsd    #0Ch, r6-r8
