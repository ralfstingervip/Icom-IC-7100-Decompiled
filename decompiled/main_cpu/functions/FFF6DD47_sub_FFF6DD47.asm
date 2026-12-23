; ============================================================================
; Function: sub_FFF6DD47
; Address:  0xFFF6DD47 - 0xFFF6DD9D (size=86 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6D46F (sub_FFF6D3AB) [Code_Near_Call]
;   <- 0xFFF6E7DE (sub_FFF6E71A) [Code_Near_Call]
;   <- 0xFFF6F8CD (sub_FFF6F81B) [Code_Near_Call]
; ============================================================================

sub_FFF6DD47:
  ; XREF IN: 0xFFF6D46F(Code_Near_Call), 0xFFF6E7DE(Code_Near_Call), 0xFFF6F8CD(Code_Near_Call)
  FFF6DD47  6E68              pushm   r6-r8
  FFF6DD49  EF46              mov.l   r4, r6
  FFF6DD4B  EF3F              mov.l   r3, r15
  FFF6DD4D  EF18              mov.l   r1, r8
  FFF6DD4F  B407              movu.b  arg_0[sp], r7
  FFF6DD51  6601              mov.l   #0, r1
  FFF6DD53  7504FF            cmp     #-1, r4
  FFF6DD56  2042              beq.b   loc_FFF6DD98  ; XREF OUT: 0xFFF6DD98:loc_FFF6DD98
  FFF6DD58  6603              mov.l   #0, r3
  FFF6DD5A  624F              add     #4, r15
  FFF6DD5C  2E13              bra.b   loc_FFF6DD6F  ; XREF OUT: 0xFFF6DD6F:loc_FFF6DD6F
loc_FFF6DD5E:
  ; XREF IN: 0xFFF6DD7B(Code_Near_Jump)
  FFF6DD5E  4773              cmp     r7, r3
  FFF6DD60  281D              bge.b   loc_FFF6DD7D  ; XREF OUT: 0xFFF6DD7D:loc_FFF6DD7D
  FFF6DD62  4764              cmp     r6, r4
  FFF6DD64  19                bne.s   loc_FFF6DD6D  ; XREF OUT: 0xFFF6DD6D:loc_FFF6DD6D
  FFF6DD65  C383              mov.b   r3, [r8]
  FFF6DD67  A82D              mov.l   4[r2], r5
  FFF6DD69  6611              mov.l   #1, r1
  FFF6DD6B  2E19              bra.b   loc_FFF6DD84  ; XREF OUT: 0xFFF6DD84:loc_FFF6DD84
loc_FFF6DD6D:
  ; XREF IN: 0xFFF6DD64(Code_Near_Jump)
  FFF6DD6D  6213              add     #1, r3
loc_FFF6DD6F:
  ; XREF IN: 0xFFF6DD5C(Code_Near_Jump)
  FFF6DD6F  5B33              movu.b  r3, r3
  FFF6DD71  FDC334            shll    #3, r3, r4
  FFF6DD74  4BF4              add     r15, r4
  FFF6DD76  EC44              mov.l   [r4], r4
  FFF6DD78  7504FF            cmp     #-1, r4
  FFF6DD7B  21E3              bne.b   loc_FFF6DD5E  ; XREF OUT: 0xFFF6DD5E:loc_FFF6DD5E
loc_FFF6DD7D:
  ; XREF IN: 0xFFF6DD60(Code_Near_Jump)
  FFF6DD7D  A82D              mov.l   4[r2], r5
  FFF6DD7F  4765              cmp     r6, r5
  FFF6DD81  1B                bne.s   loc_FFF6DD84  ; XREF OUT: 0xFFF6DD84:loc_FFF6DD84
  FFF6DD82  6611              mov.l   #1, r1
loc_FFF6DD84:
  ; XREF IN: 0xFFF6DD6B(Code_Near_Jump), 0xFFF6DD81(Code_Near_Jump)
  FFF6DD84  4756              cmp     r5, r6
  FFF6DD86  2207              bgeu.b  loc_FFF6DD8D  ; XREF OUT: 0xFFF6DD8D:loc_FFF6DD8D
  FFF6DD88  7505FF            cmp     #-1, r5
  FFF6DD8B  210D              bne.b   loc_FFF6DD98  ; XREF OUT: 0xFFF6DD98:loc_FFF6DD98
loc_FFF6DD8D:
  ; XREF IN: 0xFFF6DD86(Code_Near_Jump)
  FFF6DD8D  6017              sub     #1, r7
  FFF6DD8F  6C37              shll    #3, r7
  FFF6DD91  4B7F              add     r7, r15
  FFF6DD93  0684F6            cmp     [r15].l, r6
  FFF6DD96  2504              bleu.b  loc_FFF6DD9A  ; XREF OUT: 0xFFF6DD9A:loc_FFF6DD9A
loc_FFF6DD98:
  ; XREF IN: 0xFFF6DD56(Code_Near_Jump), 0xFFF6DD8B(Code_Near_Jump)
  FFF6DD98  6621              mov.l   #2, r1
loc_FFF6DD9A:
  ; XREF IN: 0xFFF6DD96(Code_Near_Jump)
  FFF6DD9A  3F6803            rtsd    #0Ch, r6-r8
