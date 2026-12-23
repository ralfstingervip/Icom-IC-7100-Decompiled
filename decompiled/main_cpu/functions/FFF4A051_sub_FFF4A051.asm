; ============================================================================
; Function: sub_FFF4A051
; Address:  0xFFF4A051 - 0xFFF4A071 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF49AC4 (sub_FFF499A6) [Code_Near_Call]
; ============================================================================

sub_FFF4A051:
  ; XREF IN: 0xFFF49AC4(Code_Near_Call)
  FFF4A051  7543FF            mov.l   #-1, r3
  FFF4A054  6604              mov.l   #0, r4
loc_FFF4A056:
  ; XREF IN: 0xFFF4A065(Code_Near_Jump)
  FFF4A056  5815              movu.b  [r1], r5
  FFF4A058  61D5              cmp     #0Dh, r5
  FFF4A05A  200D              beq.b   loc_FFF4A067  ; XREF OUT: 0xFFF4A067:loc_FFF4A067
  FFF4A05C  6214              add     #1, r4
  FFF4A05E  5B44              movu.b  r4, r4
  FFF4A060  6211              add     #1, r1
  FFF4A062  75542C            cmp     #2Ch, r4 ; ','
  FFF4A065  29F1              blt.b   loc_FFF4A056  ; XREF OUT: 0xFFF4A056:loc_FFF4A056
loc_FFF4A067:
  ; XREF IN: 0xFFF4A05A(Code_Near_Jump)
  FFF4A067  75542B            cmp     #2Bh, r4 ; '+'
  FFF4A06A  2A04              bgt.b   loc_FFF4A06E  ; XREF OUT: 0xFFF4A06E:loc_FFF4A06E
  FFF4A06C  EF43              mov.l   r4, r3
loc_FFF4A06E:
  ; XREF IN: 0xFFF4A06A(Code_Near_Jump)
  FFF4A06E  5B31              movu.b  r3, r1
  FFF4A070  02                rts
