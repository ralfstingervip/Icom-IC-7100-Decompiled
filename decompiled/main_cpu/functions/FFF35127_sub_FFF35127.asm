; ============================================================================
; Function: sub_FFF35127
; Address:  0xFFF35127 - 0xFFF35140 (size=131 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF28E0F (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F8C (sub_FFF28ED0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Call]
;   -> 0xFFF351D8 (sub_FFF351D8) [Code_Near_Call]
;   -> 0xFFF35000 (sub_FFF35000) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF35127..0xFFF35140 ---
sub_FFF35127:
  ; XREF IN: 0xFFF28E0F(Code_Near_Call), 0xFFF28F8C(Code_Near_Call)
  FFF35127  FB4216DA0000      mov.l   #byte_DA16, r4  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF3512D  B1CD              movu.b  7[r4], r5
  FFF3512F  6155              cmp     #5, r5
  FFF35131  290E              blt.b   loc_FFF3513F  ; XREF OUT: 0xFFF3513F:loc_FFF3513F
  FFF35133  3C4700            mov.b   #0, 7[r4]
  FFF35136  39A200            bsr.w   sub_FFF351D8  ; XREF OUT: 0xFFF351D8:sub_FFF351D8
  FFF35139  39C7FE            bsr.w   sub_FFF35000  ; XREF OUT: 0xFFF35000:sub_FFF35000
  FFF3513C  3875FF            bra.w   loc_FFF350B1  ; XREF OUT: 0xFFF350B1:loc_FFF350B1
loc_FFF3513F:
  ; XREF IN: 0xFFF35131(Code_Near_Jump)
  FFF3513F  02                rts
; --- Chunk 0xFFF350B1..0xFFF3511B ---
loc_FFF350B1:
  ; XREF IN: 0xFFF3513C(Code_Near_Jump)
  FFF350B1  FBF2C4B10000      mov.l   #byte_B1C4, r15  ; XREF OUT: 0x0000B1C4:byte_B1C4
  FFF350B7  58F5              movu.b  [r15], r5
  FFF350B9  6105              cmp     #0, r5
  FFF350BB  205F              beq.b   loc_FFF3511A  ; XREF OUT: 0xFFF3511A:loc_FFF3511A
  FFF350BD  59F503            movu.b  3[r15], r5
  FFF350C0  6105              cmp     #0, r5
  FFF350C2  16                beq.s   loc_FFF350C8  ; XREF OUT: 0xFFF350C8:loc_FFF350C8
  FFF350C3  6015              sub     #1, r5
  FFF350C5  C7F503            mov.b   r5, 3[r15]
loc_FFF350C8:
  ; XREF IN: 0xFFF350C2(Code_Near_Jump)
  FFF350C8  59F402            movu.b  2[r15], r4
  FFF350CB  6104              cmp     #0, r4
  FFF350CD  17                beq.s   loc_FFF350D4  ; XREF OUT: 0xFFF350D4:loc_FFF350D4
  FFF350CE  6114              cmp     #1, r4
  FFF350D0  2014              beq.b   loc_FFF350E4  ; XREF OUT: 0xFFF350E4:loc_FFF350E4
  FFF350D2  2E48              bra.b   loc_FFF3511A  ; XREF OUT: 0xFFF3511A:loc_FFF3511A
loc_FFF350D4:
  ; XREF IN: 0xFFF350CD(Code_Near_Jump)
  FFF350D4  5B55              movu.b  r5, r5
  FFF350D6  6105              cmp     #0, r5
  FFF350D8  2142              bne.b   loc_FFF3511A  ; XREF OUT: 0xFFF3511A:loc_FFF3511A
  FFF350DA  F9F901C801        mov.w   #1C8h, 2[r15]
  FFF350DF  F9F40100          mov.b   #0, 1[r15]
  FFF350E3  02                rts
loc_FFF350E4:
  ; XREF IN: 0xFFF350D0(Code_Near_Jump)
  FFF350E4  FB4294B10000      mov.l   #byte_B194, r4  ; XREF OUT: 0x0000B194:byte_B194
  FFF350EA  5841              movu.b  [r4], r1
  FFF350EC  FB3204CBF8FF      mov.l   #unk_FFF8CB04, r3  ; XREF OUT: 0xFFF8CB04:unk_FFF8CB04
  FFF350F2  FB22E4CAF8FF      mov.l   #unk_FFF8CAE4, r2  ; XREF OUT: 0xFFF8CAE4:unk_FFF8CAE4
  FFF350F8  754410            mov.l   #10h, r4
  FFF350FB  059F5AFE          bsr.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
  FFF350FF  FBF2C4B10000      mov.l   #byte_B1C4, r15  ; XREF OUT: 0x0000B1C4:byte_B1C4
  FFF35105  59F501            movu.b  1[r15], r5
  FFF35108  5B11              movu.b  r1, r1
  FFF3510A  FC1315            max     r1, r5
  FFF3510D  C7F501            mov.b   r5, 1[r15]
  FFF35110  59F503            movu.b  3[r15], r5
  FFF35113  6105              cmp     #0, r5
  FFF35115  1D                bne.s   loc_FFF3511A  ; XREF OUT: 0xFFF3511A:loc_FFF3511A
  FFF35116  F9F40202          mov.b   #2, 2[r15]
loc_FFF3511A:
  ; XREF IN: 0xFFF350BB(Code_Near_Jump), 0xFFF350D2(Code_Near_Jump), 0xFFF350D8(Code_Near_Jump), 0xFFF35115(Code_Near_Jump)
  FFF3511A  02                rts
