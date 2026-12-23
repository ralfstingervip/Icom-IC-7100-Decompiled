; ============================================================================
; Function: sub_FFF0E4BE
; Address:  0xFFF0E4BE - 0xFFF0E4D1 (size=19 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF079E3 (sub_FFF07938) [Code_Near_Call]
;   <- 0xFFF09A37 (sub_FFF099E7) [Code_Near_Call]
;   <- 0xFFF0B5BB (sub_FFF0B5AD) [Code_Near_Call]
;   <- 0xFFF18486 (sub_FFF18461) [Code_Near_Call]
;   <- 0xFFF18616 (sub_FFF1860C) [Code_Near_Call]
;   <- 0xFFF1868C (sub_FFF18649) [Code_Near_Call]
;   <- 0xFFF209AA (sub_FFF20979) [Code_Near_Call]
;   <- 0xFFF276B6 (sub_FFF2769F) [Code_Near_Call]
; ============================================================================

sub_FFF0E4BE:
  ; XREF IN: 0xFFF079E3(Code_Near_Call), 0xFFF09A37(Code_Near_Call), 0xFFF0B5BB(Code_Near_Call), 0xFFF18486(Code_Near_Call), 0xFFF18616(Code_Near_Call), 0xFFF1868C(Code_Near_Call), 0xFFF209AA(Code_Near_Call), 0xFFF276B6(Code_Near_Call)
  FFF0E4BE  5B15              movu.b  r1, r5
  FFF0E4C0  FB426882F9FF      mov.l   #unk_FFF98268, r4  ; XREF OUT: 0xFFF98268:unk_FFF98268
  FFF0E4C6  6335              mul     #3, r5
  FFF0E4C8  4B54              add     r5, r4
  FFF0E4CA  F54602            btst    #6, 2[r4].b
  FFF0E4CD  FCDB12            scgeu.l r1
  FFF0E4D0  02                rts
