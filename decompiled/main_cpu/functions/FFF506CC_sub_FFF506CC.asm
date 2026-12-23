; ============================================================================
; Function: sub_FFF506CC
; Address:  0xFFF506CC - 0xFFF5071A (size=78 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5087B (sub_FFF50768) [Code_Near_Call]
;   <- 0xFFF524D1 (sub_FFF52433) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57B0A (sub_FFF57B0A) [Code_Near_Call]
; ============================================================================

sub_FFF506CC:
  ; XREF IN: 0xFFF5087B(Code_Near_Call), 0xFFF524D1(Code_Near_Call)
  FFF506CC  6E67              pushm   r6-r7
  FFF506CE  EF27              mov.l   r2, r7
  FFF506D0  EF16              mov.l   r1, r6
  FFF506D2  711112            add     #12h, r1, r1
  FFF506D5  62A2              add     #0Ah, r2
  FFF506D7  754310            mov.l   #10h, r3
  FFF506DA  7F8F              smovf
  FFF506DC  716122            add     #22h, r6, r1 ; '"'
  FFF506DF  71721A            add     #1Ah, r7, r2
  FFF506E2  6683              mov.l   #8, r3
  FFF506E4  7F8F              smovf
  FFF506E6  71753D            add     #3Dh, r7, r5 ; '='
  FFF506E9  C576080A          mov.b   8[r7], 0Ah[r6]
  FFF506ED  F16C0A            bclr    #4, 0Ah[r6].b
  FFF506F0  D45604            mov.w   [r5], 8[r6]
  FFF506F3  E076              mov.l   [r7], [r6]
  FFF506F5  E5760101          mov.l   4[r7], 4[r6]
  FFF506F9  717222            add     #22h, r7, r2 ; '"'
  FFF506FC  71610B            add     #0Bh, r6, r1
  FFF506FF  050B7400          bsr.a   sub_FFF57B0A  ; XREF OUT: 0xFFF57B0A:sub_FFF57B0A
  FFF50703  71632A            add     #2Ah, r6, r3 ; '*'
  FFF50706  717532            add     #32h, r7, r5 ; '2'
  FFF50709  E053              mov.l   [r5], [r3]
  FFF5070B  71632E            add     #2Eh, r6, r3 ; '.'
  FFF5070E  717436            add     #36h, r7, r4 ; '6'
  FFF50711  E043              mov.l   [r4], [r3]
  FFF50713  D5761D19          mov.w   3Ah[r7], 32h[r6]
  FFF50717  3F6702            rtsd    #8, r6-r7
