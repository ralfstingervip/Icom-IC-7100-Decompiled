; ============================================================================
; Function: sub_FFF74874
; Address:  0xFFF74874 - 0xFFF748B9 (size=69 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7491C (sub_FFF748B9) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF72CBC (sub_FFF72CBC) [Code_Near_Call]
;   -> 0xFFF747FB (sub_FFF747FB) [Code_Near_Call]
; ============================================================================

sub_FFF74874:
  ; XREF IN: 0xFFF7491C(Code_Near_Call)
  FFF74874  6E68              pushm   r6-r8
  FFF74876  6040              sub     #4, sp
  FFF74878  AB1E              mov.l   34h[r1], r6
  FFF7487A  EF47              mov.l   r4, r7
  FFF7487C  AFE4              mov.l   78h[r6], r4
  FFF7487E  F83600            mov.l   #0, [r3]
  FFF74881  F876FF            mov.l   #-1, [r7]
  FFF74884  A915              mov.l   10h[r1], r5
  FFF74886  EF38              mov.l   r3, r8
  FFF74888  6105              cmp     #0, r5
  FFF7488A  18                bne.s   loc_FFF74892  ; XREF OUT: 0xFFF74892:loc_FFF74892
  FFF7488B  FB1AEFB9          mov.l   #-4611h, r1
  FFF7488F  3F6804            rtsd    #10h, r6-r8
loc_FFF74892:
  ; XREF IN: 0xFFF7488A(Code_Near_Jump)
  FFF74892  7EA0              push.l  sp
  FFF74894  ED4520            mov.l   80h[r4], r5
  FFF74897  6614              mov.l   #1, r4
  FFF74899  FD6052            shlr    r5, r2
  FFF7489C  EF23              mov.l   r2, r3
  FFF7489E  EF12              mov.l   r1, r2
  FFF748A0  EF61              mov.l   r6, r1
  FFF748A2  391AE4            bsr.w   sub_FFF72CBC  ; XREF OUT: 0xFFF72CBC:sub_FFF72CBC
  FFF748A5  6240              add     #4, sp
  FFF748A7  6101              cmp     #0, r1
  FFF748A9  290D              blt.b   loc_FFF748B6  ; XREF OUT: 0xFFF748B6:loc_FFF748B6
  FFF748AB  EC02              mov.l   4+var_4[sp], r2
  FFF748AD  EF83              mov.l   r8, r3
  FFF748AF  EF74              mov.l   r7, r4
  FFF748B1  EF61              mov.l   r6, r1
  FFF748B3  3948FF            bsr.w   sub_FFF747FB  ; XREF OUT: 0xFFF747FB:sub_FFF747FB
loc_FFF748B6:
  ; XREF IN: 0xFFF748A9(Code_Near_Jump)
  FFF748B6  3F6804            rtsd    #10h, r6-r8
