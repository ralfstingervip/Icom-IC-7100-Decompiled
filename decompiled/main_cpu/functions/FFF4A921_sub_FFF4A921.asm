; ============================================================================
; Function: sub_FFF4A921
; Address:  0xFFF4A921 - 0xFFF4A938 (size=23 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF47CE0 (sub_FFF47C26) [Code_Near_Call]
;   <- 0xFFF48F20 (sub_FFF48EDC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4A8A1 (sub_FFF4A8A1) [Code_Near_Call]
; ============================================================================

sub_FFF4A921:
  ; XREF IN: 0xFFF47CE0(Code_Near_Call), 0xFFF48F20(Code_Near_Call)
  FFF4A921  7EA6              push.l  r6
  FFF4A923  6606              mov.l   #0, r6
  FFF4A925  6101              cmp     #0, r1
  FFF4A927  2806              bge.b   loc_FFF4A92D  ; XREF OUT: 0xFFF4A92D:loc_FFF4A92D
  FFF4A929  7E11              neg     r1
  FFF4A92B  6616              mov.l   #1, r6
loc_FFF4A92D:
  ; XREF IN: 0xFFF4A927(Code_Near_Jump)
  FFF4A92D  3974FF            bsr.w   sub_FFF4A8A1  ; XREF OUT: 0xFFF4A8A1:sub_FFF4A8A1
  FFF4A930  6106              cmp     #0, r6
  FFF4A932  13                beq.s   loc_FFF4A935  ; XREF OUT: 0xFFF4A935:loc_FFF4A935
  FFF4A933  7E11              neg     r1
loc_FFF4A935:
  ; XREF IN: 0xFFF4A932(Code_Near_Jump)
  FFF4A935  3F6601            rtsd    #4, r6-r6
