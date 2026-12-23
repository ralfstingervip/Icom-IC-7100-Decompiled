; ============================================================================
; Function: sub_FFF70E79
; Address:  0xFFF70E79 - 0xFFF70E8D (size=20 bytes, chunks=1)
; Callers (16):
;   <- 0xFFF71683 (sub_FFF7167D) [Code_Near_Call]
;   <- 0xFFF716D1 (sub_FFF716AC) [Code_Near_Call]
;   <- 0xFFF716F0 (sub_FFF716AC) [Code_Near_Call]
;   <- 0xFFF7171D (sub_FFF7170F) [Code_Near_Call]
;   <- 0xFFF717B5 (sub_FFF71742) [Code_Near_Call]
;   <- 0xFFF717F6 (sub_FFF71742) [Code_Near_Call]
;   <- 0xFFF71824 (sub_FFF71742) [Code_Near_Call]
;   <- 0xFFF71845 (sub_FFF71742) [Code_Near_Call]
;   <- 0xFFF71861 (sub_FFF71742) [Code_Near_Call]
;   <- 0xFFF71886 (sub_FFF71742) [Code_Near_Call]
;   <- 0xFFF71962 (sub_FFF718BC) [Code_Near_Call]
;   <- 0xFFF719A1 (sub_FFF718BC) [Code_Near_Call]
;   <- 0xFFF719CF (sub_FFF718BC) [Code_Near_Call]
;   <- 0xFFF719EE (sub_FFF718BC) [Code_Near_Call]
;   <- 0xFFF71A0A (sub_FFF718BC) [Code_Near_Call]
;   <- 0xFFF71A2F (sub_FFF718BC) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF70381 (sub_FFF70381) [Code_Near_Call]
; ============================================================================

sub_FFF70E79:
  ; XREF IN: 0xFFF70E7F(Code_Near_Jump), 0xFFF71683(Code_Near_Call), 0xFFF716D1(Code_Near_Call), 0xFFF716F0(Code_Near_Call), 0xFFF7171D(Code_Near_Call), 0xFFF717B5(Code_Near_Call), 0xFFF717F6(Code_Near_Call), 0xFFF71824(Code_Near_Call), ... (+9)
  FFF70E79  0508F5FF          bsr.a   sub_FFF70381  ; XREF OUT: 0xFFF70381:sub_FFF70381
  FFF70E7D  6101              cmp     #0, r1
  FFF70E7F  21FA              bne.b   sub_FFF70E79  ; XREF OUT: 0xFFF70E79:sub_FFF70E79
  FFF70E81  FB5E408208        mov.l   #SCI0_BASE, r5  ; XREF OUT: 0x00088240:SCI0_BASE
  FFF70E86  3C5200            mov.b   #0, 2[r5]
  FFF70E89  F85480            mov.b   #-80h, [r5]
  FFF70E8C  02                rts
