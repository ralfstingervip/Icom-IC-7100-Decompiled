; ============================================================================
; Function: sub_FFF48109
; Address:  0xFFF48109 - 0xFFF48131 (size=40 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF47E47 (sub_FFF47E18) [Code_Near_Call]
;   <- 0xFFF47E77 (sub_FFF47E18) [Code_Near_Call]
;   <- 0xFFF47ED2 (sub_FFF47EA3) [Code_Near_Call]
;   <- 0xFFF47EE0 (sub_FFF47EA3) [Code_Near_Call]
;   <- 0xFFF47F59 (sub_FFF47F2A) [Code_Near_Call]
;   <- 0xFFF47F89 (sub_FFF47F2A) [Code_Near_Call]
;   <- 0xFFF47FC9 (sub_FFF47FB5) [Code_Near_Call]
;   <- 0xFFF47FD7 (sub_FFF47FB5) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF48627 (sub_FFF48627) [Code_Near_Call]
; ============================================================================

sub_FFF48109:
  ; XREF IN: 0xFFF47E47(Code_Near_Call), 0xFFF47E77(Code_Near_Call), 0xFFF47ED2(Code_Near_Call), 0xFFF47EE0(Code_Near_Call), 0xFFF47F59(Code_Near_Call), 0xFFF47F89(Code_Near_Call), 0xFFF47FC9(Code_Near_Call), 0xFFF47FD7(Code_Near_Call)
  FFF48109  6E68              pushm   r6-r8
  FFF4810B  5B22              movu.b  r2, r2
  FFF4810D  EF16              mov.l   r1, r6
  FFF4810F  EF38              mov.l   r3, r8
  FFF48111  391605            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF48114  6617              mov.l   #1, r7
  FFF48116  7551FF            cmp     #-1, r1
  FFF48119  2013              beq.b   loc_FFF4812C  ; XREF OUT: 0xFFF4812C:loc_FFF4812C
  FFF4811B  6211              add     #1, r1
  FFF4811D  4B16              add     r1, r6
  FFF4811F  5864              movu.b  [r6], r4
  FFF48121  75542C            cmp     #2Ch, r4 ; ','
  FFF48124  10                beq.s   loc_FFF4812C  ; XREF OUT: 0xFFF4812C:loc_FFF4812C
  FFF48125  5B85              movu.b  r8, r5
  FFF48127  4754              cmp     r5, r4
  FFF48129  13                beq.s   loc_FFF4812C  ; XREF OUT: 0xFFF4812C:loc_FFF4812C
  FFF4812A  6607              mov.l   #0, r7
loc_FFF4812C:
  ; XREF IN: 0xFFF48119(Code_Near_Jump), 0xFFF48124(Code_Near_Jump), 0xFFF48129(Code_Near_Jump)
  FFF4812C  EF71              mov.l   r7, r1
  FFF4812E  3F6803            rtsd    #0Ch, r6-r8
