; ============================================================================
; Function: sub_FFF61F85
; Address:  0xFFF61F85 - 0xFFF61FCA (size=69 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6228F (sub_FFF62277) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9CF73: 'LSB   USB   CW    CW-R  RTTY  RTTY-RAM    FM    DV    WFM   '
;   0xFFF9F0AB: '------'
; ============================================================================

sub_FFF61F85:
  ; XREF IN: 0xFFF6228F(Code_Near_Call)
  FFF61F85  6E68              pushm   r6-r8
  FFF61F87  EF16              mov.l   r1, r6
  FFF61F89  5B37              movu.b  r3, r7
  FFF61F8B  EF48              mov.l   r4, r8
  FFF61F8D  6102              cmp     #0, r2
  FFF61F8F  202C              beq.b   loc_FFF61FBB  ; XREF OUT: 0xFFF61FBB:loc_FFF61FBB
  FFF61F91  EF75              mov.l   r7, r5
  FFF61F93  FB2273CFF9FF      mov.l   #aLsbUsbCwCwRRtt, r2; "LSB   USB   CW    CW-R  RTTY  RTTY-RAM "...  ; XREF OUT: 0xFFF9CF73:aLsbUsbCwCwRRtt
  FFF61F99  6365              mul     #6, r5
  FFF61F9B  4B52              add     r5, r2
  FFF61F9D  6663              mov.l   #6, r3
  FFF61F9F  EF61              mov.l   r6, r1
  FFF61FA1  7F8F              smovf
  FFF61FA3  5B88              movu.b  r8, r8
  FFF61FA5  6108              cmp     #0, r8
  FFF61FA7  2020              beq.b   loc_FFF61FC7  ; XREF OUT: 0xFFF61FC7:loc_FFF61FC7
  FFF61FA9  6107              cmp     #0, r7
  FFF61FAB  17                beq.s   loc_FFF61FB2  ; XREF OUT: 0xFFF61FB2:loc_FFF61FB2
  FFF61FAC  6117              cmp     #1, r7
  FFF61FAE  14                beq.s   loc_FFF61FB2  ; XREF OUT: 0xFFF61FB2:loc_FFF61FB2
  FFF61FAF  6226              add     #2, r6
  FFF61FB1  0B                bra.s   loc_FFF61FB4  ; XREF OUT: 0xFFF61FB4:loc_FFF61FB4
loc_FFF61FB2:
  ; XREF IN: 0xFFF61FAB(Code_Near_Jump), 0xFFF61FAE(Code_Near_Jump)
  FFF61FB2  6236              add     #3, r6
loc_FFF61FB4:
  ; XREF IN: 0xFFF61FB1(Code_Near_Jump)
  FFF61FB4  F869442D          mov.w   #2D44h, [r6]
  FFF61FB8  3F6803            rtsd    #0Ch, r6-r8
loc_FFF61FBB:
  ; XREF IN: 0xFFF61F8F(Code_Near_Jump)
  FFF61FBB  FB22ABF0F9FF      mov.l   #asc_FFF9F0AB, r2; "------"  ; XREF OUT: 0xFFF9F0AB:asc_FFF9F0AB
  FFF61FC1  6663              mov.l   #6, r3
  FFF61FC3  EF61              mov.l   r6, r1
  FFF61FC5  7F8F              smovf
loc_FFF61FC7:
  ; XREF IN: 0xFFF61FA7(Code_Near_Jump)
  FFF61FC7  3F6803            rtsd    #0Ch, r6-r8
