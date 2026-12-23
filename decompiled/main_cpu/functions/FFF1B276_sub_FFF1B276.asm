; ============================================================================
; Function: sub_FFF1B276
; Address:  0xFFF1B276 - 0xFFF1B2D1 (size=91 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2505D (sub_FFF25044) [Code_Near_Call]
;   <- 0xFFF25077 (sub_FFF25044) [Code_Near_Call]
;   <- 0xFFF25098 (sub_FFF2507E) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9B014: '0123456789ABCDEF O123456789ABCDEF 0123456789       O123456789       '
; ============================================================================

sub_FFF1B276:
  ; XREF IN: 0xFFF2505D(Code_Near_Call), 0xFFF25077(Code_Near_Call), 0xFFF25098(Code_Near_Call)
  FFF1B276  6E68              pushm   r6-r8
  FFF1B278  B295              movu.b  0Ah[r1], r5
  FFF1B27A  FB8214B0F9FF      mov.l   #a0123456789abcd_0, r8; "0123456789ABCDEF O123456789ABCDEF 01234"...  ; XREF OUT: 0xFFF9B014:a0123456789abcd_0
  FFF1B280  751511            mul     #11h, r5
  FFF1B283  4B58              add     r5, r8
  FFF1B285  EF26              mov.l   r2, r6
  FFF1B287  B212              movu.b  8[r1], r2
  FFF1B289  EC13              mov.l   [r1], r3
  FFF1B28B  ED1F01            mov.l   4[r1], r15
  FFF1B28E  B21F              movu.b  9[r1], r7
loc_FFF1B290:
  ; XREF IN: 0xFFF1B2C3(Code_Near_Jump)
  FFF1B290  5B22              movu.b  r2, r2
  FFF1B292  6102              cmp     #0, r2
  FFF1B294  16                beq.s   loc_FFF1B29A  ; XREF OUT: 0xFFF1B29A:loc_FFF1B29A
  FFF1B295  5834              movu.b  [r3], r4
  FFF1B297  6A44              shar    #4, r4
  FFF1B299  0E                bra.s   loc_FFF1B29F  ; XREF OUT: 0xFFF1B29F:loc_FFF1B29F
loc_FFF1B29A:
  ; XREF IN: 0xFFF1B294(Code_Near_Jump)
  FFF1B29A  FD3834            movu.b  [r3+], r4
  FFF1B29D  64F4              and     #0Fh, r4
loc_FFF1B29F:
  ; XREF IN: 0xFFF1B299(Code_Near_Jump)
  FFF1B29F  5B44              movu.b  r4, r4
  FFF1B2A1  6104              cmp     #0, r4
  FFF1B2A3  210E              bne.b   loc_FFF1B2B1  ; XREF OUT: 0xFFF1B2B1:loc_FFF1B2B1
  FFF1B2A5  6107              cmp     #0, r7
  FFF1B2A7  1A                bne.s   loc_FFF1B2B1  ; XREF OUT: 0xFFF1B2B1:loc_FFF1B2B1
  FFF1B2A8  5B66              movu.b  r6, r6
  FFF1B2AA  6116              cmp     #1, r6
  FFF1B2AC  15                beq.s   loc_FFF1B2B1  ; XREF OUT: 0xFFF1B2B1:loc_FFF1B2B1
  FFF1B2AD  754410            mov.l   #10h, r4
  FFF1B2B0  0B                bra.s   loc_FFF1B2B3  ; XREF OUT: 0xFFF1B2B3:loc_FFF1B2B3
loc_FFF1B2B1:
  ; XREF IN: 0xFFF1B2A3(Code_Near_Jump), 0xFFF1B2A7(Code_Near_Jump), 0xFFF1B2AC(Code_Near_Jump)
  FFF1B2B1  6617              mov.l   #1, r7
loc_FFF1B2B3:
  ; XREF IN: 0xFFF1B2B0(Code_Near_Jump)
  FFF1B2B3  FEC485            movu.b  [r4, r8], r5
  FFF1B2B6  6016              sub     #1, r6
  FFF1B2B8  5B66              movu.b  r6, r6
  FFF1B2BA  FD20F5            mov.b   r5, [r15+]
  FFF1B2BD  FD74D201          xor     #1, r2
  FFF1B2C1  6106              cmp     #0, r6
  FFF1B2C3  21CD              bne.b   loc_FFF1B290  ; XREF OUT: 0xFFF1B290:loc_FFF1B290
  FFF1B2C5  E313              mov.l   r3, [r1]
  FFF1B2C7  E71F01            mov.l   r15, 4[r1]
  FFF1B2CA  8212              mov.b   r2, 8[r1]
  FFF1B2CC  821F              mov.b   r7, 9[r1]
  FFF1B2CE  3F6803            rtsd    #0Ch, r6-r8
