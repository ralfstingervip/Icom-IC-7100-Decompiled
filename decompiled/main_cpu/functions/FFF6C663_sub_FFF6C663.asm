; ============================================================================
; Function: sub_FFF6C663
; Address:  0xFFF6C663 - 0xFFF6C83B (size=472 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6D67A (sub_FFF6D59D) [Code_Near_Call]
; Callees (16):
;   -> 0xFFF6BFEE (sub_FFF6BFEE) [Code_Near_Call]
;   -> 0xFFF6C1B5 (sub_FFF6C1B5) [Code_Near_Call]
;   -> 0xFFF6C1C0 (sub_FFF6C1C0) [Code_Near_Call]
;   -> 0xFFF6C232 (sub_FFF6C232) [Code_Near_Call]
;   -> 0xFFF6C43E (sub_FFF6C43E) [Code_Near_Call]
;   -> 0xFFF6C319 (sub_FFF6C319) [Code_Near_Call]
;   -> 0xFFF6C45F (sub_FFF6C45F) [Code_Near_Call]
;   -> 0xFFF6C46E (sub_FFF6C46E) [Code_Near_Call]
;   -> 0xFFF6C040 (sub_FFF6C040) [Code_Near_Call]
;   -> 0xFFF6C08A (sub_FFF6C08A) [Code_Near_Call]
;   -> 0xFFF6C0D4 (sub_FFF6C0D4) [Code_Near_Call]
;   -> 0xFFF6C5CE (sub_FFF6C5CE) [Code_Near_Call]
;   -> 0xFFF6C561 (sub_FFF6C561) [Code_Near_Call]
;   -> 0xFFF6C47D (sub_FFF6C47D) [Code_Near_Call]
;   -> 0xFFF6C4CA (sub_FFF6C4CA) [Code_Near_Call]
;   -> 0xFFF6C3CA (sub_FFF6C3CA) [Code_Near_Call]
; ============================================================================

sub_FFF6C663:
  ; XREF IN: 0xFFF6D67A(Code_Near_Call)
  FFF6C663  6E69              pushm   r6-r9
  FFF6C665  712525            add     #25h, r2, r5 ; '%'
  FFF6C668  EF38              mov.l   r3, r8
  FFF6C66A  EF29              mov.l   r2, r9
  FFF6C66C  B03B              movu.b  1[r3], r3
  FFF6C66E  EC52              mov.l   [r5], r2
  FFF6C670  6604              mov.l   #0, r4
  FFF6C672  EF16              mov.l   r1, r6
  FFF6C674  397AF9            bsr.w   sub_FFF6BFEE  ; XREF OUT: 0xFFF6BFEE:sub_FFF6BFEE
  FFF6C677  5885              movu.b  [r8], r5
  FFF6C679  4B16              add     r1, r6
  FFF6C67B  FD2065            mov.b   r5, [r6+]
  FFF6C67E  EF17              mov.l   r1, r7
  FFF6C680  F497              btst    #7, [r9].b
  FFF6C682  FCDB22            scgeu.l r2
  FFF6C685  EF61              mov.l   r6, r1
  FFF6C687  392EFB            bsr.w   sub_FFF6C1B5  ; XREF OUT: 0xFFF6C1B5:sub_FFF6C1B5
  FFF6C68A  5885              movu.b  [r8], r5
  FFF6C68C  4B16              add     r1, r6
  FFF6C68E  FD2065            mov.b   r5, [r6+]
  FFF6C691  4B17              add     r1, r7
  FFF6C693  719201            add     #1, r9, r2
  FFF6C696  6683              mov.l   #8, r3
  FFF6C698  EF61              mov.l   r6, r1
  FFF6C69A  3926FB            bsr.w   sub_FFF6C1C0  ; XREF OUT: 0xFFF6C1C0:sub_FFF6C1C0
  FFF6C69D  5885              movu.b  [r8], r5
  FFF6C69F  4B16              add     r1, r6
  FFF6C6A1  6217              add     #1, r7
  FFF6C6A3  FD2065            mov.b   r5, [r6+]
  FFF6C6A6  4B17              add     r1, r7
  FFF6C6A8  719209            add     #9, r9, r2
  FFF6C6AB  6643              mov.l   #4, r3
  FFF6C6AD  EF61              mov.l   r6, r1
  FFF6C6AF  3911FB            bsr.w   sub_FFF6C1C0  ; XREF OUT: 0xFFF6C1C0:sub_FFF6C1C0
  FFF6C6B2  5885              movu.b  [r8], r5
  FFF6C6B4  4B16              add     r1, r6
  FFF6C6B6  6217              add     #1, r7
  FFF6C6B8  FD2065            mov.b   r5, [r6+]
  FFF6C6BB  4B17              add     r1, r7
  FFF6C6BD  71921D            add     #1Dh, r9, r2
  FFF6C6C0  6683              mov.l   #8, r3
  FFF6C6C2  EF61              mov.l   r6, r1
  FFF6C6C4  39FCFA            bsr.w   sub_FFF6C1C0  ; XREF OUT: 0xFFF6C1C0:sub_FFF6C1C0
  FFF6C6C7  5885              movu.b  [r8], r5
  FFF6C6C9  4B16              add     r1, r6
  FFF6C6CB  6217              add     #1, r7
  FFF6C6CD  FD2065            mov.b   r5, [r6+]
  FFF6C6D0  4B17              add     r1, r7
  FFF6C6D2  71920D            add     #0Dh, r9, r2
  FFF6C6D5  6683              mov.l   #8, r3
  FFF6C6D7  EF61              mov.l   r6, r1
  FFF6C6D9  39E7FA            bsr.w   sub_FFF6C1C0  ; XREF OUT: 0xFFF6C1C0:sub_FFF6C1C0
  FFF6C6DC  5885              movu.b  [r8], r5
  FFF6C6DE  4B16              add     r1, r6
  FFF6C6E0  6217              add     #1, r7
  FFF6C6E2  FD2065            mov.b   r5, [r6+]
  FFF6C6E5  4B17              add     r1, r7
  FFF6C6E7  719215            add     #15h, r9, r2
  FFF6C6EA  6683              mov.l   #8, r3
  FFF6C6EC  EF61              mov.l   r6, r1
  FFF6C6EE  39D2FA            bsr.w   sub_FFF6C1C0  ; XREF OUT: 0xFFF6C1C0:sub_FFF6C1C0
  FFF6C6F1  5885              movu.b  [r8], r5
  FFF6C6F3  4B16              add     r1, r6
  FFF6C6F5  6217              add     #1, r7
  FFF6C6F7  FD2065            mov.b   r5, [r6+]
  FFF6C6FA  4B17              add     r1, r7
  FFF6C6FC  71922F            add     #2Fh, r9, r2 ; '/'
  FFF6C6FF  754314            mov.l   #14h, r3
  FFF6C702  EF61              mov.l   r6, r1
  FFF6C704  392EFB            bsr.w   sub_FFF6C232  ; XREF OUT: 0xFFF6C232:sub_FFF6C232
  FFF6C707  6217              add     #1, r7
  FFF6C709  5885              movu.b  [r8], r5
  FFF6C70B  4B17              add     r1, r7
  FFF6C70D  4B16              add     r1, r6
  FFF6C70F  6217              add     #1, r7
  FFF6C711  FD2065            mov.b   r5, [r6+]
  FFF6C714  6040              sub     #4, sp
  FFF6C716  C090              mov.b   [r9], 4+var_4[sp]
  FFF6C718  EF61              mov.l   r6, r1
  FFF6C71A  3924FD            bsr.w   sub_FFF6C43E  ; XREF OUT: 0xFFF6C43E:sub_FFF6C43E
  FFF6C71D  5885              movu.b  [r8], r5
  FFF6C71F  4B16              add     r1, r6
  FFF6C721  FD2065            mov.b   r5, [r6+]
  FFF6C724  C18002            mov.b   2[r8], 4+var_4[sp]
  FFF6C727  DD8402            mov.w   4[r8], r4
  FFF6C72A  4B17              add     r1, r7
  FFF6C72C  71932C            add     #2Ch, r9, r3 ; ','
  FFF6C72F  719229            add     #29h, r9, r2 ; ')'
  FFF6C732  EF61              mov.l   r6, r1
  FFF6C734  39E5FB            bsr.w   sub_FFF6C319  ; XREF OUT: 0xFFF6C319:sub_FFF6C319
  FFF6C737  6217              add     #1, r7
  FFF6C739  6240              add     #4, sp
  FFF6C73B  5885              movu.b  [r8], r5
  FFF6C73D  4B16              add     r1, r6
  FFF6C73F  FD2065            mov.b   r5, [r6+]
  FFF6C742  4B17              add     r1, r7
  FFF6C744  F495              btst    #5, [r9].b
  FFF6C746  FCDB22            scgeu.l r2
  FFF6C749  EF61              mov.l   r6, r1
  FFF6C74B  3914FD            bsr.w   sub_FFF6C45F  ; XREF OUT: 0xFFF6C45F:sub_FFF6C45F
  FFF6C74E  5885              movu.b  [r8], r5
  FFF6C750  4B16              add     r1, r6
  FFF6C752  6217              add     #1, r7
  FFF6C754  FD2065            mov.b   r5, [r6+]
  FFF6C757  4B17              add     r1, r7
  FFF6C759  F493              btst    #3, [r9].b
  FFF6C75B  FCDB22            scgeu.l r2
  FFF6C75E  EF61              mov.l   r6, r1
  FFF6C760  390EFD            bsr.w   sub_FFF6C46E  ; XREF OUT: 0xFFF6C46E:sub_FFF6C46E
  FFF6C763  5885              movu.b  [r8], r5
  FFF6C765  4B16              add     r1, r6
  FFF6C767  FD2065            mov.b   r5, [r6+]
  FFF6C76A  6217              add     #1, r7
  FFF6C76C  598301            movu.b  1[r8], r3
  FFF6C76F  4B17              add     r1, r7
  FFF6C771  719243            add     #43h, r9, r2 ; 'C'
  FFF6C774  EF61              mov.l   r6, r1
  FFF6C776  39CAF8            bsr.w   sub_FFF6C040  ; XREF OUT: 0xFFF6C040:sub_FFF6C040
  FFF6C779  5885              movu.b  [r8], r5
  FFF6C77B  4B16              add     r1, r6
  FFF6C77D  FD2065            mov.b   r5, [r6+]
  FFF6C780  6217              add     #1, r7
  FFF6C782  598301            movu.b  1[r8], r3
  FFF6C785  4B17              add     r1, r7
  FFF6C787  719247            add     #47h, r9, r2 ; 'G'
  FFF6C78A  EF61              mov.l   r6, r1
  FFF6C78C  39FEF8            bsr.w   sub_FFF6C08A  ; XREF OUT: 0xFFF6C08A:sub_FFF6C08A
  FFF6C78F  5885              movu.b  [r8], r5
  FFF6C791  4B16              add     r1, r6
  FFF6C793  FD2065            mov.b   r5, [r6+]
  FFF6C796  71954B            add     #4Bh, r9, r5 ; 'K'
  FFF6C799  6217              add     #1, r7
  FFF6C79B  598301            movu.b  1[r8], r3
  FFF6C79E  EC52              mov.l   [r5], r2
  FFF6C7A0  4B17              add     r1, r7
  FFF6C7A2  EF61              mov.l   r6, r1
  FFF6C7A4  3930F9            bsr.w   sub_FFF6C0D4  ; XREF OUT: 0xFFF6C0D4:sub_FFF6C0D4
  FFF6C7A7  5885              movu.b  [r8], r5
  FFF6C7A9  4B16              add     r1, r6
  FFF6C7AB  FD2065            mov.b   r5, [r6+]
  FFF6C7AE  6217              add     #1, r7
  FFF6C7B0  599255            movu.b  55h[r9], r2
  FFF6C7B3  4B17              add     r1, r7
  FFF6C7B5  EF61              mov.l   r6, r1
  FFF6C7B7  3917FE            bsr.w   sub_FFF6C5CE  ; XREF OUT: 0xFFF6C5CE:sub_FFF6C5CE
  FFF6C7BA  5885              movu.b  [r8], r5
  FFF6C7BC  4B16              add     r1, r6
  FFF6C7BE  6217              add     #1, r7
  FFF6C7C0  FD2065            mov.b   r5, [r6+]
  FFF6C7C3  4B17              add     r1, r7
  FFF6C7C5  719253            add     #53h, r9, r2 ; 'S'
  FFF6C7C8  EF61              mov.l   r6, r1
  FFF6C7CA  3997FD            bsr.w   sub_FFF6C561  ; XREF OUT: 0xFFF6C561:sub_FFF6C561
  FFF6C7CD  5885              movu.b  [r8], r5
  FFF6C7CF  4B16              add     r1, r6
  FFF6C7D1  FD2065            mov.b   r5, [r6+]
  FFF6C7D4  71954F            add     #4Fh, r9, r5 ; 'O'
  FFF6C7D7  6217              add     #1, r7
  FFF6C7D9  5C52              movu.w  [r5], r2
  FFF6C7DB  4B17              add     r1, r7
  FFF6C7DD  EF61              mov.l   r6, r1
  FFF6C7DF  399EFC            bsr.w   sub_FFF6C47D  ; XREF OUT: 0xFFF6C47D:sub_FFF6C47D
  FFF6C7E2  5885              movu.b  [r8], r5
  FFF6C7E4  4B16              add     r1, r6
  FFF6C7E6  FD2065            mov.b   r5, [r6+]
  FFF6C7E9  719551            add     #51h, r9, r5 ; 'Q'
  FFF6C7EC  6217              add     #1, r7
  FFF6C7EE  598301            movu.b  1[r8], r3
  FFF6C7F1  5C52              movu.w  [r5], r2
  FFF6C7F3  4B17              add     r1, r7
  FFF6C7F5  EF61              mov.l   r6, r1
  FFF6C7F7  39D3FC            bsr.w   sub_FFF6C4CA  ; XREF OUT: 0xFFF6C4CA:sub_FFF6C4CA
  FFF6C7FA  5885              movu.b  [r8], r5
  FFF6C7FC  4B16              add     r1, r6
  FFF6C7FE  FD2065            mov.b   r5, [r6+]
  FFF6C801  6217              add     #1, r7
  FFF6C803  DD8302            mov.w   4[r8], r3
  FFF6C806  4B17              add     r1, r7
  FFF6C808  719256            add     #56h, r9, r2 ; 'V'
  FFF6C80B  EF61              mov.l   r6, r1
  FFF6C80D  39BDFB            bsr.w   sub_FFF6C3CA  ; XREF OUT: 0xFFF6C3CA:sub_FFF6C3CA
  FFF6C810  5885              movu.b  [r8], r5
  FFF6C812  4B16              add     r1, r6
  FFF6C814  6217              add     #1, r7
  FFF6C816  FD2065            mov.b   r5, [r6+]
  FFF6C819  4B17              add     r1, r7
  FFF6C81B  71925A            add     #5Ah, r9, r2 ; 'Z'
  FFF6C81E  75432B            mov.l   #2Bh, r3 ; '+'
  FFF6C821  EF61              mov.l   r6, r1
  FFF6C823  390FFA            bsr.w   sub_FFF6C232  ; XREF OUT: 0xFFF6C232:sub_FFF6C232
  FFF6C826  4B16              add     r1, r6
  FFF6C828  FB42C3F2F9FF      mov.l   #asc_FFF9F2C3, r4; "\r\n"  ; XREF OUT: 0xFFF9F2C3:asc_FFF9F2C3
  FFF6C82E  D046              mov.w   [r4], [r6]
  FFF6C830  6217              add     #1, r7
  FFF6C832  4B17              add     r1, r7
  FFF6C834  6237              add     #3, r7
  FFF6C836  5B71              movu.b  r7, r1
  FFF6C838  3F6904            rtsd    #10h, r6-r9
