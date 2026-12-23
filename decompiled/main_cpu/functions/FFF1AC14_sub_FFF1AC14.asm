; ============================================================================
; Function: sub_FFF1AC14
; Address:  0xFFF1AC14 - 0xFFF1AC5E (size=74 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF04AC7 (sub_FFF04A69) [Code_Near_Call]
;   <- 0xFFF144EC (sub_FFF14477) [Code_Near_Call]
;   <- 0xFFF18185 (sub_FFF1811E) [Code_Near_Call]
;   <- 0xFFF248E8 (sub_FFF24804) [Code_Near_Call]
;   <- 0xFFF3E037 (sub_FFF3DFF7) [Code_Near_Call]
; ============================================================================

sub_FFF1AC14:
  ; XREF IN: 0xFFF04AC7(Code_Near_Call), 0xFFF144EC(Code_Near_Call), 0xFFF18185(Code_Near_Call), 0xFFF248E8(Code_Near_Call), 0xFFF3E037(Code_Near_Call)
  FFF1AC14  7EA6              push.l  r6
  FFF1AC16  EF26              mov.l   r2, r6
  FFF1AC18  EF3F              mov.l   r3, r15
  FFF1AC1A  EC23              mov.l   [r2], r3
  FFF1AC1C  EC12              mov.l   [r1], r2
  FFF1AC1E  2E0D              bra.b   loc_FFF1AC2B  ; XREF OUT: 0xFFF1AC2B:loc_FFF1AC2B
loc_FFF1AC20:
  ; XREF IN: 0xFFF1AC2D(Code_Near_Jump)
  FFF1AC20  FD3824            movu.b  [r2+], r4
  FFF1AC23  FD3835            movu.b  [r3+], r5
  FFF1AC26  4754              cmp     r5, r4
  FFF1AC28  1F                bne.s   loc_FFF1AC2F  ; XREF OUT: 0xFFF1AC2F:loc_FFF1AC2F
  FFF1AC29  601F              sub     #1, r15
loc_FFF1AC2B:
  ; XREF IN: 0xFFF1AC1E(Code_Near_Jump)
  FFF1AC2B  610F              cmp     #0, r15
  FFF1AC2D  21F3              bne.b   loc_FFF1AC20  ; XREF OUT: 0xFFF1AC20:loc_FFF1AC20
loc_FFF1AC2F:
  ; XREF IN: 0xFFF1AC28(Code_Near_Jump)
  FFF1AC2F  610F              cmp     #0, r15
  FFF1AC31  2028              beq.b   loc_FFF1AC59  ; XREF OUT: 0xFFF1AC59:loc_FFF1AC59
  FFF1AC33  6012              sub     #1, r2
  FFF1AC35  6013              sub     #1, r3
  FFF1AC37  E312              mov.l   r2, [r1]
  FFF1AC39  E363              mov.l   r3, [r6]
  FFF1AC3B  611F              cmp     #1, r15
  FFF1AC3D  2B1C              ble.b   loc_FFF1AC59  ; XREF OUT: 0xFFF1AC59:loc_FFF1AC59
  FFF1AC3F  601F              sub     #1, r15
  FFF1AC41  4BF2              add     r15, r2
  FFF1AC43  4BF3              add     r15, r3
  FFF1AC45  2E0E              bra.b   loc_FFF1AC53  ; XREF OUT: 0xFFF1AC53:loc_FFF1AC53
loc_FFF1AC47:
  ; XREF IN: 0xFFF1AC55(Code_Near_Jump)
  FFF1AC47  5824              movu.b  [r2], r4
  FFF1AC49  4434              cmp     [r3], r4
  FFF1AC4B  210C              bne.b   loc_FFF1AC57  ; XREF OUT: 0xFFF1AC57:loc_FFF1AC57
  FFF1AC4D  6012              sub     #1, r2
  FFF1AC4F  6013              sub     #1, r3
  FFF1AC51  601F              sub     #1, r15
loc_FFF1AC53:
  ; XREF IN: 0xFFF1AC45(Code_Near_Jump)
  FFF1AC53  610F              cmp     #0, r15
  FFF1AC55  21F2              bne.b   loc_FFF1AC47  ; XREF OUT: 0xFFF1AC47:loc_FFF1AC47
loc_FFF1AC57:
  ; XREF IN: 0xFFF1AC4B(Code_Near_Jump)
  FFF1AC57  621F              add     #1, r15
loc_FFF1AC59:
  ; XREF IN: 0xFFF1AC31(Code_Near_Jump), 0xFFF1AC3D(Code_Near_Jump)
  FFF1AC59  EFF1              mov.l   r15, r1
  FFF1AC5B  3F6601            rtsd    #4, r6-r6
