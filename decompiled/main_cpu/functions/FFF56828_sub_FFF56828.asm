; ============================================================================
; Function: sub_FFF56828
; Address:  0xFFF56828 - 0xFFF5683D (size=21 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF103DA (sub_FFF10333) [Code_Near_Call]
;   <- 0xFFF56FD1 (sub_FFF56FB6) [Code_Near_Jump]
; ============================================================================

sub_FFF56828:
  ; XREF IN: 0xFFF103DA(Code_Near_Call), 0xFFF56FD1(Code_Near_Jump)
  FFF56828  FB52C5420000      mov.l   #byte_42C5, r5  ; XREF OUT: 0x000042C5:byte_42C5
  FFF5682E  5B11              movu.b  r1, r1
  FFF56830  FEC154            movu.b  [r1, r5], r4
  FFF56833  FB52C4420000      mov.l   #byte_42C4, r5  ; XREF OUT: 0x000042C4:byte_42C4
  FFF56839  C7546D            mov.b   r4, 6Dh[r5]
  FFF5683C  02                rts
