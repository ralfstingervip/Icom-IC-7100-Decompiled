; ============================================================================
; Function: sub_FFF4384F
; Address:  0xFFF4384F - 0xFFF43863 (size=20 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF435F9 (sub_FFF435B5) [Code_Near_Call]
;   <- 0xFFF436D8 (sub_FFF4361A) [Code_Near_Call]
;   <- 0xFFF43727 (sub_FFF436F6) [Code_Near_Call]
; ============================================================================

sub_FFF4384F:
  ; XREF IN: 0xFFF435F9(Code_Near_Call), 0xFFF436D8(Code_Near_Call), 0xFFF43727(Code_Near_Call)
  FFF4384F  FB426BDB0000      mov.l   #byte_DB6B, r4  ; XREF OUT: 0x0000DB6B:byte_DB6B
  FFF43855  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4385B  80C9              mov.b   r1, 3[r4]
  FFF4385D  3C4100            mov.b   #0, 1[r4]
  FFF43860  F055              bset    #5, [r5].b
  FFF43862  02                rts
