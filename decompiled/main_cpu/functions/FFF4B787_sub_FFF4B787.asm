; ============================================================================
; Function: sub_FFF4B787
; Address:  0xFFF4B787 - 0xFFF4B825 (size=158 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF380F7 (sub_FFF380F5) [Code_Near_Jump]
;   <- 0xFFF4B5F5 (sub_FFF37ADE) [Code_Near_Call]
;   <- 0xFFF4B5FF (sub_FFF37ADE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD45: 'CQCQCQ  '
; ============================================================================

sub_FFF4B787:
  ; XREF IN: 0xFFF380F7(Code_Near_Jump), 0xFFF4B5F5(Code_Near_Call), 0xFFF4B5FF(Code_Near_Call)
  FFF4B787  6E67              pushm   r6-r7
  FFF4B789  5B11              movu.b  r1, r1
  FFF4B78B  6617              mov.l   #1, r7
  FFF4B78D  6101              cmp     #0, r1
  FFF4B78F  10                beq.s   loc_FFF4B797  ; XREF OUT: 0xFFF4B797:loc_FFF4B797
  FFF4B790  6111              cmp     #1, r1
  FFF4B792  204A              beq.b   loc_FFF4B7DC  ; XREF OUT: 0xFFF4B7DC:loc_FFF4B7DC
  FFF4B794  388C00            bra.w   loc_FFF4B820  ; XREF OUT: 0xFFF4B820:loc_FFF4B820
loc_FFF4B797:
  ; XREF IN: 0xFFF4B78F(Code_Near_Jump)
  FFF4B797  FB62C9390000      mov.l   #byte_39C9, r6  ; XREF OUT: 0x000039C9:byte_39C9
  FFF4B79D  FB2245CDF9FF      mov.l   #aCqcqcq_0, r2; "CQCQCQ  "  ; XREF OUT: 0xFFF9CD45:aCqcqcq_0
  FFF4B7A3  EF61              mov.l   r6, r1
  FFF4B7A5  6683              mov.l   #8, r3
  FFF4B7A7  0554FE02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B7AB  6101              cmp     #0, r1
  FFF4B7AD  2073              beq.b   loc_FFF4B820  ; XREF OUT: 0xFFF4B820:loc_FFF4B820
  FFF4B7AF  FB2203CDF9FF      mov.l   #(aCrc_0+5), r2; "        "  ; XREF OUT: 0xFFF9CD03
  FFF4B7B5  EF61              mov.l   r6, r1
  FFF4B7B7  6683              mov.l   #8, r3
  FFF4B7B9  0542FE02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B7BD  6101              cmp     #0, r1
  FFF4B7BF  2061              beq.b   loc_FFF4B820  ; XREF OUT: 0xFFF4B820:loc_FFF4B820
  FFF4B7C1  5865              movu.b  [r6], r5
  FFF4B7C3  75552F            cmp     #2Fh, r5 ; '/'
  FFF4B7C6  205A              beq.b   loc_FFF4B820  ; XREF OUT: 0xFFF4B820:loc_FFF4B820
  FFF4B7C8  FB42C8390000      mov.l   #byte_39C8, r4  ; XREF OUT: 0x000039C8:byte_39C8
  FFF4B7CE  5845              movu.b  [r4], r5
  FFF4B7D0  6475              and     #7, r5
  FFF4B7D2  6115              cmp     #1, r5
  FFF4B7D4  204C              beq.b   loc_FFF4B820  ; XREF OUT: 0xFFF4B820:loc_FFF4B820
  FFF4B7D6  6125              cmp     #2, r5
  FFF4B7D8  2146              bne.b   loc_FFF4B81E  ; XREF OUT: 0xFFF4B81E:loc_FFF4B81E
  FFF4B7DA  2E46              bra.b   loc_FFF4B820  ; XREF OUT: 0xFFF4B820:loc_FFF4B820
loc_FFF4B7DC:
  ; XREF IN: 0xFFF4B792(Code_Near_Jump)
  FFF4B7DC  FB62E5390000      mov.l   #byte_39E5, r6  ; XREF OUT: 0x000039E5:byte_39E5
  FFF4B7E2  FB2245CDF9FF      mov.l   #aCqcqcq_0, r2; "CQCQCQ  "  ; XREF OUT: 0xFFF9CD45:aCqcqcq_0
  FFF4B7E8  EF61              mov.l   r6, r1
  FFF4B7EA  6683              mov.l   #8, r3
  FFF4B7EC  050FFE02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B7F0  6101              cmp     #0, r1
  FFF4B7F2  202E              beq.b   loc_FFF4B820  ; XREF OUT: 0xFFF4B820:loc_FFF4B820
  FFF4B7F4  FB2203CDF9FF      mov.l   #(aCrc_0+5), r2; "        "  ; XREF OUT: 0xFFF9CD03
  FFF4B7FA  EF61              mov.l   r6, r1
  FFF4B7FC  6683              mov.l   #8, r3
  FFF4B7FE  05FDFD02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B802  6101              cmp     #0, r1
  FFF4B804  201C              beq.b   loc_FFF4B820  ; XREF OUT: 0xFFF4B820:loc_FFF4B820
  FFF4B806  5865              movu.b  [r6], r5
  FFF4B808  75552F            cmp     #2Fh, r5 ; '/'
  FFF4B80B  2015              beq.b   loc_FFF4B820  ; XREF OUT: 0xFFF4B820:loc_FFF4B820
  FFF4B80D  FB2222EA0000      mov.l   #byte_EA22, r2  ; XREF OUT: 0x0000EA22:byte_EA22
  FFF4B813  EF61              mov.l   r6, r1
  FFF4B815  6673              mov.l   #7, r3
  FFF4B817  05E4FD02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4B81B  6101              cmp     #0, r1
  FFF4B81D  13                beq.s   loc_FFF4B820  ; XREF OUT: 0xFFF4B820:loc_FFF4B820
loc_FFF4B81E:
  ; XREF IN: 0xFFF4B7D8(Code_Near_Jump)
  FFF4B81E  6607              mov.l   #0, r7
loc_FFF4B820:
  ; XREF IN: 0xFFF4B794(Code_Near_Jump), 0xFFF4B7AD(Code_Near_Jump), 0xFFF4B7BF(Code_Near_Jump), 0xFFF4B7C6(Code_Near_Jump), 0xFFF4B7D4(Code_Near_Jump), 0xFFF4B7DA(Code_Near_Jump), 0xFFF4B7F2(Code_Near_Jump), 0xFFF4B804(Code_Near_Jump), ... (+2)
  FFF4B820  EF71              mov.l   r7, r1
  FFF4B822  3F6702            rtsd    #8, r6-r7
