; ============================================================================
; Function: sub_FFF05499
; Address:  0xFFF05499 - 0xFFF054C2 (size=41 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF05686 (sub_FFF05600) [Code_Near_Call]
;   <- 0xFFF1C788 (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF05499:
  ; XREF IN: 0xFFF05686(Code_Near_Call), 0xFFF1C788(Code_Near_Call)
  FFF05499  FB521AAF0000      mov.l   #byte_AF1A, r5  ; XREF OUT: 0x0000AF1A:byte_AF1A
  FFF0549F  FB1252890000      mov.l   #byte_8952, r1  ; XREF OUT: 0x00008952:byte_8952
  FFF054A5  F55703            btst    #7, 3[r5].b
  FFF054A8  210E              bne.b   loc_FFF054B6  ; XREF OUT: 0xFFF054B6:loc_FFF054B6
  FFF054AA  FB22A374F9FF      mov.l   #unk_FFF974A3, r2  ; XREF OUT: 0xFFF974A3:unk_FFF974A3
  FFF054B0  75436C            mov.l   #6Ch, r3 ; 'l'
  FFF054B3  7F8F              smovf
  FFF054B5  02                rts
loc_FFF054B6:
  ; XREF IN: 0xFFF054A8(Code_Near_Jump)
  FFF054B6  FB220F75F9FF      mov.l   #unk_FFF9750F, r2  ; XREF OUT: 0xFFF9750F:unk_FFF9750F
  FFF054BC  75436C            mov.l   #6Ch, r3 ; 'l'
  FFF054BF  7F8F              smovf
  FFF054C1  02                rts
