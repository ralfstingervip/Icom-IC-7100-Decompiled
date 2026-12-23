; ============================================================================
; Function: sub_FFF4CD86
; Address:  0xFFF4CD86 - 0xFFF4CDCD (size=71 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4CD58 (sub_FFF4CD1B) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF4CC77 (sub_FFF4CC77) [Code_Near_Call]
;   -> 0xFFF4D14F (sub_FFF4D14F) [Code_Near_Call]
;   -> 0xFFF4D5B8 (sub_FFF4D5B8) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD45: 'CQCQCQ  '
; ============================================================================

sub_FFF4CD86:
  ; XREF IN: 0xFFF4CD58(Code_Near_Call)
  FFF4CD86  6E67              pushm   r6-r7
  FFF4CD88  FB2245CDF9FF      mov.l   #aCqcqcq_0, r2; "CQCQCQ  "  ; XREF OUT: 0xFFF9CD45:aCqcqcq_0
  FFF4CD8E  6683              mov.l   #8, r3
  FFF4CD90  EF16              mov.l   r1, r6
  FFF4CD92  0569E802          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4CD96  6607              mov.l   #0, r7
  FFF4CD98  6101              cmp     #0, r1
  FFF4CD9A  1E                bne.s   loc_FFF4CDA0  ; XREF OUT: 0xFFF4CDA0:loc_FFF4CDA0
  FFF4CD9B  39DCFE            bsr.w   sub_FFF4CC77  ; XREF OUT: 0xFFF4CC77:sub_FFF4CC77
  FFF4CD9E  2E2A              bra.b   loc_FFF4CDC8  ; XREF OUT: 0xFFF4CDC8:loc_FFF4CDC8
loc_FFF4CDA0:
  ; XREF IN: 0xFFF4CD9A(Code_Near_Jump)
  FFF4CDA0  5865              movu.b  [r6], r5
  FFF4CDA2  75552F            cmp     #2Fh, r5 ; '/'
  FFF4CDA5  210C              bne.b   loc_FFF4CDB1  ; XREF OUT: 0xFFF4CDB1:loc_FFF4CDB1
  FFF4CDA7  39A803            bsr.w   sub_FFF4D14F  ; XREF OUT: 0xFFF4D14F:sub_FFF4D14F
  FFF4CDAA  6101              cmp     #0, r1
  FFF4CDAC  1D                bne.s   loc_FFF4CDB1  ; XREF OUT: 0xFFF4CDB1:loc_FFF4CDB1
  FFF4CDAD  6617              mov.l   #1, r7
  FFF4CDAF  2E19              bra.b   loc_FFF4CDC8  ; XREF OUT: 0xFFF4CDC8:loc_FFF4CDC8
loc_FFF4CDB1:
  ; XREF IN: 0xFFF4CDA5(Code_Near_Jump), 0xFFF4CDAC(Code_Near_Jump)
  FFF4CDB1  EF61              mov.l   r6, r1
  FFF4CDB3  390508            bsr.w   sub_FFF4D5B8  ; XREF OUT: 0xFFF4D5B8:sub_FFF4D5B8
  FFF4CDB6  FB42D6E60000      mov.l   #byte_E6D6, r4  ; XREF OUT: 0x0000E6D6:byte_E6D6
  FFF4CDBC  F14702            bset    #7, 2[r4].b
  FFF4CDBF  5865              movu.b  [r6], r5
  FFF4CDC1  75552F            cmp     #2Fh, r5 ; '/'
  FFF4CDC4  1C                bne.s   loc_FFF4CDC8  ; XREF OUT: 0xFFF4CDC8:loc_FFF4CDC8
  FFF4CDC5  F14602            bset    #6, 2[r4].b
loc_FFF4CDC8:
  ; XREF IN: 0xFFF4CD9E(Code_Near_Jump), 0xFFF4CDAF(Code_Near_Jump), 0xFFF4CDC4(Code_Near_Jump)
  FFF4CDC8  EF71              mov.l   r7, r1
  FFF4CDCA  3F6702            rtsd    #8, r6-r7
