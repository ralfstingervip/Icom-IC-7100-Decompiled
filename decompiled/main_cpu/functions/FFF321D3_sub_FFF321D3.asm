; ============================================================================
; Function: sub_FFF321D3
; Address:  0xFFF321D3 - 0xFFF32222 (size=79 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF31BD0 (sub_FFF31B98) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF32128 (sub_FFF32128) [Code_Near_Call]
; ============================================================================

sub_FFF321D3:
  ; XREF IN: 0xFFF31BD0(Code_Near_Call)
  FFF321D3  6E6A              pushm   r6-r10
  FFF321D5  6080              sub     #8, sp
  FFF321D7  EF16              mov.l   r1, r6
  FFF321D9  EF23              mov.l   r2, r3
  FFF321DB  EF01              mov.l   sp, r1
  FFF321DD  6662              mov.l   #6, r2
  FFF321DF  716A03            add     #3, r6, r10
  FFF321E2  3946FF            bsr.w   sub_FFF32128  ; XREF OUT: 0xFFF32128:sub_FFF32128
  FFF321E5  EFA1              mov.l   r10, r1
  FFF321E7  6643              mov.l   #4, r3
  FFF321E9  754220            mov.l   #20h, r2 ; ' '
  FFF321EC  7F88              sstr.b
  FFF321EE  716907            add     #7, r6, r9
  FFF321F1  EF91              mov.l   r9, r1
  FFF321F3  6643              mov.l   #4, r3
  FFF321F5  754220            mov.l   #20h, r2 ; ' '
  FFF321F8  7F88              sstr.b
  FFF321FA  71680B            add     #0Bh, r6, r8
  FFF321FD  EF81              mov.l   r8, r1
  FFF321FF  6623              mov.l   #2, r3
  FFF32201  754220            mov.l   #20h, r2 ; ' '
  FFF32204  7F88              sstr.b
  FFF32206  71670D            add     #0Dh, r6, r7
  FFF32209  EF71              mov.l   r7, r1
  FFF3220B  6623              mov.l   #2, r3
  FFF3220D  754220            mov.l   #20h, r2 ; ' '
  FFF32210  7F88              sstr.b
  FFF32212  710403            add     #8+var_5, sp, r4
  FFF32215  D00A              mov.w   8+var_8[sp], [r10]
  FFF32217  C10802            mov.b   8+var_6[sp], [r8]
  FFF3221A  D049              mov.w   [r4], [r9]
  FFF3221C  C10705            mov.b   8+var_3[sp], [r7]
  FFF3221F  3F6A07            rtsd    #1Ch, r6-r10
