; ============================================================================
; Function: sub_FFF1EC80
; Address:  0xFFF1EC80 - 0xFFF1ECF1 (size=113 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF0BC5C (sub_FFF0BBF7) [Code_Near_Call]
;   <- 0xFFF21A87 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF41B3E (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF41BFA (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF42711 (sub_FFF42629) [Code_Near_Call]
;   <- 0xFFF439BE (sub_FFF4394F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1D881 (sub_FFF1D881) [Code_Near_Call]
; ============================================================================

sub_FFF1EC80:
  ; XREF IN: 0xFFF0BC5C(Code_Near_Call), 0xFFF21A87(Code_Near_Call), 0xFFF41B3E(Code_Near_Call), 0xFFF41BFA(Code_Near_Call), 0xFFF42711(Code_Near_Call), 0xFFF439BE(Code_Near_Call)
  FFF1EC80  6E67              pushm   r6-r7
  FFF1EC82  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1EC88  F457              btst    #7, [r5].b
  FFF1EC8A  2064              beq.b   loc_FFF1ECEE  ; XREF OUT: 0xFFF1ECEE:loc_FFF1ECEE
  FFF1EC8C  5B11              movu.b  r1, r1
  FFF1EC8E  6101              cmp     #0, r1
  FFF1EC90  2111              bne.b   loc_FFF1ECA1  ; XREF OUT: 0xFFF1ECA1:loc_FFF1ECA1
  FFF1EC92  FB725C060000      mov.l   #byte_65C, r7  ; XREF OUT: 0x0000065C:byte_65C
  FFF1EC98  B374              movu.b  0Ch[r7], r4
  FFF1EC9A  6104              cmp     #0, r4
  FFF1EC9C  15                beq.s   loc_FFF1ECA1  ; XREF OUT: 0xFFF1ECA1:loc_FFF1ECA1
  FFF1EC9D  6616              mov.l   #1, r6
  FFF1EC9F  2E30              bra.b   loc_FFF1ECCF  ; XREF OUT: 0xFFF1ECCF:loc_FFF1ECCF
loc_FFF1ECA1:
  ; XREF IN: 0xFFF1EC90(Code_Near_Jump), 0xFFF1EC9C(Code_Near_Jump)
  FFF1ECA1  FB725C060000      mov.l   #byte_65C, r7  ; XREF OUT: 0x0000065C:byte_65C
  FFF1ECA7  B3F4              movu.b  0Eh[r7], r4
  FFF1ECA9  6104              cmp     #0, r4
  FFF1ECAB  2017              beq.b   loc_FFF1ECC2  ; XREF OUT: 0xFFF1ECC2:loc_FFF1ECC2
  FFF1ECAD  6124              cmp     #2, r4
  FFF1ECAF  210D              bne.b   loc_FFF1ECBC  ; XREF OUT: 0xFFF1ECBC:loc_FFF1ECBC
  FFF1ECB1  A8F4              mov.l   8[r7], r4
  FFF1ECB3  6646              mov.l   #4, r6
  FFF1ECB5  6104              cmp     #0, r4
  FFF1ECB7  210D              bne.b   loc_FFF1ECC4  ; XREF OUT: 0xFFF1ECC4:loc_FFF1ECC4
  FFF1ECB9  6636              mov.l   #3, r6
  FFF1ECBB  09                bra.s   loc_FFF1ECC4  ; XREF OUT: 0xFFF1ECC4:loc_FFF1ECC4
loc_FFF1ECBC:
  ; XREF IN: 0xFFF1ECAF(Code_Near_Jump)
  FFF1ECBC  6606              mov.l   #0, r6
  FFF1ECBE  6121              cmp     #2, r1
  FFF1ECC0  210F              bne.b   loc_FFF1ECCF  ; XREF OUT: 0xFFF1ECCF:loc_FFF1ECCF
loc_FFF1ECC2:
  ; XREF IN: 0xFFF1ECAB(Code_Near_Jump)
  FFF1ECC2  6626              mov.l   #2, r6
loc_FFF1ECC4:
  ; XREF IN: 0xFFF1ECB7(Code_Near_Jump), 0xFFF1ECBB(Code_Near_Jump)
  FFF1ECC4  F05F              bclr    #7, [r5].b
  FFF1ECC6  5875              movu.b  [r7], r5
  FFF1ECC8  7555FF            cmp     #-1, r5
  FFF1ECCB  1C                bne.s   loc_FFF1ECCF  ; XREF OUT: 0xFFF1ECCF:loc_FFF1ECCF
  FFF1ECCC  39B5EB            bsr.w   sub_FFF1D881  ; XREF OUT: 0xFFF1D881:sub_FFF1D881
loc_FFF1ECCF:
  ; XREF IN: 0xFFF1EC9F(Code_Near_Jump), 0xFFF1ECC0(Code_Near_Jump), 0xFFF1ECCB(Code_Near_Jump)
  FFF1ECCF  6116              cmp     #1, r6
  FFF1ECD1  200C              beq.b   loc_FFF1ECDD  ; XREF OUT: 0xFFF1ECDD:loc_FFF1ECDD
  FFF1ECD3  6136              cmp     #3, r6
  FFF1ECD5  200E              beq.b   loc_FFF1ECE3  ; XREF OUT: 0xFFF1ECE3:loc_FFF1ECE3
  FFF1ECD7  6146              cmp     #4, r6
  FFF1ECD9  2011              beq.b   loc_FFF1ECEA  ; XREF OUT: 0xFFF1ECEA:loc_FFF1ECEA
  FFF1ECDB  2E13              bra.b   loc_FFF1ECEE  ; XREF OUT: 0xFFF1ECEE:loc_FFF1ECEE
loc_FFF1ECDD:
  ; XREF IN: 0xFFF1ECD1(Code_Near_Jump)
  FFF1ECDD  3C7D00            mov.b   #0, 0Dh[r7]
  FFF1ECE0  3F6702            rtsd    #8, r6-r7
loc_FFF1ECE3:
  ; XREF IN: 0xFFF1ECD5(Code_Near_Jump)
  FFF1ECE3  A87D              mov.l   4[r7], r5
  FFF1ECE5  7F15              jsr     r5
  FFF1ECE7  3F6702            rtsd    #8, r6-r7
loc_FFF1ECEA:
  ; XREF IN: 0xFFF1ECD9(Code_Near_Jump)
  FFF1ECEA  A8F5              mov.l   8[r7], r5
  FFF1ECEC  7F15              jsr     r5
loc_FFF1ECEE:
  ; XREF IN: 0xFFF1EC8A(Code_Near_Jump), 0xFFF1ECDB(Code_Near_Jump)
  FFF1ECEE  3F6702            rtsd    #8, r6-r7
