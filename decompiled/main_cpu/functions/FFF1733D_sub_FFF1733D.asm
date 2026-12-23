; ============================================================================
; Function: sub_FFF1733D
; Address:  0xFFF1733D - 0xFFF173E9 (size=172 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF168C1 (sub_FFF168A2) [Code_Near_Call]
;   <- 0xFFF16915 (sub_FFF168A2) [Code_Near_Call]
;   <- 0xFFF16BA7 (sub_FFF16B6C) [Code_Near_Call]
;   <- 0xFFF16BAC (sub_FFF16B6C) [Code_Near_Call]
;   <- 0xFFF16C3D (sub_FFF16B6C) [Code_Near_Call]
;   <- 0xFFF16C42 (sub_FFF16B6C) [Code_Near_Call]
;   <- 0xFFF16D48 (sub_FFF5133B) [Code_Near_Call]
;   <- 0xFFF16D51 (sub_FFF5133B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF1733D:
  ; XREF IN: 0xFFF168C1(Code_Near_Call), 0xFFF16915(Code_Near_Call), 0xFFF16BA7(Code_Near_Call), 0xFFF16BAC(Code_Near_Call), 0xFFF16C3D(Code_Near_Call), 0xFFF16C42(Code_Near_Call), 0xFFF16D48(Code_Near_Call), 0xFFF16D51(Code_Near_Call)
  FFF1733D  6E67              pushm   r6-r7
  FFF1733F  60C0              sub     #0Ch, sp
  FFF17341  FB724C060000      mov.l   #byte_64C, r7  ; XREF OUT: 0x0000064C:byte_64C
  FFF17347  B17D              movu.b  5[r7], r5
  FFF17349  EF16              mov.l   r1, r6
  FFF1734B  6135              cmp     #3, r5
  FFF1734D  245B              bgtu.b  loc_FFF173A8  ; XREF OUT: 0xFFF173A8:loc_FFF173A8
  FFF1734F  5873              movu.b  [r7], r3
  FFF17351  EF01              mov.l   sp, r1
  FFF17353  6602              mov.l   #0, r2
  FFF17355  7F88              sstr.b
  FFF17357  EF02              mov.l   sp, r2
  FFF17359  5873              movu.b  [r7], r3
  FFF1735B  EF61              mov.l   r6, r1
  FFF1735D  059E4206          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF17361  6101              cmp     #0, r1
  FFF17363  2114              bne.b   loc_FFF17377  ; XREF OUT: 0xFFF17377:loc_FFF17377
  FFF17365  B17D              movu.b  5[r7], r5
  FFF17367  6115              cmp     #1, r5
  FFF17369  210E              bne.b   loc_FFF17377  ; XREF OUT: 0xFFF17377:loc_FFF17377
  FFF1736B  5873              movu.b  [r7], r3
  FFF1736D  EF61              mov.l   r6, r1
  FFF1736F  754220            mov.l   #20h, r2 ; ' '
  FFF17372  7F88              sstr.b
  FFF17374  3F6705            rtsd    #14h, r6-r7
loc_FFF17377:
  ; XREF IN: 0xFFF17363(Code_Near_Jump), 0xFFF17369(Code_Near_Jump)
  FFF17377  5865              movu.b  [r6], r5
  FFF17379  755520            cmp     #20h, r5 ; ' '
  FFF1737C  15                beq.s   loc_FFF17381  ; XREF OUT: 0xFFF17381:loc_FFF17381
  FFF1737D  6105              cmp     #0, r5
  FFF1737F  2167              bne.b   loc_FFF173E6  ; XREF OUT: 0xFFF173E6:loc_FFF173E6
loc_FFF17381:
  ; XREF IN: 0xFFF1737C(Code_Near_Jump)
  FFF17381  F86420            mov.b   #20h, [r6] ; ' '
  FFF17384  B06C              movu.b  1[r6], r4
  FFF17386  755420            cmp     #20h, r4 ; ' '
  FFF17389  1E                bne.s   loc_FFF1738F  ; XREF OUT: 0xFFF1738F:loc_FFF1738F
  FFF1738A  B17D              movu.b  5[r7], r5
  FFF1738C  6135              cmp     #3, r5
  FFF1738E  15                beq.s   loc_FFF17393  ; XREF OUT: 0xFFF17393:loc_FFF17393
loc_FFF1738F:
  ; XREF IN: 0xFFF17389(Code_Near_Jump)
  FFF1738F  6104              cmp     #0, r4
  FFF17391  2155              bne.b   loc_FFF173E6  ; XREF OUT: 0xFFF173E6:loc_FFF173E6
loc_FFF17393:
  ; XREF IN: 0xFFF1738E(Code_Near_Jump)
  FFF17393  3C6120            mov.b   #20h, 1[r6] ; ' '
  FFF17396  B0E5              movu.b  2[r6], r5
  FFF17398  6105              cmp     #0, r5
  FFF1739A  214C              bne.b   loc_FFF173E6  ; XREF OUT: 0xFFF173E6:loc_FFF173E6
  FFF1739C  B17D              movu.b  5[r7], r5
  FFF1739E  6135              cmp     #3, r5
  FFF173A0  2146              bne.b   loc_FFF173E6  ; XREF OUT: 0xFFF173E6:loc_FFF173E6
  FFF173A2  3C6220            mov.b   #20h, 2[r6] ; ' '
  FFF173A5  3F6705            rtsd    #14h, r6-r7
loc_FFF173A8:
  ; XREF IN: 0xFFF1734D(Code_Near_Jump)
  FFF173A8  6155              cmp     #5, r5
  FFF173AA  210E              bne.b   loc_FFF173B8  ; XREF OUT: 0xFFF173B8:loc_FFF173B8
  FFF173AC  5865              movu.b  [r6], r5
  FFF173AE  6105              cmp     #0, r5
  FFF173B0  2136              bne.b   loc_FFF173E6  ; XREF OUT: 0xFFF173E6:loc_FFF173E6
  FFF173B2  F86420            mov.b   #20h, [r6] ; ' '
  FFF173B5  3F6705            rtsd    #14h, r6-r7
loc_FFF173B8:
  ; XREF IN: 0xFFF173AA(Code_Near_Jump)
  FFF173B8  6185              cmp     #8, r5
  FFF173BA  212C              bne.b   loc_FFF173E6  ; XREF OUT: 0xFFF173E6:loc_FFF173E6
  FFF173BC  6603              mov.l   #0, r3
  FFF173BE  5872              movu.b  [r7], r2
  FFF173C0  2E16              bra.b   loc_FFF173D6  ; XREF OUT: 0xFFF173D6:loc_FFF173D6
loc_FFF173C2:
  ; XREF IN: 0xFFF173DA(Code_Near_Jump)
  FFF173C2  FF2463            add     r6, r3, r4
  FFF173C5  5845              movu.b  [r4], r5
  FFF173C7  6195              cmp     #9, r5
  FFF173C9  2A0B              bgt.b   loc_FFF173D4  ; XREF OUT: 0xFFF173D4:loc_FFF173D4
  FFF173CB  6105              cmp     #0, r5
  FFF173CD  210F              bne.b   loc_FFF173DC  ; XREF OUT: 0xFFF173DC:loc_FFF173DC
  FFF173CF  F84420            mov.b   #20h, [r4] ; ' '
  FFF173D2  5872              movu.b  [r7], r2
loc_FFF173D4:
  ; XREF IN: 0xFFF173C9(Code_Near_Jump)
  FFF173D4  6213              add     #1, r3
loc_FFF173D6:
  ; XREF IN: 0xFFF173C0(Code_Near_Jump)
  FFF173D6  5B33              movu.b  r3, r3
  FFF173D8  4723              cmp     r2, r3
  FFF173DA  29E8              blt.b   loc_FFF173C2  ; XREF OUT: 0xFFF173C2:loc_FFF173C2
loc_FFF173DC:
  ; XREF IN: 0xFFF173CD(Code_Near_Jump)
  FFF173DC  4723              cmp     r2, r3
  FFF173DE  18                bne.s   loc_FFF173E6  ; XREF OUT: 0xFFF173E6:loc_FFF173E6
  FFF173DF  6016              sub     #1, r6
  FFF173E1  6604              mov.l   #0, r4
  FFF173E3  FE0364            mov.b   r4, [r3, r6]
loc_FFF173E6:
  ; XREF IN: 0xFFF1737F(Code_Near_Jump), 0xFFF17391(Code_Near_Jump), 0xFFF1739A(Code_Near_Jump), 0xFFF173A0(Code_Near_Jump), 0xFFF173B0(Code_Near_Jump), 0xFFF173BA(Code_Near_Jump), 0xFFF173DE(Code_Near_Jump)
  FFF173E6  3F6705            rtsd    #14h, r6-r7
