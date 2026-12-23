; ============================================================================
; Function: sub_FFF5D17C
; Address:  0xFFF5D17C - 0xFFF5D1D9 (size=93 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF5D1DB (sub_FFF5D1D9) [Code_Near_Call]
;   <- 0xFFF6BA23 (sub_FFF6B9D2) [Code_Near_Call]
;   <- 0xFFF6BACA (sub_FFF6BAA2) [Code_Near_Call]
;   <- 0xFFF6BC5F (sub_FFF6BC31) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF1AF4C (sub_FFF1AF4C) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF5D17C:
  ; XREF IN: 0xFFF5D1DB(Code_Near_Call), 0xFFF6BA23(Code_Near_Call), 0xFFF6BACA(Code_Near_Call), 0xFFF6BC5F(Code_Near_Call)
  FFF5D17C  6E6A              pushm   r6-r10
  FFF5D17E  6040              sub     #4, sp
  FFF5D180  5B33              movu.b  r3, r3
  FFF5D182  EF2A              mov.l   r2, r10
  FFF5D184  6609              mov.l   #0, r9
  FFF5D186  6143              cmp     #4, r3
  FFF5D188  2B4C              ble.b   loc_FFF5D1D4  ; XREF OUT: 0xFFF5D1D4:loc_FFF5D1D4
  FFF5D18A  7138FF            add     #-1, r3, r8
  FFF5D18D  2E41              bra.b   loc_FFF5D1CE  ; XREF OUT: 0xFFF5D1CE:loc_FFF5D1CE
loc_FFF5D18F:
  ; XREF IN: 0xFFF5D1D2(Code_Near_Jump)
  FFF5D18F  FF2418            add     r1, r8, r4
  FFF5D192  5845              movu.b  [r4], r5
  FFF5D194  75552E            cmp     #2Eh, r5 ; '.'
  FFF5D197  2135              bne.b   loc_FFF5D1CC  ; XREF OUT: 0xFFF5D1CC:loc_FFF5D1CC
  FFF5D199  6013              sub     #1, r3
  FFF5D19B  4383              sub     r8, r3
  FFF5D19D  6133              cmp     #3, r3
  FFF5D19F  2135              bne.b   loc_FFF5D1D4  ; XREF OUT: 0xFFF5D1D4:loc_FFF5D1D4
  FFF5D1A1  EF01              mov.l   sp, r1
  FFF5D1A3  714201            add     #1, r4, r2
  FFF5D1A6  6633              mov.l   #3, r3
  FFF5D1A8  7F8F              smovf
  FFF5D1AA  6637              mov.l   #3, r7
  FFF5D1AC  EF06              mov.l   sp, r6
loc_FFF5D1AE:
  ; XREF IN: 0xFFF5D1B9(Code_Near_Jump)
  FFF5D1AE  5861              movu.b  [r6], r1
  FFF5D1B0  059CDDFB          bsr.a   sub_FFF1AF4C  ; XREF OUT: 0xFFF1AF4C:sub_FFF1AF4C
  FFF5D1B4  FD2061            mov.b   r1, [r6+]
  FFF5D1B7  6017              sub     #1, r7
  FFF5D1B9  21F5              bne.b   loc_FFF5D1AE  ; XREF OUT: 0xFFF5D1AE:loc_FFF5D1AE
  FFF5D1BB  EF01              mov.l   sp, r1
  FFF5D1BD  6633              mov.l   #3, r3
  FFF5D1BF  EFA2              mov.l   r10, r2
  FFF5D1C1  053AE401          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5D1C5  6101              cmp     #0, r1
  FFF5D1C7  210D              bne.b   loc_FFF5D1D4  ; XREF OUT: 0xFFF5D1D4:loc_FFF5D1D4
  FFF5D1C9  EF89              mov.l   r8, r9
  FFF5D1CB  09                bra.s   loc_FFF5D1D4  ; XREF OUT: 0xFFF5D1D4:loc_FFF5D1D4
loc_FFF5D1CC:
  ; XREF IN: 0xFFF5D197(Code_Near_Jump)
  FFF5D1CC  6018              sub     #1, r8
loc_FFF5D1CE:
  ; XREF IN: 0xFFF5D18D(Code_Near_Jump)
  FFF5D1CE  5B88              movu.b  r8, r8
  FFF5D1D0  6108              cmp     #0, r8
  FFF5D1D2  2ABD              bgt.b   loc_FFF5D18F  ; XREF OUT: 0xFFF5D18F:loc_FFF5D18F
loc_FFF5D1D4:
  ; XREF IN: 0xFFF5D188(Code_Near_Jump), 0xFFF5D19F(Code_Near_Jump), 0xFFF5D1C7(Code_Near_Jump), 0xFFF5D1CB(Code_Near_Jump)
  FFF5D1D4  5B91              movu.b  r9, r1
  FFF5D1D6  3F6A06            rtsd    #18h, r6-r10
