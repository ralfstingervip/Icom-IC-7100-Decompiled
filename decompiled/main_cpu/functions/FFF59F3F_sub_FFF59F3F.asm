; ============================================================================
; Function: sub_FFF59F3F
; Address:  0xFFF59F3F - 0xFFF59FB1 (size=114 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5A052 (sub_FFF59FCD) [Code_Near_Call]
; ============================================================================

sub_FFF59F3F:
  ; XREF IN: 0xFFF5A052(Code_Near_Call)
  FFF59F3F  6E68              pushm   r6-r8
  FFF59F41  EF48              mov.l   r4, r8
  FFF59F43  EF37              mov.l   r3, r7
  FFF59F45  EF16              mov.l   r1, r6
  FFF59F47  6102              cmp     #0, r2
  FFF59F49  14                beq.s   loc_FFF59F4D  ; XREF OUT: 0xFFF59F4D:loc_FFF59F4D
  FFF59F4A  F82400            mov.b   #0, [r2]
loc_FFF59F4D:
  ; XREF IN: 0xFFF59F49(Code_Near_Jump)
  FFF59F4D  6106              cmp     #0, r6
  FFF59F4F  2040              beq.b   loc_FFF59F8F  ; XREF OUT: 0xFFF59F8F:loc_FFF59F8F
  FFF59F51  EF61              mov.l   r6, r1
  FFF59F53  66C3              mov.l   #0Ch, r3
  FFF59F55  754220            mov.l   #20h, r2 ; ' '
  FFF59F58  7F88              sstr.b
  FFF59F5A  71611C            add     #1Ch, r6, r1
  FFF59F5D  6683              mov.l   #8, r3
  FFF59F5F  754220            mov.l   #20h, r2 ; ' '
  FFF59F62  7F88              sstr.b
  FFF59F64  71610C            add     #0Ch, r6, r1
  FFF59F67  6683              mov.l   #8, r3
  FFF59F69  754220            mov.l   #20h, r2 ; ' '
  FFF59F6C  7F88              sstr.b
  FFF59F6E  716114            add     #14h, r6, r1
  FFF59F71  6683              mov.l   #8, r3
  FFF59F73  754220            mov.l   #20h, r2 ; ' '
  FFF59F76  7F88              sstr.b
  FFF59F78  716128            add     #28h, r6, r1 ; '('
  FFF59F7B  6633              mov.l   #3, r3
  FFF59F7D  754299            mov.l   #-67h, r2
  FFF59F80  7F88              sstr.b
  FFF59F82  71612B            add     #2Bh, r6, r1 ; '+'
  FFF59F85  6633              mov.l   #3, r3
  FFF59F87  754299            mov.l   #-67h, r2
  FFF59F8A  7F88              sstr.b
  FFF59F8C  3E6900            mov.l   #0, 24h[r6]
loc_FFF59F8F:
  ; XREF IN: 0xFFF59F4F(Code_Near_Jump)
  FFF59F8F  6107              cmp     #0, r7
  FFF59F91  200C              beq.b   loc_FFF59F9D  ; XREF OUT: 0xFFF59F9D:loc_FFF59F9D
  FFF59F93  EF71              mov.l   r7, r1
  FFF59F95  754314            mov.l   #14h, r3
  FFF59F98  754220            mov.l   #20h, r2 ; ' '
  FFF59F9B  7F88              sstr.b
loc_FFF59F9D:
  ; XREF IN: 0xFFF59F91(Code_Near_Jump)
  FFF59F9D  6108              cmp     #0, r8
  FFF59F9F  200F              beq.b   loc_FFF59FAE  ; XREF OUT: 0xFFF59FAE:loc_FFF59FAE
  FFF59FA1  FB2292CDF9FF      mov.l   #off_FFF9CD92, r2  ; XREF OUT: 0xFFF9CD92:off_FFF9CD92
  FFF59FA7  754342            mov.l   #42h, r3 ; 'B'
  FFF59FAA  EF81              mov.l   r8, r1
  FFF59FAC  7F8F              smovf
loc_FFF59FAE:
  ; XREF IN: 0xFFF59F9F(Code_Near_Jump)
  FFF59FAE  3F6803            rtsd    #0Ch, r6-r8
