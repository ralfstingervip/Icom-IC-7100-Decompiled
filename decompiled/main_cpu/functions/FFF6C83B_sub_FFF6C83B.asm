; ============================================================================
; Function: sub_FFF6C83B
; Address:  0xFFF6C83B - 0xFFF6C98C (size=337 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6E9E9 (sub_FFF6E90C) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF6C42E (sub_FFF6C42E) [Code_Near_Call]
;   -> 0xFFF6C319 (sub_FFF6C319) [Code_Near_Call]
;   -> 0xFFF6BFEE (sub_FFF6BFEE) [Code_Near_Call]
;   -> 0xFFF6C14A (sub_FFF6C14A) [Code_Near_Call]
;   -> 0xFFF6C040 (sub_FFF6C040) [Code_Near_Call]
;   -> 0xFFF6C08A (sub_FFF6C08A) [Code_Near_Call]
;   -> 0xFFF6C0D4 (sub_FFF6C0D4) [Code_Near_Call]
;   -> 0xFFF6C155 (sub_FFF6C155) [Code_Near_Call]
;   -> 0xFFF6C1AA (sub_FFF6C1AA) [Code_Near_Call]
;   -> 0xFFF6C1C0 (sub_FFF6C1C0) [Code_Near_Call]
; ============================================================================

sub_FFF6C83B:
  ; XREF IN: 0xFFF6E9E9(Code_Near_Call)
  FFF6C83B  6E69              pushm   r6-r9
  FFF6C83D  EF29              mov.l   r2, r9
  FFF6C83F  5822              movu.b  [r2], r2
  FFF6C841  EF38              mov.l   r3, r8
  FFF6C843  EF16              mov.l   r1, r6
  FFF6C845  39E9FB            bsr.w   sub_FFF6C42E  ; XREF OUT: 0xFFF6C42E:sub_FFF6C42E
  FFF6C848  5885              movu.b  [r8], r5
  FFF6C84A  4B16              add     r1, r6
  FFF6C84C  EF17              mov.l   r1, r7
  FFF6C84E  FD2065            mov.b   r5, [r6+]
  FFF6C851  6040              sub     #4, sp
  FFF6C853  C18002            mov.b   2[r8], 4+var_4[sp]
  FFF6C856  719304            add     #4, r9, r3
  FFF6C859  719201            add     #1, r9, r2
  FFF6C85C  6604              mov.l   #0, r4
  FFF6C85E  EF61              mov.l   r6, r1
  FFF6C860  39B9FA            bsr.w   sub_FFF6C319  ; XREF OUT: 0xFFF6C319:sub_FFF6C319
  FFF6C863  6240              add     #4, sp
  FFF6C865  5885              movu.b  [r8], r5
  FFF6C867  4B16              add     r1, r6
  FFF6C869  FD2065            mov.b   r5, [r6+]
  FFF6C86C  598301            movu.b  1[r8], r3
  FFF6C86F  ED9202            mov.l   8[r9], r2
  FFF6C872  4B17              add     r1, r7
  FFF6C874  6604              mov.l   #0, r4
  FFF6C876  EF61              mov.l   r6, r1
  FFF6C878  3976F7            bsr.w   sub_FFF6BFEE  ; XREF OUT: 0xFFF6BFEE:sub_FFF6BFEE
  FFF6C87B  5885              movu.b  [r8], r5
  FFF6C87D  4B16              add     r1, r6
  FFF6C87F  FD2065            mov.b   r5, [r6+]
  FFF6C882  6217              add     #1, r7
  FFF6C884  599207            movu.b  7[r9], r2
  FFF6C887  4B17              add     r1, r7
  FFF6C889  EF61              mov.l   r6, r1
  FFF6C88B  39BFF8            bsr.w   sub_FFF6C14A  ; XREF OUT: 0xFFF6C14A:sub_FFF6C14A
  FFF6C88E  5885              movu.b  [r8], r5
  FFF6C890  4B16              add     r1, r6
  FFF6C892  FD2065            mov.b   r5, [r6+]
  FFF6C895  6217              add     #1, r7
  FFF6C897  598301            movu.b  1[r8], r3
  FFF6C89A  4B17              add     r1, r7
  FFF6C89C  71920E            add     #0Eh, r9, r2
  FFF6C89F  EF61              mov.l   r6, r1
  FFF6C8A1  399FF7            bsr.w   sub_FFF6C040  ; XREF OUT: 0xFFF6C040:sub_FFF6C040
  FFF6C8A4  5885              movu.b  [r8], r5
  FFF6C8A6  4B16              add     r1, r6
  FFF6C8A8  FD2065            mov.b   r5, [r6+]
  FFF6C8AB  6217              add     #1, r7
  FFF6C8AD  598301            movu.b  1[r8], r3
  FFF6C8B0  4B17              add     r1, r7
  FFF6C8B2  719212            add     #12h, r9, r2
  FFF6C8B5  EF61              mov.l   r6, r1
  FFF6C8B7  39D3F7            bsr.w   sub_FFF6C08A  ; XREF OUT: 0xFFF6C08A:sub_FFF6C08A
  FFF6C8BA  5885              movu.b  [r8], r5
  FFF6C8BC  4B16              add     r1, r6
  FFF6C8BE  FD2065            mov.b   r5, [r6+]
  FFF6C8C1  6217              add     #1, r7
  FFF6C8C3  598301            movu.b  1[r8], r3
  FFF6C8C6  ED9206            mov.l   18h[r9], r2
  FFF6C8C9  4B17              add     r1, r7
  FFF6C8CB  EF61              mov.l   r6, r1
  FFF6C8CD  3907F8            bsr.w   sub_FFF6C0D4  ; XREF OUT: 0xFFF6C0D4:sub_FFF6C0D4
  FFF6C8D0  5885              movu.b  [r8], r5
  FFF6C8D2  4B16              add     r1, r6
  FFF6C8D4  FD2065            mov.b   r5, [r6+]
  FFF6C8D7  6217              add     #1, r7
  FFF6C8D9  59920C            movu.b  0Ch[r9], r2
  FFF6C8DC  4B17              add     r1, r7
  FFF6C8DE  EF61              mov.l   r6, r1
  FFF6C8E0  3975F8            bsr.w   sub_FFF6C155  ; XREF OUT: 0xFFF6C155:sub_FFF6C155
  FFF6C8E3  5885              movu.b  [r8], r5
  FFF6C8E5  4B16              add     r1, r6
  FFF6C8E7  FD2065            mov.b   r5, [r6+]
  FFF6C8EA  6217              add     #1, r7
  FFF6C8EC  59920D            movu.b  0Dh[r9], r2
  FFF6C8EF  4B17              add     r1, r7
  FFF6C8F1  EF61              mov.l   r6, r1
  FFF6C8F3  39B7F8            bsr.w   sub_FFF6C1AA  ; XREF OUT: 0xFFF6C1AA:sub_FFF6C1AA
  FFF6C8F6  5885              movu.b  [r8], r5
  FFF6C8F8  4B16              add     r1, r6
  FFF6C8FA  6217              add     #1, r7
  FFF6C8FC  FD2065            mov.b   r5, [r6+]
  FFF6C8FF  4B17              add     r1, r7
  FFF6C901  71921C            add     #1Ch, r9, r2
  FFF6C904  6683              mov.l   #8, r3
  FFF6C906  EF61              mov.l   r6, r1
  FFF6C908  39B8F8            bsr.w   sub_FFF6C1C0  ; XREF OUT: 0xFFF6C1C0:sub_FFF6C1C0
  FFF6C90B  5885              movu.b  [r8], r5
  FFF6C90D  4B16              add     r1, r6
  FFF6C90F  6217              add     #1, r7
  FFF6C911  FD2065            mov.b   r5, [r6+]
  FFF6C914  4B17              add     r1, r7
  FFF6C916  719224            add     #24h, r9, r2 ; '$'
  FFF6C919  6683              mov.l   #8, r3
  FFF6C91B  EF61              mov.l   r6, r1
  FFF6C91D  39A3F8            bsr.w   sub_FFF6C1C0  ; XREF OUT: 0xFFF6C1C0:sub_FFF6C1C0
  FFF6C920  5885              movu.b  [r8], r5
  FFF6C922  4B16              add     r1, r6
  FFF6C924  6217              add     #1, r7
  FFF6C926  FD2065            mov.b   r5, [r6+]
  FFF6C929  4B17              add     r1, r7
  FFF6C92B  71922C            add     #2Ch, r9, r2 ; ','
  FFF6C92E  6683              mov.l   #8, r3
  FFF6C930  EF61              mov.l   r6, r1
  FFF6C932  398EF8            bsr.w   sub_FFF6C1C0  ; XREF OUT: 0xFFF6C1C0:sub_FFF6C1C0
  FFF6C935  5885              movu.b  [r8], r5
  FFF6C937  4B16              add     r1, r6
  FFF6C939  FD2065            mov.b   r5, [r6+]
  FFF6C93C  6217              add     #1, r7
  FFF6C93E  598301            movu.b  1[r8], r3
  FFF6C941  4B17              add     r1, r7
  FFF6C943  719234            add     #34h, r9, r2 ; '4'
  FFF6C946  EF61              mov.l   r6, r1
  FFF6C948  39F8F6            bsr.w   sub_FFF6C040  ; XREF OUT: 0xFFF6C040:sub_FFF6C040
  FFF6C94B  5885              movu.b  [r8], r5
  FFF6C94D  4B16              add     r1, r6
  FFF6C94F  FD2065            mov.b   r5, [r6+]
  FFF6C952  6217              add     #1, r7
  FFF6C954  598301            movu.b  1[r8], r3
  FFF6C957  4B17              add     r1, r7
  FFF6C959  719238            add     #38h, r9, r2 ; '8'
  FFF6C95C  EF61              mov.l   r6, r1
  FFF6C95E  392CF7            bsr.w   sub_FFF6C08A  ; XREF OUT: 0xFFF6C08A:sub_FFF6C08A
  FFF6C961  5885              movu.b  [r8], r5
  FFF6C963  4B16              add     r1, r6
  FFF6C965  FD2065            mov.b   r5, [r6+]
  FFF6C968  6217              add     #1, r7
  FFF6C96A  598301            movu.b  1[r8], r3
  FFF6C96D  ED920F            mov.l   3Ch[r9], r2
  FFF6C970  4B17              add     r1, r7
  FFF6C972  EF61              mov.l   r6, r1
  FFF6C974  3960F7            bsr.w   sub_FFF6C0D4  ; XREF OUT: 0xFFF6C0D4:sub_FFF6C0D4
  FFF6C977  4B16              add     r1, r6
  FFF6C979  FB42C3F2F9FF      mov.l   #asc_FFF9F2C3, r4; "\r\n"  ; XREF OUT: 0xFFF9F2C3:asc_FFF9F2C3
  FFF6C97F  D046              mov.w   [r4], [r6]
  FFF6C981  6217              add     #1, r7
  FFF6C983  4B17              add     r1, r7
  FFF6C985  6237              add     #3, r7
  FFF6C987  5B71              movu.b  r7, r1
  FFF6C989  3F6904            rtsd    #10h, r6-r9
