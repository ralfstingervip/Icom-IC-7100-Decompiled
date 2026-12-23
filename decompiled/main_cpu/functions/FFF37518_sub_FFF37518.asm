; ============================================================================
; Function: sub_FFF37518
; Address:  0xFFF37518 - 0xFFF3755C (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23A5C (sub_FFF23A32) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF36F7A (sub_FFF36F7A) [Code_Near_Call]
; ============================================================================

sub_FFF37518:
  ; XREF IN: 0xFFF23A5C(Code_Near_Call)
  FFF37518  6E68              pushm   r6-r8
  FFF3751A  FBF2AC070000      mov.l   #byte_7AC, r15  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37520  58F5              movu.b  [r15], r5
  FFF37522  FB8204FEF7FF      mov.l   #unk_FFF7FE04, r8  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF37528  751530            mul     #30h, r5 ; '0'
  FFF3752B  FF2785            add     r8, r5, r7
  FFF3752E  B07B              movu.b  1[r7], r3
  FFF37530  5B12              movu.b  r1, r2
  FFF37532  59F102            movu.b  2[r15], r1
  FFF37535  6606              mov.l   #0, r6
  FFF37537  3943FA            bsr.w   sub_FFF36F7A  ; XREF OUT: 0xFFF36F7A:sub_FFF36F7A
  FFF3753A  7551FF            cmp     #-1, r1
  FFF3753D  201A              beq.b   loc_FFF37557  ; XREF OUT: 0xFFF37557:loc_FFF37557
  FFF3753F  F5771C            btst    #7, 1Ch[r7].b
  FFF37542  16                beq.s   loc_FFF37548  ; XREF OUT: 0xFFF37548:loc_FFF37548
  FFF37543  597629            movu.b  29h[r7], r6
  FFF37546  2E11              bra.b   loc_FFF37557  ; XREF OUT: 0xFFF37557:loc_FFF37557
loc_FFF37548:
  ; XREF IN: 0xFFF37542(Code_Near_Jump)
  FFF37548  AAFD              mov.l   2Ch[r7], r5
  FFF3754A  4B15              add     r1, r5
  FFF3754C  5854              movu.b  [r5], r4
  FFF3754E  718529            add     #29h, r8, r5 ; ')'
  FFF37551  751430            mul     #30h, r4 ; '0'
  FFF37554  FEC456            movu.b  [r4, r5], r6
loc_FFF37557:
  ; XREF IN: 0xFFF3753D(Code_Near_Jump), 0xFFF37546(Code_Near_Jump)
  FFF37557  EF61              mov.l   r6, r1
  FFF37559  3F6803            rtsd    #0Ch, r6-r8
