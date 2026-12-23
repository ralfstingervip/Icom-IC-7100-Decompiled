; ============================================================================
; Function: sub_FFF14AEA
; Address:  0xFFF14AEA - 0xFFF14B34 (size=74 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF14DAD (sub_FFF14BFD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF14ACF (sub_FFF14ACF) [Code_Near_Call]
; ============================================================================

sub_FFF14AEA:
  ; XREF IN: 0xFFF14DAD(Code_Near_Call)
  FFF14AEA  6E6A              pushm   r6-r10
  FFF14AEC  EF39              mov.l   r3, r9
  FFF14AEE  EF28              mov.l   r2, r8
  FFF14AF0  EF16              mov.l   r1, r6
  FFF14AF2  39DDFF            bsr.w   sub_FFF14ACF  ; XREF OUT: 0xFFF14ACF:sub_FFF14ACF
  FFF14AF5  5885              movu.b  [r8], r5
  FFF14AF7  EF1A              mov.l   r1, r10
  FFF14AF9  4751              cmp     r5, r1
  FFF14AFB  282C              bge.b   loc_FFF14B27  ; XREF OUT: 0xFFF14B27:loc_FFF14B27
  FFF14AFD  FF2761            add     r6, r1, r7
  FFF14B00  717401            add     #1, r7, r4
  FFF14B03  FF0315            sub     r1, r5, r3
  FFF14B06  4774              cmp     r7, r4
  FFF14B08  2A0A              bgt.b   loc_FFF14B12  ; XREF OUT: 0xFFF14B12:loc_FFF14B12
  FFF14B0A  EF41              mov.l   r4, r1
  FFF14B0C  EF72              mov.l   r7, r2
  FFF14B0E  7F8F              smovf
  FFF14B10  2E0E              bra.b   loc_FFF14B1E  ; XREF OUT: 0xFFF14B1E:loc_FFF14B1E
loc_FFF14B12:
  ; XREF IN: 0xFFF14B08(Code_Near_Jump)
  FFF14B12  FF2143            add     r4, r3, r1
  FFF14B15  FF2273            add     r7, r3, r2
  FFF14B18  6011              sub     #1, r1
  FFF14B1A  6012              sub     #1, r2
  FFF14B1C  7F8B              smovb
loc_FFF14B1E:
  ; XREF IN: 0xFFF14B10(Code_Near_Jump)
  FFF14B1E  F87415            mov.b   #15h, [r7]
  FFF14B21  5885              movu.b  [r8], r5
  FFF14B23  6215              add     #1, r5
  FFF14B25  C385              mov.b   r5, [r8]
loc_FFF14B27:
  ; XREF IN: 0xFFF14AFB(Code_Near_Jump)
  FFF14B27  5895              movu.b  [r9], r5
  FFF14B29  475A              cmp     r5, r10
  FFF14B2B  2A06              bgt.b   loc_FFF14B31  ; XREF OUT: 0xFFF14B31:loc_FFF14B31
  FFF14B2D  6215              add     #1, r5
  FFF14B2F  C395              mov.b   r5, [r9]
loc_FFF14B31:
  ; XREF IN: 0xFFF14B2B(Code_Near_Jump)
  FFF14B31  3F6A05            rtsd    #14h, r6-r10
