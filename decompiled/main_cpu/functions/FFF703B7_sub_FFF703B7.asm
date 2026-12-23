; ============================================================================
; Function: sub_FFF703B7
; Address:  0xFFF703B7 - 0xFFF703CC (size=21 bytes, chunks=1)
; Callers (17):
;   <- 0xFFF716C2 (sub_FFF716AC) [Code_Near_Call]
;   <- 0xFFF716D7 (sub_FFF716AC) [Code_Near_Call]
;   <- 0xFFF716F6 (sub_FFF716AC) [Code_Near_Call]
;   <- 0xFFF7179E (sub_FFF71742) [Code_Near_Call]
;   <- 0xFFF717BB (sub_FFF71742) [Code_Near_Call]
;   <- 0xFFF717FC (sub_FFF71742) [Code_Near_Call]
;   <- 0xFFF7182A (sub_FFF71742) [Code_Near_Call]
;   <- 0xFFF7184B (sub_FFF71742) [Code_Near_Call]
;   <- 0xFFF71867 (sub_FFF71742) [Code_Near_Call]
;   <- 0xFFF7188C (sub_FFF71742) [Code_Near_Call]
;   <- 0xFFF7194B (sub_FFF718BC) [Code_Near_Call]
;   <- 0xFFF71968 (sub_FFF718BC) [Code_Near_Call]
;   <- 0xFFF719A7 (sub_FFF718BC) [Code_Near_Call]
;   <- 0xFFF719D5 (sub_FFF718BC) [Code_Near_Call]
;   <- 0xFFF719F4 (sub_FFF718BC) [Code_Near_Call]
;   <- 0xFFF71A10 (sub_FFF718BC) [Code_Near_Call]
;   <- 0xFFF71A35 (sub_FFF718BC) [Code_Near_Call]
; ============================================================================

sub_FFF703B7:
  ; XREF IN: 0xFFF716C2(Code_Near_Call), 0xFFF716D7(Code_Near_Call), 0xFFF716F6(Code_Near_Call), 0xFFF7179E(Code_Near_Call), 0xFFF717BB(Code_Near_Call), 0xFFF717FC(Code_Near_Call), 0xFFF7182A(Code_Near_Call), 0xFFF7184B(Code_Near_Call), ... (+9)
  FFF703B7  FB5E02C008        mov.l   #byte_8C002, r5  ; XREF OUT: 0x0008C002:byte_8C002
  FFF703BC  F15320            bset    #3, 20h[r5].b
  FFF703BF  F053              bset    #3, [r5].b
  FFF703C1  F15320            bset    #3, 20h[r5].b
  FFF703C4  FB5E05C008        mov.l   #byte_8C005, r5  ; XREF OUT: 0x0008C005:byte_8C005
  FFF703C9  F05D              bclr    #5, [r5].b
  FFF703CB  02                rts
