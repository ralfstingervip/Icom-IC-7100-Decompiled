; ============================================================================
; Function: sub_FFFFC2F7
; Address:  0xFFFFC2F7 - 0xFFFFC35C (size=101 bytes, chunks=1)
; Callers (1):
;   <- 0xFFFFC45A (sub_FFFFC3CB) [Code_Near_Call]
; Callees (1):
;   -> 0xFFFFC163 (sub_FFFFC163) [Code_Near_Call]
; Strings referenced (4):
;   0xFFFFC000: 'CTCSS AGC'
;   0xFFFFC00A: 'P-SCAN ON'
;   0xFFFFC014: 'CTCSS AGC'
;   0xFFFFC01E: 'MSK TRAIN'
; ============================================================================

sub_FFFFC2F7:
  ; XREF IN: 0xFFFFC45A(Code_Near_Call)
  FFFFC2F7  6E67              pushm   r6-r7
  FFFFC2F9  5815              movu.b  [r1], r5
  FFFFC2FB  EF16              mov.l   r1, r6
  FFFFC2FD  755563            cmp     #63h, r5 ; 'c'
  FFFFC300  2054              beq.b   loc_FFFFC354  ; XREF OUT: 0xFFFFC354:loc_FFFFC354
  FFFFC302  FB7200C0FFFF      mov.l   #aCtcssAgc, r7; "CTCSS AGC"  ; XREF OUT: 0xFFFFC000:aCtcssAgc
  FFFFC308  FB220AC0FFFF      mov.l   #aPScanOn, r2; "P-SCAN ON"  ; XREF OUT: 0xFFFFC00A:aPScanOn
  FFFFC30E  EF71              mov.l   r7, r1
  FFFFC310  66A3              mov.l   #0Ah, r3
  FFFFC312  3951FE            bsr.w   sub_FFFFC163  ; XREF OUT: 0xFFFFC163:sub_FFFFC163
  FFFFC315  6101              cmp     #0, r1
  FFFFC317  203D              beq.b   loc_FFFFC354  ; XREF OUT: 0xFFFFC354:loc_FFFFC354
  FFFFC319  5865              movu.b  [r6], r5
  FFFFC31B  75551E            cmp     #1Eh, r5
  FFFFC31E  2117              bne.b   loc_FFFFC335  ; XREF OUT: 0xFFFFC335:loc_FFFFC335
  FFFFC320  FB2214C0FFFF      mov.l   #aCtcssAgc_0, r2; "CTCSS AGC"  ; XREF OUT: 0xFFFFC014:aCtcssAgc_0
  FFFFC326  EF71              mov.l   r7, r1
  FFFFC328  66A3              mov.l   #0Ah, r3
  FFFFC32A  3939FE            bsr.w   sub_FFFFC163  ; XREF OUT: 0xFFFFC163:sub_FFFFC163
  FFFFC32D  6101              cmp     #0, r1
  FFFFC32F  1E                bne.s   loc_FFFFC335  ; XREF OUT: 0xFFFFC335:loc_FFFFC335
  FFFFC330  F8641E            mov.b   #1Eh, [r6]
  FFFFC333  2E24              bra.b   loc_FFFFC357  ; XREF OUT: 0xFFFFC357:loc_FFFFC357
loc_FFFFC335:
  ; XREF IN: 0xFFFFC31E(Code_Near_Jump), 0xFFFFC32F(Code_Near_Jump)
  FFFFC335  5865              movu.b  [r6], r5
  FFFFC337  755528            cmp     #28h, r5 ; '('
  FFFFC33A  2116              bne.b   loc_FFFFC350  ; XREF OUT: 0xFFFFC350:loc_FFFFC350
  FFFFC33C  FB221EC0FFFF      mov.l   #aMskTrain, r2; "MSK TRAIN"  ; XREF OUT: 0xFFFFC01E:aMskTrain
  FFFFC342  EF71              mov.l   r7, r1
  FFFFC344  66A3              mov.l   #0Ah, r3
  FFFFC346  391DFE            bsr.w   sub_FFFFC163  ; XREF OUT: 0xFFFFC163:sub_FFFFC163
  FFFFC349  6101              cmp     #0, r1
  FFFFC34B  1D                bne.s   loc_FFFFC350  ; XREF OUT: 0xFFFFC350:loc_FFFFC350
  FFFFC34C  F86428            mov.b   #28h, [r6] ; '('
  FFFFC34F  08                bra.s   loc_FFFFC357  ; XREF OUT: 0xFFFFC357:loc_FFFFC357
loc_FFFFC350:
  ; XREF IN: 0xFFFFC33A(Code_Near_Jump), 0xFFFFC34B(Code_Near_Jump)
  FFFFC350  F8640A            mov.b   #0Ah, [r6]
  FFFFC353  0C                bra.s   loc_FFFFC357  ; XREF OUT: 0xFFFFC357:loc_FFFFC357
loc_FFFFC354:
  ; XREF IN: 0xFFFFC300(Code_Near_Jump), 0xFFFFC317(Code_Near_Jump)
  FFFFC354  F86463            mov.b   #63h, [r6] ; 'c'
loc_FFFFC357:
  ; XREF IN: 0xFFFFC333(Code_Near_Jump), 0xFFFFC34F(Code_Near_Jump), 0xFFFFC353(Code_Near_Jump)
  FFFFC357  5861              movu.b  [r6], r1
  FFFFC359  3F6702            rtsd    #8, r6-r7
