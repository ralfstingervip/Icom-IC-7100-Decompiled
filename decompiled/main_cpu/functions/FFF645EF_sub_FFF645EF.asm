; ============================================================================
; Function: sub_FFF645EF
; Address:  0xFFF645EF - 0xFFF645F8 (size=9 bytes, chunks=1)
; Callers (14):
;   <- 0xFFF291DC (sub_FFF29139) [Code_Near_Call]
;   <- 0xFFF6620B (sub_FFF661CF) [Code_Near_Call]
;   <- 0xFFF66236 (sub_FFF6621A) [Code_Near_Call]
;   <- 0xFFF678C7 (sub_FFF6782F) [Code_Near_Call]
;   <- 0xFFF67980 (sub_FFF67918) [Code_Near_Call]
;   <- 0xFFF68037 (sub_FFF67B96) [Code_Near_Call]
;   <- 0xFFF680F0 (sub_FFF680B6) [Code_Near_Call]
;   <- 0xFFF68107 (sub_FFF680B6) [Code_Near_Call]
;   <- 0xFFF68115 (sub_FFF680B6) [Code_Near_Call]
;   <- 0xFFF68168 (sub_FFF680B6) [Code_Near_Call]
;   <- 0xFFF6830C (sub_FFF68448) [Code_Near_Call]
;   <- 0xFFF6833D (sub_FFF68448) [Code_Near_Call]
;   <- 0xFFF68780 (sub_FFF68757) [Code_Near_Call]
;   <- 0xFFF6879C (sub_FFF68757) [Code_Near_Call]
; ============================================================================

sub_FFF645EF:
  ; XREF IN: 0xFFF291DC(Code_Near_Call), 0xFFF6620B(Code_Near_Call), 0xFFF66236(Code_Near_Call), 0xFFF678C7(Code_Near_Call), 0xFFF67980(Code_Near_Call), 0xFFF68037(Code_Near_Call), 0xFFF680F0(Code_Near_Call), 0xFFF68107(Code_Near_Call), ... (+6)
  FFF645EF  FB42AA160100      mov.l   #byte_116AA, r4  ; XREF OUT: 0x000116AA:byte_116AA
  FFF645F5  CC41              mov.b   [r4], r1
  FFF645F7  02                rts
