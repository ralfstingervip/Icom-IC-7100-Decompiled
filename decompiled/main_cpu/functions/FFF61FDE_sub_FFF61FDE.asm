; ============================================================================
; Function: sub_FFF61FDE
; Address:  0xFFF61FDE - 0xFFF6200A (size=44 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF622B6 (sub_FFF62277) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6200A (sub_FFF6200A) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CE95: "--.--.---'- ---.--.---'-"
; ============================================================================

sub_FFF61FDE:
  ; XREF IN: 0xFFF622B6(Code_Near_Call)
  FFF61FDE  6E68              pushm   r6-r8
  FFF61FE0  EF38              mov.l   r3, r8
  FFF61FE2  EF26              mov.l   r2, r6
  FFF61FE4  FB2295CEF9FF      mov.l   #asc_FFF9CE95, r2; "--.--.---'- ---.--.---'-"  ; XREF OUT: 0xFFF9CE95:asc_FFF9CE95
  FFF61FEA  754318            mov.l   #18h, r3
  FFF61FED  EF17              mov.l   r1, r7
  FFF61FEF  7F8F              smovf
  FFF61FF1  5865              movu.b  [r6], r5
  FFF61FF3  7555FF            cmp     #-1, r5
  FFF61FF6  2011              beq.b   loc_FFF62007  ; XREF OUT: 0xFFF62007:loc_FFF62007
  FFF61FF8  5885              movu.b  [r8], r5
  FFF61FFA  7555FF            cmp     #-1, r5
  FFF61FFD  12                beq.s   loc_FFF62007  ; XREF OUT: 0xFFF62007:loc_FFF62007
  FFF61FFE  EF71              mov.l   r7, r1
  FFF62000  EF62              mov.l   r6, r2
  FFF62002  EF83              mov.l   r8, r3
  FFF62004  390600            bsr.w   sub_FFF6200A  ; XREF OUT: 0xFFF6200A:sub_FFF6200A
loc_FFF62007:
  ; XREF IN: 0xFFF61FF6(Code_Near_Jump), 0xFFF61FFD(Code_Near_Jump)
  FFF62007  3F6803            rtsd    #0Ch, r6-r8
