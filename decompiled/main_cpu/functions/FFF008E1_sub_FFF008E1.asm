; ============================================================================
; Function: sub_FFF008E1
; Address:  0xFFF008E1 - 0xFFF008F4 (size=19 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF0091A (sub_FFF008F4) [Code_Near_Jump]
;   <- 0xFFF00D26 (app_reset) [Code_Near_Call]
;   <- 0xFFF00EBD (sub_FFF00E04) [Code_Near_Call]
;   <- 0xFFF012BC (sub_FFF0124A) [Code_Near_Call]
;   <- 0xFFF01433 (sub_FFF013C1) [Code_Near_Call]
;   <- 0xFFF01606 (sub_FFF01586) [Code_Near_Call]
; ============================================================================

sub_FFF008E1:
  ; XREF IN: 0xFFF0091A(Code_Near_Jump), 0xFFF00D26(Code_Near_Call), 0xFFF00EBD(Code_Near_Call), 0xFFF012BC(Code_Near_Call), 0xFFF01433(Code_Near_Call), 0xFFF01606(Code_Near_Call)
  FFF008E1  B115              movu.b  4[r1], r5
  FFF008E3  7555FF            cmp     #-1, r5
  FFF008E6  1C                bne.s   loc_FFF008EA  ; XREF OUT: 0xFFF008EA:loc_FFF008EA
  FFF008E7  8112              mov.b   r2, 4[r1]
  FFF008E9  08                bra.s   loc_FFF008F1  ; XREF OUT: 0xFFF008F1:loc_FFF008F1
loc_FFF008EA:
  ; XREF IN: 0xFFF008E6(Code_Near_Jump)
  FFF008EA  EC14              mov.l   [r1], r4
  FFF008EC  491405            add     5[r1], r4
  FFF008EF  C342              mov.b   r2, [r4]
loc_FFF008F1:
  ; XREF IN: 0xFFF008E9(Code_Near_Jump)
  FFF008F1  811A              mov.b   r2, 5[r1]
  FFF008F3  02                rts
