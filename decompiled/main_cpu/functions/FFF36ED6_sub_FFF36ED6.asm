; ============================================================================
; Function: sub_FFF36ED6
; Address:  0xFFF36ED6 - 0xFFF36EEE (size=24 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6589C (sub_FFF65898) [Code_Near_Call]
;   <- 0xFFF676E3 (sub_FFF6760A) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF36ECD (sub_FFF36ECD) [Code_Near_Call]
;   -> 0xFFF10EC0 (sub_FFF10EC0) [Code_Near_Call]
; ============================================================================

sub_FFF36ED6:
  ; XREF IN: 0xFFF6589C(Code_Near_Call), 0xFFF676E3(Code_Near_Call)
  FFF36ED6  7EA6              push.l  r6
  FFF36ED8  39F5FF            bsr.w   sub_FFF36ECD  ; XREF OUT: 0xFFF36ECD:sub_FFF36ECD
  FFF36EDB  6616              mov.l   #1, r6
  FFF36EDD  6101              cmp     #0, r1
  FFF36EDF  1A                bne.s   loc_FFF36EE9  ; XREF OUT: 0xFFF36EE9:loc_FFF36EE9
  FFF36EE0  05E09FFD          bsr.a   sub_FFF10EC0  ; XREF OUT: 0xFFF10EC0:sub_FFF10EC0
  FFF36EE4  6101              cmp     #0, r1
  FFF36EE6  1B                bne.s   loc_FFF36EE9  ; XREF OUT: 0xFFF36EE9:loc_FFF36EE9
  FFF36EE7  6606              mov.l   #0, r6
loc_FFF36EE9:
  ; XREF IN: 0xFFF36EDF(Code_Near_Jump), 0xFFF36EE6(Code_Near_Jump)
  FFF36EE9  EF61              mov.l   r6, r1
  FFF36EEB  3F6601            rtsd    #4, r6-r6
