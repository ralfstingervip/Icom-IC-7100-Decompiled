; ============================================================================
; Function: sub_FFF5071A
; Address:  0xFFF5071A - 0xFFF50768 (size=78 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF507BA (sub_FFF50768) [Code_Near_Call]
;   <- 0xFFF524A2 (sub_FFF52433) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
; ============================================================================

sub_FFF5071A:
  ; XREF IN: 0xFFF507BA(Code_Near_Call), 0xFFF524A2(Code_Near_Call)
  FFF5071A  6E67              pushm   r6-r7
  FFF5071C  EF27              mov.l   r2, r7
  FFF5071E  EF16              mov.l   r1, r6
  FFF50720  62A1              add     #0Ah, r1
  FFF50722  712212            add     #12h, r2, r2
  FFF50725  754310            mov.l   #10h, r3
  FFF50728  7F8F              smovf
  FFF5072A  71611A            add     #1Ah, r6, r1
  FFF5072D  717222            add     #22h, r7, r2 ; '"'
  FFF50730  6683              mov.l   #8, r3
  FFF50732  7F8F              smovf
  FFF50734  71653D            add     #3Dh, r6, r5 ; '='
  FFF50737  C5760A08          mov.b   0Ah[r7], 8[r6]
  FFF5073B  F16C08            bclr    #4, 8[r6].b
  FFF5073E  D17504            mov.w   8[r7], [r5]
  FFF50741  E076              mov.l   [r7], [r6]
  FFF50743  E5760101          mov.l   4[r7], 4[r6]
  FFF50747  71720B            add     #0Bh, r7, r2
  FFF5074A  716122            add     #22h, r6, r1 ; '"'
  FFF5074D  05207400          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
  FFF50751  716332            add     #32h, r6, r3 ; '2'
  FFF50754  71752A            add     #2Ah, r7, r5 ; '*'
  FFF50757  E053              mov.l   [r5], [r3]
  FFF50759  716336            add     #36h, r6, r3 ; '6'
  FFF5075C  71742E            add     #2Eh, r7, r4 ; '.'
  FFF5075F  E043              mov.l   [r4], [r3]
  FFF50761  D576191D          mov.w   32h[r7], 3Ah[r6]
  FFF50765  3F6702            rtsd    #8, r6-r7
