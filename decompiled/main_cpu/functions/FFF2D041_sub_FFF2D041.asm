; ============================================================================
; Function: sub_FFF2D041
; Address:  0xFFF2D041 - 0xFFF2D05F (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2B435 (sub_FFF2B412) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF2CF83 (sub_FFF2CF83) [Code_Near_Call]
; ============================================================================

sub_FFF2D041:
  ; XREF IN: 0xFFF2B435(Code_Near_Jump)
  FFF2D041  6E67              pushm   r6-r7
  FFF2D043  EF17              mov.l   r1, r7
  FFF2D045  6606              mov.l   #0, r6
loc_FFF2D047:
  ; XREF IN: 0xFFF2D05A(Code_Near_Jump)
  FFF2D047  5B77              movu.b  r7, r7
  FFF2D049  6107              cmp     #0, r7
  FFF2D04B  15                beq.s   loc_FFF2D050  ; XREF OUT: 0xFFF2D050:loc_FFF2D050
  FFF2D04C  755610            cmp     #10h, r6
  FFF2D04F  16                beq.s   loc_FFF2D055  ; XREF OUT: 0xFFF2D055:loc_FFF2D055
loc_FFF2D050:
  ; XREF IN: 0xFFF2D04B(Code_Near_Jump)
  FFF2D050  EF61              mov.l   r6, r1
  FFF2D052  3931FF            bsr.w   sub_FFF2CF83  ; XREF OUT: 0xFFF2CF83:sub_FFF2CF83
loc_FFF2D055:
  ; XREF IN: 0xFFF2D04F(Code_Near_Jump)
  FFF2D055  6216              add     #1, r6
  FFF2D057  755611            cmp     #11h, r6
  FFF2D05A  29ED              blt.b   loc_FFF2D047  ; XREF OUT: 0xFFF2D047:loc_FFF2D047
  FFF2D05C  3F6702            rtsd    #8, r6-r7
