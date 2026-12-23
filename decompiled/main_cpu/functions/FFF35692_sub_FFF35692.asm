; ============================================================================
; Function: sub_FFF35692
; Address:  0xFFF35692 - 0xFFF3569F (size=13 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF042D1 (sub_FFF042B4) [Code_Near_Call]
;   <- 0xFFF043E1 (sub_FFF0439E) [Code_Near_Call]
;   <- 0xFFF04545 (sub_FFF04503) [Code_Near_Call]
;   <- 0xFFF046E4 (sub_FFF046B2) [Code_Near_Call]
;   <- 0xFFF3554B (sub_FFF35534) [Code_Near_Call]
; ============================================================================

sub_FFF35692:
  ; XREF IN: 0xFFF042D1(Code_Near_Call), 0xFFF043E1(Code_Near_Call), 0xFFF04545(Code_Near_Call), 0xFFF046E4(Code_Near_Call), 0xFFF3554B(Code_Near_Call)
  FFF35692  FB422C040000      mov.l   #byte_42C, r4  ; XREF OUT: 0x0000042C:byte_42C
  FFF35698  B8C1              movu.w  4[r4], r1
  FFF3569A  7621FF03          and     #3FFh, r1
  FFF3569E  02                rts
