; ============================================================================
; Function: sub_FFF60456
; Address:  0xFFF60456 - 0xFFF604CE (size=120 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF60B3B (sub_FFF60775) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5D1D9 (sub_FFF5D1D9) [Code_Near_Call]
;   -> 0xFFF5FF4D (sub_FFF5FF4D) [Code_Near_Call]
; ============================================================================

sub_FFF60456:
  ; XREF IN: 0xFFF60B3B(Code_Near_Call)
  FFF60456  6E6A              pushm   r6-r10
  FFF60458  EF37              mov.l   r3, r7
  FFF6045A  B31B              movu.b  0Dh[r1], r3
  FFF6045C  FB5284EFF9FF      mov.l   #unk_FFF9EF84, r5  ; XREF OUT: 0xFFF9EF84:unk_FFF9EF84
  FFF60462  EF18              mov.l   r1, r8
  FFF60464  EF21              mov.l   r2, r1
  FFF60466  EF52              mov.l   r5, r2
  FFF60468  EF49              mov.l   r4, r9
  FFF6046A  396FCD            bsr.w   sub_FFF5D1D9  ; XREF OUT: 0xFFF5D1D9:sub_FFF5D1D9
  FFF6046D  6101              cmp     #0, r1
  FFF6046F  205C              beq.b   loc_FFF604CB  ; XREF OUT: 0xFFF604CB:loc_FFF604CB
  FFF60471  ED0A07            mov.l   arg_4[sp], r10
  FFF60474  ECA3              mov.l   [r10], r3
  FFF60476  755364            cmp     #64h, r3 ; 'd'
  FFF60479  2852              bge.b   loc_FFF604CB  ; XREF OUT: 0xFFF604CB:loc_FFF604CB
  FFF6047B  AA0C              mov.l   arg_C[sp], r4
  FFF6047D  5845              movu.b  [r4], r5
  FFF6047F  6125              cmp     #2, r5
  FFF60481  213E              bne.b   loc_FFF604BF  ; XREF OUT: 0xFFF604BF:loc_FFF604BF
  FFF60483  EF35              mov.l   r3, r5
  FFF60485  751514            mul     #14h, r5
  FFF60488  FF2475            add     r7, r5, r4
  FFF6048B  A985              mov.l   arg_0[sp], r5
  FFF6048D  AA02              mov.l   arg_8[sp], r2
  FFF6048F  E054              mov.l   [r5], [r4]
  FFF60491  EF21              mov.l   r2, r1
  FFF60493  39BAFA            bsr.w   sub_FFF5FF4D  ; XREF OUT: 0xFFF5FF4D:sub_FFF5FF4D
  FFF60496  ECA5              mov.l   [r10], r5
  FFF60498  717104            add     #4, r7, r1
  FFF6049B  751514            mul     #14h, r5
  FFF6049E  AA02              mov.l   arg_8[sp], r2
  FFF604A0  4B51              add     r5, r1
  FFF604A2  66F3              mov.l   #0Fh, r3
  FFF604A4  FF2613            add     r1, r3, r6
  FFF604A7  7F87              smovu
  FFF604A9  6602              mov.l   #0, r2
  FFF604AB  FF0136            sub     r3, r6, r1
  FFF604AE  7F88              sstr.b
  FFF604B0  717413            add     #13h, r7, r4
  FFF604B3  ECA5              mov.l   [r10], r5
  FFF604B5  6603              mov.l   #0, r3
  FFF604B7  751514            mul     #14h, r5
  FFF604BA  FE0543            mov.b   r3, [r5, r4]
  FFF604BD  ECA3              mov.l   [r10], r3
loc_FFF604BF:
  ; XREF IN: 0xFFF60481(Code_Near_Jump)
  FFF604BF  6213              add     #1, r3
  FFF604C1  E3A3              mov.l   r3, [r10]
  FFF604C3  EC95              mov.l   [r9], r5
  FFF604C5  06898505          add     14h[r8].l, r5
  FFF604C9  E395              mov.l   r5, [r9]
loc_FFF604CB:
  ; XREF IN: 0xFFF6046F(Code_Near_Jump), 0xFFF60479(Code_Near_Jump)
  FFF604CB  3F6A05            rtsd    #14h, r6-r10
