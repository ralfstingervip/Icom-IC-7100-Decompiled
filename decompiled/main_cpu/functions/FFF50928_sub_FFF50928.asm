; ============================================================================
; Function: sub_FFF50928
; Address:  0xFFF50928 - 0xFFF50945 (size=29 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF59383 (sub_FFF5934D) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0E540 (sub_FFF0E540) [Code_Near_Call]
;   -> 0xFFF591FD (sub_FFF591FD) [Code_Near_Call]
; ============================================================================

sub_FFF50928:
  ; XREF IN: 0xFFF59383(Code_Near_Call)
  FFF50928  6E67              pushm   r6-r7
  FFF5092A  EF17              mov.l   r1, r7
  FFF5092C  0514DCFB          bsr.a   sub_FFF0E540  ; XREF OUT: 0xFFF0E540:sub_FFF0E540
  FFF50930  6606              mov.l   #0, r6
  FFF50932  7C71              btst    #7, r1
  FFF50934  1A                bne.s   loc_FFF5093E  ; XREF OUT: 0xFFF5093E:loc_FFF5093E
  FFF50935  EF71              mov.l   r7, r1
  FFF50937  05C68800          bsr.a   sub_FFF591FD  ; XREF OUT: 0xFFF591FD:sub_FFF591FD
  FFF5093B  6101              cmp     #0, r1
  FFF5093D  1B                bne.s   loc_FFF50940  ; XREF OUT: 0xFFF50940:loc_FFF50940
loc_FFF5093E:
  ; XREF IN: 0xFFF50934(Code_Near_Jump)
  FFF5093E  6616              mov.l   #1, r6
loc_FFF50940:
  ; XREF IN: 0xFFF5093D(Code_Near_Jump)
  FFF50940  EF61              mov.l   r6, r1
  FFF50942  3F6702            rtsd    #8, r6-r7
