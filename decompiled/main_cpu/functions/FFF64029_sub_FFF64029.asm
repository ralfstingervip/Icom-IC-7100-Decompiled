; ============================================================================
; Function: sub_FFF64029
; Address:  0xFFF64029 - 0xFFF6408C (size=99 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF63DE6 (sub_FFF63D4F) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF63AAA (sub_FFF63AAA) [Code_Near_Call]
;   -> 0xFFF639A5 (sub_FFF639A5) [Code_Near_Call]
; ============================================================================

sub_FFF64029:
  ; XREF IN: 0xFFF63DE6(Code_Near_Call)
  FFF64029  6E69              pushm   r6-r9
  FFF6402B  EF16              mov.l   r1, r6
  FFF6402D  EC11              mov.l   [r1], r1
  FFF6402F  EF49              mov.l   r4, r9
  FFF64031  EF38              mov.l   r3, r8
  FFF64033  EF27              mov.l   r2, r7
  FFF64035  7501FF            cmp     #-1, r1
  FFF64038  2014              beq.b   loc_FFF6404C  ; XREF OUT: 0xFFF6404C:loc_FFF6404C
  FFF6403A  EF82              mov.l   r8, r2
  FFF6403C  EF93              mov.l   r9, r3
  FFF6403E  396CFA            bsr.w   sub_FFF63AAA  ; XREF OUT: 0xFFF63AAA:sub_FFF63AAA
  FFF64041  C371              mov.b   r1, [r7]
  FFF64043  F866FF            mov.l   #-1, [r6]
  FFF64046  CC75              mov.b   [r7], r5
  FFF64048  6105              cmp     #0, r5
  FFF6404A  213A              bne.b   loc_FFF64084  ; XREF OUT: 0xFFF64084:loc_FFF64084
loc_FFF6404C:
  ; XREF IN: 0xFFF64038(Code_Near_Jump)
  FFF6404C  FB2266170100      mov.l   #byte_11766, r2  ; XREF OUT: 0x00011766:byte_11766
  FFF64052  FB12AB160100      mov.l   #byte_116AB, r1  ; XREF OUT: 0x000116AB:byte_116AB
  FFF64058  7543BB            mov.l   #-45h, r3
  FFF6405B  7F8F              smovf
  FFF6405D  FB4218180000      mov.l   #byte_1818, r4  ; XREF OUT: 0x00001818:byte_1818
  FFF64063  EC45              mov.l   [r4], r5
  FFF64065  FB4214180000      mov.l   #byte_1814, r4  ; XREF OUT: 0x00001814:byte_1814
  FFF6406B  E345              mov.l   r5, [r4]
  FFF6406D  EF61              mov.l   r6, r1
  FFF6406F  EF82              mov.l   r8, r2
  FFF64071  3934F9            bsr.w   sub_FFF639A5  ; XREF OUT: 0xFFF639A5:sub_FFF639A5
  FFF64074  C371              mov.b   r1, [r7]
  FFF64076  6101              cmp     #0, r1
  FFF64078  210C              bne.b   loc_FFF64084  ; XREF OUT: 0xFFF64084:loc_FFF64084
  FFF6407A  A985              mov.l   arg_4[sp], r5
  FFF6407C  F89600            mov.l   #0, [r9]
  FFF6407F  E085              mov.l   [r8], [r5]
  FFF64081  3F6904            rtsd    #10h, r6-r9
loc_FFF64084:
  ; XREF IN: 0xFFF6404A(Code_Near_Jump), 0xFFF64078(Code_Near_Jump)
  FFF64084  A90D              mov.l   arg_0[sp], r5
  FFF64086  F85401            mov.b   #1, [r5]
  FFF64089  3F6904            rtsd    #10h, r6-r9
