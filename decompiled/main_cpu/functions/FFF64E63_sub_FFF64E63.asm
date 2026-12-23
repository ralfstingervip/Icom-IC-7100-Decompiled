; ============================================================================
; Function: sub_FFF64E63
; Address:  0xFFF64E63 - 0xFFF64E96 (size=51 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF5F03F (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF6320C (sub_FFF631D0) [Code_Near_Call]
;   <- 0xFFF633FD (sub_FFF633C6) [Code_Near_Call]
;   <- 0xFFF65105 (sub_FFF650D7) [Code_Near_Call]
;   <- 0xFFF6A80A (sub_FFF6A2BA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1ACD2 (sub_FFF1ACD2) [Code_Near_Call]
; ============================================================================

sub_FFF64E63:
  ; XREF IN: 0xFFF5F03F(Code_Near_Call), 0xFFF6320C(Code_Near_Call), 0xFFF633FD(Code_Near_Call), 0xFFF65105(Code_Near_Call), 0xFFF6A80A(Code_Near_Call)
  FFF64E63  6E67              pushm   r6-r7
  FFF64E65  EF16              mov.l   r1, r6
  FFF64E67  75455C            mov.l   #5Ch, r5 ; '\'
  FFF64E6A  FD2065            mov.b   r5, [r6+]
  FFF64E6D  754532            mov.l   #32h, r5 ; '2'
  FFF64E70  FD2065            mov.b   r5, [r6+]
  FFF64E73  754530            mov.l   #30h, r5 ; '0'
  FFF64E76  EF37              mov.l   r3, r7
  FFF64E78  FD2065            mov.b   r5, [r6+]
  FFF64E7B  6633              mov.l   #3, r3
  FFF64E7D  EF61              mov.l   r6, r1
  FFF64E7F  5B77              movu.b  r7, r7
  FFF64E81  05515EFB          bsr.a   sub_FFF1ACD2  ; XREF OUT: 0xFFF1ACD2:sub_FFF1ACD2
  FFF64E85  6266              add     #6, r6
  FFF64E87  6107              cmp     #0, r7
  FFF64E89  17                beq.s   loc_FFF64E90  ; XREF OUT: 0xFFF64E90:loc_FFF64E90
  FFF64E8A  717540            add     #40h, r7, r5 ; '@'
  FFF64E8D  FD2065            mov.b   r5, [r6+]
loc_FFF64E90:
  ; XREF IN: 0xFFF64E89(Code_Near_Jump)
  FFF64E90  F86400            mov.b   #0, [r6]
  FFF64E93  3F6702            rtsd    #8, r6-r7
