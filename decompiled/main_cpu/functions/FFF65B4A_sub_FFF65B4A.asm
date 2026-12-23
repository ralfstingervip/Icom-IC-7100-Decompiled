; ============================================================================
; Function: sub_FFF65B4A
; Address:  0xFFF65B4A - 0xFFF65B7E (size=52 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF65E2E (sub_FFF65DE6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF64F4E (sub_FFF64F4E) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9F200: '.wav'
; ============================================================================

sub_FFF65B4A:
  ; XREF IN: 0xFFF65E2E(Code_Near_Call)
  FFF65B4A  7EA6              push.l  r6
  FFF65B4C  7100E0            add     #-20h, sp, sp
  FFF65B4F  EF16              mov.l   r1, r6
  FFF65B51  EF01              mov.l   sp, r1
  FFF65B53  5B22              movu.b  r2, r2
  FFF65B55  05F9F3FF          bsr.a   sub_FFF64F4E  ; XREF OUT: 0xFFF64F4E:sub_FFF64F4E
  FFF65B59  EF61              mov.l   r6, r1
  FFF65B5B  6602              mov.l   #0, r2
  FFF65B5D  FB36FF            mov.l   #-1, r3
  FFF65B60  7F80              suntil.b
  FFF65B62  EF02              mov.l   sp, r2
  FFF65B64  6011              sub     #1, r1
  FFF65B66  7F87              smovu
  FFF65B68  EF61              mov.l   r6, r1
  FFF65B6A  6602              mov.l   #0, r2
  FFF65B6C  FB36FF            mov.l   #-1, r3
  FFF65B6F  7F80              suntil.b
  FFF65B71  FB2200F2F9FF      mov.l   #aWav_1, r2; ".wav"  ; XREF OUT: 0xFFF9F200:aWav_1
  FFF65B77  6011              sub     #1, r1
  FFF65B79  7F87              smovu
  FFF65B7B  3F6609            rtsd    #24h, r6-r6
