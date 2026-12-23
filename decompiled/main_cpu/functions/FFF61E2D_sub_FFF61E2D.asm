; ============================================================================
; Function: sub_FFF61E2D
; Address:  0xFFF61E2D - 0xFFF61E86 (size=89 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF63A5C (sub_FFF639A5) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF61E07 (sub_FFF61E07) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F087: 'fmt '
; ============================================================================

sub_FFF61E2D:
  ; XREF IN: 0xFFF63A5C(Code_Near_Call)
  FFF61E2D  7EA6              push.l  r6
  FFF61E2F  EF16              mov.l   r1, r6
  FFF61E31  FB2287F0F9FF      mov.l   #aFmt, r2; "fmt "  ; XREF OUT: 0xFFF9F087:aFmt
  FFF61E37  6653              mov.l   #5, r3
  FFF61E39  7F87              smovu
  FFF61E3B  6246              add     #4, r6
  FFF61E3D  754510            mov.l   #10h, r5
  FFF61E40  FD2065            mov.b   r5, [r6+]
  FFF61E43  6604              mov.l   #0, r4
  FFF61E45  FD2064            mov.b   r4, [r6+]
  FFF61E48  FD2064            mov.b   r4, [r6+]
  FFF61E4B  FD2064            mov.b   r4, [r6+]
  FFF61E4E  6615              mov.l   #1, r5
  FFF61E50  FD2065            mov.b   r5, [r6+]
  FFF61E53  FD2064            mov.b   r4, [r6+]
  FFF61E56  FD2065            mov.b   r5, [r6+]
  FFF61E59  FD2064            mov.b   r4, [r6+]
  FFF61E5C  FB2A401F          mov.l   #1F40h, r2
  FFF61E60  EF61              mov.l   r6, r1
  FFF61E62  6246              add     #4, r6
  FFF61E64  39A3FF            bsr.w   sub_FFF61E07  ; XREF OUT: 0xFFF61E07:sub_FFF61E07
  FFF61E67  FB2A803E          mov.l   #3E80h, r2
  FFF61E6B  EF61              mov.l   r6, r1
  FFF61E6D  399AFF            bsr.w   sub_FFF61E07  ; XREF OUT: 0xFFF61E07:sub_FFF61E07
  FFF61E70  6246              add     #4, r6
  FFF61E72  6625              mov.l   #2, r5
  FFF61E74  FD2065            mov.b   r5, [r6+]
  FFF61E77  6604              mov.l   #0, r4
  FFF61E79  FD2064            mov.b   r4, [r6+]
  FFF61E7C  F8690010          mov.w   #1000h, [r6]
  FFF61E80  754118            mov.l   #18h, r1
  FFF61E83  3F6601            rtsd    #4, r6-r6
