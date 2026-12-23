; ============================================================================
; Function: sub_FFF575B1
; Address:  0xFFF575B1 - 0xFFF57629 (size=120 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF57630 (sub_FFF57629) [Code_Near_Call]
;   <- 0xFFF57652 (sub_FFF5763B) [Code_Near_Call]
;   <- 0xFFF578BF (sub_FFF5785E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD3C: '        '
; ============================================================================

sub_FFF575B1:
  ; XREF IN: 0xFFF57630(Code_Near_Call), 0xFFF57652(Code_Near_Call), 0xFFF578BF(Code_Near_Call)
  FFF575B1  6E67              pushm   r6-r7
  FFF575B3  FB72B40F0000      mov.l   #byte_FB4, r7  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF575B9  A8FB              mov.l   0Ch[r7], r3
  FFF575BB  EF16              mov.l   r1, r6
  FFF575BD  713507            add     #7, r3, r5
  FFF575C0  EC54              mov.l   [r5], r4
  FFF575C2  6104              cmp     #0, r4
  FFF575C4  2060              beq.b   loc_FFF57624  ; XREF OUT: 0xFFF57624:loc_FFF57624
  FFF575C6  593538            movu.b  38h[r3], r5
  FFF575C9  755547            cmp     #47h, r5 ; 'G'
  FFF575CC  2115              bne.b   loc_FFF575E1  ; XREF OUT: 0xFFF575E1:loc_FFF575E1
  FFF575CE  FB223CCDF9FF      mov.l   #asc_FFF9CD3C, r2; "        "  ; XREF OUT: 0xFFF9CD3C:asc_FFF9CD3C
  FFF575D4  713129            add     #29h, r3, r1 ; ')'
  FFF575D7  6683              mov.l   #8, r3
  FFF575D9  05224002          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF575DD  6101              cmp     #0, r1
  FFF575DF  2121              bne.b   loc_FFF57600  ; XREF OUT: 0xFFF57600:loc_FFF57600
loc_FFF575E1:
  ; XREF IN: 0xFFF575CC(Code_Near_Jump)
  FFF575E1  5B66              movu.b  r6, r6
  FFF575E3  6116              cmp     #1, r6
  FFF575E5  2019              beq.b   loc_FFF575FE  ; XREF OUT: 0xFFF575FE:loc_FFF575FE
  FFF575E7  6166              cmp     #6, r6
  FFF575E9  2015              beq.b   loc_FFF575FE  ; XREF OUT: 0xFFF575FE:loc_FFF575FE
  FFF575EB  6126              cmp     #2, r6
  FFF575ED  10                beq.s   loc_FFF575F5  ; XREF OUT: 0xFFF575F5:loc_FFF575F5
  FFF575EE  6136              cmp     #3, r6
  FFF575F0  15                beq.s   loc_FFF575F5  ; XREF OUT: 0xFFF575F5:loc_FFF575F5
  FFF575F1  6146              cmp     #4, r6
  FFF575F3  210D              bne.b   loc_FFF57600  ; XREF OUT: 0xFFF57600:loc_FFF57600
loc_FFF575F5:
  ; XREF IN: 0xFFF575ED(Code_Near_Jump), 0xFFF575F0(Code_Near_Jump)
  FFF575F5  A8FC              mov.l   0Ch[r7], r4
  FFF575F7  59457D            movu.b  7Dh[r4], r5
  FFF575FA  75552F            cmp     #2Fh, r5 ; '/'
  FFF575FD  1B                bne.s   loc_FFF57600  ; XREF OUT: 0xFFF57600:loc_FFF57600
loc_FFF575FE:
  ; XREF IN: 0xFFF575E5(Code_Near_Jump), 0xFFF575E9(Code_Near_Jump)
  FFF575FE  6606              mov.l   #0, r6
loc_FFF57600:
  ; XREF IN: 0xFFF575DF(Code_Near_Jump), 0xFFF575F3(Code_Near_Jump), 0xFFF575FD(Code_Near_Jump)
  FFF57600  5B66              movu.b  r6, r6
  FFF57602  6116              cmp     #1, r6
  FFF57604  2120              bne.b   loc_FFF57624  ; XREF OUT: 0xFFF57624:loc_FFF57624
  FFF57606  A8FC              mov.l   0Ch[r7], r4
  FFF57608  59458C            movu.b  8Ch[r4], r5
  FFF5760B  755547            cmp     #47h, r5 ; 'G'
  FFF5760E  2114              bne.b   loc_FFF57622  ; XREF OUT: 0xFFF57622:loc_FFF57622
  FFF57610  FB223CCDF9FF      mov.l   #asc_FFF9CD3C, r2; "        "  ; XREF OUT: 0xFFF9CD3C:asc_FFF9CD3C
  FFF57616  71417D            add     #7Dh, r4, r1 ; '}'
  FFF57619  6683              mov.l   #8, r3
  FFF5761B  05E03F02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF5761F  6101              cmp     #0, r1
  FFF57621  1B                bne.s   loc_FFF57624  ; XREF OUT: 0xFFF57624:loc_FFF57624
loc_FFF57622:
  ; XREF IN: 0xFFF5760E(Code_Near_Jump)
  FFF57622  6606              mov.l   #0, r6
loc_FFF57624:
  ; XREF IN: 0xFFF575C4(Code_Near_Jump), 0xFFF57604(Code_Near_Jump), 0xFFF57621(Code_Near_Jump)
  FFF57624  5B61              movu.b  r6, r1
  FFF57626  3F6702            rtsd    #8, r6-r7
